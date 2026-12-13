# Walter Hilton — steward-counting kernel

Steward counting is an exhibition of machinery from a P vs NP problem, not a
solution claimed. The saints' writings belong to everyone.

## Freeze provenance
- Work: *The Scale (or Ladder) of Perfection*. Counted text is Dom Serenus
  Cressy's modernization (1659) as reprinted 1870 with J. B. Dalgairns's essay
  (Publishers' Note in source) — the Dalgairns 1870 lane; Dalgairns's essay
  itself is excluded. Clark/Dorward 1991 (copyrighted) not used.
- Source: CCEL text cache https://www.ccel.org/ccel/h/hilton/ladder/cache/ladder.txt
  (text cache used, PDF fallback not needed), downloaded 2026-12-13.
- Frozen copy (work dir, not staged): ~/workspace/saints-tail-work/WalterHilton/ladder.txt
  — 665,074 bytes, SHA-256 30887bd7ae1069644990e75f4243a3e3d782f0d6adffb76667f09333402d34bb.
- PD basis: 1870 edition, pre-1931 (US public domain); CCEL title page:
  "This etext is in the public domain".
- Declaration before counting: DECLARATION.md (2026-12-13).

## Results (statement = numbered chapter; Books never merged)
| Stratum | n | Pair distinct / uniq% / max class | Lite distinct / uniq% / max class | Band |
|---|---|---|---|---|
| Book I (Parts I 18 + II 3 + III 14) | 35 | 35 / 100.00% / 1 | 35 / 100.00% / 1 | PASS (Beacon's bands: pair 85–100, Lite 95–100) |
| Book II (Parts I 12 + II 11 + III 15) | 38 | 38 / 100.00% / 1 | 38 / 100.00% / 1 | PASS (Beacon's bands: pair 85–100, Lite 95–100) |

No collisions in either stratum, pair or Lite (whole-work record, n=73, also
100%/100%, max class 1); no refrain/formula identity to note. Honest dose
note: chapters are long (L 681–16,151 letters), so 100% uniqueness at chapter
dose is expected saturation behaviour, not a strong separation test.

Edition defect recorded, not repaired: Book I Part I prints "CHAPTER XV"
twice in the body; the second ("Of a firm and resolute Intent…", Contents
ch. XVII) appears in the TSV as BookI-I-17 with printed chapter XV.

Counted two independent ways (line-parser script and whole-text regex-split
script, separately written): exact agreement on all 73 (L, T, S mod 1000003).

## Cleaning log
Stripped per DECLARATION.md: CCEL header/title page/Publishers' Note/Contents/
Dalgairns essay (all before Book I Part I ch. I); Indexes and CCEL link lists
to EOF; Wynkyn de Worde colophon verses + editorial introduction at end of
Book II ch. XV (Hilton's own closing paragraph retained); 73 chapter headings
(titles on heading lines not pinned); 26 SECTION heading blocks (56 lines);
66 footnote blocks (600 lines); 44 separator lines; 302 inline bracketed refs
(footnote refs and printed page numbers). Accents ç/ù folded to base letter.

## Files
- DECLARATION.md — pins, statement rule, cleaning, bands (declared first)
- WalterHilton-counts.tsv — 73 statements: id, stratum, printed chapter, L, T,
  S mod 1000003, pair pin, Lite pin
- WalterHiltonSpots.lean — 4 Lite pins recomputed by `decide`, Lean 4.12.0
  core-only, `#print axioms` each: does not depend on any axioms; no sorry,
  no axiom declarations
- lean-toolchain — leanprover/lean4:v4.12.0
