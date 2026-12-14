# Genevan tune motif families

David order 2026-12-13 23:17 PST. Declaration fixed before measurement:
interval grain (successive midi differences), rhythm excluded, all 11,175
pairs over the declared 150 tunes (`StewardPsalterKernel.lean` 3f837533,
Psalm 23 KLCCL canonical). Strata separate, never merged. Lean v4.12.0
builds clean, no axiom, no sorry. Prover limit: Lean proves counts over
script-extracted tables; `motifs.py` reproduces from the kernel file.
Motif sharing is not claimed as borrowing or intent.

## Strata
- **Identity:** 29 pairs (the 20 contrafactum classes).
- **Near-identity** (not identical, interval LCS ≥ 90% of shorter): 10 pairs.
  It splits honestly in two:
  - *Contiguous containment:* 66 contains the whole 98/118 interval sequence
    contiguously (67/67); 30 and 76 share a 46-interval contiguous run with
    139 (46 of 49). These are tune-within-tune.
  - *Subsequence-only:* 19/81, 36/81, 68/81, 61/66, 66/81, 66/101 — a short
    tune's intervals appear scattered through a long one (longest contiguous
    run only 4–6). Length disparity drives this; not near-identity in any
    musical sense, printed as its own substratum.
- **Motif pieces** (neither above, longest common contiguous interval
  substring ≥ 8): 266 pairs. Distribution of longest run over non-identity
  pairs peaks at 4–5; ≥8 is the tail (266), ≥10 only 25 pairs, ≥12 only 7
  (incl. the containment pairs), longest pure motif **101/123, 14 intervals**,
  then 52/133 (13), 35/42, 41/149, 49/56 (12).

## Families (connected components, motif graph)
- **≥8: percolates.** One family of 124, one pair [105,126], 24 isolated.
  Eight shared intervals is common coin in this book; the graph is one web.
  Several "isolated" psalms (31/71, 33/67, 74/116, 78/90, 100/131/142) are
  identity-class members whose links are identity, excluded from this graph
  by declaration.
- **≥10: 12 families, 36 members** — the informative stratum:
  [30,58,61,76,81,83,139,147], [15,41,143,149], [20,35,42,146],
  [32,36,68], [101,119,123], [26,107], [27,57], [29,84], [49,56],
  [52,133], [88,148], [104,115].
- **≥12: 5 pairs** — [35,42], [41,149], [49,56], [52,133], [101,123].

## Motif census
- 6-grams: 4,767 distinct, 1,552 carried by ≥2 psalms. Commonest
  [2,2,1,-1,-2,-2] in 25 psalms — a stock cadential figure.
- 8-grams: 5,891 distinct, 1,170 shared. Commonest in 6 psalms
  (24,62,75,81,95,111 — includes identity class 24/62/95/111).

Reading, labeled: prediction held — motif pieces common, true near-identity
rare and mostly containment. The Genevan book is woven from shared pieces
below the contrafactum level; at 8 intervals almost everything connects,
at 10 the families stand out.
