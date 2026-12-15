# Lord's Prayer B1 — Boundary theorem
2026-12-15. Declaration locked before counting. KJV vector frozen from H4
(08b0b8c4) before B1 counting, no re-freezing:
K = [7,15,17,20,32,35,40,41,44,46,50,56], Kthou = [15,17,20],
Kus = [7,32,35,40,41,44,46,50,56].
Greek G = [6,14,18,22,31,35,39,42,45,49,53,58];
NASB N = [6,14,16,19,31,34,39,40,43,47,53,58].
No theology, no repair, no re-classification.

## Claim
Ratio is translation-stable; absolute-position geometry is pair-specific
to Greek–NASB; the Greek–NASB cosine 1/2 is us-driven. All components
must hold or B1 FAILS. No tolerance on cosines.

## Results
| Component | Observed | Expected | Verdict |
|---|---|---|---|
| B1-1 Ratio | G, N, K each 3 thou / 9 us / 12 total, us = 3·thou | 1:3 all three | PASS |
| B1-2a G–N geometry | norms² 12,12; overlap [6,14,31,39,53,58] = 6; cosine 1/2 exact; distance² 12; hinge [4,1,7] both | H1 holds | PASS |
| B1-2b G–K geometry | sole overlap [35]; cosine 1/12 exact; distance² 22; KJV hinge [4,0,8] | H1 fails as stated | PASS (fail in declared direction) |
| B1-2c N–K geometry | sole overlap [40]; cosine 1/12 exact; distance² 22; KJV hinge [4,0,8] | H1 fails | PASS (fail in declared direction) |
| B1-3 Us-driven | thou cosine 1/3, total 1/2, us cosine 5/9; 5/9 > 1/2 > 1/3; overlaps 1 + 5 = 6 | ordering + additive | PASS |

**JOINT B1: PASS — all components.**

## Sole overlaps, reported not interpreted
Greek–KJV share exactly position **35**; NASB–KJV share exactly position
**40**. Neither is the hinge (31) nor an endpoint (6/58); both are
interior us-class positions. Even the hinge anchor does not generalize
to KJV under absolute positions.

## Boundary stated
Generalizes: thou:us = 1:3, three strata running.
Does not generalize: hinge [4,1,7], overlap 6, cosine 1/2 — Greek–NASB
pair-specific. Permutation context from H4 stands beside this: joint
[4,1,7] + cosine 1/2 ≈ 1 in 556 under uniform placement — suggestive,
not probative.

Dry-ground: why ratio generalizes but geometry does not; whether a
fourth stratum restores geometry or breaks ratio; any theological
reading. None counted.

Lean v4.12.0 clean, no axioms (#print axioms: none on all 5 theorems),
no sorry. Script second route exact (fractions, no floats in verdicts).
Files: LordsPrayerB1.lean, lords_prayer_b1.py.
