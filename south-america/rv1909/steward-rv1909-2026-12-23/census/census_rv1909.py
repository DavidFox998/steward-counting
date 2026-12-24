"""Census of record for the Reina Valera 1909 pin. Usage: python3 -I census/census_rv1909.py <package-root>
Unzips source/spaRV1909_usfm.zip into a fresh temporary directory, parses both witnesses (census/parse_rv1909.py),
reconciles them and writes census/census.json. Re-running reproduces census.json byte for byte."""
import json,re,sys,hashlib,unicodedata,glob,os,tempfile,zipfile
ROOT=os.path.abspath(sys.argv[1]); sys.path.insert(0,os.path.join(ROOT,'census'))
from parse_rv1909 import parse_usfm,parse_usfx
PINS={'source/spaRV1909_usfm.zip':'25da82e20aafba5a1c4e7bc3ab4805e098a72fcbe2ded4c05dc17539c9e7dfc1','source/spa-rv1909.usfx.xml':'b59592def67de45f223da447ea376627e586c6568531171019084117df503151'}
for f,h in PINS.items():
    g=hashlib.sha256(open(os.path.join(ROOT,f),'rb').read()).hexdigest()
    if g!=h: sys.exit(f'HASH MISMATCH {f}: {g}. Stopping.')
USFM=tempfile.mkdtemp(); zipfile.ZipFile(os.path.join(ROOT,'source/spaRV1909_usfm.zip')).extractall(USFM)
USFX=os.path.join(ROOT,'source/spa-rv1909.usfx.xml')
A=parse_usfm(USFM); B=parse_usfx(USFX)
# supplied spans: count spans and tokens touching a span (primary)
def add_stats_usfm():
    spans=0; toks=0
    for f in sorted(glob.glob(USFM+'/*.usfm')):
        for ln in open(f,encoding='utf-8'):
            if not ln.startswith('\\v'): continue
            s=re.sub(r'^\\v \d+\s','',ln.rstrip('\n'))
            s=re.sub(r'\\\+?w ([^|\\]*)\|[^\\]*\\\+?w\*',r'\1',s)
            spans+=s.count('\\add ')
            out=[];inadd=False;i=0;marks=[]
            while i<len(s):
                if s.startswith('\\add*',i): inadd=False;i+=5;continue
                if s.startswith('\\add ',i): inadd=True;i+=5;continue
                out.append(s[i]);marks.append(inadd);i+=1
            t=''.join(out); cur=False
            for j,ch in enumerate(t):
                if ch.isspace():
                    if cur: toks+=1
                    cur=False
                elif marks[j]: cur=True
            if cur: toks+=1
    return spans,toks
def add_stats_usfx():
    t=open(USFX,encoding='utf-8-sig').read()
    return t.count('<add>')+len(re.findall(r'<add ',t))
census={'edition':'Santa Biblia — Reina Valera 1909','rules':'RULES.md','books':[],'empty_markers':[],'boundary_disagreements':[],'stream_disagreements':[]}
tot=dict(body=0,title=0,verses=0,chapters=0,books=0)
for a,b in zip(A,B):
    assert a['id']==b['id']
    bt=a['meta']['mt1'][0].split(); bmt=b['meta']['mt'][0].split()
    title_agree= bt==bmt
    chs={}
    for c,v,ts in a['verses']:
        if not ts: continue
        chs.setdefault(c,[]).append([v,ts])
    vb={(c,v):ts for c,v,ts in b['verses']}; va={(c,v):ts for c,v,ts in a['verses']}
    for c,v,ts in a['verses']:
        if not ts:
            # boundary or plain empty
            if (c,v) in vb and vb[(c,v)]:
                prev=(c,v-1)
                census['boundary_disagreements'].append(dict(book=a['id'],primary={f'{c}:{v-1}':va[prev],f'{c}:{v}':[]},second={f'{c}:{v-1}':vb[prev],f'{c}:{v}':vb[(c,v)]},same_tokens=va[prev]==vb[prev]+vb[(c,v)]))
            else:
                census['empty_markers'].append(dict(book=a['id'],ref=f'{c}:{v}',second_witness='absent' if (c,v) not in vb else 'empty'))
    sa=[t for _,_,x in a['verses'] for t in x]; sb=[t for _,_,x in b['verses'] for t in x]
    if sa!=sb: census['stream_disagreements'].append(a['id'])
    book=dict(id=a['id'],title_tokens=bt,title_second=bmt,title_agree=title_agree,meta_not_counted=a['meta'],
              chapters=[dict(n=c,verses=[dict(v=v,tokens=ts,n=len(ts)) for v,ts in vs]) for c,vs in sorted(chs.items())])
    for ch in book['chapters']: ch['body']=sum(x['n'] for x in ch['verses']); ch['nverses']=len(ch['verses'])
    book['body']=sum(ch['body'] for ch in book['chapters']); book['nverses']=sum(ch['nverses'] for ch in book['chapters'])
    book['nchapters']=len(book['chapters'])
    assert [ch['n'] for ch in book['chapters']]==list(range(1,book['nchapters']+1)),a['id']
    for ch in book['chapters']:
        vs=[x['v'] for x in ch['verses']]
        if vs!=list(range(1,len(vs)+1)): book.setdefault('verse_gaps',[]).append([ch['n'],[x for x in range(1,max(vs)+1) if x not in vs]])
    census['books'].append(book)
    tot['body']+=book['body']; tot['title']+=len(bt); tot['verses']+=book['nverses']; tot['chapters']+=book['nchapters']; tot['books']+=1
sp,stk=add_stats_usfm()
tot['supplied_spans_primary']=sp; tot['supplied_spans_second']=add_stats_usfx(); tot['tokens_touching_supplied_primary']=stk
tot['second_witness_tokens']=sum(len(t) for k in B for _,_,t in k['verses']); tot['second_witness_verses']=sum(1 for k in B for _,_,t in k['verses'])
tot['second_witness_nonempty_verses']=sum(1 for k in B for _,_,t in k['verses'] if t)
tot['primary_markers']=sum(len(k['verses']) for k in A)
census['totals']=tot
json.dump(census,open(os.path.join(ROOT,'census/census.json'),'w'),ensure_ascii=False)
print(json.dumps(tot,indent=1)); print('empty',len(census['empty_markers']),'boundary',len(census['boundary_disagreements']),[d['same_tokens'] for d in census['boundary_disagreements']],'stream',census['stream_disagreements'])
print('title disagreements',[(b['id'],b['title_tokens'],b['title_second']) for b in census['books'] if not b['title_agree']])
print('verse gaps',[(b['id'],b['verse_gaps']) for b in census['books'] if 'verse_gaps' in b])
