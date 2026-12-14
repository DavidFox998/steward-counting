import json, collections
ps=json.load(open('/home/hatch/workspace/superscriptions-work/verses.json'))
def toks(n): return [t for v in ps[str(n)] for t in v.split()]
# doxology: last verse contains ברוך and אמן
for n in [41,72,89,106,150,40,71,88,105,149]:
    print(n, ps[str(n)][-1])
print('ascents', [n for n in range(1,151) if 'המעלות' in ps[str(n)][0].split()[:5]])
print('hallelujah first tok', [n for n in range(1,151) if ps[str(n)][0].split()[0]=='הללויה'])
print('hallelujah last tok', [n for n in range(1,151) if ps[str(n)][-1].split()[-1]=='הללויה'])
v136=ps['136']; print('136 verses',len(v136),'refrain',sum(1 for v in v136 if 'לעולם חסדו' in v))
for lo,hi in [(1,41),(42,72),(73,83),(84,89),(42,83),(90,150),(1,150)]:
    c=collections.Counter()
    for n in range(lo,hi+1):
        for t in toks(n):
            if t.startswith('יהוה'): c['YHWH']+=1
            if t.startswith('אלהים') or t.startswith('אלהי'): c['Elohim']+=1
    print(lo,hi,dict(c))
rows=json.load(open('/home/hatch/workspace/superscriptions-work/rows.json'))
for p in ['david','asaph','korah']:
    mem=[int(n) for n,r in rows.items() if r['primary']==p]
    runs=[]; s=prev=mem[0]
    for n in mem[1:]:
        if n==prev+1: prev=n
        else: runs.append((s,prev)); s=prev=n
    runs.append((s,prev)); print(p,len(mem),'runs',runs)
print('verse counts books',[(lo,hi,sum(len(ps[str(n)]) for n in range(lo,hi+1))) for lo,hi in [(1,41),(42,72),(73,89),(90,106),(107,150)]])
