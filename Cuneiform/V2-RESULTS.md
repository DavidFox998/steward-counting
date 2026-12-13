# Cuneiform K14 v2 — factorial results

Declaration: `V2-DECLARATION.md`, written 2026-12-12 23:07 PST before
counting, unedited since. Counted two ways (sequence count and
independent recount from `reign-entries.tsv`), exact agreement.
Licence restated: epsd2/literary CC0; ETCSL CC BY-NC-SA tension flagged
for Talitha's gate; mint needs Talitha gate PASS + David's word +
licence ruling.

## The four cells

| Statement | Table | n | Pair unique (predicted) | Lite unique (predicted) | Verdict |
|---|---|---|---|---|---|
| Line | v1 wedge count | 404 | 33.91% (33.91% restated) | 63.12% (63.12% restated) | REPRODUCED EXACTLY |
| Reign-entry | v1 wedge count | 62 | 96.77% (75–90%) | 100% (95–100%) | Pair FAIL — overshoot above band; Lite PASS |
| Line | Wedge-element | — | — (70–85%) | — (80–90%) | BLOCKED, not counted |
| Reign-entry | Wedge-element | — | — (85–97%) | — (97–100%) | BLOCKED, not counted |

Details: Line × v1 distinct pair 221, max class 13; distinct Lite 307,
max class 9 — identical to v1, freeze intact. Reign-entry × v1
distinct pair 61 of 62, max class 2 (the single collision: entries 60
and 74, lines 323 and 375, pair pin (9, 18)); distinct Lite 62 of 62,
max class 1 — every entry separates under Lite.

## Segmentation accounting

79 entries closed by the AK rule over 435 lines; 62 counted, 17
excluded whole for containing v1-excluded lines (each listed with
reasons in `reign-entries.tsv`); 16 trailing lines after the final
closure excluded as non-entry. Counted entries: median 2 lines,
median L 19, mean L 32.7, L range 7–181. The rule sometimes spans
dynasty summaries and multi-reign stretches where no AK closure falls,
so some entries are far longer than one reign; that is the declared
rule operating, not judgment, and it is part of why separation
overshot the band.

## Main effects and interaction — what can and cannot be said

- **Statement lever (v1 column):** pair +62.86 points (33.91 → 96.77),
  Lite +36.88 points (63.12 → 100). The lever is decisive, but the
  effect is confounded two ways, stated plainly: n falls 404 → 62
  (occupancy alone raises uniqueness), and entry length varies widely
  (L 7–181) where the prediction assumed ~3-line statements. The pair
  prediction band missed high for those reasons; printed as FAIL, not
  claimed as a pass.
- **Table lever:** not estimable. The wedge-element derivation could
  not be made reproducible from openly available sources (evidence in
  `V2-DECLARATION.md`): the font's bold forms merge wedges into blobs,
  head detection overcounts (LUGAL 26, MU 16), skeleton endpoints fork
  inside single wedges (DIŠ 3), Gottstein is PDF-only, tce-cuneiform
  has no clean fetch/licence and ~140-sign coverage.
- **Interaction:** not estimable until the table lever exists. No
  estimate is offered in its place.

## Proposed next step, for David's ruling

OGSL-order table (MZL catalogue number from the frozen OSL, CC0,
declared as catalogue order, not physical) as the table lever, with
its own prediction band declared before counting. That changes the
lever's meaning from physicality to table richness; David rules, the
builder does not assume. The wedge-element bands above stand for the
day a reproducible derivation exists (e.g. an openly licensed traced
wedge dataset at full inventory coverage).

## Lean

`StewardCuneiformV2.lean`: five reign-entry Lite spot pins (entries 1,
14, 28, 55, 79) recomputed by `decide`, Lean 4.12.0, no sorry,
`#print axioms` = does not depend on any axioms for all five. Verified
by running.
