# Build report — RV1909 (Santa Biblia, Reina Valera 1909)

Built 2026-12-23 by Claude (build seat). Gate run in a fresh copy: the package source was zipped, the zip was
extracted into an empty directory, and `./gate.sh` was run there. Its full output is `build.log`.

| Check | Result |
|---|---|
| Regeneration from `source/` (reconcile, census, CENSUS.md, token map, Lean modules, audit list) | All 143 derived files reproduced byte for byte |
| Lean 4 v4.12.0, module-by-module build (`build.sh`) | Exit 0, 559 s |
| `sorry` | 0 |
| Axiom audit (`audit.sh`, one `#print axioms` per theorem) | 35,096 theorems; **all axiom-free** (none uses propext, Classical.choice or Quot.sound either; the order's bar is trio-only) |

## What is proved

- **Every verse:** the word count of each of the 31,084 printed verses, against its words.
- **Every chapter:** its word total, composed from its verses; its verse count; and its numbering, which runs
  1…n without a gap.
- **Every book:** its word, verse and chapter totals, its chapter numbering, and its printed title's length.
- **The whole:** 66 books in the witness's order; 1,189 chapters; 31,084 verses; 703,631 body words; 87 title words.
- **The witnesses** (`RV1909/Witnesses.lean`): at each of the three verse-boundary disagreements, the primary's verse
  equals the second witness's two verses joined, word for word. At each of the 15 empty markers, the counted chapter
  holds no verse of that number.
- **Examples:** Génesis 1:1 and San Juan 3:16 quoted whole; an English gloss inserted into San Juan 3:16 is refused;
  an out-of-range span is refused.

## Findings for the gate

1. The second witness is very probably a conversion of the same eBible source, not an independent transcription
   (PIN-RECORD.md).
2. Which verse numbering the 1909 printing carries at 2 Samuel 20:25–26, Job 35:15–16 and Hechos 19:40–41 can be
   settled only from the printing itself (CENSUS.md §2b). The count follows the primary there.
3. eBible's PGP signature over the primary checks good with the key shipped inside the same zip
   (source/signature-check.txt).
