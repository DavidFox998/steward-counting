# Counting rules — Santa Biblia, Reina Valera 1909

Declared before the census was generated. They fit this book as the primary witness gives it. Witness reconciliation
(see CENSUS.md §2) ran first, on the raw parse, and the counting follows it.

## R1. The book

- The pin is *Santa Biblia — Reina Valera 1909*, as the primary witness gives it: eBible.org `spaRV1909`, USFM zip,
  66 files (Génesis … Apocalipsis), in the witness's own order. That order is the Protestant canon of 66 books.
- Book order, chapter numbers and verse numbers are the witness's own, counted as given (1909 numbering). Nothing is
  renumbered to any other versification.

## R2. What a token is

- A token is a maximal run of non-whitespace characters in the printed text, split on whitespace only (Unicode
  `str.split()`).
- Punctuation stays on the word it is printed against (`luz:`, `¡OH`, `¿Es`), exactly as printed.
- Nothing is normalized. Accents and the period orthography (`fué`, `vió`, `á`, `crió`, the circumflex forms `â ê î ô û`)
  are kept as given. Capitals are kept, including the capitalized opening of each book (`EN el principio`).
- Case is not folded and characters are not replaced. The witness text is already Unicode NFC; that is checked, not
  applied.
- No English gloss enters the data. The book codes (`GEN` … `REV`) are the witness's own file identifiers. They are
  keys only, never counted.

## R3. What is markup and not text

- Strong's-number wrappers (`\w …|strong="…"\w*`, `\+w … \+w*`) are the witness's tagging, not printed text. The
  wrapped words are kept and the tags are dropped.
- `\add … \add*` marks words the translators supplied. Those words are printed, so they are counted as body text and
  the markers are dropped. The census reports supplied spans separately, as a sub-figure, never as a separate total.
  Spans can begin or end inside a printed word (the enclitic `haber·lo` prints as `haberlo`); the word is counted once,
  whole.
- Paragraph markers (`\p`) carry no text and are not counted.

## R4. Kinds of counted words

- **body**: the words of each verse, `\v` to the next `\v` or `\c`.
- **title**: the printed book title (`\mt1`), one per book, counted as its own kind. In this witness it has no `1` on
  1 Chronicles (`Crónicas`); counted as given.
- **Not counted:** `\id`, `\h`, `\toc1`, `\toc2`. These are the witness's running-head and table-of-contents fields,
  not printed body or title text. They are recorded in census.json for reference only. (Josué carries `\toc1` twice,
  noted.)
- **Psalm superscriptions** (`Salmo de David, …`) are not separated in either witness; both give them as the opening
  words of verse 1. They are counted where the witnesses put them, inside verse 1 (body), and this is stated rather
  than re-cut. Neither witness marks them off, and cutting them would force the house's category onto the text.

## R5. Verses carrying no text

- A verse marker with no text after it prints nothing. It is not a printed verse, so it is not counted as one and
  holds no tokens. Every such marker is listed in the census by reference, with the reading of the second witness at
  the same place.

## R6. Witness disagreements

- The witnesses are compared token by token, book by book, over the whole text stream, and verse by verse.
- Where the token streams differ, the difference prints in the census.
- Where verse boundaries differ, the census prints both readings. The counting follows the primary witness (eBible
  `spaRV1909`), as R1 names it, at every such place. The Lean gate also proves, at each such place, that the two
  readings hold the same tokens, in the same order, split differently.
