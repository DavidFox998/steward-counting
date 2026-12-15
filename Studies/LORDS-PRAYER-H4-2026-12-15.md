# Lord's Prayer H4 — permutation, thou/us geometry, KJV third stratum
2026-12-15. David pasted the three next tests; all three executed, declaration first.

## Declaration (locked before counting)
1. **Permutation rarity (Measured):** Greek G fixed. Draw uniform 12-subset
   without replacement from span 6..58 (53 positions), 100,000 draws, seed 1419.
   Events: hinge split [4,1,7]; overlap with G = 6 (cosine exactly 1/2 at
   norms 12); joint both. Analytic hypergeometric second route.
2. **Thou/us subvector cosines (kernel exact):** Greek vs NASB thou-class and
   us-class separately, frozen classification from H2.
3. **Third stratum KJV (public domain):** Matthew 6:9-13, word tokens
   lowercased, punctuation stripped, same marker rule (thou-class
   thy/thine/thou/thee/your/yours; us-class our/us/we/ours). Primary stratum
   without doxology, parallel to Greek/NASB-A; doxology stratum reported
   separately, never merged. No repair, no shifting positions to align strata.

## Results
### 1. Permutation — joint rarity ~1 in 556 (Measured + analytic)
- Hinge [4,1,7]: 4,231/100,000 = 4.231% (analytic 4.211%)
- Cosine exactly 1/2 (overlap 6): 1,544/100,000 = 1.544% (analytic 1.557%)
- **Joint: 180/100,000 = 0.180%** (analytic 477,433,026/266,783,135,710 = 0.179%)
- Note printed: joint exceeds product of marginals (0.066%) — hinge condition
  aligns regions with G's own distribution; dependence, not independence.

### 2. Thou/us geometry — the 1/2 is mostly us
- Thou: overlap [14], cosine exactly **1/3**
- Us: overlap [6,31,39,53,58], cosine exactly **5/9**
- Decomposition: total overlap 6 = thou 1 + us 5. Us subvectors are more
  aligned than the whole; thou subvectors less.

### 3. KJV — ratio PASS, geometry FAIL (printed)
- 58 words; markers [7,15,17,20,32,35,40,41,44,46,50,56], total 12
- Thou [15,17,20] (gaps 2,3, not arithmetic), us [7,32,35,40,41,44,46,50,56]
- **Ratio PASS:** us = 9 = 3*3, thou:us exactly 1:3, third stratum running
- **Hinge FAIL:** split [4,0,8], not [4,1,7]; position 31 is "give"
- **Span FAIL:** 7..56, not 6..58
- **Cosine FAIL:** overlap 1 with Greek ([35]), 1 with NASB ([40]);
  cosine exactly 1/12 each, not 1/2. H1 geometry does not extend to KJV
  under absolute positions — KJV's extra opening words shift the frame.
- Doxology stratum (separate): thine at 60 makes thou 4, us 9; ratio FAIL there.

## Verdict
Joint [4,1,7]+cosine-1/2 is rare under uniform placement (~0.18%), the
alignment lives mainly in the us-class, and the 1:3 ratio survives a third
stratum while absolute-position geometry does not. Fails beside passes.

Lean v4.12.0 clean, no axioms (#print axioms: none on all 12 theorems), no sorry.
Script second route exact; permutation labeled Measured.
Files: LordsPrayerH4.lean, lords_prayer_h4.py.
