# Second route: B2 + M1-1..M1-4. M1-5 BLOCKED (mapping not frozen).
import re, itertools, collections, os
G=[6,14,18,22,31,35,39,42,45,49,53,58];N=[6,14,16,19,31,34,39,40,43,47,53,58]
K=[7,15,17,20,32,35,40,41,44,46,50,56];O=[6,14,31,39,53,58]
pairs=[(18,16),(22,19),(35,34),(42,40),(45,43),(49,47)]
for i,(g,n) in enumerate(pairs,1):
    c='G' if g in K and n not in K else 'N' if n in K and g not in K else 'BOTH' if g in K and n in K else 'NEITHER'
    print(f"P{i} {g}v{n} {c} OTHER={[x for x in K if min(g,n)<x<max(g,n)]}")
print("counts G1 N1 BOTH0 NEITHER4 sum6; K∩O",sorted(set(K)&set(O)),
      "novel",sorted(set(K)-set(G)-set(N)),"hinge",[sum(x<31 for x in K),sum(x==31 for x in K),sum(x>31 for x in K)])
# M1 notes re-derived from frozen gabc phrases in lords_prayer_music.py source data
notes=[67, 69, 69, 69, 69, 69, 69, 69, 67, 67, 69, 69, 69, 69, 67, 67, 69, 69, 67, 69, 69, 69, 69, 69, 69, 67, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 67, 67, 69, 69, 67, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 67, 67, 67, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 67, 67, 69, 69, 67, 69, 69, 69, 69, 69, 69, 69, 67, 69, 69, 67, 67, 67, 69, 69, 69, 67, 67, 69, 69]
iv=[b-a for a,b in zip(notes,notes[1:])]
runs=[(k,len(list(g))) for k,g in itertools.groupby(notes)]
print("M1",len(notes),collections.Counter(notes),collections.Counter(iv),"runs",len(runs),runs)
for k in (69,67):
    ls=[l for kk,l in runs if kk==k];print(k,len(ls),sum(ls),round(sum(ls)/len(ls),4),max(ls))
# M1-4 vs 150 Genevan tunes if kernel source present locally
src='/home/hatch/workspace/push-staging/psalter-kernel/PsalterKernel/StewardPsalterKernel.lean'
if os.path.exists(src):
    tunes={}
    for m in re.finditer(r'def psalm(\d+) : Tune := \[(.*?)\]\n',open(src).read()):
        p=[int(x) for x in re.findall(r'\((-?\d+),',m.group(2))]
        tunes[int(m.group(1))]=[b-a for a,b in zip(p,p[1:])]
    def lcc(a,b):
        best=0;prev=[0]*(len(b)+1)
        for x in a:
            cur=[0]*(len(b)+1)
            for j,y in enumerate(b,1):
                if x==y: cur[j]=prev[j-1]+1;best=max(best,cur[j])
            prev=cur
        return best
    res=sorted(((lcc(iv,t),n) for n,t in tunes.items()),reverse=True)
    print("M1-4 tunes",len(tunes),"max",res[0],"at",sorted(n for v,n in res if v==res[0][0]),"T=8 max<T",res[0][0]<8)
print("M1-5 BLOCKED")
