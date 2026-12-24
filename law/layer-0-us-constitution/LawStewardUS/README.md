# Law Steward, U.S. Constitution module

*Prepared for the Thurston County Public Defense desk; not yet delivered; nothing minted.*

## The instrument

This is the federal floor beside the Washington constitution layer. The Constitution of the United States is frozen at a
byte-exact pin and held as word lists in Lean, one `List String` per unit in reading order, so that each list index is a
word position. Every unit's length, every heading total and the corpus total are theorems the Lean kernel checks by
computation. A quotation is checked by position: given a unit and its first and last word, the instrument returns exactly
the words printed there, or refuses the citation. The package claims nothing about meaning; it records what the pinned
text says, where, and how much.

## The pin and the census of record

- **Pin:** *The Constitution of the United States of America, Literal Print*, U.S. Government Publishing Office. It reflects
  the text, spelling and punctuation of the National Archives high-resolution downloads.
  `us-constitution-literal-print.pdf`, 225,482 bytes, 20 pages, SHA-256
  `4d85f1cbfcb9789f10bf306e379e97ff150ea235249190a188b0c05923fd6f19`. Not redistributed here; checked before building.
- **Census of record:** Talitha's corrected `us-census.json` (per-unit counts and token lists, 100,760 bytes, SHA-256
  `fedd9ccc33236005297ec7fd454a1af1bf0622bb5ca061ca31924a0bc782b4a2`) and `CENSUS-US-CONSTITUTION-2026-12-21.md`
  (declared rules), both in `generator/`. The token lists are the data of record. The Lean word lists are generated from
  them by `generator/build_lean_us.py`; nothing is typed by hand.

## Declared rules (from the census document)

- **Corpus:** the Preamble, Articles I–VII and Amendments I–XXVII. Excluded by kind: covers, the two editorial intro
  notes, running heads, page numbers, the attestation and signature page, and the Ratification Resolution.
- **Unit:** the section where sections are printed. Otherwise the whole article or amendment: Articles V, VI, VII and
  Amendments I–XII, XVI, XVII, XIX and XXVII.
- **Section headings are body**, as printed: "Section. 1." in the Articles, "Section 1." in the Amendments (2 words either way). Article and Amendment headings are titles, counted apart:
  34 headings × 2 = 68 words.
- **Word:** a maximal non-whitespace run; punctuation stays with its word. A word broken by a line-end hyphen is one word.
  "two-thirds" in Amendment XXV §4 keeps its hyphen.
- **Positions:** from 1 within each unit, section heading included.

## Census headline (proved)

| | units | words |
|---|---|---|
| Preamble + Articles I–VII | 25 | **4,358** (Preamble 52; I 2,266; II 1,022; III 369; IV 328; V 143; VI 154; VII 24) |
| Amendments I–XXVII | 49 | **3,045** |
| **Body** | **74** | **7,403** |
| Titles (34 headings × 2) | | **68** |

- Longest unit: Article II §1, 665 words.
- Shortest unit: Amendment XIII §2, 13 words. The shortest whole amendment is Amendment VIII, 16 words.
- The full table is in `CENSUS.md` and `census-table.csv`.

## What is proved

- `Articles.lean`, `Amendments.lean`: for each unit, its word list and `<id>_length`, proved by `decide`.
  The ids are `preamble`, `art1_s1` … `art7`, `am1` … `am14_s1` … `am27`.
- `Totals.lean`:
  - each heading's total, by `rw` from the unit theorems;
  - `preambleAndArticles_eq` (4,358), `amendments_eq` (3,045), `bodyTotal_eq` (7,403), `unitCount_eq` (74);
  - `longest` (Art. II §1 = 665, and no unit is longer) and `shortest` (Am. XIII §2 = 13, and no unit is shorter);
  - `headings_length` (34) and `titleWords_eq` (68).
- `Quote.lean`: `quote`, `verify` and `unit`, keyed by the census labels ("Amendment XIV §1").
- `Examples.lean`: proved quotations.
- **Audit:** sorry, admit and native_decide are used 0 times as tactics. The word "admit" occurs twice as text of
  Art. I §§9–10. All 134 theorems report `does not depend on any axioms` (`audit-axioms.lean`, `audit-axioms.out`).

## How a defender's desk uses it

```lean
example : quote "Amendment VI" 73 81 =
  some ["to", "have", "the", "Assistance", "of", "Counsel", "for", "his", "defence."] := by decide
example : verify "Amendment VIII" 12 15 ["cruel", "or", "unusual", "punishments"] = false := by decide
```

Proved in `Examples.lean`:
- Amendment IV (1–24);
- Amendment V, self-incrimination (70–83) and due process (84–96);
- Amendment VI, speedy and public trial (1–16) and counsel (73–81);
- Amendment VIII, whole;
- Amendment XIV §1, due process (64–68) and equal protection (69–82);
- Article I §9, habeas corpus (57–68);
- the printed section headings: Article I §1 "Section." "1." (the unstopped form refused) and Amendment XIV §1 "Section" "1.";
- a misquotation, an out-of-range citation and an unknown unit, each refused.

## Revision 2 (2026-12-21): corrected census

Regenerated, unchanged generator, from Talitha's corrected census. A data-only change: the 21 Article section-heading
tokens now read "Section." as printed (was "Section"). Every count and every total is unchanged. The census tokens,
joined by newlines, reproduce `body-tokens.txt` (SHA-256 `ec7b2479b95b2dbdcb893f4495b4cc6b5a1ca5cfc3c1863958b665450be679a0`).

## Build

Toolchain `leanprover/lean4:v4.12.0`, no dependencies. `lake build` takes about 10 s (`build.log`). Regenerate with
`python3 generator/build_lean_us.py generator/us-census.json .`
