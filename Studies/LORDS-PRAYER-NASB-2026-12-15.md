# Lord's Prayer — NASB 1995 stratum
2026-12-15, David's order: "Can we do NASB, I hate that thee and thou crap."
Declaration: Matthew 6:9-13 NASB 1995, verified from David's private
NASB95 module (Lockman 2021-06-15 data). Grain: word token, lowercased,
punctuation stripped. Two strata, never merged: (A) without bracketed
doxology, parallel to Greek study 37817d21; (B) with doxology as printed.
Small quoted set; NASB Copyright 1960-1995 The Lockman Foundation,
used by permission, all rights reserved. Full notice in the .lean file.

## Counts (kernel-proved, second route Python exact)
- Verse words [15,14,7,12,12] = 60 words, 231 letters (A); 73 with doxology (B).
- Greek comparison: [14,14,8,13,12] = 61 words, 281 letters.
- Seven petitions present: hallowed, come, done, give, forgive, lead, deliver.

## The architecture survives translation exactly
- your = 3 = Greek σου 3, all verses 9-10, zero in 11-13 (thou-half).
- our = 4 = ημων 4; us = 4 = ημιν 2 + ημας 2; we = 1 = ημεις 1.
  First-person plural 9 in both strata languages.
- as = 2 = ως 2 (will-as-in-heaven; forgive-as-we-forgive).
- heaven = 2. Bread verse shortest in both (NASB 7, Greek 8).
- Divergence printed: and = 2 (A) vs Greek και = 4; NASB drops the
  connective at will/forgive-as joints. With doxology and = 4 again.
- thee/thou/thy/thine = 0, proved. David's point, kernel-checked.
- Doxology stratum: yours once, kingdom second occurrence, closes amen;
  Greek stratum has no doxology (closes πονηρου / evil).

Lean v4.12.0 clean, no axioms (print axioms: none), no sorry.
