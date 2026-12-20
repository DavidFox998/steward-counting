"""Verse-by-verse check: rebuilt spec (verses-wayB.csv, from the pin) vs the house
corpus morningstar-project/scripture/tanakh/*.tsv (the census's Way A).
Compares, for every verse: chapter:verse, letter count, word count, and the
consonant string itself (pin ketiv layer stripped to U+05D0..05EA, words joined by space).
Usage: python3 -I check_vs_house.py <tanakh_dir> <verses-wayB.csv> <pin.tsv>"""
import sys, os, csv, re
tdir, spec, pin = sys.argv[1:4]
house=[]
for f in sorted(x for x in os.listdir(tdir) if x.endswith('.tsv')):
    rows=list(csv.reader(open(os.path.join(tdir,f),encoding='utf-8'),delimiter='\t'))[1:]
    for r in rows: house.append((f, r[0], r[1], int(r[2])))
S=list(csv.reader(open(spec)))[1:]
P=[l.rstrip('\n').split('\t') for l in open(pin,encoding='utf-8')]
# pair by book (house files are NNN-Book.tsv; book order differs in the Writings), then by position within book
hb={}
for h in house: hb.setdefault(h[0].split('-',1)[1][:-4],[]).append(h)
order=[];seen=set()
for s_ in S:
    if s_[0] not in seen: seen.add(s_[0]); order.append(s_[0])
assert sorted(order)==sorted(hb), (sorted(order),sorted(hb))
for b in order: assert len(hb[b])==sum(1 for x in S if x[0]==b), b
house=[h for b in order for h in hb[b]]
def cons(w): return ''.join(ch for ch in w if '\u05d0'<=ch<='\u05ea')
print('rows house',len(house),'spec',len(S),'pin',len(P))
bad={'cv':0,'letters':0,'words':0,'string':0}; ex=[]
for (f,href,hstr,hL),s,p in zip(house,S,P):
    m=re.search(r'(\d+):(\d+)$',href); cv=f"{m.group(1)}.{m.group(2)}"
    pref=p[0]; pcv='.'.join(pref.split('.')[1:])
    pstr=' '.join(cons(w) for w in p[1].split(' ')) if p[1] else ''
    probs=[]
    if cv!=pcv: probs.append('cv')
    if int(s[2])!=hL: probs.append('letters')
    if int(s[3])!=len(hstr.split()): probs.append('words')
    if pstr!=hstr: probs.append('string')
    for k in probs: bad[k]+=1
    if probs and len(ex)<10: ex.append((f,href,pref,probs,s[2],hL,s[3],len(hstr.split())))
print('mismatches by kind',bad)
for e in ex: print(e)
fileorder=[f for f in sorted(x for x in os.listdir(tdir) if x.endswith('.tsv'))]
print('house book order:',' '.join(f.split('-',1)[1][:-4] for f in fileorder))
sys.exit(1 if any(bad.values()) or len(house)!=len(S) else 0)
