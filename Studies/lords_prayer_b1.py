#!/usr/bin/env python3
"""Second route for B1 Boundary — exact fractions, no floats in verdicts."""
from fractions import Fraction

G=[6,14,18,22,31,35,39,42,45,49,53,58]
N=[6,14,16,19,31,34,39,40,43,47,53,58]
K=[7,15,17,20,32,35,40,41,44,46,50,56]  # frozen from H4 08b0b8c4
thou={'G':[14,18,22],'N':[14,16,19],'K':[15,17,20]}
us={'G':[6,31,35,39,42,45,49,53,58],'N':[6,31,34,39,40,43,47,53,58],
    'K':[7,32,35,40,41,44,46,50,56]}
vec={'G':G,'N':N,'K':K}

def inter(a,b): return sorted(set(a)&set(b))
def split(s): return [sum(x<31 for x in s),sum(x==31 for x in s),sum(x>31 for x in s)]
def cos(a,b): return Fraction(len(inter(a,b)),len(a))  # equal norms: overlap/12 etc; checked below
assert all(len(v)==12 for v in vec.values())

for s in 'GNK':
    assert len(thou[s])==3 and len(us[s])==9 and len(us[s])==3*len(thou[s]), s
    assert sorted(thou[s]+us[s])==vec[s], s
print("B1-1 ratio 1:3 all three strata PASS")

for a,b,exp_ov,exp_cos in [('G','N',[6,14,31,39,53,58],Fraction(1,2)),
                           ('G','K',[35],Fraction(1,12)),
                           ('N','K',[40],Fraction(1,12))]:
    ov=inter(vec[a],vec[b]); d=len(set(vec[a])^set(vec[b]))
    print(f"{a}-{b}: overlap {ov} cosine {cos(vec[a],vec[b])} distSq {d} splits {split(vec[a])} {split(vec[b])}")
    assert ov==exp_ov and cos(vec[a],vec[b])==exp_cos
assert split(G)==split(N)==[4,1,7] and split(K)==[4,0,8]
print("B1-2 geometry pair-specific PASS (G-N holds; G-K, N-K fail as declared)")

tc=Fraction(len(inter(thou['G'],thou['N'])),3)
uc=Fraction(len(inter(us['G'],us['N'])),9)
tot=cos(G,N)
print(f"B1-3 thou cos {tc}, total {tot}, us cos {uc}; ordering {uc}>{tot}>{tc}: {uc>tot>tc}")
assert tc==Fraction(1,3) and uc==Fraction(5,9) and uc>tot>tc
assert len(inter(thou['G'],thou['N']))+len(inter(us['G'],us['N']))==len(inter(G,N))==6
print("B1 JOINT PASS")
