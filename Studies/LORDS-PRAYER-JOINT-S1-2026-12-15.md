# Lord's Prayer — Joint Hinge+Ratio+Span Theorem + Scan S1

Declaration locked as written (David, 2026-12-15), executed exactly.
Frozen provenance: Greek Matt 6:9–13 (`37817d21`), NASB95 without
doxology (`1a94ff45`), marker rule as previously counted (`4ac70ae7`).
No theology, no repair, no re-interpretation. Kernel exact integers
(`LordsPrayerJointS1.lean`, Lean v4.12.0, no axioms, no sorry);
phi/pi tolerance checks script-measured, labeled Measured.
Greek marks [6,14,18,22,31,35,39,42,45,49,53,58];
NASB marks [6,14,16,19,31,34,39,40,43,47,53,58].
Box [8,4,2] = coarse box counts at scales s=8,16,32 (prior frozen meaning).

## Joint theorem — 8/8 PASS

| Check | Greek | NASB | Verdict |
|---|---|---|---|
| H hinge pos31 us-marker | PASS | PASS | PASS |
| R ratio U=3T (9=3·3) | PASS | PASS | PASS |
| S span first 6 last 58 | PASS | PASS | PASS |
| Box [8,4,2] | PASS | PASS | PASS |

**JOINT VERDICT: PASS (8/8).**

## S1 scan — hits and misses side by side

| Check | Stratum | Observed | Band | Verdict |
|---|---|---|---|---|
| F1 fib positions | Greek | [] | exact | MISS |
| F1 fib positions | NASB | [34] | exact | HIT |
| F2 fib gaps | Greek | gaps [8,4,4,9,4,4,3,3,4,4,5], fib [8,3,3,5] | exact | HIT (partial) |
| F2 fib gaps | NASB | gaps [8,2,3,12,3,5,1,3,4,6,5], fib [8,2,3,3,5,1,3,5] | exact | HIT (partial) |
| F3 T/U/total fib | both | T=3 fib, U=9 no, total=12 no | exact | HIT T only |
| F4 6/31/58/53 fib | — | none (55≠58) | exact | MISS |
| P1 left/right of 31 | both | 4/7=0.571 | \|r−φ\|<0.01 | MISS |
| P2 span/hinge 53/31 | — | 1.710, diff 0.092 | <0.01 | MISS |
| P3 hinge/left-length | — | 31/25=1.24 (31/26=1.19) | <0.01 | MISS |
| P4 box ratios | — | 2, 2, 4 | <0.01 | MISS |
| P5 U/T | both | 3 | <0.01 | MISS |
| PI1 ratios near π | both | U/T diff 0.142, others farther | <0.01 | MISS |
| PI2 exact 7 to pair 22 | — | 7 petitions; 22 Greek thou | exact 7 | HIT (existence only) |
| PI3 subsequence 3,1,4,1,5,9 | both | absent (positions and digit stream) | exact | MISS |
| N1 prime positions | Greek | [31,53] | exact | HIT |
| N1 prime positions | NASB | [19,31,43,47,53] | exact | HIT |
| N2 triangular | Greek | [6,45] | exact | HIT |
| N2 triangular | NASB | [6] | exact | HIT |
| N3 squares | Greek | [49] | exact | HIT |
| N3 squares | NASB | [16] | exact | HIT |
| N4 31 prime, 6 triangular | — | both true | exact | HIT |
| H1 norms² | both | 12, 12 | value | VALUE |
| H2 inner product | — | 6, overlap [6,14,31,39,53,58] | value | VALUE |
| H3 cosine | — | 6/12 = 0.500 exactly | value | VALUE |
| H4 distance² | — | 12 | value | VALUE |
| H5 thou⊥us | both | 0 | exactly 0 | PASS |
| H6 hinge projection norms² | both | left 4, at 31: 1, right 7 | value | VALUE |

Phi: all MISS. Pi: MISS except PI2 existence. Fibonacci: NASB 34 and
gap hits, Greek position MISS, F4 MISS. Hilbert: cosine exactly 1/2,
distance² 12, hinge split 4/1/7 identical both strata.
Dry-ground bin unchanged: meaning, intent, theology not counted.
