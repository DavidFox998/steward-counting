import re, json, itertools
from collections import Counter, defaultdict
src=open('/home/hatch/workspace/push-staging/psalter-kernel/PsalterKernel/StewardPsalterKernel.lean').read()
tunes={}
for m in re.finditer(r'def psalm(\d+) : Tune := \[(.*?)\]\n',src,re.S):
    notes=[int(a) for a,b in re.findall(r'\((-?\d+), (\d+)\)',m.group(2))]
    tunes[int(m.group(1))]=notes
assert len(tunes)==150, len(tunes)
iv={p:[b-a for a,b in zip(n,n[1:])] for p,n in tunes.items()}

def lcsubstr(a,b):
    # longest common contiguous substring length + example
    best=0; ex=None; prev=[0]*(len(b)+1)
    for i,x in enumerate(a):
        cur=[0]*(len(b)+1)
        for j,y in enumerate(b):
            if x==y:
                cur[j+1]=prev[j]+1
                if cur[j+1]>best: best=cur[j+1]; ex=tuple(a[i-best+1:i+1])
        prev=cur
    return best,ex
def lcs(a,b):
    prev=[0]*(len(b)+1)
    for x in a:
        cur=[0]*(len(b)+1)
        for j,y in enumerate(b):
            cur[j+1]=prev[j]+1 if x==y else max(prev[j+1],cur[j])
        prev=cur
    return prev[-1]

pairs=[]
for p,q in itertools.combinations(range(1,151),2):
    a,b=iv[p],iv[q]
    ident = a==b
    sub,ex=lcsubstr(a,b)
    L=lcs(a,b)
    near = (not ident) and L*10>=9*min(len(a),len(b))
    motif = (not ident) and (not near) and sub>=8
    pairs.append(dict(p=p,q=q,ident=ident,sub=sub,ex=list(ex) if ex else None,lcs=L,la=len(a),lb=len(b),near=near,motif=motif))

def components(thr):
    parent=list(range(151))
    def find(x):
        while parent[x]!=x: parent[x]=parent[parent[x]]; x=parent[x]
        return x
    for d in pairs:
        if not d['ident'] and not d['near'] and d['sub']>=thr:
            parent[find(d['p'])]=find(d['q'])
    comps=defaultdict(list)
    for p in range(1,151): comps[find(p)].append(p)
    return sorted([c for c in comps.values() if len(c)>1],key=lambda c:(-len(c),c))

out={}
out['identity_pairs']=sum(d['ident'] for d in pairs)
out['near']=[d for d in pairs if d['near']]
out['motif_pairs']=sum(d['motif'] for d in pairs)
out['sub_hist']=dict(sorted(Counter(d['sub'] for d in pairs if not d['ident']).items()))
for thr in (8,10,12):
    c=components(thr); out[f'comp{thr}']=c
    out[f'comp{thr}_members']=sum(len(x) for x in c)
out['top_motif']=sorted([d for d in pairs if d['motif']],key=lambda d:(-d['sub'],d['p'],d['q']))[:25]
# ngram census distinct psalms
for n in (6,8):
    carry=defaultdict(set)
    for p,s in iv.items():
        for i in range(len(s)-n+1): carry[tuple(s[i:i+n])].add(p)
    top=sorted(carry.items(),key=lambda kv:(-len(kv[1]),kv[0]))[:15]
    out[f'ngram{n}_distinct']=len(carry)
    out[f'ngram{n}_shared_ge2']=sum(1 for v in carry.values() if len(v)>=2)
    out[f'ngram{n}_top']=[(list(k),sorted(v)) for k,v in top]
json.dump(out,open('/home/hatch/workspace/motifs-work/motifs.json','w'),indent=1)
print('identity pairs',out['identity_pairs'],'near',len(out['near']),'motif pairs',out['motif_pairs'])
print('near list',[(d['p'],d['q'],d['lcs'],d['la'],d['lb'],d['sub']) for d in out['near']])
print('sub hist non-ident',out['sub_hist'])
for thr in (8,10,12): print(thr,'components',len(out[f'comp{thr}']),'members',out[f'comp{thr}_members'],'sizes',[len(c) for c in out[f'comp{thr}']])
print('comp12',out['comp12']); print('comp10',out['comp10'])
print('top motif',[(d['p'],d['q'],d['sub'],d['ex']) for d in out['top_motif'][:15]])
for n in (6,8): print(n,out[f'ngram{n}_distinct'],out[f'ngram{n}_shared_ge2'],out[f'ngram{n}_top'][:5])
