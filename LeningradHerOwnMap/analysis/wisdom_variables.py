#!/usr/bin/env python3
"""Wisdom variables from the codex only. See DECLARATION.md (sha256 2956892e...).
Reads morphhb WLC XML; admissible only if recount equals census totals exactly.
No person-derived inputs: categories are lemma IDs traced to Proverbs passages.
"""
import glob, os, re, json, math, random, statistics
import xml.etree.ElementTree as ET
from collections import Counter, defaultdict

NS = {'o': 'http://www.bibletechnologies.net/2003/OSIS/namespace'}
SRC = os.path.expanduser(os.environ.get('MORPHHB_WLC', '~/workspace/vocabulary-work/morphhb-master/wlc'))

W = [2451,998,1847,4148,7919,6664,4941,4339,6195,4209,3374,8454,6098,8394,1369]
C = [7451,1347,8419,571,7562,6666,3477,8537]
A = [3374,6343,8057,1523,639,2534,8130,157,160,3820,5315,7307]
CATS = {'W_wisdom_order': W, 'C_conduct': C, 'A_affect_lexical': A}

def lemma_ids(attr):
    if not attr: return []
    out = []
    for seg in attr.split('/'):
        m = re.match(r'^(\d+)', seg.strip())
        if m: out.append(int(m.group(1)))
    return out

def letters(s): return sum(0x5D0 <= ord(c) <= 0x5EA for c in s)

verses = []  # dict: book, ref, ketiv lemmas list, ketiv words, qere sites [(ketiv_ids,qere_ids)]
for f in sorted(glob.glob(os.path.join(SRC, '*.xml'))):
    book = os.path.basename(f)[:-4]
    root = ET.parse(f).getroot()
    for v in root.findall('.//o:verse', NS):
        ketiv, qere_sites, pending_ketiv = [], [], None
        # walk direct structure: w elements; qere w inside note/rdg
        for el in v.iter():
            tag = el.tag.split('}')[-1]
            if tag == 'w':
                ids = lemma_ids(el.get('lemma'))
                txt = ''.join(el.itertext())
                # qere if ancestor rdg: detect via n attr pattern? use type on rdg parent not available;
                # morphhb: qere w is inside <rdg type="x-qere">; ketiv w has type="x-ketiv" or none.
                # We classify by checking if element is inside a note: handled below by second pass.
                ketiv.append((ids, txt, el))
        # second pass for qere sites
        qere_els = set()
        for rdg in v.findall('.//o:rdg', NS):
            if rdg.get('type') == 'x-qere':
                for w in rdg.findall('.//o:w', NS):
                    qere_els.add(id(w))
                    qere_sites.append(w)
        k_words = [(ids, txt) for ids, txt, el in ketiv if id(el) not in qere_els]
        q_words = [(lemma_ids(w.get('lemma')), ''.join(w.itertext())) for w in qere_sites]
        # pair qere with preceding ketiv-typed word for F2 (best effort, declared)
        ketiv_typed = [(ids, txt) for ids, txt, el in ketiv if el.get('type') == 'x-ketiv']
        verses.append(dict(book=book, ref=v.get('osisID'),
                           k_lemmas=[i for ids, _ in k_words for i in ids],
                           k_words=len(k_words), k_letters=sum(letters(t) for _, t in k_words),
                           q_words=len(q_words), q_letters=sum(letters(t) for _, t in q_words),
                           q_lemmas=[i for ids, _ in q_words for i in ids],
                           ketiv_typed=[i for ids, _ in ketiv_typed for i in ids]))

tot = dict(verses=len(verses), k_words=sum(v['k_words'] for v in verses),
           k_letters=sum(v['k_letters'] for v in verses),
           q_words=sum(v['q_words'] for v in verses), q_letters=sum(v['q_letters'] for v in verses))
expected = dict(verses=23213, k_words=305507, k_letters=1197042, q_words=1278, q_letters=6029)
print('RECOUNT', tot)
assert tot == expected, f'STOP: recount != census {expected}'

prov = [v for v in verses if v['book'] == 'Prov']
rest = [v for v in verses if v['book'] != 'Prov']
print('Prov verses', len(prov), 'ketiv words', sum(v['k_words'] for v in prov))

def hits(vs, ids):
    s = set(ids)
    return sum(1 for v in vs for i in v['k_lemmas'] if i in s), \
           sum(1 for v in vs if s & set(v['k_lemmas']))

def density(vs, ids):
    h, _ = hits(vs, ids)
    return 1000 * h / sum(v['k_words'] for v in vs)

rng = random.Random(1419)
results = {}
for name, ids in CATS.items():
    hp, vp = hits(prov, ids); hr, vr = hits(rest, ids)
    dp, dr = density(prov, ids), density(rest, ids)
    # verse bootstrap ratio
    s=set(ids)
    ph=[sum(1 for i in v['k_lemmas'] if i in s) for v in prov]; pw=[v['k_words'] for v in prov]
    rh=[sum(1 for i in v['k_lemmas'] if i in s) for v in rest]; rw=[v['k_words'] for v in rest]
    ratios = []
    for _ in range(2000):
        bp=[rng.randrange(len(prov)) for _ in prov]; br=[rng.randrange(len(rest)) for _ in rest]
        d_p=1000*sum(ph[i] for i in bp)/sum(pw[i] for i in bp)
        d_r=1000*sum(rh[i] for i in br)/sum(rw[i] for i in br)
        if d_r > 0: ratios.append(d_p / d_r)
    ratios.sort()
    lo, hi = ratios[int(.025*len(ratios))], ratios[int(.975*len(ratios))]
    results[name] = dict(prov_hits=hp, prov_verses_with=vp, prov_density=round(dp,3),
                         rest_hits=hr, rest_verses_with=vr, rest_density=round(dr,3),
                         ratio=round(dp/dr,3) if dr else None, ci95=[round(lo,3), round(hi,3)],
                         prov_prevalence=round(vp/len(prov),4), rest_prevalence=round(vr/len(rest),4))
    print(name, results[name])

# per-lemma table
lemma_rows = []
for name, ids in CATS.items():
    for i in ids:
        hp, vp = hits(prov, [i]); hr, vr = hits(rest, [i])
        lemma_rows.append((name, i, hp, vp, hr, vr))
for r in lemma_rows: print('LEMMA', r)

# T3 co-occurrence in Proverbs
def fisher(a,b,c,d):
    # two-sided Fisher exact via hypergeometric
    from math import comb
    n=a+b+c+d; r1=a+b; c1=a+c
    def p(x): return comb(r1,x)*comb(n-r1,c1-x)/comb(n,c1)
    lo=max(0,c1-(n-r1)); hi=min(r1,c1); p0=p(a)
    return sum(p(x) for x in range(lo,hi+1) if p(x) <= p0*(1+1e-9))
for n1,n2 in [('W_wisdom_order','C_conduct'),('W_wisdom_order','A_affect_lexical')]:
    s1,s2=set(CATS[n1]),set(CATS[n2])
    a=sum(1 for v in prov if s1&set(v['k_lemmas']) and s2&set(v['k_lemmas']))
    b=sum(1 for v in prov if s1&set(v['k_lemmas']) and not s2&set(v['k_lemmas']))
    c=sum(1 for v in prov if not s1&set(v['k_lemmas']) and s2&set(v['k_lemmas']))
    d=len(prov)-a-b-c
    exp=(a+b)*(a+c)/len(prov)
    print('COOC',n1,n2,'both',a,'expected',round(exp,2),'obs/exp',round(a/exp,3),'fisher_p',fisher(a,b,c,d))

# T4 split-half by chapter parity
def chap(v):
    try: return int(v['ref'].split('.')[1])
    except: return 0
for name,ids in CATS.items():
    odd=[v for v in prov if chap(v)%2==1]; even=[v for v in prov if chap(v)%2==0]
    print('SPLIT',name,'odd_density',round(density(odd,ids),3),'even_density',round(density(even,ids),3),
          'ratio',round(density(odd,ids)/density(even,ids),3) if density(even,ids) else None)

# T5 fidelity
for label,vs in [('corpus',verses),('Proverbs',prov),('rest',rest)]:
    kw=sum(v['k_words'] for v in vs); qw=sum(v['q_words'] for v in vs)
    sites=sum(1 for v in vs if v['q_words']>0)
    print('FIDELITY',label,'qere_per_1000_ketiv',round(1000*qw/kw,3),'verses_with_qere',sites,
          'share',round(sites/len(vs),4))
# F2 lemma agreement at verse level: qere lemma set vs ketiv-typed lemma set
same=diff=0
for v in verses:
    if v['q_lemmas'] and v['ketiv_typed']:
        if set(v['q_lemmas']) & set(v['ketiv_typed']): same+=1
        else: diff+=1
print('F2 verse-level qere/ketiv lemma overlap: same',same,'different',diff)
json.dump(results, open('/tmp/wisdom_results.json','w'), indent=1)
