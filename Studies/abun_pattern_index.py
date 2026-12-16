import json,re,collections
segs=json.load(open('/home/hatch/workspace/abun-work/segments.json'))
degrees=[47,48,50,51,53,55]  # B C D Eb F G, clusters observed
names={47:'B',48:'C',50:'D',51:'Eb',53:'F',55:'G'}
notes=[]
for s in segs:
    if s['start']<3.5: continue  # opening murmur/intro fragments, flagged
    d=min(degrees,key=lambda d:abs(d+0.3-s['median']))
    if notes and notes[-1]['midi']==d and s['start']-notes[-1]['end']<0.4:
        notes[-1]['end']=s['end']
    else: notes.append(dict(start=s['start'],end=s['end'],midi=d))
print('collapsed notes',len(notes))
print('pitch counts',collections.Counter(n['midi'] for n in notes))
print('sequence',' '.join(names[n['midi']] for n in notes))
intervals=[b['midi']-a['midi'] for a,b in zip(notes,notes[1:])]
print('intervals',intervals)
print('interval hist',collections.Counter(intervals))
# phrases by gap>0.55
phrases=[];cur=[notes[0]]
for a,b in zip(notes,notes[1:]):
    if b['start']-a['end']>0.55: phrases.append(cur);cur=[b]
    else: cur.append(b)
phrases.append(cur)
print('phrases',len(phrases),[len(p) for p in phrases])
for p in phrases: print(round(p[0]['start'],1),''.join(names[n['midi']]+' ' for n in p))
def lcc(a,b):
    best=0;prev=[0]*(len(b)+1)
    for x in a:
        cur=[0]*(len(b)+1)
        for j,y in enumerate(b,1):
            if x==y: cur[j]=prev[j-1]+1;best=max(best,cur[j])
        prev=cur
    return best
src=open('/home/hatch/workspace/push-staging/psalter-kernel/PsalterKernel/StewardPsalterKernel.lean').read()
tunes={}
for m in re.finditer(r'def psalm(\d+) : Tune := \[(.*?)\]\n',src):
    pitches=[int(x) for x in re.findall(r'\((-?\d+),',m.group(2))]
    tunes[int(m.group(1))]=[b-a for a,b in zip(pitches,pitches[1:])]
res=sorted(((lcc(intervals,t),n) for n,t in tunes.items()),reverse=True)
print('genevan tunes',len(tunes),'top lcc',res[:10],'identity',[n for n,t in tunes.items() if t==intervals])
greg=json.load(open('/home/hatch/workspace/lords-prayer-music-work/data.json'))
print('gregorian lcc',lcc(intervals,greg['intervals']),'greg notes',len(greg['midi']))
# nonzero-only intervals sensitivity
nz=[i for i in intervals if i!=0]
res2=sorted(((lcc(nz,[i for i in t if i!=0]),n) for n,t in tunes.items()),reverse=True)
print('nonzero intervals',len(nz),collections.Counter(nz),'top',res2[:5],'greg nz lcc',lcc(nz,[i for i in greg['intervals'] if i!=0]))
json.dump(dict(notes=notes,intervals=intervals,phrases=[len(p) for p in phrases],top=res[:10],greg_lcc=lcc(intervals,greg['intervals'])),open('/home/hatch/workspace/abun-work/collapsed.json','w'),indent=1)
