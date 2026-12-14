#!/usr/bin/env python3
"""
Seam Psalms 1, 2 (gateway) and 150 (close) — DECLARATION BEFORE COUNTING
(2026-12-13, David order 22:44 PST). Reconciliation addendum 2026-12-13
late: extraction route corrected, see RECONCILIATION-2026-12-13.md.

Source: WLC 4.20 Ps.xml freeze SHA-256
  f8ca52eb40aff5bbcc69f5d9a4e6a668d93a5756d616e233986fa6602abec334
(same freeze as Acrostics / Superscriptions / Liturgy), public-domain text.
Path: argv[1] if given, else ~/workspace/acrostics-work/Ps.xml.

Declared method (fixed before any count below is read):
- Token: consonantal word. In the OSIS source each <w> is one word;
  maqqef is a separate <seg type="x-maqqef"> between <w> elements, so
  <w>-grain IS the declared whitespace/maqqef-split grain.
- MAIN TEXT ONLY (reconciliation clarification): <w> elements inside
  <note> (variant/qere readings) are excluded; the ketiv <w> in the main
  text stands. One token per word slot — never ketiv+qere double-counted,
  never both dropped. (Qere-substituted route gives identical ranks;
  see reconciliation note.)
- Normalization: consonants only (U+05D0–U+05EA), final letters folded
  ךםןףץ -> כמנפצ. No other stemming, no prefix stripping, no lemma
  merging. ובדרך and דרך are DIFFERENT types (printed as such).
- Type = distinct normalized token. Vocabulary of a psalm = its type set.
- Overlap: |A∩B|, |A∪B|, Jaccard as exact (numerator, denominator) pair.
- Sets: Ps 1, Ps 2, gateway G = 1∪2, Ps 150; pairs (1,2), (1,150),
  (2,150), (G,150). Ashrei frame; whole-book ashrei context.
- Baseline: Jaccard for every adjacent pair (n,n+1), n=1..149, same
  method; rank of (1,2) and (149,150), ties counted explicitly with
  exact fraction comparison (cross-multiplication, no floats).

Prover limit: Lean proves arithmetic/relations over these extracted counts
and lists; extraction itself is script-computed from the frozen source.
"Gateway"/"twin pillars"/"close" are traditional framings, labeled.
No axiom, no sorry.
"""
import json, re, sys, os
import xml.etree.ElementTree as ET
from fractions import Fraction

NS = '{http://www.bibletechnologies.net/2003/OSIS/namespace}'
FINALS = str.maketrans('ךםןףץ', 'כמנפצ')
path = sys.argv[1] if len(sys.argv) > 1 else os.path.expanduser(
    '~/workspace/acrostics-work/Ps.xml')
root = ET.parse(path).getroot()
parent = {c: p for p in root.iter() for c in p}

def in_note(el):
    while el is not None:
        if el.tag == NS + 'note':
            return True
        el = parent.get(el)
    return False

chapters = {}
for ch in root.iter(NS + 'chapter'):
    m = re.match(r'Ps\.(\d+)$', ch.get('osisID', ''))
    if m:
        chapters[int(m.group(1))] = ch
assert len(chapters) == 150, len(chapters)

def cons(s):
    return ''.join(c for c in s if '\u05d0' <= c <= '\u05ea')

def verse_toks(n):
    """List of token lists, one per verse, main text only."""
    out = []
    for v in chapters[n].iter(NS + 'verse'):
        vt = []
        for w in v.iter(NS + 'w'):
            if in_note(w):
                continue
            c = cons(''.join(w.itertext()))
            if c:
                vt.append(c.translate(FINALS))
        out.append(vt)
    return out

def toks(n):
    return [t for vt in verse_toks(n) for t in vt]

def types(n):
    return set(toks(n))

def pair(a, b):
    A, B = types(a), types(b)
    inter, union = A & B, A | B
    return dict(a=a, b=b, shared=len(inter), union=len(union),
                jaccard=[len(inter), len(union)],
                containment=[len(inter), min(len(A), len(B))],
                shared_types=sorted(inter))

res = {}
for n in (1, 2, 150):
    t = toks(n)
    res[f'ps{n}'] = dict(verses=len(verse_toks(n)), tokens=len(t),
                         types=len(set(t)), first=t[0], last=t[-1],
                         ashrei=t.count('אשרי'),
                         yhwh=sum(1 for x in t if x.startswith('יהוה')),
                         haleluyah=t.count('הללויה'))
G_tokens = toks(1) + toks(2)
G_types = types(1) | types(2)
res['gateway'] = dict(tokens=len(G_tokens), types=len(G_types),
                      ashrei=G_tokens.count('אשרי'))
res['pairs'] = [pair(1, 2), pair(1, 150), pair(2, 150)]
g150 = G_types & types(150)
res['gateway150'] = dict(shared=len(g150), union=len(G_types | types(150)),
                         jaccard=[len(g150), len(G_types | types(150))],
                         shared_types=sorted(g150))
for n in (1, 2, 150):
    pos = []
    for vi, vt in enumerate(verse_toks(n), 1):
        for ti, t in enumerate(vt, 1):
            if t == 'אשרי':
                pos.append([vi, ti, len(vt)])
    res[f'ps{n}']['ashrei_positions'] = pos
res['ashrei_book'] = dict(
    occurrences=sum(toks(n).count('אשרי') for n in range(1, 151)),
    psalms=sum(1 for n in range(1, 151) if 'אשרי' in types(n)))
adj = []
for n in range(1, 150):
    A, B = types(n), types(n + 1)
    adj.append((n, len(A & B), len(A | B)))

def rank(pair_n):
    _, s, u = adj[pair_n - 1]
    j = Fraction(s, u)
    greater = sum(1 for _, s2, u2 in adj if Fraction(s2, u2) > j)
    equal = [n for n, s2, u2 in adj if Fraction(s2, u2) == j]
    return dict(pair=[pair_n, pair_n + 1], shared=s, union=u,
                greater=greater, equal_incl_self=len(equal),
                equal_pairs=equal, of=149)

res['adjacent_rank_1_2'] = rank(1)
res['adjacent_rank_149_150'] = rank(149)
res['adjacent_top'] = sorted(adj, key=lambda x: Fraction(x[1], x[2]),
                             reverse=True)[:5]
print(json.dumps(res, ensure_ascii=False, indent=1))
out = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'seams.json')
json.dump(res, open(out, 'w'), ensure_ascii=False, indent=1)
