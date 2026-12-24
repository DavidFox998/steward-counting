# RV1909 — Santa Biblia, Reina Valera 1909, in Lean

**Read `CHARTER.md` first.** This copy is made for the people of South America, and for no one else. It is shared
with no person or group save bodies authorized to license a work for the people of South America.

Steward counting of the Reina Valera 1909 as the edition gives it. Every printed verse is held word for word, exactly
as printed, and every count (verse, chapter, book, whole) is proved in Lean 4 against those words.

## Contents

| Path | What it is |
|---|---|
| `CHARTER.md` | The handling charter (David's word, 2026-12-23). It governs this copy. |
| `PIN-RECORD.md` | The edition, both witnesses with their hashes, the license state as stated, and which witness the counting follows. |
| `census/RULES.md` | The counting rules, declared before the count. |
| `census/CENSUS.md` | The census: totals, the witness reconciliation with every disagreement, and per-book figures. |
| `census/census.json` | The census of record: every verse's words, per chapter, per book. |
| `census/*.py` | `parse_rv1909.py` (both witnesses), `reconcile_rv1909.py`, `census_rv1909.py`, `censusmd_rv1909.py`, `tokenmap_rv1909.py`. |
| `tokenmap/occurrences.tsv` | The token map: every counted word in reading order, with book, chapter, verse and position. |
| `tokenmap/types.tsv` | Each distinct word exactly as printed, with its count and first place. |
| `source/` | The two pinned witnesses, unaltered. |
| `generator/build_rv1909.py` | Writes the Lean data and census modules from census.json (hash checked first). |
| `RV1909/` | The Lean library: `Core`, `Data/B*` (66 books), `Census/B*`, `Census`, `Witnesses`, `Examples`. |
| `build.sh`, `audit.sh`, `audit-axioms.lean`, `audit-axioms.out`, `build.log`, `BUILD-REPORT.md` | The gate. |

## Reproduce

```sh
python3 -I census/reconcile_rv1909.py .     # witnesses compared before counting
python3 -I census/census_rv1909.py .        # census.json, byte for byte
python3 -I census/censusmd_rv1909.py .      # CENSUS.md
python3 -I census/tokenmap_rv1909.py .      # tokenmap/
python3 -I generator/build_rv1909.py .      # Lean modules, byte for byte
./build.sh && ./audit.sh                    # Lean 4 v4.12.0 (lean-toolchain)
```

Nothing in this package is published, pushed, minted or sent. It is parked in the house's Drive folder for Talitha's
gate.
