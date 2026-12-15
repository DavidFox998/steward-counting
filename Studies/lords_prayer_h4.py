"""H4 second route + permutation (Measured). Declaration in LORDS-PRAYER-H4-2026-12-15.md, locked before counting.
Permutation model: Greek G fixed; draw uniform 12-subset without replacement from span 6..58;
100000 draws, seed 1419. Events: hinge split [4,1,7]; overlap with G = 6 (cosine exactly 1/2 at norms 12); joint."""
import random
from math import comb
G=[6,14,18,22,31,35,39,42,45,49,53,58]; N=[6,14,16,19,31,34,39,40,43,47,53,58]
Gt,Nt=[14,18,22],[14,16,19]
Gu,Nu=[6,31,35,39,42,45,49,53,58],[6,31,34,39,40,43,47,53,58]
print("thou overlap",sorted(set(Gt)&set(Nt)),"cosine 1/3")
print("us overlap",sorted(set(Gu)&set(Nu)),"cosine 5/9")
kjv=("after this manner therefore pray ye our father which art in heaven hallowed be thy name "
"thy kingdom come thy will be done in earth as it is in heaven give us this day our daily bread "
"and forgive us our debts as we forgive our debtors and lead us not into temptation but deliver us from evil").split()
thou={'thy','thine','thou','thee','your','yours'}; us={'our','us','we','ours'}
K=[i for i,w in enumerate(kjv,1) if w in thou|us]
print("KJV words",len(kjv),"markers",K)
print("KJV thou",[i for i,w in enumerate(kjv,1) if w in thou],"us",[i for i,w in enumerate(kjv,1) if w in us])
print("K overlap G",sorted(set(K)&set(G)),"N",sorted(set(K)&set(N)),"cosine 1/12 each")
print("K split",[sum(x<31 for x in K),sum(x==31 for x in K),sum(x>31 for x in K)],"span",K[0],K[-1])
rng=random.Random(1419); span=list(range(6,59)); Gs=set(G); ch=cc=cj=0; n=100000
for _ in range(n):
    s=set(rng.sample(span,12))
    h=(sum(x<31 for x in s),31 in s,sum(x>31 for x in s))==(4,True,7)
    c=len(s&Gs)==6; ch+=h; cc+=c; cj+=h and c
print(f"perm hinge {ch}/{n}={ch/n:.5f} cosine {cc}/{n}={cc/n:.5f} joint {cj}/{n}={cj/n:.5f}")
print("analytic hinge",comb(25,4)*comb(27,7)/comb(53,12))
print("analytic cosine",comb(12,6)*comb(41,6)/comb(53,12))
tot=sum(comb(4,a)*comb(21,4-a)*comb(7,5-a)*comb(20,2+a) for a in range(5))
print("analytic joint",tot,"/",comb(53,12),"=",tot/comb(53,12))
