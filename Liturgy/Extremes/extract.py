#!/usr/bin/env python3
"""Psalter extremes (David order 2026-12-13 22:56 PST).

DECLARATION (before counting):
Source: WLC 4.20 Ps.xml via OSHB morphhb, freeze SHA-256
  f8ca52eb40aff5bbcc69f5d9a4e6a668d93a5756d616e233986fa6602abec334
  (same freeze as Acrostics/Superscriptions/Liturgy/DivineNames).
  WLC text public domain; OSHB morphology CC BY 4.0.
Unit: verse = MT <verse> element; token = main-text <w> element
  (words inside <note>, ketiv/qere variants, excluded — same rule as
  DivineNames; maqqef is a <seg> between <w> elements, so maqqef-joined
  words are separate tokens: the declared <w> grain).
Primary panel: tokens as numbered in MT, superscription included where
  it stands in verse 1. Secondary body panel: title tokens separated by
  the <note>KJV:Ps.n.1</note> boundary marker (Inclusio rule); untitled
  psalms (34, no marker) count whole. Panels never merged.
Names: primary-panel divine-name count per psalm from DivineNames
  census cc95dd02 (9-name lemma lexicon), re-extracted here by the same
  declared lemma rule and checked against its published total 1269.
Density: names per token, ranked by exact cross-multiplication
  (no floating point in the ranking); per-100 figures are display only.
Prover limit: Lean proves extremes/distribution over the extracted
  per-psalm table and histogram, not the extraction itself.
"""
import xml.etree.ElementTree as ET, re, json, collections, hashlib, pathlib

SRC = '/home/hatch/workspace/acrostics-work/Ps.xml'
NS = '{http://www.bibletechnologies.net/2003/OSIS/namespace}'
sha = hashlib.sha256(open(SRC, 'rb').read()).hexdigest()
assert sha == 'f8ca52eb40aff5bbcc69f5d9a4e6a668d93a5756d616e233986fa6602abec334', sha

LEX = [('YHWH','3068',None),('Yah','3050',None),('Elohim','430',None),
       ('Eloah','433',None),('Adonai','136',None),('El','410',None),
       ('Shaddai','7706',None),('Elyon','5945','b'),('Tzevaot','6635','b')]

tree = ET.parse(SRC)
parent = {c: p for p in tree.getroot().iter() for c in p}
def in_note(w):
    a = w
    while a in parent:
        a = parent[a]
        if a.tag == NS + 'note':
            return True
    return False

verses, body_verses, names = {}, {}, {}
for ch in tree.getroot().iter(NS + 'chapter'):
    m = re.match(r'Ps\.(\d+)$', ch.get('osisID', ''))
    if not m:
        continue
    n = int(m.group(1))
    vs, bvs, started, marked = [], [], False, False
    for v in ch.iter(NS + 'verse'):
        cnt = bcnt = 0
        for el in v.iter():
            if el.tag == NS + 'note' and (el.text or '').startswith('KJV:'):
                started = marked = True
            elif el.tag == NS + 'w' and not in_note(el):
                cnt += 1
                if started:
                    bcnt += 1
                for seg in el.get('lemma', '').split('/'):
                    parts = seg.split()
                    if parts and any(parts[0] == s and (sub is None or
                            (len(parts) > 1 and parts[1] == sub))
                            for _, s, sub in LEX):
                        names[n] = names.get(n, 0) + 1
        vs.append(cnt); bvs.append(bcnt)
    if not marked:            # untitled: body = whole psalm
        bvs = list(vs)
    verses[n], body_verses[n] = vs, bvs
    names.setdefault(n, 0)

assert sorted(verses) == list(range(1, 151))
assert sum(names.values()) == 1269, sum(names.values())  # DivineNames total

rows = [(n, len(verses[n]), sum(verses[n]), names[n]) for n in range(1, 151)]
allv = [(l, n, i + 1) for n in verses for i, l in enumerate(verses[n])]
ballv = [(l, n, i + 1) for n in body_verses for i, l in enumerate(body_verses[n]) if l > 0]
hist = sorted(collections.Counter(l for l, _, _ in allv).items())

def top(key, k=6, rev=True):
    return sorted(rows, key=lambda r: key(r), reverse=rev)[:k]
from fractions import Fraction
dens = sorted(rows, key=lambda r: Fraction(r[3], r[2]), reverse=True)

out = {
 'source_sha256': sha,
 'rows_psalm_verses_tokens_names': rows,
 'total_verses': sum(r[1] for r in rows),
 'total_tokens': sum(r[2] for r in rows),
 'total_names': sum(r[3] for r in rows),
 'histogram_verse_tokens': hist,
 'longest_verses': sorted(allv, reverse=True)[:8],
 'shortest_verses': sorted(allv)[:20],
 'body_longest_verses': sorted(ballv, reverse=True)[:8],
 'body_total_tokens': sum(l for l, _, _ in ballv),
 'densest': [(r[0], r[3], r[2]) for r in dens[:8]],
 'sparsest': [(r[0], r[3], r[2]) for r in dens[-8:]],
}
here = pathlib.Path(__file__).parent
(here / 'extremes.json').write_text(json.dumps(out, indent=1))

# --- generate Lean table (no hand transcription) ---
lean_rows = '\n  ,'.join(f'({n},{v},{t},{nm})' for n, v, t, nm in rows)
lean_hist = ','.join(f'({l},{c})' for l, c in hist)
(here / 'table.inc').write_text(
    f'def table : List (Nat × Nat × Nat × Nat) :=\n  [{lean_rows}]\n'
    f'def hist : List (Nat × Nat) := [{lean_hist}]\n')

print('verses', out['total_verses'], 'tokens', out['total_tokens'],
      'names', out['total_names'], 'body tokens', out['body_total_tokens'])
print('most verses', top(lambda r: r[1]))
print('fewest verses', top(lambda r: r[1], rev=False))
print('most tokens', top(lambda r: r[2]))
print('fewest tokens', top(lambda r: r[2], rev=False))
print('most names', top(lambda r: r[3]))
print('densest', out['densest']); print('sparsest', out['sparsest'])
print('longest verses', out['longest_verses'])
print('body longest', out['body_longest_verses'])
print('shortest count', sum(1 for l, _, _ in allv if l == 3),
      [x for x in sorted(allv) if x[0] == 3])
print('hist', hist)
