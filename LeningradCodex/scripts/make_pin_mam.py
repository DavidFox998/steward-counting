"""Second witness: freeze MAM's Torah (morphhb MAPM/MAPM.xml at db6c5c9b) as one hash-bound file.
Usage: python3 -I make_pin_mam.py <morphhb_checkout> <out.tsv>
MAM = Miqra according to the Masorah (Aleppo-tradition text, Breuer method), as shipped in morphhb.
One line per Torah verse:  osisRef <TAB> text-as-written
Text-as-written = the verse's character data between its sID/eID milestones, with these removed:
  <note> elements (editorial notes), <seg type="x-qere"> and <seg type="x-qere-velo-ketiv">
  (read, not written). Everything else is kept as encoded, tags stripped (x-ketiv readings,
  ketiv-velo-qere, big/small/suspended letters, paseq, maqaf, spaces).
Way A (this file) is a regex walk; Way B (mam_wayB.py) is an XML-parser walk."""
import sys, re, hashlib
TORAH=("Gen","Exod","Lev","Num","Deut")
V=re.compile(r'<verse osisID="([^"]+)" sID="[^"]*"[^/]*/>(.*?)<verse eID="\1"/>',re.S)
NOTE=re.compile(r'<note\b.*?</note>',re.S)
QERE=re.compile(r'<seg type="x-qere(?:-velo-ketiv)?">[^<]*</seg>')
TAG=re.compile(r'<[^>]+>')
def verses(path):
    raw=open(path,encoding='utf-8').read()
    for m in V.finditer(raw):
        ref,body=m.groups()
        if ref.split('.')[0] in TORAH:
            t=TAG.sub('',QERE.sub('',NOTE.sub('',body)))
            t=' '.join(t.split())
            yield ref,t
if __name__=='__main__':
    lines=[f'{r}\t{t}' for r,t in verses(sys.argv[1]+'/MAPM/MAPM.xml')]
    data=('\n'.join(lines)+'\n').encode(); open(sys.argv[2],'wb').write(data)
    print(hashlib.sha256(data).hexdigest(),len(lines),len(data))
