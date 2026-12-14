import re, json, collections
src=open('/home/hatch/workspace/push-staging/contrafactum-census/PsalterKernel/StewardPsalterKernel.lean').read()
tunes={}
for m in re.finditer(r'def psalm(\d+) : Tune := \[(.*?)\]\n', src):
    notes=[(int(a),int(b)) for a,b in re.findall(r'\((-?\d+), (\d+)\)', m.group(2))]
    tunes[int(m.group(1))]=notes
print(len(tunes), sorted(set(b for t in tunes.values() for _,b in t)))
def phrases(t):
    out=[];c=0
    for _,d in t:
        c+=1
        if d>=8: out.append(c);c=0
    if c: out.append(c)
    return out
for n in (23,36,68,60,108,98,118,117,127,24,62,95,111):
    print(n,len(tunes[n]),phrases(tunes[n]),sum(d for _,d in tunes[n]))
# check trailing phrase completeness
print('trailing incomplete', [n for n,t in tunes.items() if t[-1][1]<8])
meters={n:tuple(phrases(t)) for n,t in tunes.items()}
mc=collections.Counter(meters.values())
print('distinct meters',len(mc),'shared-meter psalms',sum(v for v in mc.values() if v>1))
print('top meters',mc.most_common(8))
json.dump({str(n):{'notes':len(tunes[n]),'meter':list(meters[n]),'ticks':sum(d for _,d in tunes[n])} for n in tunes},open('/home/hatch/workspace/meter-crosstab-work/meters.json','w'),indent=1)

for thr in (6,8,12):
    def ph(t,thr=thr):
        out=[];c=0
        for _,d in t:
            c+=1
            if d>=thr: out.append(c);c=0
        if c: out.append(c)
        return out
    print('thr',thr,'ps23',ph(tunes[23]),'ps1',ph(tunes[1]),'distinct',len(set(tuple(ph(t)) for t in tunes.values())))
