# Lord's Prayer — H1 Hilbert Geometry Theorem

Declaration LOCKED as written (David, 2026-12-15), executed exactly.
Re-derived from frozen provenance token lists — Greek Matt 6:9–13
(`37817d21`), NASB95 without doxology (`1a94ff45`, Lockman notice
there) — NOT from S1 printed values. Marker rule frozen: Greek
thou={σου}, us={ημων,ημιν,ημας,ημεις}; NASB thou={your},
us={our,us,we}. Vectors g,n in R^53 over span positions 6..58,
1-indexed word positions. All five components or H1 FAILS.
Cosine exact 1/2, no tolerance. Kernel: `LordsPrayerH1.lean`,
Lean v4.12.0 clean, no axioms (`#print axioms`: none), no sorry.
No theology, no repair.

Position lists, re-derived from tokens (second route: script):
- Greek g = [6,14,18,22,31,35,39,42,45,49,53,58]
- NASB  n = [6,14,16,19,31,34,39,40,43,47,53,58]
- Overlap = [6,14,31,39,53,58]

## H1 verdict — all-or-fail

| Component | Expected | Observed | Verdict |
|---|---|---|---|
| H1-1 norms² | 12, 12 | 12, 12 | PASS |
| H1-2 inner product | 6 | 6 | PASS |
| H1-3 cosine | exactly 1/2 | 6/√(12·12)=6/12=1/2 | PASS |
| H1-4 distance² | 12 | 12 (6 Greek-only + 6 NASB-only) | PASS |
| H1-5 hinge projection | [4,1,7] both | Greek [4,1,7], NASB [4,1,7] | PASS |

**H1 JOINT VERDICT: PASS (5/5).** Cosine 1/2 = 60° separation;
identity 12+12−2·6=12 holds as a consequence, not an input.

## One-flip stability (declared: toggle one coordinate of g in span 6..58)

53 flips, cosine distribution (exact forms, decimals Measured):
- Remove an overlap marker (6 flips): 5/√132 ≈ 0.435 — outside [0.45,0.55]
- Remove a Greek-only marker (6): 6/√132 ≈ 0.522 — inside
- Add a NASB-only position (6): 7/√156 ≈ 0.560 — outside
- Add a neither position (35): 6/√156 ≈ 0.480 — inside

**41/53 flips stay in [0.45,0.55]; 12/53 leave it.** Reading:
exact 1/2 is real but not robust to overlap-touching flips —
fragile at the shared coordinates, stable elsewhere. Printed
beside the PASS, not under it.

Dry-ground bin unchanged: meaning, intent, theology not counted.
