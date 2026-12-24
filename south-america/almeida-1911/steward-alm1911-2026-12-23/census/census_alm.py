"""Census of record for the Almeida 1911 (Lisboa) pin. Usage: python3 -I census/census_alm.py <package-root>
Parses both witnesses, reconciles them (body stream, verses, notes per verse, units, titles), and writes
census/census.json. Re-running reproduces census.json byte for byte."""
import json,re,sys,os,hashlib,difflib,collections
ROOT=os.path.abspath(sys.argv[1]); sys.path.insert(0,os.path.join(ROOT,'census'))
PINS={'source/62383-0.txt':'4aaf58bb786b86fcec02be20581175fd3d6fe1fe5bf490bb7d0e82127ce09c47','source/por-arc1911.usfx.xml':'5b0aa2ed605a467e24c09855d46652478f537d31cbcf3fbae0db29c7f91af02e'}
for f,h in PINS.items():
    g=hashlib.sha256(open(os.path.join(ROOT,f),'rb').read()).hexdigest()
    if g!=h: sys.exit(f'HASH MISMATCH {f}: {g}. Stopping.')
from parse_alm import parse_primary; from parse_usfx_por import parse_second
A=parse_primary(os.path.join(ROOT,'source/62383-0.txt')); B=parse_second(os.path.join(ROOT,'source/por-arc1911.usfx.xml'))
assert [b['key'] for b in A['books']]==[b['key'] for b in B['books']]
KINDS=['body','title','heading','chronology','superscription','parallels','acrostic','xref','alt','front']
alt={n['label']:n['tokens'] for n in A['notes'] if n['k']=='alt_note'}
def ops(sa,sb):
    out=[]
    for op in difflib.SequenceMatcher(None,sa,sb,autojunk=False).get_opcodes():
        if op[0]!='equal': out.append(dict(op=op[0],at=op[1],primary=sa[op[1]:op[2]],second=sb[op[3]:op[4]]))
    return out
C=dict(edition='A Biblia Sagrada (Almeida), Edição Revista e Corrigida, Lisboa 1911',rules='RULES.md',books=[],
       front=[dict(part=f['part'],tokens=' '.join(x.strip() for x in f['lines']).replace('_','').split()) for f in A['front']],
       alt_notes=[dict(label=n['label'],tokens=n['tokens']) for n in A['notes'] if n['k']=='alt_note'],
       not_counted=dict(notas_heading=[n['tokens'] for n in A['notes'] if n['k']=='notas_heading'],
                        transcriber=[dict(line=ln,kind=k,text=s) for ln,k,s in A['excluded']],
                        transcriber_query=dict(ref='NUM 5:3',printed='o',dropped='[_o_?]')),
       seq_keyed=A['seqfix'],mid_paragraph=A['midsplit'],
       reconciliation=dict(body_stream=[],verse_boundaries=[],notes=[],units=[],titles='second witness carries no printed book titles (its <h> is a short name); not compared word for word',classes={}))
assert not [a for a in A['anomalies'] if 'MRK 4: verse 31' not in a[1]], A['anomalies']
R=C['reconciliation']; KN={'chron':'chronology'}
tot=collections.Counter(); cls=collections.Counter()
for a,b in zip(A['books'],B['books']):
    k=a['key']
    if len(a['chapters'])!=len(b['chapters']): sys.exit(f'chapter count disagreement {k}: STOP')
    chs=[]
    for ca,cb in zip(a['chapters'],b['chapters']):
        assert ca['n']==cb['n']
        xr={x['n']:x for x in ca['xrefs']}
        verses=[]
        for v in ca['verses']:
            notes=[]
            for c in v['callers']:
                notes.append(dict(caller=c,kind='xref' if c.isdigit() else 'alt'))
            verses.append(dict(v=v['v'],printed=v['printed_number'],tokens=v['tokens'],acrostic=v['acrostic'],callers=v['callers']))
        units=[dict(kind=KN.get(u['k'],u['k']),at=list(u['attached']),tokens=u['tokens'],callers=u.get('callers',[])) for u in a['units'] if u['attached'][0]==ca['n']]
        chs.append(dict(n=ca['n'],verses=verses,units=units,xrefs=[dict(n=x['n'],tokens=x['tokens']) for x in ca['xrefs']]))
        # verses & notes vs second
        va={v['v']:v for v in ca['verses']}; vb={v['v']:v for v in cb['verses']}
        for vn in sorted(set(va)|set(vb)):
            ta=va[vn]['tokens'] if vn in va else None; tb=vb[vn]['tokens'] if vn in vb else None
            if ta!=tb: R['verse_boundaries'].append(dict(book=k,ch=ca['n'],v=vn,primary=ta,second=tb))
            la=[]
            for c in (va[vn]['callers'] if vn in va else []):
                la.append(xr[int(c)]['tokens'] if c.isdigit() else alt[c])
            lb=vb[vn]['xrefs'] if vn in vb else []
            if la!=lb: R['notes'].append(dict(book=k,ch=ca['n'],v=vn,primary=la,second=lb))
    # units stream (primary units + Lam/Pro in-verse acrostics, in order) vs second's s1/s2 stream
    sa=[]
    for ch in chs:
        for vv in ch['verses']:
            for u in ch['units']:
                if u['at']==[ch['n'],vv['v']]: sa+=u['tokens']
            if vv['acrostic'] and k=='LAM': sa+=[vv['acrostic']]
    sb=[t for c in b['chapters'] for u in c['units'] for t in u['tokens']]
    for o in ops(sa,sb): R['units'].append(dict(book=k,**o))
    # unit notes (callers on headings/superscriptions)
    for u in a['units']:
        for c in u.get('callers',[]): cls['unit_callers']+=1
    sa=[t for c in a['chapters'] for v in c['verses'] for t in v['tokens']]; sbb=[t for c in b['chapters'] for v in c['verses'] for t in v['tokens']]
    for o in ops(sa,sbb): R['body_stream'].append(dict(book=k,**o))
    book=dict(key=k,title=a['title'],title_caller=a['title_alt'],chapters=chs)
    C['books'].append(book)
    for ch in chs:
        tot['body']+=sum(len(v['tokens']) for v in ch['verses']); tot['verses']+=len(ch['verses']); tot['chapters']+=1
        for u in ch['units']: tot[u['kind']]+=len(u['tokens']); cls['n_'+u['kind']]+=1
        for v in ch['verses']:
            if v['acrostic']: tot['acrostic']+=1; cls['n_acrostic']+=1
        tot['xref']+=sum(len(x['tokens']) for x in ch['xrefs']); cls['n_xref']+=len(ch['xrefs'])
    tot['title']+=len(a['title']); tot['books']+=1
tot['alt']=sum(len(n['tokens']) for n in C['alt_notes']); cls['n_alt']=len(C['alt_notes'])
tot['front']=sum(len(f['tokens']) for f in C['front'])
st=A['stats']
cls.update(xref_callers=st['xref_callers'],alt_callers=st['alt_callers'],italic_spans_all=st['italic_spans'],italic_spans_body=st['italic_body'],
           second_notes=B['stats']['xref'],second_italic=B['stats']['it'],
           second_s1=sum(1 for b in B['books'] for c in b['chapters'] for u in c['units'] if u['k']=='s1'),
           second_s2=sum(1 for b in B['books'] for c in b['chapters'] for u in c['units'] if u['k']=='s2'),
           second_verses=sum(len(c['verses']) for b in B['books'] for c in b['chapters']),
           second_body=sum(len(v['tokens']) for b in B['books'] for c in b['chapters'] for v in c['verses']))
R['classes']=dict(sorted(cls.items()))
C['totals']=dict(sorted(tot.items()))
json.dump(C,open(os.path.join(ROOT,'census/census.json'),'w'),ensure_ascii=False)
print(json.dumps(C['totals'],ensure_ascii=False)); print(json.dumps(R['classes']))
print('body_stream',len(R['body_stream']),'verse_boundaries',len(R['verse_boundaries']),'notes',len(R['notes']),'units',len(R['units']))
