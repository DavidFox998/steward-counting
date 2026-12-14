# Seam Psalms 1, 2 and 150 — Results (2026-12-13)

Declaration in Lean header and extract.py, fixed before counting.
WLC freeze f8ca52eb…ec334. Builds clean Lean v4.12.0, no axiom, no sorry.
Method: consonantal tokens split on whitespace/maqqef, finals folded,
no stemming or prefix stripping. Prover limit: Lean proves relations over
extracted counts/lists; extraction is script-computed from the frozen source.
"Gateway / twin pillars / close" are traditional framings, labeled.

## Sizes (verses, tokens, types)
- Ps 1: 6, 67, 50. Ps 2: 12, 92, 84. Gateway 1+2: 159 tokens, 129 types.
- Ps 150: 6, 37, 24.

## Overlap matrix (shared types / union; Jaccard as exact pair)
| pair | shared | union | Jaccard | shared types |
|---|---|---|---|---|
| 1–2 | 5 | 129 | 5/129 | אשרי, דרכ (דרך), יהוה, כי, על |
| 1–150 | 0 | 74 | 0/74 | — none — |
| 2–150 | 2 | 106 | 2/106 | אל, כל |
| gateway–150 | 2 | 151 | 2/151 | אל, כל (both via Ps 2 only) |

## Ashrei frame
- אשרי is token 1 of Ps 1:1 — first token of the book — exactly once in Ps 1.
- אשרי stands in Ps 2's final verse (2:12, token 11 of 14), exactly once in Ps 2.
- No אשרי in Ps 150. Whole book, same method: 28 occurrences, 21 psalms.
- Frame tokens: Ps 1 אשרי … תאבד; Ps 2 למה … בו; Ps 150 הללו … יה
  (two-word spelling, not single-token הללויה).
- YHWH-prefix tokens: Ps 1 = 2, Ps 2 = 3, Ps 150 = 0.

## Adjacent-pair baseline (149 pairs, same method)
- (1,2) Jaccard 5/129: **121 adjacent pairs strictly greater, one tie —
  (78,79) at exactly 20/516 = 5/129 — rank 122 tied** of 149.
  (149,150) 5/79: 52 greater, no other tie.
- Correction history, openly: first published 121/no ties (extraction
  double-counted ketiv+qere); audit `c0c99561` "corrected" to 122/rank 123
  (its regex dropped the ketiv word entirely); reconciliation by third
  route settles 121 greater with the (78,79) tie. Full account:
  `RECONCILIATION-2026-12-13.md`. Main-text-only extraction (ketiv stands,
  qere note excluded; qere-substituted route gives identical ranks).

## Honest reading
The seam is real but it is not vocabulary overlap. Under the strict declared
method the twin pillars share only five types — אשרי and דרך among them,
the frame word and the way — and Ps 1 shares zero types with Ps 150.
Near-links the method deliberately does not merge (יהגה/יהגו, תאבד/ותאבדו,
ובדרך/דרך, וכל/כל) are printed as limitation, not counted. What carries
the gateway is placement plus the ashrei inclusio 1:1 → 2:12; what carries
the close is the הללו יה frame. Structure proved; tradition labeled.
