"""MAM Torah, Way B: XML-parser walk (ElementTree) of MAPM.xml, independent of the regex pin.
Usage: python3 -I mam_wayB.py <morphhb_checkout> <out.csv>  -> ref,letters,cks"""
import sys, xml.etree.ElementTree as ET
NS='{http://www.bibletechnologies.net/2003/OSIS/namespace}'
TORAH=("Gen","Exod","Lev","Num","Deut")
cur=None; buf={}; order=[]
def emit(s):
    if cur: buf[cur].append(s)
def walk(e):
    global cur
    tag=e.tag.replace(NS,'')
    skip = tag=='note' or (tag=='seg' and e.get('type') in ('x-qere','x-qere-velo-ketiv'))
    if tag=='verse':
        if e.get('sID') is not None:
            r=e.get('osisID'); cur = r if r.split('.')[0] in TORAH else None
            if cur: buf[cur]=[]; order.append(cur)
        elif e.get('eID') is not None: cur=None
    elif not skip and e.text: emit(e.text)
    if not skip:
        for c in e: walk(c)
    if e.tail: emit(e.tail)
walk(ET.parse(sys.argv[1]+'/MAPM/MAPM.xml').getroot())
o=open(sys.argv[2],'w'); o.write('ref,letters,cks\n')
for r in order:
    t=' '.join(''.join(buf[r]).split())
    o.write(f"{r},{sum(1 for c in t if '\u05d0'<=c<='\u05ea')},{sum(i*ord(c) for i,c in enumerate(t,1))}\n")
