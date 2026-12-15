# Lord's Prayer — H2 Thou-Subvector + Shift Block

Declaration LOCKED (David, 2026-12-15), executed exactly.
Re-derived from frozen provenance token lists — Greek Matt 6:9-13
(`37817d21`), NASB95 without doxology (`1a94ff45`, Lockman notice
there). Frozen classification: Greek thou={σου},
us={ημων,ημιν,ημας,ημεις}; NASB thou={your}, us={our,us,we}.
No re-classifying, no re-pairing. Kernel: `LordsPrayerH2.lean`,
Lean v4.12.0 clean, no axioms (`#print axioms`: none), no sorry.
Second route: `lords_prayer_h2.py`, exact agreement.

Classification, re-derived from tokens:
- Greek thou = [14,18,22]; Greek us = [6,31,35,39,42,45,49,53,58]
- NASB thou = [14,16,19]; NASB us = [6,31,34,39,40,43,47,53,58]

## H2 verdict table

| Component | Greek | NASB | Observed | Verdict |
|---|---|---|---|---|
| H2-1 Greek thou | [14,18,22] step 4 | — | exact | PASS |
| H2-2 NASB thou | — | [14,16,19], size 3, subset of n | gaps 2,3 | arithmetic FAIL (printed) |
| H2-3 thou overlap | [14,18,22] | [14,16,19] | [14] sole common | REPORT |
| H2-4 shift differences | only [18,22,35,42,45,49] | only [16,19,34,40,43,47] | [2,3,1,2,2,2] | REPORT |
| H2-5 shift by class | thou [18,22], us [35,42,45,49] | thou [16,19], us [34,40,43,47] | thou diffs [2,3], us diffs [1,2,2,2] | REPORT |
| H2-6 overlap gaps | overlap [6,14,31,39,53,58] | same | gaps [8,17,8,14,5], 8 repeats once, no other repeat | REPORT |

**JOINT H2: PASS** (H2-1 PASS + H2-2..H2-6 correctly reported),
with NASB-thou arithmetic FAIL printed beside it, not under it.

Reading, inside the counting only: the shift lives in BOTH
classes — thou pairs differ by 2,3 and us pairs by 1,2,2,2 —
and class is preserved in all six sorted-order pairs
(thou pairs with thou, us with us). Not uniform: [2,3,1,2,2,2].
Greek thou arithmetic step 4 vs NASB thou gaps 2,3 is the clean
separation under one frozen rule. Dry-ground bin unchanged:
meaning, intent, theology, 8-repeat significance not counted.
