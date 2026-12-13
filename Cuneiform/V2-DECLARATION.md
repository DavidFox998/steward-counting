# Cuneiform K14 v2 — declaration of the 2×2 factorial

Written 2026-12-12 23:07 PST, before any v2 counting. Ordered by David
2026-12-12: declared 2×2 factorial on the same frozen sequences —
statement (line vs reign-entry) × table (v1 wedge count vs wedge-element
table) — each lever's main effect and the interaction, predictions
written before counting. Nothing in this file is edited after counting;
results go in `V2-RESULTS.md`.

Corpus and licence, restated from v1 (see `SLICE-MANIFEST.md`): Q000371
"The Sumerian king list" (ETCSL 2.1.1), Oracc project epsd2/literary,
"This data is released under the CC0 license", release timestamp
2021-12-21T02:52:54, taken from the Internet Archive snapshot of the
official release. The ETCSL CC BY-NC-SA tension remains flagged for
Talitha's gate; mint needs Talitha gate PASS + David's word + licence
ruling. Unit = sign. Numerals KEPT (dropping them measured worse in v1
analysis: pair 30.94%). v1 wedge-count table retained untouched as
stratum 1; no hand-repair of AN, KI, or any sign.

## Prediction bands (David's, verbatim, declared before counting)

| Statement | Table | Predicted pair | Predicted Lite |
|---|---|---|---|
| Line | v1 wedge count | 33.91% measured, restated | 63.12% measured, restated |
| Reign-entry | v1 wedge count | 75–90% | 95–100% |
| Line | Wedge-element table | 70–85% | 80–90% |
| Reign-entry | Wedge-element table | 85–97% | 97–100% |

Pins as always: pair (L, T), T = Σ values; Lite (L, S mod 1,000,003),
S = Σ position × value. Uniqueness = share of statements whose pin
occurs exactly once. Counted two ways, exact agreement required.

## Reign-entry boundary rule (mechanical, no per-entry judgment)

Segmentation runs over all 435 lines of the frozen slice in edition
order.

- A **closure line** is a v1-counted line whose final sign is AK (the
  reign/dynasty closure formula: MU … NI AK, MU … TUM AK, and the three
  counted AK-final variants without MU).
- An **entry** is the maximal run of lines after the previous closure
  line, up to and including the next closure line. Lines before the
  first closure belong to the first entry (prologue and first reign
  together; declared, not split by judgment).
- An entry containing any v1-excluded line (unknown sign / ellipsis /
  unresolved reading, 31 lines) is **excluded whole** and listed with
  its line refs and the poisoning line(s). No partial entries counted.
- Lines after the final closure line form a trailing block: not an
  entry, excluded, listed.
- City headings, dynasty summaries (ŠU LAGAB … LUGAL, MU BI … MU TUM
  AK), and name lines attach to whatever entry the rule puts them in.
  The rule does not know what a king is; it knows where AK falls.

## Wedge-element table — derivation rule attempted, and its failure

Declared intent: counts by element class (vertical / horizontal /
diagonal / Winkelhaken) per sign, combined under one declared formula,
derived reproducibly from a named source, covering the 196 slice signs
(compounds as component sums, as v1).

Sources examined before counting, 2026-12-12:

1. **Noto Sans Cuneiform glyph geometry** (SIL OFL 1.1, the v1 source).
   The font's Neo-Assyrian forms are bold display shapes: wedges merge
   into solid blobs (KI rasterizes as one blob; AN as one contour).
   Two reproducible geometric derivations were prototyped and both
   fail honestly:
   - Distance-transform wedge-head detection (local maxima of the ink
     distance transform, greedy non-maximum suppression): AN 9 heads,
     but LUGAL 26, MU 16, DIŠ 2, U 2 — overcounting that grows with
     sign size, because merged wedge masses create spurious maxima.
   - Skeleton endpoint counting (Zhang–Suen thinning): DIŠ 3 endpoints
     for one wedge, U 2, AN 12, LUGAL 23 — wedge heads are wide
     triangles, so skeletons fork inside single wedges.
   Tuning thresholds until AN ≈ 8 and DIŠ = 1 would be fitting to
   expected answers, not derivation. Rejected.
2. **Gottstein spotlight system** (wedge-element classification of Neo-
   and Middle Assyrian signs): published as PDF only; no openly
   machine-readable per-sign element counts obtainable.
3. **tce-cuneiform traced wedge lists** (~140 signs fitted wedge by
   wedge from the same font): no clean fetchable repository or stated
   licence for the traced data; coverage below the 196 slice signs in
   any case.
4. **OSL** (frozen, CC0): carries catalogue numbers (MZL/Borger and
   others), not element counts.

**Declared outcome:** the wedge-element derivation cannot be made
reproducible from openly available sources tonight. Per David's
discipline, no different table is substituted silently. The two
wedge-element cells are **blocked, not counted**; their prediction
bands stand above for the day a reproducible derivation exists.

**Proposed substitute, for David's ruling only — not counted:**
OGSL-order table (MZL catalogue number from the frozen OSL, CC0,
declared as catalogue order, not physical). It would need its own
declared prediction band before counting. The factorial's table lever
would then measure table richness, not physicality; that change of
meaning is David's to rule, not the builder's to assume.

## What will be counted under this declaration

- Line × v1: recount on the frozen sequences; must reproduce pair
  33.91%, Lite 63.12% exactly, or the freeze is broken and everything
  stops.
- Reign-entry × v1: counted under the boundary rule above; prediction
  pair 75–90%, Lite 95–100%.
- Line × wedge-element and Reign-entry × wedge-element: blocked as
  declared above; reported as blocked with this evidence, never
  estimated.
- Main effect of the statement lever estimable from the v1 column;
  table main effect and interaction not estimable until the table
  lever exists. Stated plainly in results.
