# Cuneiform K14 v2 — OGSL-order column: declaration

Written 2026-12-12 23:13 PST (2026-12-13 07:13 UTC), before counting.
Ordered by David 2026-12-12. Nothing in this file is edited after
counting; results go in `OGSL-RESULTS.md`, failures beside passes.

## What this measures — and what it does not

This column measures **richness, not physicality**. The table is a
modern catalogue order. It isolates the table-richness lever: how much
separation a rich value table adds, at line statements and at
reign-entry statements, on the same frozen sequences.

The physical-table question — wedge-element counts by orientation
class — **stays open and blocked**, exactly as printed in
`V2-DECLARATION.md` / `V2-RESULTS.md`: no reproducible derivation
exists yet (glyph forms merge wedges; head detection overcounts;
skeleton endpoints fork). OGSL-order does not close that question and
must not be read as closing it. The wedge-element cells remain blocked
in the factorial; this column stands beside the hole, not over it.

## Corpus, freeze, statements — unchanged

Same frozen slice as v1 and the v2 v1 column: Q000371, the Sumerian
king list (epsd2/literary, CC0; ETCSL CC BY-NC-SA tension already
flagged for Talitha's gate in `SLICE-MANIFEST.md`, restated not
re-litigated). Same sign sequences (`counted-rows.json` freeze). Same
404 counted lines. Same reign-entry segmentation as the v1 cell:
mechanical closure rule of `V2-DECLARATION.md` (entry closes on a
counted line ending in AK; entries containing v1-excluded lines
excluded whole and listed; trailing lines excluded), same 62 counted
entries. Numerals kept. Unit = sign. Reading order = ATF order.
Pins: pair (L, T), T = sum of values; Lite (L, S mod 1,000,003),
S = sum of position × value. Uniqueness % = share of statements whose
pin occurs exactly once, as in every prior cell.

## Table — declared rules

Value source: the frozen OSL sign list (`osl.asl`, CC0, same freeze as
the v1 inventory). Rules, applied in order, no hand adjustment:

- **R-OGSL-1 (primary).** A sign carrying an MZL number in the frozen
  OSL takes that number as its value. MZL = R. Borger,
  *Mesopotamisches Zeichenlexikon* catalogue order — modern catalogue
  order, not tradition, not physical.
- **R-OGSL-2 (compounds).** A compound sign `|...|` carrying no MZL
  number of its own takes the sum of its component values, components
  split on `.` `&` `×` `%` with `@x` variant marks stripped, each
  component valued by these same rules recursively.
- **R-OGSL-3 (fallback catalogue).** A plain sign carrying no MZL
  number takes its ABZL number from the same frozen OSL (C.
  Mittermayer, *Altbabylonische Zeichenliste* — likewise modern
  catalogue order, declared as fallback). If it carries no ABZL
  number either, it takes its RSP number from the same frozen OSL,
  declared as second fallback.

Every sign's value and its source catalogue are printed in
`ogsl-table.tsv`. Coverage — how many of the slice signs take each
rule, by sign count and by occurrence — is reported in the results.
No sign is dropped, no line or entry is excluded for table reasons:
the fallback chain exists precisely so both cells keep the v1 cells'
n (404 lines, 62 entries) and the comparison stays clean. That is a
declared trade: a small number of values come from fallback catalogues
whose numbering is not commensurate with MZL, and that incommensurability
is part of what the measurement includes, printed per sign.

## Predictions — declared before counting

- **Reign-entry × OGSL** (David's band, verbatim): pair **95–100%**,
  Lite **98–100%**. Richer values on already-long statements should
  push pair to near-ceiling, Lite to ceiling.
- **Line × OGSL** (no band from David; declared here before counting):
  pair **70–85%**, Lite **80–90%**. Attribution, stated plainly: this
  band comes from tonight's rank-value simulation on the frozen
  sequences (pair 79.7%, Lite 84.16%, `ANALYSIS-2026-12-12.md`), widened
  to allow for catalogue order differing from occurrence rank.

Comparison frame, declared with the bands: the v1 cells stay frozen
beside these — Line × v1 pair 33.91% / Lite 63.12%; Reign-entry × v1
pair 96.77% / Lite 100%. If Reign-entry × OGSL lands at or above the
v1 cell, richness adds little on top of length at n=62. If it lands
below, that is informative too — catalogue order is not automatically
better than physical count. Table effect at line level, table effect
at reign level, statement effect under OGSL, and the interaction are
all reported from the four measured cells.

## Lean

~5 reign-entry OGSL Lite spot pins recomputed by `decide`, Lean
4.12.0, no sorry, `#print axioms` none.

Mint still needs Talitha gate PASS + David's word + licence ruling on
the ETCSL note.
