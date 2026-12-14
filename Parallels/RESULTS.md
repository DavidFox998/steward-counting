# Samuel/Chronicles parallels — results

Declaration before counting (2026-12-13, David order). Source WLC via OSHB
morphhb `wlc/*.xml`, frozen 2026-12-13. WLC text public domain; OSHB
morphology CC BY 4.0 not used. SHA-256:
- 1Sam.xml `960432732c22286b82d80b6b25af8d10dc5f2e82a4e5e48b2e3a1b1eea17f3cb`
- 2Sam.xml `e7793e141ed94eadbd2dfb23936abbb4062e81a7dcd41114a6e36644f50b8333`
- 1Chr.xml `8b59992b6607c6ca0fc423813be8cc244f011c1da32bc8485c0c0f581a897ed4`
- 2Chr.xml `507294e8ca0fcf31ec25fe62fa24a7f2581f53116519bf08cfe96ff85e9c99fb`
- Ps.xml `f8ca52eb40aff5bbcc69f5d9a4e6a668d93a5756d616e233986fa6602abec334`

Unit: consonantal word token (niqqud/cantillation stripped, final forms
normalized), OSHB `<w>` segmentation. LCS = longest common subsequence
(keeps, in order, exact DP cross-checked transposed); drops = lenA−LCS;
adds = lenB−LCS; multiset = shared word identity ignoring order;
reorder = multiset−LCS; run = longest common contiguous run.
Prover limit: theorems about declared extracted data. Lean proves encoded
lengths, arithmetic, totals, ordering; LCS is script exact DP.
History reading is David's to make; counts state structure only.

| pair | A | B | lenA | lenB | LCS | keepsA | keepsB | drops | adds | multiset | reorder | run |
|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Saul death | 1Sam31 | 1Chr10 | 202 | 204 | 135 | 66.83% | 66.18% | 67 | 69 | 142 | 7 | 25 |
| Philistines | 2Sam5:17-25 | 1Chr14:8-17 | 126 | 134 | 72 | 57.14% | 53.73% | 54 | 62 | 76 | 4 | 8 |
| Nathan oracle | 2Sam7 | 1Chr17 | 461 | 408 | 295 | 63.99% | 72.3% | 166 | 113 | 317 | 22 | 14 |
| Wars summary | 2Sam8 | 1Chr18 | 262 | 244 | 169 | 64.5% | 69.26% | 93 | 75 | 175 | 6 | 17 |
| Ammon war | 2Sam10 | 1Chr19 | 315 | 319 | 198 | 62.86% | 62.07% | 117 | 121 | 222 | 24 | 12 |
| Census | 2Sam24 | 1Chr21 | 460 | 492 | 186 | 40.43% | 37.8% | 274 | 306 | 234 | 48 | 8 |
| Mighty men | 2Sam23:8-39 | 1Chr11:10-47 | 366 | 390 | 207 | 56.56% | 53.08% | 159 | 183 | 222 | 15 | 17 |
| Song (Psalm parallel, labelled) | 2Sam22 | Ps18 | 388 | 398 | 263 | 67.78% | 66.08% | 125 | 135 | 275 | 12 | 24 |

Totals: lenA 2580, lenB 2589, LCS 1525 (59.1% of A, 58.9% of B).
Findings as measured: Census (2Sam24/1Chr21) lowest keeps on A side,
proved in Lean (`census_lowest_keepsA`); Nathan oracle highest keeps on
Chronicles side (`nathan_highest_keepsB`). Song pair labelled Psalm
parallel, not Samuel/Chronicles. No pair is near-identity: highest keeps
72.3%. Reorder is small beside drops/adds in every pair except Census
(reorder 48) — divergence is mostly substitution/expansion, not shuffling.
