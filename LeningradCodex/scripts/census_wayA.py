"""Way A: independent census with no XML parser - a byte-level regex walk over the raw
source files. Usage: python3 -I census_wayA.py <morphhb_checkout> <out_csv>"""
import sys, os, re
BOOKS=["Gen","Exod","Lev","Num","Deut","Josh","Judg","1Sam","2Sam","1Kgs","2Kgs","Isa","Jer","Ezek","Hos","Joel","Amos","Obad","Jonah","Mic","Nah","Hab","Zeph","Hag","Zech","Mal","1Chr","2Chr","Ps","Job","Prov","Ruth","Song","Eccl","Lam","Esth","Dan","Ezra","Neh"]  # Leningrad Codex own order
VER=re.compile(r'<verse osisID="([^"]+)">(.*?)</verse>',re.S)
NOTE=re.compile(r'<note\b[^>]*>(.*?)</note>',re.S)   # notes do not nest in this corpus
QERE=re.compile(r'<rdg type="x-qere">(.*?)</rdg>',re.S)
W=re.compile(r'<w\b[^>]*>(.*?)</w>',re.S)
TAG=re.compile(r'<[^>]+>')
def letters(s): return sum(1 for ch in s if '\u05d0'<=ch<='\u05ea')
def cks(ws):
    t=' '.join(ws); acc=0
    for i in range(len(t)): acc+=(i+1)*ord(t[i])
    return acc
def main(src,out):
    o=open(out,'w'); o.write('book,ref,letters,words,qere_letters,qere_words,ketiv_cks,qere_cks\n')
    for b in BOOKS:
        raw=open(os.path.join(src,'wlc',b+'.xml'),encoding='utf-8').read()
        for m in VER.finditer(raw):
            ref,body=m.group(1),m.group(2)
            qtxt=''.join(QERE.findall(''.join(n.group(0) for n in NOTE.finditer(body)
                         if 'type="variant"' in n.group(0)[:40])))
            kbody=NOTE.sub('',body)
            kw=[TAG.sub('',x) for x in W.findall(kbody)]
            qw=[TAG.sub('',x) for x in W.findall(qtxt)]
            o.write(f"{b},{ref},{sum(map(letters,kw))},{len(kw)},{sum(map(letters,qw))},{len(qw)},{cks(kw)},{cks(qw)}\n")
if __name__=='__main__': main(sys.argv[1],sys.argv[2])
