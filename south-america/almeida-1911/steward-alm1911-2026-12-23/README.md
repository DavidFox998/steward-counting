# ALM1911 — A Biblia Sagrada (Almeida), Lisboa 1911, in Lean

**Read `CHARTER.md` first.** This copy is made for the people of South America, and for no one else. It is shared
with no person or group save bodies authorized to license a work for the people of South America.

This is steward counting of the Almeida *Edição Revista e Corrigida*, Lisbon 1911 reprint, as the printing gives it.
Every verse is held word for word, together with the whole printed apparatus: titles, headings, chronology,
superscriptions, parallel passages, acrostic letters, cross-references and alternatives. Every count is proved in
Lean 4 against those words.

## Contents

| Path | What it is |
|---|---|
| `CHARTER.md` | The handling charter (David's word, 2026-12-23). It governs this copy. |
| `PIN-RECORD.md` | The printing, both witnesses with their hashes, the license state as stated, independence, and which witness the counting follows. |
| `census/RULES.md` | The counting rules, declared before the count. |
| `census/CENSUS.md` | The census: totals by kind, the full witness reconciliation, what is not counted, numbering, per book. |
| `census/census.json` | The census of record. |
| `census/*.py` | `blocks_alm.py`, `callers_alm.py`, `parse_alm.py` (primary), `parse_usfx_por.py` (second), `census_alm.py`, `censusmd_alm.py`, `tokenmap_alm.py`. |
| `tokenmap/occurrences.tsv` | The token map: every counted word in reading order, with its kind and place. |
| `tokenmap/types.tsv` | Each distinct word exactly as printed, with its counts by kind. |
| `source/` | The two pinned witnesses, unaltered. |
| `generator/build_alm1911.py` | Writes the Lean modules from census.json (hash checked first). |
| `ALM1911/` | The Lean library: `Core`, `Data/B*`, `Census/B*`, `Front`, `Census`, `Witnesses`, `Examples`. |
| `gate.sh`, `build.sh`, `audit.sh`, `audit-axioms.lean`, `audit-axioms.out`, `build.log`, `BUILD-REPORT.md` | The gate. |

## Reproduce

```sh
./gate.sh   # regenerates census.json, CENSUS.md, the token map and every Lean module from source/, checks each comes
            # back byte for byte, then builds (Lean 4 v4.12.0) and audits; writes its log to stdout
```

Nothing in this package is published, pushed, minted or sent. It is parked in the house's Drive folder for Talitha's
gate.
