import xml.etree.ElementTree as ET, json, hashlib
NS='{http://www.bibletechnologies.net/2003/OSIS/namespace}'
alpha='אבגדהוזחטיכלמנסעפצקרשת'; final={'ך':'כ','ם':'מ','ן':'נ','ף':'פ','ץ':'צ'}
def strip(s): return ''.join(final.get(c,c) for c in s if 0x05D0<=ord(c)<=0x05EA)
root=ET.parse('/home/hatch/workspace/acrostics-work/Ps.xml').getroot()
verses={}
for v in root.iter(NS+'verse'):
 oid=v.get('osisID')
 if oid: verses[oid]=[''.join(w.itertext()) for w in v.iter(NS+'w')]
def init(ps,n,word=0): return alpha.index(strip(verses[f'Ps.{ps}.{n}'][word])[0])
def verse_seq(ps,first,last,title_word=None):
 return ([init(ps,first,title_word)] if title_word is not None else [])+[init(ps,n) for n in range(first+ (1 if title_word is not None else 0),last+1)]
# declared colon lineation (half-verse starts, word indices) 111/112
lineation={111:[[2,6],[0,3],[0,3],[0,3],[0,3],[0,4],[0,4],[0,3],[0,3,6],[0,4,8]],
112:[[2,7],[0,4],[0,3],[0,4],[0,4],[0,4],[0,4],[0,4],[0,3,6],[0,3,6]]}
out={}
out['119']=verse_seq(119,1,176)
for ps in [111,112]: out[str(ps)]=[init(ps,n+1,w) for n,starts in enumerate(lineation[ps]) for w in starts]
out['145']=verse_seq(145,1,21,title_word=2)
out['25']=verse_seq(25,1,22,title_word=1)
out['34']=verse_seq(34,2,23)
out['37']=verse_seq(37,1,40,title_word=1)
out['9']=verse_seq(9,2,21); out['10']=verse_seq(10,1,18); out['9_10']=out['9']+out['10']
for k,s in out.items():
 missing=[i for i in range(22) if i not in s]
 doubled=[i for i in range(22) if s.count(i)>1]
 desc=[(j,s[j],s[j+1]) for j in range(len(s)-1) if s[j]>s[j+1]]
 print(k,len(s),''.join(alpha[i] for i in s),'missing',''.join(alpha[i] for i in missing),'doubled',''.join(alpha[i] for i in doubled),'descents',desc)
json.dump(out,open('/home/hatch/workspace/acrostics-work/generalized.json','w'))
print(hashlib.sha256(open('/home/hatch/workspace/acrostics-work/Ps.xml','rb').read()).hexdigest())
