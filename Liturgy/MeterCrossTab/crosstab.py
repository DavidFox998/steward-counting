import json, collections, re
M={int(k):v for k,v in json.load(open('/home/hatch/workspace/meter-crosstab-work/meters.json')).items()}
attr=[9,9,1,1,1,1,1,1,1,9,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,9,1,1,1,1,1,4,1,1,3,9,3,3,3,3,3,3,2,1,1,1,1,1,1,1,1,1,1,1,4,1,1,1,8,8,1,1,1,9,5,2,2,2,2,2,2,2,2,2,2,2,3,3,1,3,3,7,6,9,8,9,9,9,8,9,8,9,8,1,8,1,9,9,8,9,1,1,1,8,8,8,9,9,9,8,9,9,8,8,1,8,1,8,8,5,8,8,8,1,1,1,8,8,9,9,1,1,1,1,1,1,1,1,8,8,8,8,8]
classes=[[5,64],[14,53],[17,63,70],[18,144],[24,62,95,111],[28,109],[30,76],[31,71],[33,67],[36,68],[46,82],[51,69],[60,108],[65,72],[74,116],[77,86],[78,90],[98,118],[100,131,142],[117,127]]
inclass={n for c in classes for n in c}
sets={'Ascents':list(range(120,135)),'Hallel':list(range(113,119)),'GreatHallel':[136],'Hallelujah':list(range(146,151)),
'Book1':list(range(1,42)),'Book2':list(range(42,73)),'Book3':list(range(73,90)),'Book4':list(range(90,107)),'Book5':list(range(107,151)),
'David':[i+1 for i,a in enumerate(attr) if a==1],'Asaph':[i+1 for i,a in enumerate(attr) if a==2],'Korah':[i+1 for i,a in enumerate(attr) if a==3]}
allmeter=collections.Counter(tuple(M[n]['meter']) for n in M)
allnotes=collections.Counter(M[n]['notes'] for n in M)
for name,s in sets.items():
    ms=[tuple(M[n]['meter']) for n in s]; ns=[M[n]['notes'] for n in s]
    shared_m=sum(1 for m in ms if allmeter[m]>1); shared_n=sum(1 for x in ns if allnotes[x]>1)
    within_m=sum(1 for m,c in collections.Counter(ms).items() if c>1)
    print(name,'n',len(s),'distinctMeters',len(set(ms)),'distinctNotes',len(set(ns)),'noteRange',min(ns),max(ns),
          'inClass',sum(n in inclass for n in s),'meterSharedAnywhere',shared_m,'noteCountShared',shared_n,'meterGroupsWithin',within_m)
    if name in('Ascents','Hallel'):
        for n in s: print(' ',n,M[n]['notes'],M[n]['meter'],'class' if n in inclass else '')
print('classes meter-identical',sum(1 for c in classes if len({tuple(M[n]['meter']) for n in c})==1),'/20')
for c in classes:
    if len({tuple(M[n]['meter']) for n in c})>1: print(' meter-split class',c,[M[n]['meter'] for n in c])
print('distinct meters',len(allmeter),'distinct notecounts',len(allnotes))
# meter-sharing groups not in census classes
groups=collections.defaultdict(list)
for n in M: groups[tuple(M[n]['meter'])].append(n)
extra=[g for g in groups.values() if len(g)>1 and not any(set(g)<=set(c) for c in classes)]
print('meter groups',sum(1 for g in groups.values() if len(g)>1),'not census-contained',extra)
json.dump({'attr':attr,'classes':classes},open('/home/hatch/workspace/meter-crosstab-work/sets.json','w'))
