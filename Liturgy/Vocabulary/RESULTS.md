# Psalter vocabulary richness + hapax census

David order 2026-12-13 22:58 PST. Declaration fixed before counting
(full text in `extract.py`): WLC 4.20 Ps.xml freeze
`f8ca52eb…ec334` via OSHB (WLC public domain, morphology CC BY 4.0),
same freeze as Acrostics/Superscriptions/Liturgy/DivineNames/Extremes.
Lemma grain: content-lemma segment of the OSHB lemma attribute, full
segment string as identity (homograph subletter kept, "3588 a" ≠
"3588"); inseparable-prefix segments (c/l/b/m/d/k/i/s) not counted.
Token = main-text `<w>`, note/ketiv-qere words excluded, superscription
in verse 1 included. Tanakh panel: morphhb master tarball
`b60320c7…bc79` fetched 2026-12-13; its `wlc/Ps.xml` is byte-identical
to the freeze, so both panels are the same text; 39 books, VerseMap
excluded. Type-token ratio ranked by exact cross-multiplication;
declared secondary ranking restricts to psalms with ≥100 segments
(TTR is length-biased). Secondary panel, never merged: base Strong
number only.

Prover limit: Lean proves relations over the extracted per-psalm table,
book table, and frequency spectrum, not the extraction. Lemma identity
is OSHB's analysis, not adjudicated here.

## Whole book

- 19,587 tokens, **19,164 content-lemma segments**, **2,255 distinct
  lemmas**, whole-book TTR 2255/19164 ≈ 0.1177.
- 423 tokens carry no content segment (preposition + pronominal suffix,
  e.g. לִי, לוֹ, בּוֹ); no token carries more than one.
- Frequency spectrum head: occurs once **898**, twice 351, 3× 203,
  4× 134, 5× 93, 6× 67, 7× 49, 8× 47, 9× 31, 10× 29; tail 362
  (Elohim), 442 (ki), 687 (YHWH) — the DivineNames totals reappear as
  the spectrum's top. Spectrum closes both ways in Lean: lemma counts
  sum to 2,255, frequency-weighted sum to 19,164.
- **Hapax in Psalter: 898** — 39.8% of all distinct lemmas occur once.
- **Hapax in Tanakh, located in the Psalter: 182** (20.3% of the
  Psalter hapax); the other 716 Psalter-hapax lemmas occur elsewhere in
  the Tanakh. Tanakh panel totals: 299,556 segments, 9,504 distinct.
- Secondary base-number panel: 2,161 distinct, 824 hapax.
- Median psalm: 107 segments, 77 distinct. 17 psalms have no
  Psalter-hapax; 71 have no Tanakh-hapax.

## By book (segments / distinct / TTR / hapax-Ps / hapax-Tanakh)

| Book | Segments | Distinct | TTR | Hapax-Ps | Hapax-Tan |
|---|---|---|---|---|---|
| I (1–41) | 5,147 | 1,130 | 0.2195 | 208 | 37 |
| II (42–72) | 3,937 | 1,123 | 0.2852 | 223 | 62 |
| III (73–89) | 2,725 | 905 | 0.3321 | 162 | 25 |
| IV (90–106) | 2,385 | 778 | 0.3262 | 103 | 15 |
| V (107–150) | 4,970 | 1,103 | 0.2219 | 202 | 43 |

Book distinct counts overlap (a lemma in two books counts in both);
segments and located hapax sum exactly to the whole-book totals,
proved in Lean. Hapax density per 100 segments: Book III 5.94 and
Book II 5.66 lead; Book II carries the most Tanakh-hapax both raw (62)
and per 100 segments (1.57) — the Elohistic book is also the
rare-word book. Books I and V, the longest, show the lowest TTR, as
length alone predicts.

## Richest / sparsest (proved over all 150, attainers exact)

- **Richest TTR: Psalm 23**, 53 distinct / 57 segments ≈ 0.9298,
  unique attainer. Then 65 (97/107 ≈ 0.9065), 60 (95/109), 91 (94/108).
- **Sparsest TTR: Psalm 119**, 331/1046 ≈ 0.3164, unique attainer —
  the longest psalm repeats its 331 lemmas most; near it 136
  (65/165, the refrain), 118 (93/188), 29 (48/91).
- Declared ≥100-segment panel: richest **Psalm 65** (97/107), then 60,
  91, 83 (107/127); sparsest still 119, then 136, 118, 115 (68/128).
- Most distinct lemmas: 119 (331), 78 (306), 18 (236), 89 (213),
  68 and 106 (197 each). Fewest: 117 (14), 134 (18), 150 (22).
- Most Psalter-hapax in one psalm: **68 (38)**, then 119 (30), 18 (28),
  83 (25), 78 (23). Most Tanakh-hapax: **68 (13)**, then 55 (8),
  119 (7), 139 and 140 (5 each). Psalm 68 is the rare-word psalm on
  both panels.

Reading, labeled as reading: the Psalter speaks with a small core
vocabulary — 2,255 lemmas for 19,164 segments, top three lemmas alone
1,491 segments — and a long rare tail, two-fifths of its lemmas used
once, a fifth of those nowhere else in the Tanakh. Richness peaks in
short, dense songs (23, 65); sparseness is refrain and rotation
(136, 119). Rare words cluster in Book II and in Psalm 68, not evenly
across the book.

## Verification

`Vocabulary.lean` builds clean on Lean v4.12.0, no axiom, no sorry
(`#print axioms` on the ranking and spectrum theorems: no axioms).
Independent second route (regex over raw XML with note blocks stripped
textually, no shared code) reproduces every headline number exactly:
19,164 / 2,255 / 898; Tanakh 299,556 / 9,504 / 182.

Files: `extract.py` (declaration + extraction + Lean generation),
`vocabulary.json` (full per-psalm table, spectrum, Tanakh-hapax lemma
list), `Vocabulary.lean`, this file.
