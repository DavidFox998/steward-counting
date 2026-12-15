import math
G=[6,14,18,22,31,35,39,42,45,49,53,58]; N=[6,14,16,19,31,34,39,40,43,47,53,58]
GT=[14,18,22]; NT=[14,16,19]; GU=[6,31,35,39,42,45,49,53,58]; NU=[6,31,34,39,40,43,47,53,58]
fib={1,2,3,5,8,13,21,34,55}; tri={6,10,15,21,28,36,45,55}; sq={16,25,36,49}
def prime(n): return n>1 and all(n%d for d in range(2,int(n**.5)+1))
for name,M,T,U in [("Greek",G,GT,GU),("NASB",N,NT,NU)]:
    gaps=[b-a for a,b in zip(M,M[1:])]
    print(name,"F1",[p for p in M if p in fib],"F2 gaps",gaps,[g for g in gaps if g in fib],"F3 T/U/tot",len(T),len(U),len(M),[x in fib for x in (len(T),len(U),len(M))])
    left=[p for p in M if p<31]; right=[p for p in M if p>31]
    print(name,"left<31",left,len(left),"right>31",right,len(right),"ratio L/R",len(left)/len(right),"incl31 left",len(left)+1)
    print(name,"N1 primes",[p for p in M if prime(p)],"N2 tri",[p for p in M if p in tri],"N3 sq",[p for p in M if p in sq])
    # pi subsequence digits of positions? positions as numbers contain 3,1,4,1,5,9 subsequence - positions are >9 mostly; interpret digits stream
    digits=''.join(str(p) for p in M); print(name,"digits",digits)
    seq=[3,1,4,1,5,9]; it=iter([int(c) for c in digits]); print(" pi subseq digits",all(any(d==s for d in it) for s in seq))
    it=iter(M); print(" pi subseq positions exact",all(any(d==s for d in it) for s in seq))
print("F4",[(x,x in fib) for x in (6,31,58,53)])
phi=(1+math.sqrt(5))/2; print("phi",phi,"53/31",53/31,abs(53/31-phi),"31/25? left length span6-31=25",31/25,"31/26",31/26,"(31-6)/53",25/53)
print("box ratios",2,2,4,"U/T",3)
print("pi diffs U/T",abs(3-math.pi),"53/31",abs(53/31-math.pi))
inter=sorted(set(G)&set(N)); print("inner",len(inter),inter,"cos",len(inter)/12,"dist2",len(set(G)^set(N)),sorted(set(G)^set(N)))
for name,M in [("G",G),("N",N)]:
    l=[p for p in M if p<31]; r=[p for p in M if p>31]
    print(name,"hinge proj norm2 left<31",len(l),"at31",1,"right",len(r))
