#!/usr/bin/env python3
"""Where the pins fall. See DECLARATION-PINS.md (sha256 fcc0682f...).
Pin = (L,T) written layer per verse; columns W/C/A/Fidelity/Faith(empty)/None."""
import glob, os, re
import xml.etree.ElementTree as ET
from collections import Counter, defaultdict

NS = {'o': 'http://www.bibletechnologies.net/2003/OSIS/namespace'}
SRC = os.path.expanduser(os.environ.get('MORPHHB_WLC', '~/workspace/vocabulary-work/morphhb-master/wlc'))
W = [2451,998,1847,4148,7919,6664,4941,4339,6195,4209,3374,8454,6098,8394,1369]
C = [7451,1347,8419,571,7562,6666,3477,8537]
A = [3374,6343,8057,1523,639,2534,8130,157,160,3820,5315,7307]
FIELDS = {'W': set(W), 'C': set(C), 'A': set(A)}
# standard values, finals at base value; codepoints U+05D0..U+05EA
VALS = {}
base = [1,2,3,4,5,6,7,8,9,10,20,30,40,50,60,70,80,90,100,200,300,400]
letters22 = [0x5D0,0x5D1,0x5D2,0x5D3,0x5D4,0x5D5,0x5D6,0x5D7,0x5D8,0x5D9,0x5DB,
             0x5DC,0x5DE,0x5E0,0x5E1,0x5E2,0x5E4,0x5E6,0x5E7,0x5E8,0x5E9,0x5EA]
for cp, v in zip(letters22, base): VALS[cp] = v
VALS.update({0x5DA:20, 0x5DD:40, 0x5DF:50, 0x5E3:80, 0x5E5:90})  # finals

def lemma_ids(attr):
    if not attr: return []
    out = []
    for seg in attr.split('/'):
        m = re.match(r'^(\d+)', seg.strip())
        if m: out.append(int(m.group(1)))
    return out

verses = []
for f in sorted(glob.glob(os.path.join(SRC, '*.xml'))):
    book = os.path.basename(f)[:-4]
    if book == 'VerseMap': continue
    root = ET.parse(f).getroot()
    for v in root.findall('.//o:verse', NS):
        qere_els = set()
        for rdg in v.findall('.//o:rdg', NS):
            if rdg.get('type') == 'x-qere':
                for w in rdg.findall('.//o:w', NS): qere_els.add(id(w))
        k_words, q_words, q_letters = [], 0, 0
        for el in v.iter():
            if el.tag.split('}')[-1] == 'w':
                if id(el) in qere_els:
                    q_words += 1; q_letters += sum(1 for ch in ''.join(el.itertext()) if ord(ch) in VALS)
                else: k_words.append((lemma_ids(el.get('lemma')), ''.join(el.itertext())))
        text = ''.join(t for _, t in k_words)
        L = sum(1 for ch in text if ord(ch) in VALS)
        T = sum(VALS[ord(ch)] for ch in text if ord(ch) in VALS)
        verses.append(dict(book=book, ref=v.get('osisID'), pin=(L, T),
                           k_words=len(k_words), k_letters=L, q_words=q_words, q_letters=q_letters,
                           lemmas=[i for ids, _ in k_words for i in ids]))

tot = dict(verses=len(verses), k_words=sum(v['k_words'] for v in verses),
           k_letters=sum(v['k_letters'] for v in verses), q_words=sum(v['q_words'] for v in verses), q_letters=sum(v['q_letters'] for v in verses))
print('RECOUNT', tot)
assert tot == dict(verses=23213, k_words=305507, k_letters=1197042, q_words=1278, q_letters=6029), 'STOP recount'

def cols(v):
    s = set(v['lemmas'])
    return {k: bool(s & ids) for k, ids in FIELDS.items()} | {'Fidelity': v['q_words'] > 0, 'Faith': False}

for v in verses:
    v['cols'] = cols(v)
    v['none'] = not any(v['cols'][k] for k in ('W','C','A','Fidelity'))

def report(label, vs):
    n = len(vs); kw = sum(v['k_words'] for v in vs)
    pins = Counter(v['pin'] for v in vs)
    out = [f"{label}: verses/pins={n} written_words={kw} distinct_pins={len(pins)} "
           f"singleton_pins={sum(1 for c in pins.values() if c==1)} "
           f"max_pin_multiplicity={max(pins.values()) if pins else 0}"]
    for k in ('W','C','A','Fidelity','Faith'):
        c = sum(1 for v in vs if v['cols'][k])
        out.append(f"  {k}: pins={c} ({100*c/n:.2f}%)")
    for k, ids in FIELDS.items():
        h = sum(1 for v in vs for i in v['lemmas'] if i in ids)
        out.append(f"  {k} hits={h} density_per_1000={1000*h/kw:.3f}")
    out.append(f"  None: pins={sum(1 for v in vs if v['none'])} ({100*sum(1 for v in vs if v['none'])/n:.2f}%)")
    # overlaps
    for a, b in [('W','C'),('W','A'),('C','A'),('W','Fidelity'),('C','Fidelity'),('A','Fidelity')]:
        out.append(f"  overlap {a}&{b}={sum(1 for v in vs if v['cols'][a] and v['cols'][b])}")
    out.append(f"  W&C&A={sum(1 for v in vs if v['cols']['W'] and v['cols']['C'] and v['cols']['A'])}")
    print('\n'.join(out))

prov = [v for v in verses if v['book'] == 'Prov']
eccl = [v for v in verses if v['book'] == 'Eccl']
rest_pe = [v for v in verses if v['book'] not in ('Prov','Eccl')]
rest_p = [v for v in verses if v['book'] != 'Prov']
rest_e = [v for v in verses if v['book'] != 'Eccl']
report('CORPUS', verses); report('PROVERBS', prov); report('ECCLESIASTES', eccl)
report('REST_MINUS_PROV_ECCL', rest_pe); report('REST_MINUS_PROV', rest_p); report('REST_MINUS_ECCL', rest_e)

# density ratios Eccl vs Prov, Eccl vs rest
def dens(vs, ids): return 1000*sum(1 for v in vs for i in v['lemmas'] if i in ids)/sum(v['k_words'] for v in vs)
for k, ids in FIELDS.items():
    print(f"RATIO {k} Eccl/Prov={dens(eccl,ids)/dens(prov,ids):.3f} Eccl/RestMinusEccl={dens(eccl,ids)/dens(rest_e,ids):.3f} Prov/RestMinusProv={dens(prov,ids)/dens(rest_p,ids):.3f}")

print('PER-BOOK book verses distinct_pins W C A Fidelity Faith None Wdens Cdens Adens')
books = []
for v in verses:
    if v['book'] not in books: books.append(v['book'])
for b in sorted(books):
    vs = [v for v in verses if v['book'] == b]
    print('BOOK', b, len(vs), len(set(v['pin'] for v in vs)),
          *[sum(1 for v in vs if v['cols'][k]) for k in ('W','C','A','Fidelity','Faith')],
          sum(1 for v in vs if v['none']),
          *[f"{dens(vs,ids):.3f}" for ids in FIELDS.values()])
# empty-column audit
for k in ('W','C','A','Fidelity','Faith'):
    print('COLUMN', k, 'corpus_pins', sum(1 for v in verses if v['cols'][k]),
          'books_nonempty', sum(1 for b in books if any(v['cols'][k] for v in verses if v['book']==b)), '/', len(books))
