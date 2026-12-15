# Lord's Prayer B2 + M1 — 2026-12-15

Declarations locked before counting. No theology, no repair.
Lean v4.12.0 clean, no axioms (`#print axioms`: none on all printed
theorems), no sorry. Script second route exact.

## B2 — KJV Shift-Block Choice: PASS (all components correctly reported)

Frozen: G=[6,14,18,22,31,35,39,42,45,49,53,58],
N=[6,14,16,19,31,34,39,40,43,47,53,58],
K=[7,15,17,20,32,35,40,41,44,46,50,56], K thou=[15,17,20].

| Pair | Greek | NASB | KJV choice | OTHER (K strictly between) | Class |
|---|---|---|---|---|---|
| P1 | 18 | 16 | NEITHER | [17] | thou |
| P2 | 22 | 19 | NEITHER | [20] | thou |
| P3 | 35 | 34 | G | [] | us |
| P4 | 42 | 40 | N | [41] | us |
| P5 | 45 | 43 | NEITHER | [44] | us |
| P6 | 49 | 47 | NEITHER | [] | us |

- B2-2 counts: #G=1, #N=1, #BOTH=0, #NEITHER=4; sum 6. ✓
- B2-3 overlap avoidance: K ∩ O = [] where O=[6,14,31,39,53,58]. ✓
- B2-4 novel: K∖(G∪N)=[7,15,17,20,32,41,44,46,50,56], 10 positions;
  |K∩G|=1 ([35]), |K∩N|=1 ([40]), identities hold. ✓
- B2-5 by class: thou pairs P1,P2 both NEITHER (with OTHER 17,20 —
  KJV thou positions sitting between the pair sides); us pairs
  G, N, NEITHER, NEITHER. ✓
- B2-6 hinge: K split [4,0,8]; 31 ∉ K; ≠ [4,1,7]. ✓

Reading inside the counting only: KJV takes neither side in 4 of 6
shift pairs, and in three of those four it sits strictly between the
sides (17, 20, 44; also 41 between P4's sides). It picks Greek once
(P3) and NASB once (P4), avoids every shared anchor, and 10 of its
12 markers are novel positions. Why: dry-ground, not counted.

## M1 — Chant Recitation (M1-1..M1-4): PASS; M1-5 BLOCKED

Frozen transcription c93536ee (GregoBase CC0, festivus tone).
Threshold T=8 stated before M1-4 counting (prior motif threshold).

- M1-1 pitch set exactly {G,A}: A=82, G=22, total 104. PASS
- M1-2 intervals {0,+1,-1} whole steps (0/+2/−2 semitones):
  repeats 78, up 13, down 12; up = down+1 (opens G, closes A);
  no leaps. PASS
- M1-3 recitation: 26 runs, 13 A-runs (sum 82, mean 82/13≈6.31,
  max 21) alternating with 13 G-runs (sum 22, mean 22/13≈1.69,
  max 3). A is reciting tone; G is short inflection. PASS (report)
- M1-4 Genevan (script-measured): max shared interval run over all
  150 tunes = 6 (Psalms 15, 32, 49) < T=8. No motif match. PASS
- M1-5 text alignment: **BLOCKED** — note-to-text mapping and stratum
  not frozen. Not counted, not FAIL. No post-hoc alignment claimed.

Files: `Studies/LordsPrayerB2M1.lean`, `Studies/lords_prayer_b2_m1.py`.
