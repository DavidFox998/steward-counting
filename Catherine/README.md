# Catherine of Siena — steward kernel

Build #5 in the saints queue David approved 2026-12-12. Declaration
before counting: `DECLARATION.md` (2026-12-13 00:34 PST, two cleaning
amendments noted in it, both before the reported count).
Steward counting is an exhibition of machinery from a P vs NP problem,
not a solution claimed in hand. The saints belong to everyone.

## Corpus

- **Dialogue** — Thorold translation, **1896 full edition**, 148
  chapters. The 1907 "new and abridged edition" (CCEL text; IA item
  `dialogueofseraph00cath`, title page verified) was fetched,
  identified, and rejected. Frozen source: IA
  `seraphicvirginca00cathuoft` djvu OCR, 899,349 bytes, SHA-256
  `c076ebdd…a4f15`. Public domain (1896). OCR witness declared: pins
  witness this frozen OCR text. Chapter numbering is editorial
  (Gigli/Thorold), declared, not Catherine's own marking. Two chapter
  numerals OCR-misread (ch. 21 "XXX", ch. 146 "CLXVI"); labelled by
  order, printed numeral recorded in the TSV.
- **Letters** — Scudder selection (1905), Gutenberg #7403, 631,702
  bytes, SHA-256 `0222e241…9140`. Public domain (1905). Selection of
  60 counted letters from the ~380-letter corpus. Scudder's editorial
  introductions stripped (79,894 chars logged). Four headed sections
  excluded and logged: Daniella of Orvieto (excerpt begins mid-text,
  no salutation boundary), Her Spiritual Children in Siena (group
  header), Certain Holy Hermits and Master Raimondo of Capua
  (editorial-intro sections; the letters themselves are counted under
  the following headings).
- **Prayers — gap declared, not built.** No clean public-domain
  English translation of the 26 Prayers exists (Noffke 1983 is
  copyrighted; Gardner 1907 checked, no prayers appendix). Italian
  original is public domain; a later build if David orders it.

## Results (counted two ways, exact agreement)

Bands declared before counting, strata with n ≥ 20: pair 85–100%,
Lite 95–100%.

| Stratum | n | Pair unique | Lite unique | Max class | Median L |
|---|---|---|---|---|---|
| Dialogue chapters | 148 | **100.00% PASS** | **100.00% PASS** | 1 | 3,148 |
| Letters | 60 | **100.00% PASS** | **100.00% PASS** | 1 | 5,163 |
| Dialogue paragraphs | 719 | 99.86% PASS | 100.00% PASS | 2 (pair) | 628 |
| Letters paragraphs | 461 | 85.68% PASS | **85.68% FAIL** | 67 | 657 |

Total letters counted: Dialogue 537,096; Letters 355,947.

Collisions, honestly:
- Chapters and letters: none. Every chapter and every letter carries
  a unique pin under both pair and Lite.
- Dialogue paragraphs: one pair collision, (302, 3640) ×2, chapters
  C and CX — distinct passages, Lite separates them.
- Letters paragraphs: one class of 67 — the salutation refrain "In
  the Name of Jesus Christ crucified and of sweet Mary:", identical
  statement, one pin, correctly. It alone drives Lite below band:
  identity, not confusion, but the band failure is printed as a
  failure. Excluding the refrain class, letters paragraphs are
  394/394 unique.

Cleaning log: Dialogue introduction/contents/rubrics/running heads
stripped (rubric per chapter logged at build); a first count exposed
OCR-mangled running heads as a repeated paragraph class — cleaner
amended, recount reported, first count superseded (see
DECLARATION.md). Letters editorial matter stripped as above.

## Files

- `DECLARATION.md` — declaration before counting, freeze, bands
- `dialogue-chapters.tsv` — 148 chapter pins
- `letters.tsv` — 60 letter pins
- `paragraphs.tsv` — paragraph fine strata pins
- `StewardCatherine.lean` — 5 Lite spot pins by `decide`
  (Dialogue ch. 57/52/20, Letters 48/54), Lean 4.12.0,
  `#print axioms` none for all five, verified by running
- `lean-toolchain`
