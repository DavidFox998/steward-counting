# Augustine — declaration before counting

Declared 2026-12-13 00:41 PST, before any pin was computed.
Build #6 in the saints queue David approved 2026-12-12.
Steward counting is an exhibition of machinery from a P vs NP problem,
not a solution claimed in hand. The saints belong to everyone.

## Corpus and freeze

### Confessions (first stratum)
- *The Confessions of Saint Augustine*, translated by Edward Bouverie
  Pusey (first published 1838), CCEL text:
  https://www.ccel.org/ccel/a/augustine/confess/cache/confess.txt
  fetched 2026-12-13, 708,873 bytes,
  SHA-256 `91747fdeb40df5c3c39f273b9b63ce513dcf5d3e07bf804030fe38809f158472`.
  CCEL header: "Print Basis: Oak Harbor, WA: Logos Research Systems,
  Inc., 1999; Rights: Public Domain." The translation is Pusey's;
  the 1999 print basis is a reprint, not a new translation.
- Public domain: translation published 1838, pre-1931.
- **Why CCEL, not Gutenberg:** Project Gutenberg #3296 (same Pusey
  translation) carries book divisions only, no chapter markers.
  The CCEL text carries the traditional chapter division, so the
  chapter statement rule can be applied mechanically. Chapter
  division of the *Confessions* is editorial tradition, not
  Augustine's own marking — declared as such.
- 13 books; chapter count frozen from the text's own headings.

### City of God (second stratum)
- *The City of God*, translated by Marcus Dods (with George Wilson
  and J. J. Smith for specified books, as the title page states),
  Edinburgh: T. & T. Clark, **1871** (MDCCCLXXI on the title page).
  Project Gutenberg #45304 (vol. I, Books I–XIII) and #45305
  (vol. II, Books XIV–XXII):
  https://www.gutenberg.org/files/45304/45304-0.txt
  fetched 2026-12-13, 1,315,130 bytes,
  SHA-256 `5d1ec69965356b5106f205442596b466b0c34ef2a13fd29673187016d9a99102`;
  https://www.gutenberg.org/files/45305/45305-0.txt
  fetched 2026-12-13, 1,388,305 bytes,
  SHA-256 `5c7cbd51a99eb6f1aa01d0c386c4a9fde416fbf48b289604be6d6f3cb974a804`.
- Public domain: published 1871, pre-1931.
- 22 books; chapters numbered within each book in the edition,
  count frozen from the text's own headings (queue estimate
  660–661).

### Shorter works — gap declared, not built
The *Enchiridion* and other short works are not in either frozen
source above, so no short-work stratum is counted in this build.
A later build can add them from a clean PD source if David orders it.

## Statement rules (declared before counting)

- **Confessions:** statement = chapter, boundaries by the CCEL
  text's own `Chapter <numeral>` headings within each book.
- **Confessions paragraph fine stratum:** blank-line paragraphs
  within chapters, declared separately, never merged with the
  chapter stratum.
- **City of God:** statement = chapter, boundaries by the edition's
  numbered chapter headings (`N. _<title>._`) within each book.
  The Book I Preface (Augustine's own, before chapter 1) is counted
  as a statement labelled book 1, chapter 0. Each work is its own
  stratum; strata are never merged.

## Cleaning (declared, stripped matter logged in results)

- Confessions: CCEL header, contents (including the editorial
  chapter arguments, which appear only there), book/chapter
  headings, and separator rules stripped. No argument headings
  appear in the body, so no body text is stripped as rubric.
- City of God: Gutenberg header/licence, title pages, contents,
  editor's preface, per-book ARGUMENT blocks (editorial), chapter
  title headings (editorial), inline footnote reference numerals,
  per-book FOOTNOTES blocks, indexes, and transcriber's notes
  stripped and logged. The Book I Preface heading lines are
  stripped; its text is counted (chapter 0 above).
- Letters counted a–z only, case-folded, accents and ligatures
  folded to base letters (æ→ae, œ→oe). Digits and punctuation do
  not count.

## Table and pins

Table a1z26 (a=1 … z=26), declared. Pair pin (L, T): L = letter
count, T = sum of values. Lite pin (L, S mod 1,000,003):
S = sum of position × value, positions 1-indexed over the letter
sequence.

## Bands (Beacon's, declared before counting)

For any stratum with n ≥ 20: **pair 85–100%, Lite 95–100%** unique.
Strata with n < 20 are unbanded and reported as record.

Counted two ways with exact agreement required. Lean spot pins by
`decide`, no sorry, no axioms.

Amendment 2026-12-13 00:44 PST, after a first parse exposed heading
irregularities; the first parse is superseded and not reported.
Three Confessions chapter headings are typographically malformed in
the CCEL text ("Chapter VI--", "Chapter XXi", "Chapter Xi") and are
matched case-insensitively with trailing dashes ignored. City of God chapter
headings end variously: "._", "._[184]" with a footnote reference,
"wisdom_." with the underscore before the period, and "gods?_" with
a question mark; heading consumption ends at any of these.
No statement rule, table, or band changed.
