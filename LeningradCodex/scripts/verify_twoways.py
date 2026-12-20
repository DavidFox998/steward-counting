"""Compare Way A, Way B, and counts re-derived from the pin file, verse by verse.
Usage: python3 -I verify_twoways.py <wayA.csv> <verses-wayB.csv> <pin.tsv>"""
import sys, csv
def load(p): return [tuple(r) for r in csv.reader(open(p))][1:]
A=load(sys.argv[1]); B=load(sys.argv[2])
def L(s): return sum(1 for ch in s if '\u05d0'<=ch<='\u05ea')
P=[]
for line in open(sys.argv[3],encoding='utf-8'):
    ref,k,q=line.rstrip('\n').split('\t')
    kw=k.split(' ') if k else []; qw=q.split(' ') if q else []
    C=lambda t: sum(i*ord(c) for i,c in enumerate(t,1))
    P.append((ref,str(sum(map(L,kw))),str(len(kw)),str(sum(map(L,qw))),str(len(qw)),str(C(k)),str(C(q))))
assert len(A)==len(B)==len(P), (len(A),len(B),len(P))
bad=[(a,b,p) for a,b,p in zip(A,B,P) if a!=b or b[1:]!=p]
print('verses',len(B),'disagreements',len(bad))
for x in bad[:20]: print(x)
sys.exit(1 if bad else 0)
