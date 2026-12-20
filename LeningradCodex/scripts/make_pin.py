"""Freeze the WLC text at morphhb db6c5c9b into one hash-bound pin file.

Usage: python3 -I make_pin.py <morphhb_checkout> <out_pin.tsv>

One line per verse, canonical (Hebrew Bible / BHS) book order, TAB-separated:
  osisRef  <TAB>  ketiv layer  <TAB>  qere layer
Each layer is that verse's <w> words, in document order, joined by one space.
A word is the full concatenated text of the <w> element as encoded
(consonants, points, accents, morphhb's '/' morpheme dividers, suspended
letters inside the word). Ketiv layer = every <w> not inside a <note>.
Qere layer = every <w> inside <note type="variant"><rdg type="x-qere">.
Nothing else is carried (maqqef, sof pasuq, paseq, petuha/setuma segs and
editorial notes are excluded and are not counted by any rule).
"""
import sys, os, hashlib, xml.etree.ElementTree as ET
NS='{http://www.bibletechnologies.net/2003/OSIS/namespace}'
BOOKS=["Gen","Exod","Lev","Num","Deut","Josh","Judg","1Sam","2Sam","1Kgs","2Kgs",
"Isa","Jer","Ezek","Hos","Joel","Amos","Obad","Jonah","Mic","Nah","Hab","Zeph",
"Hag","Zech","Mal","1Chr","2Chr","Ps","Job","Prov","Ruth","Song","Eccl","Lam",
"Esth","Dan","Ezra","Neh"]
# Book order = the Leningrad Codex's own sequence (Writings open with Chronicles), per the
# facsimile edition's table of contents: The Leningrad Codex: A Facsimile Edition
# (Eerdmans/Brill, 1998), Writings at pp. 659 (1 Chr) .. 912 (Neh), Masorah at 930.
def words(e, out_k, out_q):
    for c in e:
        t=c.tag.replace(NS,'')
        if t=='note':
            if c.get('type')=='variant':
                for r in c.iter(NS+'rdg'):
                    if r.get('type')=='x-qere':
                        for w in r.iter(NS+'w'): out_q.append(''.join(w.itertext()))
            continue
        if t=='w':
            out_k.append(''.join(c.itertext()))
        else:
            words(c,out_k,out_q)
def main(src,out):
    lines=[]
    for b in BOOKS:
        root=ET.parse(os.path.join(src,'wlc',b+'.xml')).getroot()
        for v in root.iter(NS+'verse'):
            k=[];q=[]; words(v,k,q)
            for w in k+q: assert '\t' not in w and ' ' not in w and '\n' not in w
            lines.append(v.get('osisID')+'\t'+' '.join(k)+'\t'+' '.join(q))
    data=('\n'.join(lines)+'\n').encode('utf-8')
    open(out,'wb').write(data)
    print(hashlib.sha256(data).hexdigest(), len(lines), len(data))
if __name__=='__main__': main(sys.argv[1],sys.argv[2])
