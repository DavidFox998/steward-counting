#!/usr/bin/env python3
"""Psalter vocabulary richness + hapax census (David order 2026-12-13 22:58 PST).

DECLARATION (fixed before counting):
Source: WLC 4.20 Ps.xml via OSHB morphhb, freeze SHA-256
  f8ca52eb40aff5bbcc69f5d9a4e6a668d93a5756d616e233986fa6602abec334
  (same freeze as Acrostics/Superscriptions/Liturgy/DivineNames/Extremes).
  WLC text public domain; OSHB morphology CC BY 4.0.
Tanakh panel: openscriptures/morphhb master tarball fetched 2026-12-13,
  SHA-256 b60320c7b14c7668a354725fc74bf54f4862214cf5caae01a44b65cff18dbc79;
  its wlc/Ps.xml is byte-identical to the freeze above (checked), so the
  Psalter panel and the Tanakh panel are the same text. 39 book files,
  VerseMap.xml excluded.
Unit: token = main-text <w> element (words inside <note>, ketiv/qere
  variants, excluded — same rule as DivineNames/Extremes; maqqef is a
  <seg> between <w> elements). Superscription included where it stands
  in verse 1 (primary panel, as Extremes).
Lemma grain (primary): a content-lemma segment of the OSHB lemma
  attribute — segments are '/'-separated; a segment whose first field
  begins with a digit is a content lemma (Strong number, optional
  subletter distinguishing homographs, optional trailing '+'); identity
  is the full segment string, e.g. "3588 a" != "3588". Single-letter
  segments are inseparable prefixes (c/l/b/m/d/k/i/s) and are NOT
  counted as lemmas in the primary panel. A token may carry zero or
  several content segments; segments, not tokens, are the denominator.
Secondary panel (never merged): lemma identity = base Strong number
  only (subletter/'+' stripped). Whole-Psalter distinct + hapax only.
Measures: distinct lemmas per psalm/book/whole; type-token ratio
  distinct/segments ranked by exact cross-multiplication (no floats in
  ranking; decimals display only). Because TTR is length-biased, a
  declared secondary ranking restricts to psalms with >= 100 segments.
Hapax: hapax-in-Psalter = lemma occurring exactly once in the 150;
  hapax-in-Tanakh = lemma occurring exactly once in the 39-book panel
  (its sole occurrence then lies in the Psalter). Located counts per
  psalm/book sum to the whole-book totals.
Frequency spectrum: for each k, number of lemmas occurring k times in
  the Psalter; spectrum must close: sum of counts = distinct,
  sum of k*count = segments.
Prover limit: Lean proves richness/hapax relations over the extracted
  per-psalm table, book table, and spectrum, not the extraction itself.
  Lemma identity is OSHB's analysis, not adjudicated here; homograph
  subletters are OSHB's distinctions.
"""
import xml.etree.ElementTree as ET, re, json, collections, hashlib, pathlib
from fractions import Fraction

NS = '{http://www.bibletechnologies.net/2003/OSIS/namespace}'
WLC = pathlib.Path('/home/hatch/workspace/vocabulary-work/morphhb-master/wlc')
PS = WLC / 'Ps.xml'
sha = hashlib.sha256(PS.read_bytes()).hexdigest()
assert sha == 'f8ca52eb40aff5bbcc69f5d9a4e6a668d93a5756d616e233986fa6602abec334', sha

def content_segments(lemma_attr):
    return [seg for seg in lemma_attr.split('/')
            if seg and seg[0].isdigit()]

def book_lemmas(path):
    """All content-lemma segments of main-text words, in order."""
    tree = ET.parse(path)
    parent = {c: p for p in tree.getroot().iter() for c in p}
    def in_note(w):
        a = w
        while a in parent:
            a = parent[a]
            if a.tag == NS + 'note':
                return True
        return False
    out = []
    for w in tree.getroot().iter(NS + 'w'):
        if in_note(w):
            continue
        out.extend(content_segments(w.get('lemma', '')))
    return out

# --- Psalter, per psalm ---
tree = ET.parse(PS)
parent = {c: p for p in tree.getroot().iter() for c in p}
def in_note(w):
    a = w
    while a in parent:
        a = parent[a]
        if a.tag == NS + 'note':
            return True
    return False

per_psalm, tokens = {}, {}
zero_seg = multi_seg = 0
for ch in tree.getroot().iter(NS + 'chapter'):
    m = re.match(r'Ps\.(\d+)$', ch.get('osisID', ''))
    if not m:
        continue
    n = int(m.group(1))
    segs, ntok = [], 0
    for w in ch.iter(NS + 'w'):
        if in_note(w):
            continue
        ntok += 1
        cs = content_segments(w.get('lemma', ''))
        if len(cs) == 0:
            zero_seg += 1
        elif len(cs) > 1:
            multi_seg += 1
        segs.extend(cs)
    per_psalm[n], tokens[n] = segs, ntok
assert sorted(per_psalm) == list(range(1, 151))

ps_counter = collections.Counter(s for n in range(1, 151) for s in per_psalm[n])
segments_total = sum(ps_counter.values())
distinct_total = len(ps_counter)
spectrum = sorted(collections.Counter(ps_counter.values()).items())
assert sum(c for _, c in spectrum) == distinct_total
assert sum(k * c for k, c in spectrum) == segments_total
hapax_ps = {lem for lem, c in ps_counter.items() if c == 1}

# --- Tanakh panel ---
book_files = sorted(p for p in WLC.glob('*.xml') if p.name != 'VerseMap.xml')
assert len(book_files) == 39, [p.name for p in book_files]
tan_counter = collections.Counter()
for p in book_files:
    tan_counter.update(book_lemmas(p))
# Psalter inside Tanakh panel must reproduce the freeze panel exactly
assert all(tan_counter[lem] >= c for lem, c in ps_counter.items())
hapax_tan_in_ps = {lem for lem in ps_counter if tan_counter[lem] == 1}
assert hapax_tan_in_ps <= hapax_ps

# --- secondary panel: base Strong number only ---
base = lambda seg: seg.split()[0].rstrip('+')
base_counter = collections.Counter(base(s) for n in range(1, 151)
                                   for s in per_psalm[n])

BOOKS = [(1, 41), (42, 72), (73, 89), (90, 106), (107, 150)]
def book_of(n):
    return next(i for i, (a, b) in enumerate(BOOKS) if a <= n <= b)

rows = []
for n in range(1, 151):
    segs = per_psalm[n]
    rows.append((n, len(segs), len(set(segs)),
                 sum(1 for s in segs if s in hapax_ps),
                 sum(1 for s in segs if s in hapax_tan_in_ps)))
book_rows = []
for i, (a, b) in enumerate(BOOKS):
    segs = [s for n in range(a, b + 1) for s in per_psalm[n]]
    book_rows.append((i + 1, len(segs), len(set(segs)),
                      sum(1 for s in segs if s in hapax_ps),
                      sum(1 for s in segs if s in hapax_tan_in_ps)))
assert sum(r[1] for r in rows) == segments_total
assert sum(r[3] for r in rows) == len(hapax_ps)
assert sum(r[4] for r in rows) == len(hapax_tan_in_ps)
assert sum(r[1] for r in book_rows) == segments_total

def ttr_rank(rs):
    return sorted(rs, key=lambda r: Fraction(r[2], r[1]), reverse=True)
ranked = ttr_rank(rows)
ranked100 = ttr_rank([r for r in rows if r[1] >= 100])
def attainers(rs, best=True):
    target = Fraction(rs[0][2], rs[0][1]) if best else Fraction(rs[-1][2], rs[-1][1])
    return [r[0] for r in rs if Fraction(r[2], r[1]) == target]

out = {
 'source_sha256': sha,
 'tanakh_tarball_sha256':
   'b60320c7b14c7668a354725fc74bf54f4862214cf5caae01a44b65cff18dbc79',
 'tokens_total': sum(tokens.values()),
 'segments_total': segments_total,
 'distinct_total': distinct_total,
 'zero_segment_tokens': zero_seg,
 'multi_segment_tokens': multi_seg,
 'spectrum_freq_lemmacount': spectrum,
 'hapax_psalter': len(hapax_ps),
 'hapax_tanakh_in_psalter': len(hapax_tan_in_ps),
 'hapax_psalter_elsewhere_in_tanakh': len(hapax_ps) - len(hapax_tan_in_ps),
 'tanakh_segments_total': sum(tan_counter.values()),
 'tanakh_distinct_total': len(tan_counter),
 'secondary_base_distinct': len(base_counter),
 'secondary_base_hapax': sum(1 for c in base_counter.values() if c == 1),
 'rows_psalm_segments_distinct_hapaxPs_hapaxTan': rows,
 'book_rows_book_segments_distinct_hapaxPs_hapaxTan': book_rows,
 'richest_ttr': [(r[0], r[2], r[1]) for r in ranked[:8]],
 'sparsest_ttr': [(r[0], r[2], r[1]) for r in ranked[-8:]],
 'richest_ttr_ge100': [(r[0], r[2], r[1]) for r in ranked100[:8]],
 'sparsest_ttr_ge100': [(r[0], r[2], r[1]) for r in ranked100[-8:]],
 'most_distinct': sorted(rows, key=lambda r: -r[2])[:6],
 'fewest_distinct': sorted(rows, key=lambda r: r[2])[:6],
 'most_hapax_ps': sorted(rows, key=lambda r: -r[3])[:8],
 'most_hapax_tan': sorted(rows, key=lambda r: -r[4])[:8],
 'hapax_tanakh_lemmas': sorted(hapax_tan_in_ps),
}
here = pathlib.Path(__file__).parent
(here / 'vocabulary.json').write_text(json.dumps(out, indent=1))

# --- generate Lean (no hand transcription) ---
def lean_list(name, ty, rs):
    body = '\n  ,'.join('(' + ','.join(str(x) for x in r) + ')' for r in rs)
    return f'def {name} : List {ty} :=\n  [{body}]\n'
rich, sparse = ranked[0], ranked[-1]
rich100, sparse100 = ranked100[0], ranked100[-1]
lean = f'''/-
Psalter vocabulary richness + hapax census (David order 2026-12-13 22:58 PST).
Declaration in extract.py: WLC 4.20 Ps.xml freeze f8ca52eb...ec334 via OSHB;
lemma grain = content-lemma segment of the OSHB lemma attribute (full segment
string, homograph subletter kept; inseparable-prefix segments excluded);
superscription in verse 1 included; note words excluded. Tanakh panel:
morphhb master tarball b60320c7...bc79, its Ps.xml byte-identical to freeze.
Prover limit: theorems are over the extracted tables/spectrum, not extraction.
No axiom, no sorry.
-/
set_option maxRecDepth 16384

{lean_list('table', '(Nat × Nat × Nat × Nat × Nat)', rows)}
{lean_list('bookTable', '(Nat × Nat × Nat × Nat × Nat)', book_rows)}
{lean_list('spectrum', '(Nat × Nat)', spectrum)}
def segmentsTotal : Nat := {segments_total}
def distinctTotal : Nat := {distinct_total}
def hapaxPsalter : Nat := {len(hapax_ps)}
def hapaxTanakhInPsalter : Nat := {len(hapax_tan_in_ps)}

theorem table_length : table.length = 150 := by decide
theorem segments_sum : (table.map (·.2.1)).foldl (· + ·) 0 = segmentsTotal := by decide
theorem hapax_ps_sum : (table.map (·.2.2.2.1)).foldl (· + ·) 0 = hapaxPsalter := by decide
theorem hapax_tan_sum : (table.map (·.2.2.2.2)).foldl (· + ·) 0 = hapaxTanakhInPsalter := by decide
theorem book_segments_sum : (bookTable.map (·.2.1)).foldl (· + ·) 0 = segmentsTotal := by decide
theorem book_hapax_ps_sum : (bookTable.map (·.2.2.2.1)).foldl (· + ·) 0 = hapaxPsalter := by decide
theorem book_hapax_tan_sum : (bookTable.map (·.2.2.2.2)).foldl (· + ·) 0 = hapaxTanakhInPsalter := by decide
theorem spectrum_lemmas : (spectrum.map (·.2)).foldl (· + ·) 0 = distinctTotal := by decide
theorem spectrum_segments : (spectrum.map (fun p => p.1 * p.2)).foldl (· + ·) 0 = segmentsTotal := by decide
theorem spectrum_hapax : spectrum.lookup 1 = some hapaxPsalter := by decide
theorem hapax_tan_le_ps : hapaxTanakhInPsalter ≤ hapaxPsalter := by decide

/-- Richest type-token ratio, exact cross-multiplication over all 150. -/
theorem richest_ttr : ∀ r ∈ table, r.2.2.1 * {rich[1]} ≤ {rich[2]} * r.2.1 := by decide
theorem richest_ttr_attainers :
    (table.filter (fun r => r.2.2.1 * {rich[1]} = {rich[2]} * r.2.1)).map (·.1)
      = {attainers(ranked)} := by decide
/-- Sparsest type-token ratio, exact cross-multiplication over all 150. -/
theorem sparsest_ttr : ∀ r ∈ table, {sparse[2]} * r.2.1 ≤ r.2.2.1 * {sparse[1]} := by decide
theorem sparsest_ttr_attainers :
    (table.filter (fun r => r.2.2.1 * {sparse[1]} = {sparse[2]} * r.2.1)).map (·.1)
      = {attainers(ranked, best=False)} := by decide
/-- Declared secondary ranking: psalms with at least 100 segments. -/
theorem richest_ttr_ge100 :
    ∀ r ∈ table, 100 ≤ r.2.1 → r.2.2.1 * {rich100[1]} ≤ {rich100[2]} * r.2.1 := by decide
theorem richest_ttr_ge100_attainers :
    (table.filter (fun r => 100 ≤ r.2.1 ∧ r.2.2.1 * {rich100[1]} = {rich100[2]} * r.2.1)).map (·.1)
      = {attainers(ranked100)} := by decide
theorem sparsest_ttr_ge100 :
    ∀ r ∈ table, 100 ≤ r.2.1 → {sparse100[2]} * r.2.1 ≤ r.2.2.1 * {sparse100[1]} := by decide
theorem sparsest_ttr_ge100_attainers :
    (table.filter (fun r => 100 ≤ r.2.1 ∧ r.2.2.1 * {sparse100[1]} = {sparse100[2]} * r.2.1)).map (·.1)
      = {attainers(ranked100, best=False)} := by decide
theorem most_distinct : ∀ r ∈ table, r.2.2.1 ≤ {max(r[2] for r in rows)} := by decide
theorem fewest_distinct : ∀ r ∈ table, {min(r[2] for r in rows)} ≤ r.2.2.1 := by decide
theorem most_hapax_ps : ∀ r ∈ table, r.2.2.2.1 ≤ {max(r[3] for r in rows)} := by decide
theorem most_hapax_tan : ∀ r ∈ table, r.2.2.2.2 ≤ {max(r[4] for r in rows)} := by decide

#print axioms richest_ttr
#print axioms spectrum_segments
'''
(here / 'Vocabulary.lean').write_text(lean)

print('tokens', out['tokens_total'], 'segments', segments_total,
      'distinct', distinct_total, 'zero-seg tokens', zero_seg,
      'multi-seg tokens', multi_seg)
print('spectrum head', spectrum[:12], '... tail', spectrum[-3:])
print('hapax Psalter', len(hapax_ps), 'hapax Tanakh in Ps', len(hapax_tan_in_ps),
      'Ps-hapax elsewhere', len(hapax_ps) - len(hapax_tan_in_ps))
print('Tanakh segments', out['tanakh_segments_total'],
      'distinct', out['tanakh_distinct_total'])
print('secondary base distinct', out['secondary_base_distinct'],
      'hapax', out['secondary_base_hapax'])
print('books', book_rows)
print('richest', out['richest_ttr']); print('sparsest', out['sparsest_ttr'])
print('richest>=100', out['richest_ttr_ge100'])
print('sparsest>=100', out['sparsest_ttr_ge100'])
print('most distinct', out['most_distinct'])
print('fewest distinct', out['fewest_distinct'])
print('most hapaxPs', out['most_hapax_ps'])
print('most hapaxTan', out['most_hapax_tan'])
print('whole TTR', distinct_total, '/', segments_total,
      '=', round(distinct_total / segments_total, 4))
for r in book_rows:
    print('book', r[0], 'TTR', round(r[2] / r[1], 4))
