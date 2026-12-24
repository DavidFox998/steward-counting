# Census — A Biblia Sagrada (Almeida), Edição Revista e Corrigida, Lisboa 1911

Census of record: `census/census.json`, SHA-256 `694172e42f8c9496f7c48205dde0fe8c2d46b5a23a6520a5e451ad2dab5f2291`. Counting rules: `census/RULES.md`, declared before the count.
Every figure in §1 is proved in the Lean gate (`ALM1911/Census.lean`, `ALM1911/Census/*.lean`, `ALM1911/Front.lean`).

## 1. Totals

| Figure | Count |
|---|---|
| Books | 66 |
| Chapters | 1,189 |
| Verses | 31,105 |
| **Words, by kind (rule R5)** | |
| body (the verses) | 705,261 |
| title (66 printed book titles) | 307 |
| heading (1,921 section headings) | 13,632 |
| chronology (385 lines) | 1,485 |
| superscription (116 psalm titles) | 851 |
| parallels (219 lines, Gospels and Acts) | 795 |
| acrostic (132 letters) | 132 |
| xref (20,287 cross-reference notes) | 103,171 |
| alt (1,073 alternatives) | 3,667 |
| front (title page, indices, New Testament title) | 581 |
| **All ten kinds** | **829,882** |
| Callers removed: cross-reference / alternative | 20,287 / 1,073 |
| Italic spans in the verses (supplied words, a sub-figure inside body) | 19,142 |

Every caller is tied to its note: the 20,287 cross-reference callers to the 20,287 notes of their
chapters (none dangling, none unused), and the 1,073 alternative callers to the 1,073
alternatives: 1,068 stand in verses, 4 on headings or superscriptions, and 1 on a book title (Job, `[MT]`).

## 2. The two witnesses, reconciled

- **Primary:** Project Gutenberg ebook 62383, `62383-0.txt`. Its title page reads: Lisboa 1911, "Edição Revista e
  Corrigida", Deposito das Escripturas Sagradas, "First Edition, 1900. 6,000 reprinted 1911." This is the Lisbon
  printing the order names, not a later SBB text.
- **Second:** `seven1m/open-bibles` `por-arc1911.usfx.xml` (commit `3c3298f0`). Its README describes it as a
  structured transcription "based on ebook 62383 and the Faithofgod.net scans", following that transcription's
  "documented verse numbering".

**Independence, stated plainly.** The second witness is built from the primary, checked against scans. It is not an
independent transcription. Agreement below proves that the two digital texts agree. It does not prove that the
transcription is right where both share it.

**Body (the words of the verses), compared over the whole stream, book by book:** 24
differences. The primary has 705,261 words; the second has 705,283. All are listed:

- **Proverbios 31:10–31 (22):** the second witness keeps each acrostic letter (`Aleph.` … `Thau.`) inside its verse; the primary counts them as acrostic (R4, R5). The words of the verses are otherwise the same. The Lean gate proves each verse equal to the letter followed by the primary's words.
- **NUM** (replace): primary `o`, second `o[o?]`.
- **REV** (replace): primary `mar,`, second `mar`.
  The NUM entry is Números 5:3, where the primary drops the transcriber's query (R3) and the second witness keeps
  `o[o?]`. The REV entry is the comma after `mar` that the second witness drops at its 12:18/13:1 cut (below).

**Verses.** Chapters agree in every book (1,189 = 1,189). Verse boundaries disagree at these places; the counting
follows the primary at each (R6):

- JDG 5:31: primary 22 words, second 28.
- JDG 5:32: primary 6 words, second —.
- 1SA 20:42: primary 37 words, second 49.
- 1SA 20:43: primary 12 words, second —.
- 1KI 22:53: primary 37 words, second 60.
- 1KI 22:54: primary 23 words, second —.
- 2CO 13:12: primary 12 words, second 7.
- 2CO 13:13: primary 22 words, second 5.
- 2CO 13:14: primary — words, second 22.
- REV 12:18: primary — words, second 8.
- REV 13:1: primary 38 words, second 30.

In Juízes 5:32, 1 Samuel 20:43 and 1 Reis 22:54 the primary prints a verse number that the second witness runs into
the verse before. 2 Coríntios 13 has two verses in the primary from 12 on, and the second witness cuts them into three.
At Apocalypse 12:18 the second witness makes a verse of the opening of the primary's 13:1. The primary has
31,105 verses and the second 31,104. The Lean gate (`ALM1911/Witnesses.lean`) proves each place
word for word.

**Notes.** Each verse's notes, in caller order, against the second witness's footnotes on the same verse:
2 disagreements, both at 1 Reis 22:53/54 and both from the boundary above (the note moves with its
words). The second witness has 21,359 footnotes: the 21,359 notes of verses
and units, word for word. It lacks only Job's title alternative (`[MT] … ou, ...`), because it carries no printed
titles.

**Headings, chronology, superscriptions, parallels, acrostic letters** (one stream per book): 380
differences, every one a pair of parentheses the second witness puts round a parallel-passage line in the Gospels and
Acts (`(Mar. 1.1-8. …)`). The primary prints the line without them. The second witness classes the units differently
(2,417 `s1` and 334 `s2`, with Lamentações' letters as headings); the words are the same.

**Titles.** The second witness has no printed book titles; its `<h>` is a short name. The 66 titles are counted from
the primary alone.

**Italics.** The primary has 19,142 italic spans in the verses and the second 19,166.
Italics are markup (R3), and no word count depends on them.

## 3. What is not counted (R3, R5)

- line 113 (transcriber_note): “Nota do transcritor:”
- line 115 (transcriber_note): “Algumas das referências estão erradas. Não foi possível para corrigi-los.”
- line 156172 (gutenberg): “End of the Project Gutenberg EBook of A Biblia Sagrada, by Various”
- Números 5:3, the transcriber's query `[_o_?]` after the printed `o`.
- The heading `NOTAS` over the gathered alternatives.

## 4. Numbering as printed

- MRK 4: the verse between 33 and 35 is printed `31`; keyed 34 by place (R4).
- HOS 11:5: printed inside the paragraph of verse 4, honoured where it stands (R4).
- The first verse of every chapter is printed with the chapter number (R4); census.json keeps each printed number.

## 5. Per book

| # | Key | Title (as printed) | Ch. | Verses | Body | Headings | xref notes |
|---|---|---|---|---|---|---|---|
| 1 | GEN | O PRIMEIRO LIVRO DE MOYSÉS CHAMADO GENESIS. | 50 | 1,533 | 34,739 | 104 | 622 |
| 2 | EXO | O SEGUNDO LIVRO DE MOYSÉS CHAMADO EXODO. | 40 | 1,213 | 28,461 | 103 | 733 |
| 3 | LEV | O TERCEIRO LIVRO DE MOYSÉS CHAMADO LEVITICO. | 27 | 859 | 20,811 | 55 | 634 |
| 4 | NUM | O QUARTO LIVRO DE MOYSÉS CHAMADO NUMEROS. | 36 | 1,288 | 28,478 | 65 | 815 |
| 5 | DEU | O QUINTO LIVRO DE MOYSÉS CHAMADO DEUTERONOMIO. | 34 | 959 | 24,667 | 67 | 915 |
| 6 | JOS | O LIVRO DE JOSUÉ. | 24 | 658 | 16,910 | 41 | 461 |
| 7 | JDG | O LIVRO DOS JUIZES. | 21 | 619 | 16,853 | 42 | 395 |
| 8 | RUT | O LIVRO DE RUTH. | 4 | 85 | 2,249 | 7 | 62 |
| 9 | 1SA | O PRIMEIRO LIVRO DE SAMUEL. | 31 | 811 | 22,828 | 65 | 555 |
| 10 | 2SA | O SEGUNDO LIVRO DE SAMUEL. | 24 | 695 | 18,746 | 38 | 448 |
| 11 | 1KI | O PRIMEIRO LIVRO DOS REIS. | 22 | 817 | 22,286 | 52 | 505 |
| 12 | 2KI | O SEGUNDO LIVRO DOS REIS. | 25 | 719 | 20,954 | 58 | 460 |
| 13 | 1CH | O PRIMEIRO LIVRO DAS CHRONICAS. | 29 | 942 | 19,158 | 36 | 341 |
| 14 | 2CH | O SEGUNDO LIVRO DAS CHRONICAS. | 36 | 822 | 23,589 | 63 | 508 |
| 15 | EZR | O LIVRO DE ESDRAS. | 10 | 280 | 6,609 | 12 | 128 |
| 16 | NEH | O LIVRO DE NEHEMIAS. | 13 | 406 | 9,384 | 17 | 222 |
| 17 | EST | O LIVRO DE ESTHER. | 10 | 167 | 5,277 | 14 | 103 |
| 18 | JOB | O LIVRO DE JOB. | 42 | 1,070 | 16,668 | 39 | 466 |
| 19 | PSA | O LIVRO DOS PSALMOS. | 150 | 2,461 | 38,657 | 149 | 588 |
| 20 | PRO | PROVERBIOS DE SALOMÃO. | 31 | 915 | 14,180 | 15 | 512 |
| 21 | ECC | LIVRO DO ECCLESIASTES, OU PRÉGADOR. | 12 | 222 | 5,358 | 15 | 128 |
| 22 | SNG | CANTARES DE SALOMÃO. | 8 | 117 | 2,537 | 4 | 57 |
| 23 | ISA | ISAIAS. | 66 | 1,292 | 33,611 | 58 | 912 |
| 24 | JER | JEREMIAS. | 52 | 1,364 | 38,164 | 53 | 1,114 |
| 25 | LAM | LAMENTAÇÕES DE JEREMIAS. | 5 | 154 | 3,056 | 5 | 121 |
| 26 | EZK | EZEQUIEL. | 48 | 1,273 | 35,152 | 57 | 1,032 |
| 27 | DAN | DANIEL. | 12 | 357 | 10,708 | 12 | 301 |
| 28 | HOS | OSEAS. | 14 | 197 | 4,538 | 9 | 210 |
| 29 | JOL | JOEL. | 3 | 73 | 1,809 | 4 | 82 |
| 30 | AMO | AMÓS. | 9 | 146 | 3,681 | 7 | 131 |
| 31 | OBA | OBADIAS. | 1 | 21 | 554 | 1 | 20 |
| 32 | JON | JONAS. | 4 | 48 | 1,194 | 4 | 32 |
| 33 | MIC | MIQUEAS. | 7 | 105 | 2,733 | 5 | 111 |
| 34 | NAM | NAHUM. | 3 | 47 | 1,170 | 3 | 43 |
| 35 | HAB | HABACUC. | 3 | 56 | 1,354 | 3 | 41 |
| 36 | ZEP | SOFONIAS. | 3 | 53 | 1,441 | 3 | 61 |
| 37 | HAG | AGGEO. | 2 | 38 | 1,030 | 4 | 36 |
| 38 | ZEC | ZACHARIAS. | 14 | 211 | 5,640 | 17 | 207 |
| 39 | MAL | MALACHIAS. | 4 | 55 | 1,616 | 4 | 64 |
| 40 | MAT | O SANCTO EVANGELHO SEGUNDO S. MATTHEUS. | 28 | 1,071 | 20,270 | 98 | 663 |
| 41 | MRK | O SANCTO EVANGELHO SEGUNDO S. MARCOS. | 16 | 678 | 12,767 | 71 | 362 |
| 42 | LUK | O SANCTO EVANGELHO SEGUNDO S. LUCAS. | 24 | 1,151 | 21,952 | 121 | 678 |
| 43 | JHN | O SANCTO EVANGELHO SEGUNDO S. JOÃO. | 21 | 879 | 16,635 | 43 | 747 |
| 44 | ACT | ACTOS DOS APOSTOLOS. | 28 | 1,007 | 21,019 | 44 | 867 |
| 45 | ROM | EPISTOLA DE S. PAULO AOS ROMANOS. | 16 | 433 | 8,621 | 31 | 357 |
| 46 | 1CO | PRIMEIRA EPISTOLA DE S. PAULO APOSTOLO AOS CORINTHIOS. | 16 | 437 | 8,440 | 26 | 346 |
| 47 | 2CO | SEGUNDA EPISTOLA DE S. PAULO APOSTOLO AOS CORINTHIOS. | 13 | 256 | 5,462 | 17 | 219 |
| 48 | GAL | EPISTOLA DE S. PAULO APOSTOLO AOS GALATAS. | 6 | 149 | 2,785 | 8 | 131 |
| 49 | EPH | EPISTOLA DE S. PAULO APOSTOLO AOS EPHESIOS. | 6 | 155 | 2,788 | 11 | 146 |
| 50 | PHP | EPISTOLA DE S. PAULO APOSTOLO AOS PHILIPPENSES. | 4 | 104 | 2,030 | 7 | 95 |
| 51 | COL | EPISTOLA DE S. PAULO APOSTOLO AOS COLOSSENSES. | 4 | 95 | 1,869 | 8 | 94 |
| 52 | 1TH | PRIMEIRA EPISTOLA DE S. PAULO APOSTOLO AOS THESSALONICENSES. | 5 | 89 | 1,751 | 7 | 90 |
| 53 | 2TH | SEGUNDA EPISTOLA DE S. PAULO APOSTOLO AOS THESSALONICENSES. | 3 | 47 | 950 | 4 | 45 |
| 54 | 1TI | PRIMEIRA EPISTOLA DE S. PAULO APOSTOLO A TIMOTHEO. | 6 | 113 | 2,148 | 11 | 98 |
| 55 | 2TI | SEGUNDA EPISTOLA DE S. PAULO APOSTOLO A TIMOTHEO. | 4 | 83 | 1,506 | 6 | 77 |
| 56 | TIT | EPISTOLA DE S. PAULO APOSTOLO A TITO. | 3 | 46 | 851 | 5 | 43 |
| 57 | PHM | EPISTOLA DE S. PAULO APOSTOLO A PHILEMON. | 1 | 25 | 409 | 3 | 21 |
| 58 | HEB | EPISTOLA DE S. PAULO APOSTOLO AOS HEBREOS. | 13 | 303 | 6,187 | 12 | 259 |
| 59 | JAS | EPISTOLA UNIVERSAL DO APOSTOLO S. THIAGO. | 5 | 108 | 2,119 | 11 | 85 |
| 60 | 1PE | PRIMEIRA EPISTOLA UNIVERSAL DO APOSTOLO S. PEDRO. | 5 | 105 | 2,220 | 9 | 105 |
| 61 | 2PE | SEGUNDA EPISTOLA UNIVERSAL DO APOSTOLO S. PEDRO. | 3 | 61 | 1,357 | 3 | 58 |
| 62 | 1JN | PRIMEIRA EPISTOLA UNIVERSAL DO APOSTOLO S. JOÃO. | 5 | 105 | 2,253 | 10 | 99 |
| 63 | 2JN | SEGUNDA EPISTOLA DO APOSTOLO S. JOÃO. | 1 | 13 | 270 | 2 | 13 |
| 64 | 3JN | TERCEIRA EPISTOLA DO APOSTOLO S. JOÃO. | 1 | 15 | 258 | 2 | 8 |
| 65 | JUD | EPISTOLA UNIVERSAL DO APOSTOLO S. JUDAS. | 1 | 25 | 566 | 3 | 27 |
| 66 | REV | APOCALYPSE DO APOSTOLO S. JOÃO. | 22 | 404 | 10,928 | 38 | 378 |
| | | **Total** | **1,189** | **31,105** | **705,261** | **1,921** | **20,287** |
