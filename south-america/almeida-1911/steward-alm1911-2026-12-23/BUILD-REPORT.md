# Build report — ALM1911 (A Biblia Sagrada, Almeida, Lisboa 1911)

Built 2026-12-23 by Claude (build seat). Gate run in a fresh copy: the package source was zipped, the zip was
extracted into an empty directory, and `./gate.sh` was run there. Its full output is `build.log`.

| Check | Result |
|---|---|
| Regeneration from `source/` (census with reconciliation, CENSUS.md, token map, Lean modules, audit list) | All 143 derived files reproduced byte for byte |
| Lean 4 v4.12.0, module-by-module build (`build.sh`) | Exit 0, 605 s |
| `sorry` | 0 |
| Axiom audit (`audit.sh`, one `#print axioms` per theorem) | 34,674 theorems; **all axiom-free** (none uses propext, Classical.choice or Quot.sound; the order's bar is trio-only) |

## What is proved

- **Every verse:** the word count of each of the 31,105 verses, against its words.
- **Every chapter:** its verse-word total, composed from its verses, and its numbering, which runs 1…n without a gap.
- **Every book:** the verse words; the verse count; the cross-reference words and notes; the words and count of each
  apparatus kind set among the verses (headings, chronology, superscriptions, parallels, acrostic letters); the
  chapter count and numbering; and the title's length.
- **The whole:** 66 books in the printing's order; 1,189 chapters; 31,105 verses; 705,261 body words; 307 title
  words; 1,921 headings (13,632 words); 385 chronology lines (1,485); 116 superscriptions (851); 219 parallel lines
  (795); 132 acrostic letters; 20,287 cross-reference notes (103,171); 1,073 alternatives (3,667); front matter
  (581). **All ten kinds together: 829,882 words.**
- **The witnesses** (`ALM1911/Witnesses.lean`), word for word: the three verses the second witness runs into the one
  before; the 2 Coríntios 13 and Apocalypse 12:18 / 13:1 re-cuts, the latter with the dropped comma shown; the
  transcriber's query at Números 5:3; and the 22 acrostic letters of Proverbios 31.
- **Examples:** Genesis 1:1 and S. João 3:16 quoted whole; an English gloss in S. João 3:16 is refused; Oséas 11:5
  stands as its own verse; an out-of-range span is refused.

## Findings for the gate

1. The second witness is built from this pin's primary (Gutenberg 62383), checked against scans. It is not the
   "independent digital line" the order describes (PIN-RECORD.md).
2. The printing's alternatives are gathered at the end of the transcription under `NOTAS`. Whether that heading
   was printed cannot be settled from the transcription, so it is not counted (RULES.md R5).
3. Marcos 4: the verse between 33 and 35 is printed `31`. It is keyed 34 by its place, and the printed figure is
   kept in census.json.
