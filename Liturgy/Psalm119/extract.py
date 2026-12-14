#!/usr/bin/env python3
"""
Psalm 119 deep structure — DECLARATION BEFORE COUNTING
(2026-12-13, David order 22:56 PST).

Source: WLC 4.20 Ps.xml freeze SHA-256
  f8ca52eb40aff5bbcc69f5d9a4e6a668d93a5756d616e233986fa6602abec334
(same freeze as Acrostics / Liturgy / DivineNames), public-domain text,
parsed directly from Ps.xml (path overridable by argv[1]).

Declared method (fixed before any count below is read):
- Unit: MT verse of Psalm 119 (176 verses). Stanza s = verses
  8(s-1)+1 .. 8s, s = 1..22. Acrostic initial: first consonantal
  letter of the first main-text word of the verse (pointing and
  cantillation stripped, final letters folded). Variant-note readings
  (<note> subtrees) excluded everywhere; main text only.
- TORAH-WORD LEXICON, primary panel, eight synonyms, counted by OSHB
  lemma segment (prefixed forms count; a word counts once per matching
  segment): torah 8451, edut 5713 + 5715 (two lemma numbers for the
  testimony word, declared as one family), piqqudim 6490,
  mitzvot 4687, chuqqim 2706, mishpatim 4941, dabar 1697,
  imrah 565. Lemma counting does not adjudicate sense: every dabar /
  mishpat token counts, printed as limit.
- Secondary panel, never merged: derech 1870 ("way"), the ninth word
  some lists add. Reported beside, not inside, the primary counts.
- Rotation measures per stanza: covered verses (at least one primary
  word), distinct primary synonyms present, count vector in lexicon
  order above. Exceptions: verses with zero primary words, and verses
  with more than one, listed by number — failures beside passes.
- YHWH (3068) per stanza reported as a side panel.

Prover limit: Lean proves arithmetic/relations over the extracted
stanza table and exception lists; extraction is script-computed from
the frozen source. "Rotation" as authorial design is reading, labeled;
theorems are about declared data. No axiom, no sorry.
"""
import json, collections, hashlib, sys
import xml.etree.ElementTree as ET

PATH = sys.argv[1] if len(sys.argv) > 1 else '/home/hatch/workspace/acrostics-work/Ps.xml'
raw = open(PATH, 'rb').read()
sha = hashlib.sha256(raw).hexdigest()
assert sha == 'f8ca52eb40aff5bbcc69f5d9a4e6a668d93a5756d616e233986fa6602abec334', sha
root = ET.fromstring(raw)
def tag(e): return e.tag.split('}')[-1]

LEX = [('8451','torah'),('5713','edut'),('5715','edut'),('6490','piqqudim'),
       ('4687','mitzvot'),('2706','chuqqim'),('4941','mishpatim'),
       ('1697','dabar'),('565','imrah')]
ORDER = ['torah','edut','piqqudim','mitzvot','chuqqim','mishpatim','dabar','imrah']
LEMMA2NAME = dict(LEX)

chapter = next(e for e in root.iter()
               if tag(e) == 'chapter' and e.get('osisID') == 'Ps.119')
verses = [v for v in chapter if tag(v) == 'verse']
assert len(verses) == 176

def main_ws(v):
    out = []
    def rec(e, inn=False):
        inn = inn or tag(e) == 'note'
        if tag(e) == 'w' and not inn:
            out.append(e)
        for c in e:
            rec(c, inn)
    rec(v)
    return out

FINALS = str.maketrans('ךםןףץ', 'כמנפצ')
def cons(text):
    return ''.join(c for c in (text or '') if 'א' <= c <= 'ת').translate(FINALS)

per_verse = []
for i, v in enumerate(verses, 1):
    ws = main_ws(v)
    hits, derech, yhwh = [], 0, 0
    for w in ws:
        for seg in (w.get('lemma') or '').split('/'):
            base = seg.strip().split()[0] if seg.strip() else ''
            if base in LEMMA2NAME:
                hits.append(LEMMA2NAME[base])
            elif base == '1870':
                derech += 1
            elif base == '3068':
                yhwh += 1
    per_verse.append({'verse': i, 'initial': cons(ws[0].text)[0],
                      'hits': hits, 'derech': derech, 'yhwh': yhwh,
                      'words': len(ws)})

stanzas = []
for s in range(22):
    block = per_verse[s*8:(s+1)*8]
    counts = collections.Counter(h for pv in block for h in pv['hits'])
    stanzas.append({
        'stanza': s+1,
        'letter': block[0]['initial'],
        'initials': ''.join(pv['initial'] for pv in block),
        'covered': sum(1 for pv in block if pv['hits']),
        'distinct': len(counts),
        'vector': [counts.get(name, 0) for name in ORDER],
        'derech': sum(pv['derech'] for pv in block),
        'yhwh': sum(pv['yhwh'] for pv in block),
        'words': sum(pv['words'] for pv in block)})

totals = {name: sum(st['vector'][j] for st in stanzas)
          for j, name in enumerate(ORDER)}
out = {
 'order': ORDER,
 'stanzas': stanzas,
 'totals': totals,
 'total_hits': sum(totals.values()),
 'covered_verses': sum(1 for pv in per_verse if pv['hits']),
 'zero_verses': [pv['verse'] for pv in per_verse if not pv['hits']],
 'zero_with_derech': [pv['verse'] for pv in per_verse
                      if not pv['hits'] and pv['derech']],
 'multi_verses': [{'verse': pv['verse'], 'hits': pv['hits']}
                  for pv in per_verse if len(pv['hits']) > 1],
 'derech_total': sum(pv['derech'] for pv in per_verse),
 'yhwh_total': sum(pv['yhwh'] for pv in per_verse),
 'words_total': sum(pv['words'] for pv in per_verse),
 'initials': ''.join(pv['initial'] for pv in per_verse),
 'per_verse_hits': [pv['hits'] for pv in per_verse]}
with open('psalm119.json', 'w') as f:
    json.dump(out, f, ensure_ascii=False, indent=1)
print(json.dumps({k: out[k] for k in
      ('totals','total_hits','covered_verses','zero_verses',
       'zero_with_derech','multi_verses','derech_total','yhwh_total',
       'words_total')}, ensure_ascii=False))
for st in stanzas:
    print(st)
