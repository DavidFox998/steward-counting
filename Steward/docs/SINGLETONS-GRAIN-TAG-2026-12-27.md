# Singletons grain-tag — 2026-12-27

David lock after dose (225) and angle (228): four separate
sub-declarations, not one class. Closure printed before building.

| unit | tag | canonical | factor | passing neighbor |
|---|---|---|---|---|
| Bq | activity | Bq | 1 | Ci = 37e9 Bq |
| osm | osmotic-amount | osm | 1 | osmol |
| [car_Au] | gold-fineness | [car_Au] | 1/24 | [car_m] mass, never merge |
| bit | information | bit | 1 | By = 8 bit |

Factor byte-identical in Measure, tag beside it. Within-tag
exact; collapse Bq->Hz/s-1, osm->mol, [car_Au]<->[car_m],
bit->1 fenced by name. Measure.lean untouched.

Expected declared in advance: internal 228 -> 232/236,
external frozen scorer 214/236 unchanged (scorer collapses
grain, pi-pattern). Remaining internal fails 4, scorer faults
only: [k], [G], ph, [LPF] — not ours to fix.

Wrong-if per singleton: neighbor flip (Ci/osmol/By/[car_m]),
[car_Au] merge, previous 228 regress, scorer units touched,
new dependent treated without ruling, tag dropped.
