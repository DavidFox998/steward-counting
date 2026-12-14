#!/usr/bin/env python3
"""
Musical terms in superscriptions — DECLARATION BEFORE COUNTING
(2026-12-13, David order 23:00 PST).
Source WLC 4.20 Ps.xml freeze f8ca52eb...ec334, PD text.
Title = tokens before <note>KJV:Ps.n.1</note> marker (Inclusio rule);
no marker = no superscription. Main text only, variant notes excluded.
Token consonantal, finals folded, no stemming.
Declared lexicon (title tokens):
 direction: lamnatseach למנצח
 accompaniment/tune phrases: binginoth בנגינות|בנגינת, nehiloth הנחילות,
  gittith הגתית, sheminith השמינית, alamoth עלמות (Ps46 על עלמות only;
  Ps9 עלמות לבן = muth-labben, separate), mahalath מחלת,
  shoshannim ששנים|שושנים, shushan-eduth שושן עדות,
  ayyelet-hashachar אילת השחר, yonath-elem יונת אלם,
  al-tashcheth אל תשחת, muth-labben עלמות לבן, yedidoth ידידת,
  leannoth לענות (88, with mahalath), al-jeduthun על ידותון|על ידיתון
 genre: mizmor מזמור, shir שיר, maskil משכיל, miktam מכתמ, shiggayon שגיונ,
  tehillah תהלה, tefillah תפלה, lehazkir להזכיר, lelammed ללמד,
  hammaaloth המעלות|למעלות (121 variant)
Primary attribution priority as Superscriptions build.
Cross: lamnatseach x book, x primary, x genre; tune x book/primary.
Meaning of terms (instrument vs tune vs mode) is tradition, labeled;
theorems are counts of declared tokens in declared titles.
"""
import json, collections, hashlib, sys
import xml.etree.ElementTree as ET
PATH=sys.argv[1] if len(sys.argv)>1 else '/home/hatch/workspace/acrostics-work/Ps.xml'
raw=open(PATH,'rb').read(); sha=hashlib.sha256(raw).hexdigest()
assert sha=='f8ca52eb40aff5bbcc69f5d9a4e6a668d93a5756d616e233986fa6602abec334'
root=ET.fromstring(raw)
def tag(e): return e.tag.split('}')[-1]
FIN=str.maketrans('ךםןףץ','כמנפצ')
def cons(t): return ''.join(c for c in (t or '') if 'א'<=c<='ת').translate(FIN)
titles={}
for ch in root.iter():
    if tag(ch)!='chapter': continue
    n=int(ch.get('osisID').split('.')[1]); title=[]; in_body=False; marker=False
    for v in ch:
        if tag(v)!='verse': continue
        for e in v:
            if tag(e)=='note':
                if (e.text or '').strip()==f'KJV:Ps.{n}.1': in_body=True; marker=True
                continue
            if tag(e)=='w' and not in_body:
                t=cons(e.text)
                if t: title.append(t)
        if marker: break
    titles[n]=title if marker else []
assert sorted(titles)==list(range(1,151))
def book(n): return 1 if n<=41 else 2 if n<=72 else 3 if n<=89 else 4 if n<=106 else 5
ATTR=[('korah',['לבני','קרח']),('asaph',['לאספ']),('jeduthun',['לידותונ']),
('jeduthun',['לידיתונ']),('jeduthun',['ידותונ']),('jeduthun',['ידיתונ']),('heman',['להימנ']),('ethan',['לאיתנ']),
('moses',['למשה']),('solomon',['לשלמה']),('david',['לדוד'])]
def has(t,pat): return any(t[i:i+len(pat)]==pat for i in range(len(t)-len(pat)+1))
def primary(t):
    for name,pat in ATTR:
        if has(t,pat): return name
    return 'titled-none' if t else 'untitled'
TERMS={
 'lamnatseach':lambda t:'למנצח' in t,
 'binginoth':lambda t:any(x in t for x in ('בנגינות','בנגינת')),
 'nehiloth':lambda t:'הנחילות' in t,
 'gittith':lambda t:'הגתית' in t,
 'sheminith':lambda t:'השמינית' in t,
 'alamoth':lambda t:has(t,['על','עלמות']),
 'mahalath':lambda t:'מחלת' in t,
 'shoshannim':lambda t:any(x in t for x in ('ששנימ','שושנימ')),
 'shushan-eduth':lambda t:has(t,['שושנ','עדות']),
 'ayyelet-hashachar':lambda t:has(t,['אילת','השחר']),
 'yonath-elem':lambda t:has(t,['יונת','אלמ']),
 'al-tashcheth':lambda t:has(t,['אל','תשחת']),
 'muth-labben':lambda t:has(t,['עלמות','לבנ']),
 'yedidoth':lambda t:'ידידת' in t,
 'leannoth':lambda t:'לעניות' in t or 'לענות' in t,
 'al-jeduthun':lambda t:has(t,['על','ידותונ']) or has(t,['על','ידיתונ']),
 'mizmor':lambda t:'מזמור' in t,
 'shir':lambda t:'שיר' in t,
 'maskil':lambda t:'משכיל' in t,
 'miktam':lambda t:'מכתמ' in t,
 'shiggayon':lambda t:'שגיונ' in t,
 'tehillah':lambda t:'תהלה' in t,
 'tefillah':lambda t:'תפלה' in t,
 'lehazkir':lambda t:'להזכיר' in t,
 'lelammed':lambda t:'ללמד' in t,
 'hammaaloth':lambda t:any(x in t for x in ('המעלות','למעלות')),
}
# note finals folded: ם->מ so בנגינות stays, ששנים->ששנימ, אלם->אלמ, לבן->לבנ, שושן->שושנ, מכתם->מכתמ, שגיון->שגיונ, לאסף->לאספ, להימן->להימנ, לאיתן->לאיתנ, לידותון->לידותונ
rows=[]
for n in range(1,151):
    t=titles[n]
    rows.append(dict(n=n,book=book(n),title=t,primary=primary(t),
                     terms=[k for k,f in TERMS.items() if f(t)]))
res=dict(sha=sha,titled=sum(1 for r in rows if r['title']),
 untitled=[r['n'] for r in rows if not r['title']])
for k in TERMS:
    ms=[r['n'] for r in rows if k in r['terms']]
    res[k]=dict(count=len(ms),psalms=ms,
      by_book=[sum(1 for r in rows if k in r['terms'] and r['book']==b) for b in range(1,6)],
      by_primary=dict(collections.Counter(r['primary'] for r in rows if k in r['terms'])))
lam=[r for r in rows if 'lamnatseach' in r['terms']]
res['lamnatseach_x_genre']={g:sum(1 for r in lam if g in r['terms']) for g in
  ('mizmor','shir','maskil','miktam','tefillah','tehillah','shiggayon','hammaaloth')}
res['primary_counts']=dict(collections.Counter(r['primary'] for r in rows))
tune_keys=['binginoth','nehiloth','gittith','sheminith','alamoth','mahalath',
 'shoshannim','shushan-eduth','ayyelet-hashachar','yonath-elem','al-tashcheth',
 'muth-labben','yedidoth','leannoth','al-jeduthun']
res['any_tune']=[r['n'] for r in rows if any(k in r['terms'] for k in tune_keys)]
res['tune_without_lamnatseach']=[n for n in res['any_tune'] if 'lamnatseach' not in rows[n-1]['terms']]
res['lamnatseach_without_tune']=[r['n'] for r in lam if not any(k in r['terms'] for k in tune_keys)]
res['rows']=rows
json.dump(res,open('/home/hatch/workspace/musical-terms-work/musical.json','w'),ensure_ascii=False,indent=1)
for k in TERMS: print(k,res[k]['count'],res[k]['by_book'],res[k]['psalms'])
print('titled',res['titled'],'primary',res['primary_counts'])
print('lam x genre',res['lamnatseach_x_genre'])
print('lam by primary',res['lamnatseach']['by_primary'])
print('any_tune',len(res['any_tune']),res['any_tune'])
print('tune w/o lam',res['tune_without_lamnatseach'],'lam w/o tune',len(res['lamnatseach_without_tune']))
