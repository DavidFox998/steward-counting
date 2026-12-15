# Lord's Prayer H3 — Symmetry (locked declaration, run 2026-12-15)

Frozen vectors (H1 f397b223): Greek [6,14,18,22,31,35,39,42,45,49,53,58],
NASB [6,14,16,19,31,34,39,40,43,47,53,58]. Classification (H2 99be8000):
Greek thou [14,18,22], NASB thou [14,16,19]. No theology, no repair.
Lean v4.12.0 clean, no axioms (`#print axioms`: none, all 12 theorems), no sorry.
Second route: `lords_prayer_h3.py`, exact agreement.

| Component | Greek | NASB | Verdict |
|---|---|---|---|
| H3-1 Mirror-32 (x'=64−x) | M=4, hits [6,22,42,58], pairs 6↔58, 22↔42 | M=2, hits [6,58], pair 6↔58 | REPORT — full symmetry would be 12; asymmetry |
| H3-2 Mirror-31 (x'=62−x) | M=1, hits [31] self only | M=3, hits [19,31,43], pair 19↔43 + self | REPORT — hinge is a split, not a mirror |
| H3-3 Left-right | [4,1,7] | [4,1,7] | REPORT — 4≠7 both; asymmetry identical across strata |
| H3-4 Thou mirror into us | m32 [50,46,42] ∩ us = [42]; m31 [48,44,40] ∩ us = [] | m32 [50,48,45] ∩ us = []; m31 [48,46,43] ∩ us = [43] | REPORT — one landing each, different centers |
| H3-5 Complement cosine | norms² 41, 41; inner 35; cosine exactly 35/41 ≈ 0.854; distance² 12; identity 41+41−70=12 holds | (same pair) | REPORT — complements far more aligned than markers (1/2) |
| H3-6 Gap palindrome | [8,4,4,9,4,4,3,3,4,4,5] NO, first mismatch idx0: 8 vs 5 | [8,2,3,12,3,5,1,3,4,6,5] NO, first mismatch idx0: 8 vs 5 | REPORT — neither palindromic |

**JOINT H3: PASS** — all six components correctly reported under the lock.
Asymmetry is the measurement: no full mirror at either center in either
stratum, left sparse / right dense identically, gaps non-palindromic.
The one cross-stratum symmetry is the asymmetry itself being identical
([4,1,7], first gap 8, last gap 5, complement distance² = marker distance² = 12).

Dry-ground: why mirror fails, why left is sparse, intent/coincidence,
theology — assigned to neither side, per declaration.
