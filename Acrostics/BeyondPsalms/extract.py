import xml.etree.ElementTree as ET, json, hashlib, os
# Declaration before counting (generalized rule b5c5aef7):
# unit=verse, stride=1, block per puzzle; initial = first consonant of first
# word, niqqud/cantillation stripped, finals normalised, alef..tav = 0..21.
# Prov 31:10-31 (vv1-9 Lemuel oracle separated, not counted)
# Lam 1,2,4: vv1-22 block1; Lam 3: vv1-66 block3; Lam 5 control vv1-22
# Nah 1:2-8 primary (v1 superscription verse separated), vv2-14 secondary;
# colon grain UNTESTED: no declared lineation in freeze, not fitted.
NS='{http://www.bibletechnologies.net/2003/OSIS/namespace}'
alpha='אבגדהוזחטיכלמנסעפצקרשת'; final={'ך':'כ','ם':'מ','ן':'נ','ף':'פ','ץ':'צ'}
def strip(s): return ''.join(final.get(c,c) for c in s if 0x05D0<=ord(c)<=0x05EA)
SRC=os.path.expanduser('~/workspace/acrostics-beyond-work')
def load(book):
 root=ET.parse(f'{SRC}/{book}.xml').getroot(); v={}
 for e in root.iter(NS+'verse'):
  if e.get('osisID'): v[e.get('osisID')]=[''.join(w.itertext()) for w in e.iter(NS+'w')]
 return v
def seq(book,ch,lo,hi):
 v=load(book); return [alpha.index(strip(v[f'{book}.{ch}.{n}'][0])[0]) for n in range(lo,hi+1)]
out={'prov31':seq('Prov',31,10,31),'lam1':seq('Lam',1,1,22),'lam2':seq('Lam',2,1,22),
 'lam3':seq('Lam',3,1,66),'lam4':seq('Lam',4,1,22),'lam5_control':seq('Lam',5,1,22),
 'nah1_2_8':seq('Nah',1,2,8),'nah1_2_14':seq('Nah',1,2,14)}
for k,s in out.items():
 missing=[i for i in range(22) if i not in s]
 doubled=[i for i in range(22) if s.count(i)>1]
 desc=sum(1 for a,b in zip(s,s[1:]) if a>b)
 print(k,len(s),''.join(alpha[i] for i in s),'missing',''.join(alpha[i] for i in missing),
       'doubled',''.join(alpha[i] for i in doubled),'descents',desc)
for b in ['Prov','Lam','Nah']:
 print(b,hashlib.sha256(open(f'{SRC}/{b}.xml','rb').read()).hexdigest())
json.dump(out,open(os.path.join(os.path.dirname(__file__),'beyond.json'),'w'))
