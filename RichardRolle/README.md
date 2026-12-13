# Richard Rolle — steward-counting kernel

Steward counting is an exhibition of machinery from a P vs NP problem, not a
solution claimed. The saints' writings belong to everyone.

## Freeze provenance
- Works: *The Fire of Love* + *The Mending of Life*, Richard Misyn's 1435/1434
  translation modernized by Geraldine Comper, Methuen & Co., London; first
  published 2 April 1914, second edition 1920 (title page in source).
- Source: CCEL text cache https://ccel.org/ccel/r/rolle/fire/cache/fire.txt
  (text cache used, PDF fallback not needed), downloaded 2026-12-13.
- Frozen copy (work dir, not staged): ~/workspace/saints-tail-work/RichardRolle/fire.txt
  — 494,959 bytes, SHA-256 95a180ddecc767dd1efe913a98b36e39cb1ea4912e89816b6273a153a585bcdd.
- PD basis: 1914 edition, pre-1931 (US public domain); CCEL header:
  "Rights: Public Domain". Underhill introduction and editorial notes excluded.
- Declaration before counting: DECLARATION.md (2026-12-13).

## Results (statement = numbered chapter; works never merged)
| Stratum | n | Pair distinct / uniq% / max class | Lite distinct / uniq% / max class | Band |
|---|---|---|---|---|
| Fire of Love (Book I 30 + Book II 12) | 42 | 42 / 100.00% / 1 | 42 / 100.00% / 1 | PASS (Beacon's bands: pair 85–100, Lite 95–100) |
| Mending of Life | 12 | 12 / 100.00% / 1 | 12 / 100.00% / 1 | unbanded (n<20), record only |

No collisions in either stratum, pair or Lite; no refrain/formula identity to
note. Honest dose note: chapters are long (L 1,225–9,987 letters), so 100%
uniqueness at chapter dose is expected saturation behaviour, not a strong
separation test.

Counted two independent ways (line-parser script and whole-text regex-split
script, separately written): exact agreement on all 54 (L, T, S mod 1000003).

## Cleaning log
Stripped per DECLARATION.md: CCEL header/title pages/Underhill introduction/
Legenda (all before Fire Book I ch. I); NOTES section to EOF after Mending
ch. XII; both prologues (Misyn's is the translator's; Rolle's attribution is
disputed in the edition's own notes); 54 chapter headings + 112 title lines;
5 footnote blocks (11 lines); 49 separator lines; 4 inline footnote refs;
scribal colophons at Fire II ch. XII and Mending ch. XII (19 lines) and
4 residual CCEL markup lines. Accents é/è folded to base letter.

## Files
- DECLARATION.md — pins, statement rule, cleaning, bands (declared first)
- RichardRolle-counts.tsv — 54 statements: id, stratum, printed chapter, L, T,
  S mod 1000003, pair pin, Lite pin
- RichardRolleSpots.lean — 4 Lite pins recomputed by `decide`, Lean 4.12.0
  core-only, `#print axioms` each: does not depend on any axioms; no sorry,
  no axiom declarations
- lean-toolchain — leanprover/lean4:v4.12.0
