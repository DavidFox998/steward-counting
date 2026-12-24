# Counting rules — A Biblia Sagrada, Almeida, Edição Revista e Corrigida, Lisboa 1911

Declared before the census was generated, and fitted to this book as the primary witness gives it. The witness
reconciliation (CENSUS.md §2) ran on the same parse, and the counting follows the primary everywhere.

## R1. The book

- The pin is *A Biblia Sagrada … traduzida em portuguez por João Ferreira d'Almeida, com referencias e algumas
  alternativas, Edição Revista e Corrigida*, Deposito das Escripturas Sagradas, Lisboa, 1911 ("First Edition,
  1900. 6,000 reprinted 1911."), as transcribed in Project Gutenberg ebook 62383 (plain text, UTF-8).
- 66 books in the printing's own order (its index), each with its own printed title. Chapter and verse numbers are
  counted as printed. Nothing is renumbered to any other versification.
- Book keys (`GEN` … `REV`) are file identifiers for the data. They are never counted.

## R2. What a token is

- A token is a maximal run of non-whitespace characters, split on whitespace only.
- Punctuation stays on its word, as printed. The text is kept exactly: the 1911 orthography (`fórma`, `vasia`,
  `abysmo`, `creou`, `sanctificou`, `d'elle` with its typographic apostrophe `’`), capitals, and accents. Nothing is
  folded, respelled or modernized, and no English gloss enters the data.
- Line wrapping is the transcriber's, not the printer's: lines within a paragraph are joined with a space before
  splitting.

## R3. Callers, italics and the transcriber's marks

- **Callers.** `[1]`, `[2]`, … (cross-references, numbered afresh in each chapter) and `[A]` … `[ANE]` (alternatives,
  lettered through the whole book) are apparatus, not printed words. Each is removed. Where a caller stood between a
  word and its punctuation, or just after an opening bracket, the space it took is closed, so the printed word comes
  back whole (`tremer [3],` → `tremer,`; `([1] Selah` → `(Selah`). Every caller is counted and tied to its note.
- **Italics** (`_havia_`) mark words supplied by the translators. The words are printed, so they are counted where
  they stand; the underscores are markup and are removed. The census gives the number of italic spans as a
  sub-figure.
- **The transcriber's marks are not printed text** and are not counted. They are listed in CENSUS.md: the Gutenberg
  start and end lines, the closing "End of the Project Gutenberg EBook…" line, the transcriber's note ("Nota do
  transcritor: Algumas das referências estão erradas…"), and one query, `o[_o_?]` at Números 5:3, where the printed
  `o` is kept and the query is dropped.

## R4. Verses

- A verse begins at its printed number at the start of a paragraph and runs to the next numbered paragraph.
- The first verse of each chapter is printed with the **chapter** number in place of `1`. It is counted as verse 1;
  its printed number is kept in the census.
- A new chapter begins after the chapter's cross-reference notes, or after four blank lines, or where the printed
  number is the next chapter's number and not the next verse's. Every chapter number is checked against the
  sequence.
- **Oséas 11:5** is printed inside the paragraph of 11:4 (`… lhe dei mantimento. 5 Não voltará …`). It is honoured
  as a verse where it stands. This is the only verse number taken from inside a paragraph.
- **Marcos 4.** The verse between 33 and 35 is printed `31`. It is keyed 34 by its place in the sequence, and the
  printed `31` is recorded. This is the only verse keyed by place rather than by its printed number.
- **Lamentações** prints a Hebrew letter before many verse numbers (`BETH. 4 …`), once with a caller between
  (`GIMEL. [3] 3 …`). **Proverbios 31:10–31** prints the letter after the number (`10 _Aleph._ …`). These letters are
  the **acrostic** kind (R5), not body words.

## R5. Kinds of counted words

| Kind | What it is in this printing |
|---|---|
| **body** | The words of the verses. |
| **title** | Each book's printed title (`O PRIMEIRO LIVRO DE MOYSÉS CHAMADO GENESIS.`). Job's title carries an alternative caller (`[MT]`), which is apparatus. |
| **heading** | The italic section summaries set over passages (`_A creação do ceu e da terra …_`). |
| **chronology** | The bracketed dates set under headings (`[Antes de Christo 4004]`, `[Anno Domini 33]`). The brackets are part of the printed line and stay on their words. |
| **superscription** | The unnumbered titles over psalms (`Psalmo de David, quando fugiu …`). The printing gives them no verse number, so they are not body. |
| **parallels** | The parallel-passage references set under headings in the Gospels and Acts (`Mar. 1.1-8. Luc. 3.1-18.`). |
| **acrostic** | The Hebrew letters of the alphabetic poems: Psalm 119's stanza heads (`_Aleph._`), Proverbios 31:10–31 and Lamentações (R4). |
| **xref** | The cross-reference notes (`[1] Pro. 8.23. Heb. 1.10 e 11.3.`), numbered in each chapter. The caller is not counted. |
| **alt** | The alternatives (`[A] ou, estações.`), lettered through the book. The transcription gathers them at the end under `NOTAS`; the label is not counted. |
| **front** | The title page and the two indices (Old and New Testament), the line `FIM DO VELHO TESTAMENTO.`, and the New Testament's title. |

- The heading `NOTAS` over the gathered alternatives is recorded and not counted. It is most likely the
  transcriber's gathering (the printing set its alternatives in the margins), and this transcription cannot settle
  whether it was printed.

## R6. The two witnesses

- The primary is the Gutenberg text. The second witness is `seven1m/open-bibles` `por-arc1911.usfx.xml`. Its README
  names its source as a structured transcription "based on ebook 62383 and the Faithofgod.net scans", so it derives
  from the primary, though checked against scans.
- The witnesses are compared word for word: the body stream book by book, the verses one by one, every note tied to
  its verse, the headings and other units as one stream per book, and the titles.
- Every disagreement prints in the census, and **the counting follows the primary** at each one, as R1 names it. The
  Lean gate proves, at each verse-boundary disagreement, that the two readings hold the same words (or prints the
  word that differs).
