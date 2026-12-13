# Catherine of Siena — declaration before counting

Declared 2026-12-13 00:34 PST, before any pin was computed.
Build #5 in the saints queue David approved 2026-12-12.
Steward counting is an exhibition of machinery from a P vs NP problem,
not a solution claimed in hand. The saints belong to everyone.

## Corpus and freeze

### Dialogue (primary stratum)
- *The Dialogue of the Seraphic Virgin Catherine of Siena*, translated
  by Algar Thorold, London: Kegan Paul, Trench, Trübner & Co., **1896**
  — the full edition, 148 chapters in Thorold's numbering, four
  treatises (Divine Providence, Discretion, Prayer, Obedience).
- **Abridgement trap honoured:** the CCEL text and the Internet Archive
  item `dialogueofseraph00cath` are the **1907 "new and abridged
  edition"** (title page verified in the scan). That text was fetched,
  identified, and **rejected**. The frozen source is the 1896 full
  edition, IA item `seraphicvirginca00cathuoft` (University of Toronto
  copy), djvu OCR text:
  https://archive.org/download/seraphicvirginca00cathuoft/seraphicvirginca00cathuoft_djvu.txt
  fetched 2026-12-13, 899,349 bytes,
  SHA-256 `c076ebdd4b63f5dfe555eb11d9a2b555fd1b8196da0622f900c91bc4408a4f15`.
- Public domain: published 1896, pre-1931.
- **OCR witness declared:** the frozen text is scan OCR with spaced
  type and character errors. Pins witness this frozen OCR text, not a
  critical edition. Two chapter numerals are OCR-misread (ch. 21
  printed "XXX", ch. 146 printed "CLXVI"); chapters are labelled by
  order with the printed numeral recorded, nothing silently repaired.

### Letters (second stratum)
- *Saint Catherine of Siena as Seen in Her Letters*, translated/edited
  by Vida D. Scudder (1905), Project Gutenberg #7403,
  https://www.gutenberg.org/files/7403/7403-8.txt
  fetched 2026-12-13, 631,702 bytes,
  SHA-256 `0222e2412c3364efcdfa0b464e3b64a0147474e52219f16f396b784444e79140`.
- Public domain: published 1905, pre-1931. A selection (64 headed
  sections) from the ~380-letter corpus, declared as a selection.

### Prayers — gap declared, not built
The 26 Prayers (Orazioni) have no clean public-domain English
translation: the standard English version is Suzanne Noffke (Paulist
Press, 1983), copyrighted. Gardner 1907, checked at freeze, contains
no prayers appendix (its appendix is unpublished letters). No Prayers
stratum is counted. Italian original is public domain; an Italian
stratum is a later build if David orders it.

## Statement rules (declared before counting)

- **Dialogue:** statement = chapter, boundaries by the edition's own
  CHAPTER headings (148). Chapter numbering is editorial (Gigli's
  division tradition, Thorold's numbering) — declared as such, not
  Catherine's own marking.
- **Letters:** statement = letter, boundaries by Scudder's TO headings;
  letter text begins at Catherine's salutation ("In the Name of Jesus
  Christ crucified…", or where that line is absent, her "Dearest …
  I Catherine" opening — amended 2026-12-13 00:39 PST, still before
  counting, after inspection showed four letters open so). Scudder's
  editorial introductions before the salutation are stripped and
  logged. Headed sections with neither opening (group headers, or an
  excerpt beginning mid-text with no detectable boundary) are excluded
  and logged.
- **Paragraph fine stratum:** blank-line paragraphs within Dialogue
  chapters and within Letters, declared separately, never merged with
  the chapter/letter strata. OCR paragraph breaks in the Dialogue are
  unreliable; declared.

## Cleaning (declared, stripped matter logged in results)

- Dialogue: introduction, contents, treatise running heads, page
  numbers (including OCR-mangled running heads whose page numerals
  were misread as letters — cleaner amended 2026-12-13 after a first
  count exposed them as a repeated 25-letter paragraph class; the
  first count is superseded and not reported), chapter summary
  rubrics (Thorold's arguments, not
  Catherine's words), and printer's colophon stripped. Rubric rule
  (amended 2026-12-13 00:37 PST, still before counting, after OCR
  inspection showed full-caps body openings are OCR-corrupted): the
  first paragraph after a CHAPTER heading is the rubric and is
  dropped, treatise-title lines excepted; dropped rubric logged per
  chapter.
- Letters: Gutenberg header/licence, contents, Scudder's introductory
  essay and per-letter editorial introductions, and editorial
  footnotes stripped and logged.
- Letters counted a–z only, case-folded, accents folded to base
  letter. Digits and punctuation do not count.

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
