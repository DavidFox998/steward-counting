import re, json, collections
# Festivus tone, GregoBase CC0 gabc, syllable:note(s). g=G, h=A (c4 clef)
phrases=[
[("Pa","g"),("ter","h"),("no","h"),("ster","h"),("qui","h"),("es","h"),("in","h"),("cae","h"),("lis","g")],
[("san","g"),("cti","h"),("fi","h"),("ce","h"),("tur","h"),("no","g"),("men","g"),("tu","h"),("um","h")],
[("ad","g"),("ve","h"),("ni","h"),("at","h"),("re","h"),("gnum","h"),("tu","h"),("um","g")],
[("fi","h"),("at","h"),("vo","h"),("lun","h"),("tas","h"),("tu","h"),("a","h"),("si","h"),("cut","h"),("in","h"),("cae","h"),("lo","h"),("et","g"),("in","g"),("ter","h"),("ra","h")],
[("Pa","g"),("nem","h"),("no","h"),("strum","h"),("quo","h"),("ti","h"),("di","h"),("a","h"),("num","h"),("da","h"),("no","h"),("bis","h"),("ho","h"),("di","g"),("e","g")],
[("et","g"),("di","h"),("mit","h"),("te","h"),("no","h"),("bis","h"),("de","h"),("bi","h"),("ta","h"),("no","h"),("stra","h")],
[("si","h"),("cut","h"),("et","h"),("nos","h"),("di","h"),("mit","h"),("ti","h"),("mus","h"),("de","h"),("bi","h"),("to","h"),("ri","g"),("bus","g"),("no","h"),("stris","h")],
[("et","g"),("ne","h"),("nos","h"),("in","h"),("du","h"),("cas","h"),("in","h"),("ten","h"),("ta","g"),("ti","h"),("o","hg"),("nem","g")],
[("sed","g"),("li","h"),("be","h"),("ra","h"),("nos","g"),("a","g"),("ma","h"),("lo","h")],
]
notes=''.join(n for p in phrases for _,n in p)
midi=[67 if c=='g' else 69 for c in notes]
intervals=[b-a for a,b in zip(midi,midi[1:])]
print(len(notes),collections.Counter(notes),[sum(len(n) for _,n in p) for p in phrases],collections.Counter(intervals))
src=open('/home/hatch/workspace/push-staging/psalter-kernel/PsalterKernel/StewardPsalterKernel.lean').read()
tunes={}
for m in re.finditer(r'def psalm(\d+) : Tune := \[(.*?)\]\n',src):
    pitches=[int(x) for x in re.findall(r'\((-?\d+),',m.group(2))]
    tunes[int(m.group(1))]=[b-a for a,b in zip(pitches,pitches[1:])]
def lcc(a,b):
    best=0;prev=[0]*(len(b)+1)
    for x in a:
        cur=[0]*(len(b)+1)
        for j,y in enumerate(b,1):
            if x==y: cur[j]=prev[j-1]+1;best=max(best,cur[j])
        prev=cur
    return best
res=sorted(((lcc(intervals,t),n) for n,t in tunes.items()),reverse=True)
print(len(tunes),res[:10],[n for n,t in tunes.items() if t==intervals])
runs=[];cur=0
for i in intervals: cur=cur+1 if i==0 else 0;runs.append(cur)
print("max0run",max(runs))
json.dump({"notes":notes,"midi":midi,"intervals":intervals,"top":res[:10]},open('/home/hatch/workspace/lords-prayer-music-work/data.json','w'))
