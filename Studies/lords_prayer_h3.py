# Second route, H3 Symmetry (locked declaration, 2026-12-15)
G=[6,14,18,22,31,35,39,42,45,49,53,58]; N=[6,14,16,19,31,34,39,40,43,47,53,58]
Gt=[14,18,22]; Nt=[14,16,19]
Gu=[x for x in G if x not in Gt]; Nu=[x for x in N if x not in Nt]
for name,S in [('G',G),('N',N)]:
    for c in (64,62):
        hits=[x for x in S if c-x in S]; print(name,f'mirror{c//2}',len(hits),hits)
    print(name,'split',[sum(x<31 for x in S),sum(x==31 for x in S),sum(x>31 for x in S)])
    gaps=[b-a for a,b in zip(S,S[1:])]; print(name,'gaps',gaps,'palindrome',gaps==gaps[::-1])
for name,T,U in [('G',Gt,Gu),('N',Nt,Nu)]:
    for c in (64,62):
        m=[c-x for x in T]; print(name,f'thou-mirror{c//2}',m,'into-us',sorted(set(m)&set(U)))
span=set(range(6,59)); gc=span-set(G); nc=span-set(N)
print('complement norms2',len(gc),len(nc),'inner',len(gc&nc),'cosine 35/41','dist2',len(gc^nc))
