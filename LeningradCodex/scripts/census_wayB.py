"""Way B: XML-parser census of the morphhb source at the pin (ElementTree).
Usage: python3 -I census_wayB.py <morphhb_checkout> <out_dir>
Letter = codepoint U+05D0..U+05EA (22 letters + 5 finals). Word = one <w>.
Ketiv counted as written; qere counted as its own layer."""
import sys, os, csv, json, re, xml.etree.ElementTree as ET
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from make_pin import BOOKS, NS, words
LET=re.compile('[\u05D0-\u05EA]')
def nl(ws): return sum(len(LET.findall(w)) for w in ws)
def cks(ws):
    # per-layer codepoint checksum: sum over the layer string (words joined by one space) of (1-based position x codepoint)
    return sum(i*ord(c) for i,c in enumerate(' '.join(ws),1))
def main(src,out):
    rows=[]
    for b in BOOKS:
        root=ET.parse(os.path.join(src,'wlc',b+'.xml')).getroot()
        for v in root.iter(NS+'verse'):
            k=[];q=[]; words(v,k,q)
            rows.append((b,v.get('osisID'),nl(k),len(k),nl(q),len(q),cks(k),cks(q)))
    with open(os.path.join(out,'verses-wayB.csv'),'w',newline='') as f:
        w=csv.writer(f,lineterminator='\n'); w.writerow(['book','ref','letters','words','qere_letters','qere_words','ketiv_cks','qere_cks'])
        w.writerows(rows)
    per={}
    for b,_,L,W,QL,QW,_kc,_qc in rows:
        p=per.setdefault(b,[0,0,0,0,0]); p[0]+=L;p[1]+=W;p[2]+=1;p[3]+=QL;p[4]+=QW
    with open(os.path.join(out,'per-book.csv'),'w',newline='') as f:
        w=csv.writer(f,lineterminator='\n'); w.writerow(['book','letters','words','verses','qere_letters','qere_words'])
        for b in BOOKS: w.writerow([b]+per[b])
    tot=[sum(per[b][i] for b in BOOKS) for i in range(5)]
    torah=[sum(per[b][i] for b in BOOKS[:5]) for i in range(3)]
    j={'pin_commit':'db6c5c9b46b8f39346f10915ddb1a70dcd429901','letters':tot[0],'words':tot[1],'verses':tot[2],
       'qere_letters':tot[3],'qere_words':tot[4],'torah_letters':torah[0],'torah_words':torah[1],'torah_verses':torah[2],
       'per_book':{b:dict(zip(['letters','words','verses','qere_letters','qere_words'],per[b])) for b in BOOKS}}
    json.dump(j,open(os.path.join(out,'wayB.json'),'w'),ensure_ascii=False,indent=1)
    print(tot,torah)
if __name__=='__main__': main(sys.argv[1],sys.argv[2])
