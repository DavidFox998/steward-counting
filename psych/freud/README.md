# freud/ — Part A, the Anna Freud census (RIGHTS HOLD on all text-bearing files)

Read `RIGHTS-HOLD.md`, then `CENSUS-REPORT.md`. Bank only: nothing published, pushed, minted or sent.

| Path | What it is |
|---|---|
| `CENSUS-DECLARATION.md` | The witness, the structure as printed, and the reading rules, declared before counting. |
| `CENSUS-REPORT.md` | Figures (COMPUTED and PROVED), differences from the order, theorems, audit. |
| `RIGHTS-HOLD.md` | What is held, and what is free of the hold. |
| `freud-token-map.tsv` | Token map (HELD). |
| `sources/` | OCR files of the pinned witness and `PINS.sha256` (the scan PDF is pinned by hash, not shipped). |
| `gen/` | `census_freud.py`, `gen_lean_freud.py`. |
| `census/` | `census.json`, `words.tsv`, `vocab.tsv`, `dropped-lines.tsv`, `heading-names.json`. |
| `lakefile.lean`, `lean-toolchain`, `Freud.lean`, `Freud/` | The Lean package (Lean 4 v4.12.0, core only). |
| `gate.sh`, `audit.sh`, `audit-axioms.*`, `build.log` | The gate and its run. |
