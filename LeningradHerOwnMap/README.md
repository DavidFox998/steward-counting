# A Census of a Pinned Digital Encoding of the Leningrad Codex

The paper and deposit package for the Leningrad Codex census. The census itself lives in [`../LeningradCodex/`](../LeningradCodex/) (180 files on disk: 178 hash-listed, plus `README.md` and `SHA256SUMS`) and is referenced here, not duplicated.

**The paper** — `PAPER.md`, rendered as `PAPER.pdf` — reports a complete census of a pinned digital encoding derived from the Leningrad Codex (23,213 verses; 305,507 words and 1,197,042 letters in the written text, ketiv; the read text, qere, counted separately), an assessment of fifteen inherited Masoretic tally and midpoint claims against that encoding (two agree, thirteen differ by stated amounts), a verse-by-verse comparison of the Pentateuch against a pinned witness of the Aleppo tradition (111 verses differ; net +49 letters), and a study of three lexical fields in Proverbs whose lemma lists were declared, and hashed, before any count was taken. A further declared analysis distributes every verse by signature across the declared categories; the category reserved for faith is empty by construction, faith having been declared outside the scope of measurement. Pre-declared tests of specificity, stability, traceability, permutation, invariance, schema coverage and substitution impact are reported with their failures printed.

**Status: draft, not minted.** The proposed release is tag `leningrad-her-own-map-v1.0.0`; the DOI is recorded in `RELEASE-NOTES.md` when the author approves the exact package and the deposit is made. The six method adoptions proposed in the author's papers plan of 2026-12-20 remain unruled and are not adopted in this package.

## Contents

- `PAPER.md` / `PAPER.pdf` — the paper.
- `analysis/` — the declarations, scripts and results behind Sections 6 and 7 of the paper; every analysis was declared and hashed before it was run.
- `MANIFEST.md` — the package contents, with the census package's pins.
- `zenodo.json` — deposit metadata.
- `LICENSE-CARVEOUTS.md` — licensing carve-outs for the package.
- `RELEASE-NOTES.md` — release state.

## Revision history

- 2026-12-20 — First edition drafted and audited claim by claim against the census package; lexical variables declared from Proverbs only and measured; Section 7 carried out as pre-declared tests; the verse-signature analysis (Section 6.5, Appendix B) added, Ecclesiastes included.
- 2026-12-20 — Academic revision, approved by the author: the paper rewritten in scholarly register (ketiv and qere named; the verse signature defined in standard terms), the audit scaffolding removed from the body, limitations stated as a section, and the contributing systems moved from the byline to the acknowledgements. No figure changed.
