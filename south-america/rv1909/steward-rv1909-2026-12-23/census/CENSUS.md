# Census — Santa Biblia, Reina Valera 1909

Census of record: `census/census.json`, SHA-256 `d83d36636dc927c8cc6884ce83a5e9cfa9e96e946d39cb69628362683a30ef3f`. Counting rules: `census/RULES.md`, declared before the count.
Every figure below is proved in the Lean gate (`RV1909/Census.lean`, `RV1909/Census/*.lean`).

## 1. Totals

| Figure | Count |
|---|---|
| Books | 66 |
| Chapters | 1,189 |
| Printed verses (rule R5) | 31,084 |
| Words, body (rule R4) | 703,631 |
| Words, book titles (rule R4) | 87 |
| Supplied spans (`\add`), primary / second witness | 3,501 / 3,501 |
| Body words touching a supplied span (a sub-figure, inside the body count) | 4,676 |
| Verse markers in the primary, including empty ones | 31,102 |
| Verses in the second witness | 31,087 (all carry text) |
| Words in the second witness | 703,631 |

## 2. The two witnesses, reconciled

- **Primary:** eBible.org `spaRV1909`, USFM zip (66 book files). Its copyright page reads "Public Domain" / "Dominio
  Público", 2013-12-13, built "from source files dated 10 Aug 2015".
- **Second:** `seven1m/open-bibles` `spa-rv1909.usfx.xml` (commit `3c3298f0`). The repository lists it as "Reina Valera
  1909", Public Domain, and names no source.

**Independence, stated plainly.** The second witness is in USFX, the format eBible's own tool chain emits. It carries
the same Strong's tagging word for word (390,758 tags against the primary's 390,755 plus 3 nested). It is almost
certainly a conversion of the same eBible source, not an independent transcription of a 1909 printing. The
reconciliation below therefore checks the two conversions against each other; it cannot catch an error in the shared
transcription. No independent second transcription of the 1909 text was reachable for this pin.

**Token streams.** Compared book by book over the whole text: **0 differences in all 66 books.** The same
703,631 words, in the same order. The book titles agree in all 66 books.

**Verse boundaries.** The witnesses disagree at 18 places. None of these changes a word; each changes only where a
verse number falls.

### 2a. Empty verse markers in the primary (15)

The primary has a verse marker here with no text after it. It is not a printed verse (rule R5): it is not counted, and the Lean gate proves its chapter holds no verse of that number.

| Book | Ref | Second witness |
|---|---|---|
| NUM | 12:16 | absent |
| NUM | 29:40 | absent |
| 1SA | 23:29 | absent |
| 2CH | 33:25 | absent |
| JOB | 38:39 | absent |
| JOB | 38:40 | absent |
| JOB | 38:41 | absent |
| JOB | 40:20 | absent |
| JOB | 40:21 | absent |
| JOB | 40:22 | absent |
| JOB | 40:23 | absent |
| JOB | 40:24 | absent |
| HOS | 11:12 | absent |
| JON | 1:17 | absent |
| 2CO | 13:14 | absent |

### 2b. Verse-boundary disagreements (3)

The primary prints all the words under the first number and leaves the next marker empty. The second witness splits the same words across both numbers. **The counting follows the primary** (rule R6). The Lean gate (`RV1909/Witnesses.lean`) proves the two readings are the same words, in the same order. Which numbering the 1909 printing carries at these three places can be settled only from the printing itself, which is not to hand. This is flagged for the gate.

- **2SA 20:25 / 20:26.** Primary: 20:25 = 18 words, 20:26 empty. Second: 20:25 = 8, 20:26 = 10. Second witness's 20:26 reads: “é Ira Jaireo fué un jefe principal cerca de David.” Same words: True.
- **JOB 35:15 / 35:16.** Primary: 35:15 = 24 words, 35:16 empty. Second: 35:15 = 12, 35:16 = 12. Second witness's 35:16 reads: “por eso Job abrió su boca vanamente, y multiplica palabras sin sabiduría.” Same words: True.
- **ACT 19:40 / 19:41.** Primary: 19:40 = 31 words, 19:41 empty. Second: 19:40 = 24, 19:41 = 7. Second witness's 19:41 reads: “Y habiendo dicho esto, despidió la concurrencia.” Same words: True.

### 2c. Where the empty markers sit

All 18 places in 2a and 2b fall at a chapter's end: each empty marker comes after the chapter's last printed verse (in
Job as runs: 38:39–41 and 40:20–24). The 15 empty markers stand where an English-numbered Bible has more verses at that
chapter's end than the 1909 numbering gives. Jonás is an example: the primary's 1:17 is empty, and its 2:1 reads
“MAS Jehová había prevenido un gran pez …”, the verse English Bibles number 1:17. The text runs on without a gap. The
1909 numbering is counted as given (R1, R5), and no verse is moved.

## 3. Per book

| # | Key | Title (as printed) | Chapters | Verses | Words |
|---|---|---|---|---|---|
| 1 | GEN | Génesis | 50 | 1,533 | 34,943 |
| 2 | EXO | Éxodo | 40 | 1,213 | 28,616 |
| 3 | LEV | Levítico | 27 | 859 | 20,607 |
| 4 | NUM | Números | 36 | 1,286 | 28,577 |
| 5 | DEU | Deuteronomio | 34 | 959 | 24,283 |
| 6 | JOS | Josué | 24 | 658 | 17,269 |
| 7 | JDG | Jueces | 21 | 618 | 17,012 |
| 8 | RUT | Rut | 4 | 85 | 2,255 |
| 9 | 1SA | 1 Samuel | 31 | 809 | 22,636 |
| 10 | 2SA | 2 Samuel | 24 | 694 | 18,695 |
| 11 | 1KI | 1 Reyes | 22 | 816 | 22,574 |
| 12 | 2KI | 2 Reyes | 25 | 719 | 21,235 |
| 13 | 1CH | Crónicas | 29 | 942 | 18,671 |
| 14 | 2CH | 2 Crónicas | 36 | 821 | 23,821 |
| 15 | EZR | Esdras | 10 | 280 | 6,769 |
| 16 | NEH | Nehemías | 13 | 406 | 9,458 |
| 17 | EST | Ester | 10 | 167 | 5,361 |
| 18 | JOB | Job | 42 | 1,061 | 16,006 |
| 19 | PSA | Salmos | 150 | 2,461 | 37,621 |
| 20 | PRO | Proverbios | 31 | 915 | 13,717 |
| 21 | ECC | Eclesiastés | 12 | 222 | 5,216 |
| 22 | SNG | Cantar de los Cantares | 8 | 117 | 2,376 |
| 23 | ISA | Isaías | 66 | 1,292 | 31,508 |
| 24 | JER | Jeremías | 52 | 1,364 | 37,059 |
| 25 | LAM | Lamentaciones | 5 | 154 | 2,852 |
| 26 | EZK | Ezequiel | 48 | 1,273 | 33,963 |
| 27 | DAN | Daniel | 12 | 357 | 10,612 |
| 28 | HOS | Oseas | 14 | 196 | 4,279 |
| 29 | JOL | Joel | 3 | 73 | 1,705 |
| 30 | AMO | Amós | 9 | 146 | 3,556 |
| 31 | OBA | Abdías | 1 | 21 | 562 |
| 32 | JON | Jonás | 4 | 47 | 1,153 |
| 33 | MIC | Miqueas | 7 | 105 | 2,572 |
| 34 | NAM | Nahum | 3 | 47 | 1,067 |
| 35 | HAB | Habacuc | 3 | 56 | 1,297 |
| 36 | ZEP | Sofonías | 3 | 53 | 1,383 |
| 37 | HAG | Hageo | 2 | 38 | 1,015 |
| 38 | ZEC | Zacarías | 14 | 211 | 5,536 |
| 39 | MAL | Malaquías | 4 | 55 | 1,589 |
| 40 | MAT | San Mateo | 28 | 1,071 | 21,265 |
| 41 | MRK | Marcos | 16 | 678 | 13,321 |
| 42 | LUK | San Lucas | 24 | 1,151 | 22,799 |
| 43 | JHN | Juan | 21 | 879 | 17,097 |
| 44 | ACT | Hechos | 28 | 1,006 | 21,752 |
| 45 | ROM | Romanos | 16 | 433 | 8,966 |
| 46 | 1CO | 1 Corintios | 16 | 437 | 8,568 |
| 47 | 2CO | 2 Corintios | 13 | 256 | 5,544 |
| 48 | GAL | Gálatas | 6 | 149 | 2,897 |
| 49 | EPH | Efesios | 6 | 155 | 2,909 |
| 50 | PHP | Filipenses | 4 | 104 | 2,023 |
| 51 | COL | Colosenses | 4 | 95 | 1,930 |
| 52 | 1TH | 1 Tesalonicenses | 5 | 89 | 1,762 |
| 53 | 2TH | 2 Tesalonicenses | 3 | 47 | 955 |
| 54 | 1TI | 1 Timoteo | 6 | 113 | 2,182 |
| 55 | 2TI | 2 Timoteo | 4 | 83 | 1,561 |
| 56 | TIT | Tito | 3 | 46 | 889 |
| 57 | PHM | Filemón | 1 | 25 | 406 |
| 58 | HEB | Hebreos | 13 | 303 | 6,406 |
| 59 | JAS | Santiago | 5 | 108 | 2,169 |
| 60 | 1PE | 1 Pedro | 5 | 105 | 2,328 |
| 61 | 2PE | 2 Pedro | 3 | 61 | 1,494 |
| 62 | 1JN | 1 Juan | 5 | 105 | 2,383 |
| 63 | 2JN | 2 Juan | 1 | 13 | 282 |
| 64 | 3JN | 3 Juan | 1 | 14 | 288 |
| 65 | JUD | Judas | 1 | 25 | 586 |
| 66 | REV | Apocalipsis | 22 | 404 | 11,443 |
| | | **Total** | **1,189** | **31,084** | **703,631** |

## 4. Notes on the book as given

- **Psalm superscriptions** (`Salmo de David, …`) stand inside verse 1 in both witnesses and are counted there (R4).
  Neither witness separates them, so they are not cut out.
- **1 Crónicas** carries the printed title `Crónicas` (no numeral) in both witnesses; it is counted as given.
- **Orthography** is kept as given: `fué`, `vió`, the preposition `á` (19,307 times), and the circumflex forms
  (`â ê î ô û`, 1,237 characters). Nothing is respelled.
- **Running heads and table-of-contents fields** (`\h`, `\toc1`, `\toc2`, `\id`) are recorded in census.json and
  not counted. Josué carries `\toc1` twice in the primary.
- Per-chapter and per-verse figures are in census.json and in the Lean census modules, one theorem per verse.

