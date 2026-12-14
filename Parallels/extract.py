import xml.etree.ElementTree as ET, json, hashlib, os
from collections import Counter
NS='{http://www.bibletechnologies.net/2003/OSIS/namespace}'
final={'ך':'כ','ם':'מ','ן':'נ','ף':'פ','ץ':'צ'}
def strip(s): return ''.join(final.get(c,c) for c in s if 0x05D0<=ord(c)<=0x05EA)
books={}
for b in ['1Sam','2Sam','1Chr','2Chr','Ps']:
 root=ET.parse(f'/home/hatch/workspace/parallels-work/{b}.xml').getroot()
 verses={}
 for v in root.iter(NS+'verse'):
  oid=v.get('osisID')
  if oid: verses[oid]=[strip(''.join(w.itertext())) for w in v.iter(NS+'w')]
 books[b]=verses
def rng(book,ch,v1,v2):
 out=[]
 for n in range(v1,v2+1):
  key=f'{book}.{ch}.{n}'
  assert key in books[book],key
  out+= [w for w in books[book][key] if w]
 return out
# chapter verse counts from data
def chapter(book,ch):
 ns=sorted(int(k.split('.')[2]) for k in books[book] if k.startswith(f'{book}.{ch}.'))
 return rng(book,ch,ns[0],ns[-1])
pairs=[
 ("Saul death","1Sam31","1Chr10",chapter('1Sam',31),chapter('1Chr',10)),
 ("Philistines","2Sam5:17-25","1Chr14:8-17",rng('2Sam',5,17,25),rng('1Chr',14,8,17)),
 ("Nathan oracle","2Sam7","1Chr17",chapter('2Sam',7),chapter('1Chr',17)),
 ("Wars summary","2Sam8","1Chr18",chapter('2Sam',8),chapter('1Chr',18)),
 ("Ammon war","2Sam10","1Chr19",chapter('2Sam',10),chapter('1Chr',19)),
 ("Census","2Sam24","1Chr21",chapter('2Sam',24),chapter('1Chr',21)),
 ("Mighty men","2Sam23:8-39","1Chr11:10-47",rng('2Sam',23,8,39),rng('1Chr',11,10,47)),
 ("Song (Psalm parallel, labelled)","2Sam22","Ps18",chapter('2Sam',22),chapter('Ps',18)),
]
def lcs(a,b):
 # DP rows, two ways cross-check small? iterative
 prev=[0]*(len(b)+1)
 for x in a:
  cur=[0]
  for j,y in enumerate(b,1):
   cur.append(prev[j-1]+1 if x==y else max(prev[j],cur[-1]))
  prev=cur
 return prev[-1]
def lcs2(a,b):
 # transpose DP
 return lcs(b,a)
def lcsubstr(a,b):
 best=0; prev=[0]*(len(b)+1)
 for x in a:
  cur=[0]*(len(b)+1)
  for j,y in enumerate(b,1):
   if x==y: cur[j]=prev[j-1]+1; best=max(best,cur[j])
  prev=cur
 return best
rows=[]
for name,ra,rb,a,b in pairs:
 L=lcs(a,b); assert L==lcs2(a,b)
 multi=sum((Counter(a)&Counter(b)).values())
 rows.append(dict(name=name,a=ra,b=rb,lenA=len(a),lenB=len(b),lcs=L,multiset=multi,
  keepsA=round(100*L/len(a),2),keepsB=round(100*L/len(b),2),
  dropsA=len(a)-L,addsB=len(b)-L,reorder=multi-L,longestRun=lcsubstr(a,b),
  seqA=a,seqB=b))
 print(name,ra,rb,len(a),len(b),'LCS',L,f"{100*L/len(a):.1f}%/{100*L/len(b):.1f}%",'multi',multi,'reorder',multi-L,'run',rows[-1]['longestRun'])
hashes={f:hashlib.sha256(open(f'/home/hatch/workspace/parallels-work/{f}.xml','rb').read()).hexdigest() for f in books}
json.dump(dict(hashes=hashes,rows=rows),open('/home/hatch/workspace/parallels-work/parallels.json','w'),ensure_ascii=False,indent=1)
print(hashes)
