#!/usr/bin/env python3
"""Section 7 measurable tests. Declaration: DECLARATION-SECTION7.md
sha256 03233905a9f25a832b6f0f61da18adec160b8f206ed36a614013f1ed3d6aa391
declared before this script was run. No reader/person/construct claim."""
import glob, os, re, random
import xml.etree.ElementTree as ET
from collections import Counter

NS={'o':'http://www.bibletechnologies.net/2003/OSIS/namespace'}
SRC=os.path.expanduser(os.environ.get('MORPHHB_WLC','~/workspace/vocabulary-work/morphhb-master/wlc'))
W=[2451,998,1847,4148,7919,6664,4941,4339,6195,4209,3374,8454,6098,8394,1369]
C=[7451,1347,8419,571,7562,6666,3477,8537]
A=[3374,6343,8057,1523,639,2534,8130,157,160,3820,5315,7307]
CATS={'W':W,'C':C,'A':A}
def lemma_ids(attr):
    out=[]
    for seg in (attr or '').split('/'):
        m=re.match(r'^(\d+)',seg.strip())
        if m: out.append(int(m.group(1)))
    return out
def letters(s): return sum(0x5D0<=ord(c)<=0x5EA for c in s)

verses=[]; tags=Counter(); attrnames=Counter()
for f in sorted(glob.glob(os.path.join(SRC,'*.xml'))):
    book=os.path.basename(f)[:-4]; root=ET.parse(f).getroot()
    for el in root.iter():
        tags[el.tag.split('}')[-1]]+=1
        for k in el.attrib: attrnames[k]+=1
    for v in root.findall('.//o:verse',NS):
        qere_els=set(); qere=[]
        for rdg in v.findall('.//o:rdg',NS):
            if rdg.get('type')=='x-qere':
                for w in rdg.findall('.//o:w',NS):
                    qere_els.add(id(w)); qere.append(w)
        kwords=[]; typed=[]
        for el in v.iter():
            if el.tag.split('}')[-1]=='w' and id(el) not in qere_els:
                txt=''.join(el.itertext()); kwords.append((lemma_ids(el.get('lemma')),txt))
                if el.get('type')=='x-ketiv': typed.append(txt)
        qtexts=[''.join(w.itertext()) for w in qere]
        verses.append(dict(book=book,ref=v.get('osisID'),
            lemmas=[i for ids,_ in kwords for i in ids],k_words=len(kwords),
            k_letters=sum(letters(t) for _,t in kwords),q_words=len(qtexts),
            q_letters=sum(letters(t) for t in qtexts),typed=typed,qtexts=qtexts))
tot=(len(verses),sum(v['k_words'] for v in verses),sum(v['k_letters'] for v in verses),
     sum(v['q_words'] for v in verses),sum(v['q_letters'] for v in verses))
print('RECOUNT verses/kwords/kletters/qwords/qletters',tot)
assert tot==(23213,305507,1197042,1278,6029)
prov=[v for v in verses if v['book']=='Prov']; rest=[v for v in verses if v['book']!='Prov']
def hits(vs,ids):
    s=set(ids); return sum(1 for v in vs for i in v['lemmas'] if i in s)
def prev(vs,ids):
    s=set(ids); return sum(1 for v in vs if s&set(v['lemmas']))/len(vs)
def ratio(ids,den='k_words'):
    return (hits(prov,ids)/sum(v[den] for v in prov))/(hits(rest,ids)/sum(v[den] for v in rest))
for n,ids in CATS.items():
    print('BASE',n,'ratio_words',round(ratio(ids),3),'ratio_letters',round(ratio(ids,'k_letters'),3),
          'prevalence_ratio',round(prev(prov,ids)/prev(rest,ids),3))
# S1 joint bootstrap
rng=random.Random(1419)
data={n:([sum(1 for i in v['lemmas'] if i in set(ids)) for v in prov],
         [sum(1 for i in v['lemmas'] if i in set(ids)) for v in rest]) for n,ids in CATS.items()}
pw=[v['k_words'] for v in prov]; rw=[v['k_words'] for v in rest]
rr={'W/A':[],'C/A':[],'W/C':[]}
for _ in range(2000):
    bp=[rng.randrange(len(prov)) for _ in prov]; br=[rng.randrange(len(rest)) for _ in rest]
    dens={}
    for n,(ph,rh) in data.items():
        dens[n]=(sum(ph[i] for i in bp)/sum(pw[i] for i in bp))/(sum(rh[i] for i in br)/sum(rw[i] for i in br))
    rr['W/A'].append(dens['W']/dens['A']); rr['C/A'].append(dens['C']/dens['A']); rr['W/C'].append(dens['W']/dens['C'])
for k,x in rr.items():
    x.sort(); print('S1',k,'point',round(ratio(CATS[k[0]])/ratio(CATS[k[2]]),3),
                    'ci95',[round(x[int(.025*len(x))],3),round(x[int(.975*len(x))],3)])
# S2 LOLO
for n,ids in CATS.items():
    vals=[(ratio([i for i in ids if i!=drop]),drop) for drop in ids]
    print('S2',n,'min',round(min(vals)[0],3),'drop',min(vals)[1],
          'max',round(max(vals)[0],3),'drop',max(vals)[1],'all_gt_1',all(v>1 for v,_ in vals))
# S4 warrant trace
def refset(specs):
    out=set()
    for ch,lo,hi in specs:
        for vs in range(lo,hi+1): out.add(f'Prov.{ch}.{vs}')
    return out
warrants={'W':refset([(1,2,7),(8,12,14)]),'C':{'Prov.1.3','Prov.8.13','Prov.8.20'},'A':None}
for n,ids in CATS.items():
    scope=prov if warrants[n] is None else [v for v in prov if v['ref'] in warrants[n]]
    present=set(i for v in scope for i in v['lemmas'])
    untraced=[i for i in ids if i not in present]
    print('S4',n,'traced',len(ids)-len(untraced),'/',len(ids),'untraced',untraced,'scope_verses',len(scope))
# S5 permutation
rng=random.Random(2718); obs={n:ratio(ids) for n,ids in CATS.items()}
null={n:[] for n in CATS}
allhits={n:[sum(1 for i in v['lemmas'] if i in set(ids)) for v in verses] for n,ids in CATS.items()}
aw=[v['k_words'] for v in verses]; totw=sum(aw); toth={n:sum(x) for n,x in allhits.items()}
for _ in range(2000):
    idx=rng.sample(range(len(verses)),len(prov)); w=sum(aw[i] for i in idx)
    for n in CATS:
        h=sum(allhits[n][i] for i in idx)
        null[n].append((h/w)/((toth[n]-h)/(totw-w)) if h and toth[n]>h else 0)
for n,x in null.items():
    x.sort(); print('S5',n,'observed',round(obs[n],3),'null_median',round(x[len(x)//2],3),
                    'null_p95',round(x[int(.95*len(x))],3),
                    'share_null_ge_obs',sum(v>=obs[n] for v in x)/len(x))
# S6 order invariance
sh=verses[:]; random.Random(3141).shuffle(sh)
inv=(len(sh),sum(v['k_words'] for v in sh),sum(v['k_letters'] for v in sh))==tot[:3] and \
    all(hits(sh,ids)==hits(verses,ids) for ids in CATS.values())
print('S6 order_invariance',inv)
# S7 schema
print('S7 element_names',dict(sorted(tags.items())))
print('S7 attribute_names',dict(sorted(attrnames.items())))
bad=[x for x in list(tags)+list(attrnames) if re.search(r'margin|damage|masor',x,re.I)]
print('S7 margin_damage_masorah_named',bad)
# S8 substitution impact
both=[v for v in verses if v['q_words']>0]
chg_w=sum(1 for v in both if len(v['qtexts'])!=len(v['typed']))
chg_l=sum(1 for v in both if sum(letters(t) for t in v['qtexts'])!=sum(letters(t) for t in v['typed']))
chg_either=sum(1 for v in both if len(v['qtexts'])!=len(v['typed']) or
               sum(letters(t) for t in v['qtexts'])!=sum(letters(t) for t in v['typed']))
print('S8 verses_with_read',len(both),'word_count_would_change',chg_w,
      'letter_count_would_change',chg_l,'either',chg_either)
