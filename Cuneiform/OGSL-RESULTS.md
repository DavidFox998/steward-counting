# Cuneiform K14 v2 — OGSL-order column: results

Declaration: `OGSL-DECLARATION.md`, written 2026-12-12 23:13 PST before
counting. Same freeze, same 404 counted lines, same 62 reign entries as
the v1 cells. Counted two ways (independent table re-derivation and
recount), exact agreement.

This column measures **richness, not physicality**. The wedge-element
cells remain blocked — no reproducible derivation — printed in
`V2-RESULTS.md` and unchanged by anything here.

## Table coverage

193 distinct signs in the counted lines, 4,145 occurrences. Values
1–2,844, 190 distinct values. Per-sign value and source catalogue in
`ogsl-table.tsv`.

| Rule | Signs | Occurrences |
|---|---|---|
| R-OGSL-1 MZL number | 167 (86.5%) | 3,606 (87.0%) |
| R-OGSL-2 compound-sum of components | 19 | 102 (2.5%) |
| R-OGSL-3 ABZL fallback | 5 | 37 (0.9%) |
| R-OGSL-3 RSP fallback | 2 | 401 (9.7%) |

The RSP-fallback signs are the numeral signs 1(GEŠ₂) (value 3, 335
occurrences) and 1(GEŠU) (value 21, 66 occurrences) — no MZL or ABZL
number exists for them in the frozen OSL. Their small fallback values
are part of the measurement, declared in the table, not adjusted.
ABZL-fallback signs: DE₂ 215, DUR₂ 415, EŠ₂ 420, GABA 141, NI₂ 297.
No sign dropped; no line or entry excluded for table reasons.

## Cells measured vs predicted

| Cell | n | Pair unique | Band | Lite unique | Band |
|---|---|---|---|---|---|
| Line × OGSL | 404 | **81.93%** (356 distinct, max class 8) | 70–85% PASS | **84.41%** (362 distinct, max class 7) | 80–90% PASS |
| Reign-entry × OGSL | 62 | **100%** (62 distinct, max class 1) | 95–100% PASS | **100%** (62 distinct, max class 1) | 98–100% PASS |

Frozen v1 cells beside them: Line × v1 pair 33.91% / Lite 63.12%
(max class 13 / 9); Reign-entry × v1 pair 96.77% / Lite 100%
(max class 2 / 1).

Largest Line × OGSL collision classes are short formula lines, as
expected: pair pin (2, 1014) ×8 (lines 22, 28, 34, 182, row215, 228,
261, 337 — two-sign lines; `row215` is a freeze row carrying no line
label, id by freeze index); pair (3, 758) ×7; pair (2, 1115) ×6.
Lite largest (2, 1280) ×7 — the same two-sign refrain, one member
separated by position. Reign-entry × OGSL has no collisions at all:
every entry's pair pin and Lite pin is unique, including the one pair
collision the v1 table left (entries 60 & 74 under v1).

## Effects and interaction

Uniqueness points, pair / Lite:

- **Table effect at line level** (v1 → OGSL): pair **+48.02**
  (33.91 → 81.93), Lite **+21.29** (63.12 → 84.41). Richness is a
  large lever on short statements.
- **Table effect at reign level** (v1 → OGSL): pair **+3.23**
  (96.77 → 100), Lite **0** (100 → 100). At n=62 with long
  statements, richness adds the last pair collision and nothing else —
  the ceiling was already reached by length. This is the
  at-or-above branch of David's declared comparison frame.
- **Statement effect under v1** (line → reign-entry): pair +62.86,
  Lite +36.88.
- **Statement effect under OGSL** (line → reign-entry): pair +18.07,
  Lite +15.59.
- **Interaction:** strongly negative (sub-additive) — each lever's
  effect shrinks once the other is applied, because both run into the
  same uniqueness ceiling. Length and richness are substitutes at this
  dose, not complements: either one alone gets pair uniqueness into
  the 80–97% range; together they saturate at 100% and the factorial
  can no longer distinguish them at n=62.

Reading: the first count's failure was dose, as diagnosed — short
statements in a sparse table. Either lever repairs it on this corpus.
What this column does **not** show: that a rich *physical* table would
do the same. Catalogue order values (1–2,844, near-unique per sign)
are far richer than any wedge-derived table can be; the physical-table
question stays open and blocked, and the wedge-element cells stand as
the honest hole in the factorial.

## The 2×2 as it now stands

| Statement | v1 wedge count | OGSL-order (richness) | Wedge-element (physical) |
|---|---|---|---|
| Line (n=404) | 33.91% / 63.12% | 81.93% / 84.41% | blocked |
| Reign-entry (n=62) | 96.77% / 100% | 100% / 100% | blocked |

Pair / Lite uniqueness. All four richness/length cells measured;
physical column blocked, not substituted.

## Lean

`StewardCuneiformOGSL.lean`: 5 reign-entry OGSL Lite spots (entries 1,
14, 32, 53, 79) by `decide`, Lean 4.12.0, no sorry, `#print axioms`
none for all five, verified by running.

Files: `OGSL-DECLARATION.md`, `OGSL-RESULTS.md`, `ogsl-table.tsv`
(193 signs with value, source catalogue, occurrences),
`ogsl-counts.tsv` (per-statement pins, both cells),
`StewardCuneiformOGSL.lean`, `lean-toolchain`.

Mint still needs Talitha gate PASS + David's word + licence ruling on
the ETCSL CC BY-NC-SA note (see `SLICE-MANIFEST.md`).
