import xml.etree.ElementTree as ET, json, hashlib
NS='{http://www.bibletechnologies.net/2003/OSIS/namespace}'
alpha='אבגדהוזחטיכלמנסעפצקרשת'
final={'ך':'כ','ם':'מ','ן':'נ','ף':'פ','ץ':'צ'}
def strip(s): return ''.join(final.get(c,c) for c in s if 0x05D0<=ord(c)<=0x05EA)
root=ET.parse('Ps.xml').getroot()
verses={}
for v in root.iter(NS+'verse'):
    oid=v.get('osisID')
    if oid: verses[oid]=[''.join(w.itertext()) for w in v.iter(NS+'w')]
out={}
for ps in [9,10,25,34,37,111,112,119,145]:
    ks=sorted([k for k in verses if k.startswith(f'Ps.{ps}.')],key=lambda x:int(x.split('.')[2]))
    initials=[alpha.index(strip(verses[k][0])[0]) for k in ks]
    colon=[]
    for k in ks:
        starts=[0]+[i+1 for i,w in enumerate(verses[k]) if '\u0591' in w and i+1<len(verses[k])]
        colon += [alpha.index(strip(verses[k][s])[0]) for s in starts]
    out[str(ps)]={'verses':len(ks),'verseInitials':initials,'etnachtaColonInitials':colon,
      'verseInitialLetters':''.join(alpha[i] for i in initials),
      'colonLetters':''.join(alpha[i] for i in colon)}
json.dump(out,open('initials.json','w'),ensure_ascii=False,indent=1)
print(json.dumps(out,ensure_ascii=False))
print('sha256 Ps.xml',hashlib.sha256(open('Ps.xml','rb').read()).hexdigest())
