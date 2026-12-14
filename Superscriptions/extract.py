import json, collections
ps=json.load(open('/home/hatch/workspace/superscriptions-work/verses.json'))
ATTR=[('korah',['לבני','קרח']),('asaph',['לאסף']),('jeduthun',['לידותון']),('jeduthun',['לידיתון']),('jeduthun',['ידותון']),('jeduthun',['ידיתון']),('heman',['להימן']),('ethan',['לאיתן']),('moses',['למשה']),('solomon',['לשלמה']),('david',['לדוד'])]
GENRE={'למנצח':'lamnatseach','מזמור':'mizmor','שיר':'shir','משכיל':'maskil','מכתם':'miktam','תפלה':'tefillah','שגיון':'shiggayon','תהלה':'tehillah','הללו':'hallelujah'}
TUNE={'הנחילות':'nehiloth','עלמות':'alamoth','השמינית':'sheminith','הגתית':'gittith','ששנים':'shoshannim','שושן':'shushan','אילת':'ayyelet-hashachar','מחלת':'mahalath','המעלות':'ma-aloth','ידידת':'yedidoth'}
classes=[[5,64],[14,53],[17,63,70],[18,144],[24,62,95,111],[28,109],[30,76],[31,71],[33,67],[36,68],[46,82],[51,69],[60,108],[65,72],[74,116],[77,86],[78,90],[98,118],[100,131,142],[117,127]]
inclass={n:i for i,c in enumerate(classes) for n in c}
rows={}
for n in range(1,151):
    toks=ps[str(n)][0].split()[:10]
    attrs=[]
    for name,pat in ATTR:
        if any(toks[i:i+len(pat)]==pat for i in range(len(toks)-len(pat)+1)) and name not in attrs: attrs.append(name)
    genre=[GENRE[t] for t in toks[:5] if t in GENRE]
    tune=[TUNE[t] for t in toks if t in TUNE]
    primary=attrs[0] if attrs else ('titled-none' if genre else 'untitled')
    rows[n]=dict(attrs=attrs,primary=primary,genre=genre,tune=tune,class_=inclass.get(n),v1=ps[str(n)][0])
cnt=collections.Counter(r['primary'] for r in rows.values())
print('primary counts',cnt, sum(cnt.values()))
for p in cnt:
    members=[n for n,r in rows.items() if r['primary']==p]
    inc=[n for n in members if n in inclass]
    print(p,len(members),'inclass',len(inc),f"{len(inc)/len(members):.1%}",inc)
print('\nclasses:')
for i,c in enumerate(classes):
    print(c,[rows[n]['primary'] for n in c],[rows[n]['attrs'] for n in c],'tunes',[rows[n]['tune'] for n in c])
print('\ngenre',collections.Counter(g for r in rows.values() for g in set(r['genre'])))
print('tune',collections.Counter(t for r in rows.values() for t in r['tune']))
print('secondary attrs',[(n,r['attrs']) for n,r in rows.items() if len(r['attrs'])>1])
print('titled-none',[n for n,r in rows.items() if r['primary']=='titled-none'])
print('untitled',[n for n,r in rows.items() if r['primary']=='untitled'])
json.dump(rows,open('/home/hatch/workspace/superscriptions-work/rows.json','w'),ensure_ascii=False,indent=1)
