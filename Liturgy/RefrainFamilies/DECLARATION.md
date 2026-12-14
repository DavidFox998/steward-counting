# Declaration — Refrain families, near-duplicate verse stratum (2026-12-13 23:17 PST, David order)
Declared BEFORE measurement.
- Source: WLC freeze f8ca52eb, consonantal maqqef-split tokens as in
  superscriptions-work/verses.json (same grain as DuplicatesSelah, audit c0c99561).
  MT verse numbering. All 2,527 verses; verses with >=4 tokens eligible.
- Exact stratum (separate, never merged): identical token sequence.
  Known prior: 9 cross-psalm classes >=4 tokens.
- Near stratum: pair of distinct verses, NOT exact-identical, with
  Dice similarity 2*LCS/(lenA+lenB) >= 0.70 and LCS >= 4 tokens.
  LCS = longest common subsequence of token sequences (order-sensitive).
- Families: connected components of the near graph (edges = near pairs).
  Exact-identical verses are NOT linked by exactness in this graph;
  a family may still contain exact twins if each links near to others —
  such exact pairs inside families are flagged, not counted as near edges.
- Within-psalm and cross-psalm pairs both eligible (refrains live both ways);
  each family labelled by span: within-only / cross-psalm.
- Prover limit: LCS/components script-computed from declared extraction;
  Lean checks encoded counts, family sizes, arithmetic. Lean does not
  re-derive extraction or LCS.
- Reading limit: near-duplication is a measured relation, not proof of
  liturgical refrain intent; families are candidates, tradition labels separate.
