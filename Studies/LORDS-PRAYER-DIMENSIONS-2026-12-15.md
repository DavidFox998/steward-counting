# Lord's Prayer — dimensional analysis
2026-12-15, David's order: "run some tests, look for constants, dimensional analysis."
Builds on Greek 37817d21 + NASB95 1a94ff45. Strata never merged.

## Declaration before measuring
- D1 position: word index 1..N. Grain: word token.
- D2 scale: box size s in {1,2,4,8,16,32} words, origin word 1.
- D3 person axis: thou-markers (σου / your, 3) vs us-markers
  (ημων ημιν ημας ημεις / our us we, 9); marker set = 12.
- D4 petition axis: seven petition verbs, tradition-labeled.
- Kernel (LordsPrayerDimensions.lean, Lean v4.12.0, no axiom,
  no sorry) proves exact integer counts. Slopes, entropy,
  correlations are script-measured (lords_prayer_dimensions.py,
  seed 1419, 2000 shuffles), labeled Measured, not Proved.

## Constants found (kernel-proved)
- Marker span identical both strata: first marker word 6,
  last word 58, span 52 over 11 gaps, mean gap 52/11 both.
- Coarse box counts identical s>=8: [8,4,2] both strata.
  Full: Greek [12,12,12,8,4,2], NASB [12,11,10,8,4,2].
- Thou:us exactly 1:3 both. NASB marker density exactly 1/5
  (12/60); Greek 12/61.
- Greek thou positions 14,18,22 exactly arithmetic step 4.
  FAIL printed: NASB thou 14,16,19 is not arithmetic.
- Greek first three petitions 11,15,19 arithmetic step 4.
- Last two petition positions identical: 52,57 both.
- Hinge: word 31 is a us-marker in both strata.
- Centers of mass (sums): Greek thou 54 (mean 18), us 358
  (mean 39.78); NASB thou 49 (mean 16.33), us 351 (mean 39).
  Separation/N: Greek 0.357, NASB 0.378 (Measured).

## Dimension (Measured)
- Box-counting slope log N(s) vs log(1/s), s=1..32:
  Greek D=0.522, NASB D=0.504.
- Shuffle control (12 random positions, 2000 seeds):
  mean D=0.380 both, p95=0.405. Observed exceeds 1999/2000
  Greek shuffles, 1998/2000 NASB. Markers are more
  coarse-scale concentrated than random placement.
- Scale sensitivity printed: s=1..8 slope only 0.175/0.189
  (saturation: markers rarely share small boxes);
  s=2..32 slope 0.675/0.624. No single clean fractal
  dimension over all scales — FAIL for pure self-similarity,
  pass for coarse-scale concentration vs shuffle.

## Other measured quantities
- Mean word length: Greek 281/61=4.607 letters, NASB
  231/60=3.850; ratio 1.197.
- Types/hapax: Greek 46 types, 36 hapax, TTR 0.754;
  NASB 44, 34, 0.733. Entropy 5.361 vs 5.282 bits/word.
- Word-length vs position correlation near zero:
  Greek r=0.039, NASB r=0.095. No length drift. FAIL for
  any length-gradient claim.
- Window TTR decays with scale both strata
  (s=5: 0.983/0.982; s=30: 0.790/0.814), near-identical
  at small scale, diverging at large.
