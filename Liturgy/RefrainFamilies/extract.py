# Declaration: see DECLARATION.md (filed before measurement, 2026-12-13 23:17 PST).
# Near stratum: Dice 2*LCS/(lenA+lenB) >= 0.70, LCS>=4, not exact-identical.
# Exact stratum separate, never merged. Families = connected components.
import json, collections
ps=json.load(open('/home/hatch/workspace/superscriptions-work/verses.json'))
verses=[]
for n in range(1,151):
    for i,v in enumerate(ps[str(n)],1):
        t=v.split()
        if len(t)>=4: verses.append((n,i,t))
def lcs(a,b):
    if len(a)>len(b): a,b=b,a
    dp=[0]*(len(a)+1)
    for y in b:
        prev=0
        for j,x in enumerate(a,1):
            cur=dp[j]; dp[j]=prev+1 if x==y else max(dp[j],dp[j-1]); prev=cur
    return dp[-1]
edges=[]; exact=[]
counters=[collections.Counter(t) for _,_,t in verses]
for i in range(len(verses)):
    ni,vi,ti=verses[i]
    for j in range(i+1,len(verses)):
        nj,vj,tj=verses[j]
        la,lb=len(ti),len(tj)
        if min(la,lb)*20 < 7*(la+lb)//2: pass
        # Dice>=0.7 requires 2*min/(la+lb)>=0.7
        if 20*min(la,lb) < 7*(la+lb): continue
        if ti==tj:
            exact.append([ni,vi,nj,vj]); continue
        # multiset upper bound on LCS
        ub=sum((counters[i]&counters[j]).values())
        if ub<4 or 20*ub < 7*(la+lb): continue
        L=lcs(ti,tj)
        if L>=4 and 20*L >= 7*(la+lb):
            edges.append({"a":[ni,vi],"b":[nj,vj],"lcs":L,"lenA":la,"lenB":lb,
                          "dice":round(2*L/(la+lb),4)})
# components
parent=list(range(len(verses)))
idx={(n,i):k for k,(n,i,_) in enumerate(verses)}
def find(x):
    while parent[x]!=x: parent[x]=parent[parent[x]]; x=parent[x]
    return x
for e in edges:
    ra,rb=find(idx[tuple(e["a"])]),find(idx[tuple(e["b"])])
    if ra!=rb: parent[ra]=rb
comp=collections.defaultdict(list)
for k in range(len(verses)): comp[find(k)].append(k)
fams=[]
for members in comp.values():
    if len(members)<2: continue
    locs=sorted([verses[k][0],verses[k][1]] for k in members)
    psalms=sorted(set(n for n,_ in locs))
    fe=[e for e in edges if e["a"] in locs and e["b"] in locs]
    fams.append({"locs":locs,"size":len(locs),"psalms":psalms,
                 "span":"cross-psalm" if len(psalms)>1 else "within-only",
                 "edges":len(fe),
                 "exact_pairs_inside":sum(1 for a,b,c,d in exact if [a,b] in locs and [c,d] in locs)})
fams.sort(key=lambda f:(-f["size"],f["locs"]))
out={"eligible_verses":len(verses),"near_edges":len(edges),
     "near_edges_cross":sum(1 for e in edges if e["a"][0]!=e["b"][0]),
     "near_edges_within":sum(1 for e in edges if e["a"][0]==e["b"][0]),
     "exact_pairs_all":len(exact),
     "exact_pairs_cross":sum(1 for a,b,c,d in exact if a!=c),
     "exact_pairs_within":sum(1 for a,b,c,d in exact if a==c),
     "families":fams,"edges":edges}
json.dump(out,open('/home/hatch/workspace/push-staging/refrain-families/Liturgy/RefrainFamilies/refrain_families.json','w'),ensure_ascii=False,indent=1)
print("eligible",len(verses),"near edges",len(edges),"cross",out["near_edges_cross"],"within",out["near_edges_within"])
print("exact pairs",len(exact),"cross",out["exact_pairs_cross"],"within",out["exact_pairs_within"])
print("families",len(fams),"cross",sum(1 for f in fams if f["span"]=="cross-psalm"),"within-only",sum(1 for f in fams if f["span"]=="within-only"))
print("verses in families",sum(f["size"] for f in fams),"psalms touched",len(set(n for f in fams for n in f["psalms"])))
for f in fams[:25]: print(f["size"],f["span"],"edges",f["edges"],"exactin",f["exact_pairs_inside"],f["locs"])
