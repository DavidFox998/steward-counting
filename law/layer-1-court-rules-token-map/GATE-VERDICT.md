# Gate verdict — Layer 1 token map (court rules)

**PASS — gated 2026-12-23 by Talitha.**

Return: `law-steward-tokenmap-layer1` package (zip SHA-256
`0e95cedef1ab273ddd2c8e02dd954faffa876eac27f6a3fa90a948d549571c75`,
5,513,779 bytes). Internal SHA256SUMS verify 123/123.

## What the gate checked

- **Independent reconstruction.** Talitha rebuilt the token map
  from the five gated v3 census files, following the stream
  definition in the token-map order (title+body+hist+note,
  positions 1-based, book order CrR, CrRLJ, ER, JuCR, RAP, RALJ,
  IRLJ, GR, Superior combined, Superior individual, District).
  The reconstruction is **identical** to the shipped
  `token-map-rules.json` (SHA-256 `53944068…`): 793 units,
  316,403 occurrences, 18,234 distinct tokens, the full index
  equal, and every unit's per-kind lengths asserted against the
  census counts.
- **Fresh build.** Built from the extracted package on the
  rented gate box (i7-14700KF, Lean v4.12.0, David's order
  2026-12-23): 104 targets, build completed successfully, 0
  errors. 69 warnings, all one deprecation in `Core.lean`
  (`List.get?_map` → `List.getElem?_map`); cosmetic, also in the
  shipped build log.
- **Own axiom audit.** Talitha's own audit run on the box
  (raised thread stack): **4,110 theorems, every one axiom-free**,
  and the output is **byte-identical** to the shipped
  `audit-axioms.out` (SHA-256
  `816afc69a2a7e4ff4fb57efcb4d423e13d72330f77a323d545f5361069ff70db`
  on both sides).
- **No shortcuts.** sorry 0, native_decide 0 in the sources.

## Gate figures (Layer 1 token map)

- 793 units · 316,403 occurrences · 18,234 distinct tokens
- 4,110 theorems, axiom-free

The court-rules layer now stands complete: the v3 regeneration
(3,336 axiom-free, gated 2026-12-22) and its token map (this
gate). Next token map in sequence is the Washington
constitution's, when its census's turn comes.
