# Teresa of Ávila — Declaration Before Counting

**Declared:** 2026-12-12 23:59 PST, before any pin was computed.
**Build:** Saints series #2, ordered by David 2026-12-12 ("Let's do the
Saints. As much as we can."), queue approved by David 2026-12-12
("This is a perfect order of things").
**Framing:** steward counting is an exhibition of machinery from a
P vs NP problem, not a solution claimed in hand. The saints belong
to everyone.

## Corpus and freeze (all downloaded 2026-12-12)

Translators David Lewis (1814–1895), Benedictines of Stanbrook,
John Dalton; editor/reviser Benedict Zimmerman O.C.D. Editions
1853–1921, all pre-1931 US public-domain line. **Excluded:**
E. Allison Peers (1944–46) and Kavanaugh/Rodríguez (ICS) everywhere.
Trap honoured: CCEL's Peers *Way of Perfection* claiming public
domain was not used; Stanbrook/Zimmerman 1919 was.

| Work | Frozen source | Bytes | SHA-256 |
|---|---|---|---|
| Life + Relations | Lewis trans., 3rd ed. enlarged, Zimmerman notes (1904). Gutenberg #8120, https://www.gutenberg.org/files/8120/8120-8.txt | 1,114,724 | `2e03f072e3fa36e1255986678bd331565c0306d3fce6ea5abfea4c63ff64304e` |
| Interior Castle | Stanbrook trans., Zimmerman rev., 3rd ed. London: Thomas Baker, 1921. CCEL https://www.ccel.org/ccel/t/teresa/castle2/cache/castle2.txt ("Rights: Public Domain" in its own header) | 549,208 | `7313d5ea4c70c51c69572a04fad72e7ac6fdd824f45bbf50c36f1183d2bed958` |
| Way of Perfection | Stanbrook trans. from autograph, Zimmerman rev., 2nd ed. London: Thomas Baker, 1919. IA https://archive.org/download/wayofperfection00tereuoft/wayofperfection00tereuoft_djvu.txt | 580,208 | `04414875615ecd999418c8a75ebd1e13ec61276fe3ba850d9fea55a2d8669847` |
| Foundations | Lewis trans. (1871), Zimmerman revised ed., London: Thomas Baker, 1913. IA https://archive.org/download/bookoffoundation00tereuoft/bookoffoundation00tereuoft_djvu.txt | 1,115,277 | `d287b9cde00b25239b69e6165ce0acb4d4a8be0c9fed69a17a03bc33b87fb64a` |
| Letters (Dalton selection) | John Dalton trans., London, 1902. IA https://archive.org/download/TheLettersOfSaintTeresa/TheLettersOfSaintTeresa_djvu.txt | 523,258 | `8e1c0987c2d7a0273151243b8eb125a5a2989b5c987c15680fc57b50cd561315` |
| Minor Works | Stanbrook trans., Zimmerman ed., 1913. IA https://archive.org/download/minorworksofstte00tere/minorworksofstte00tere_djvu.txt | 482,601 | `0a7be71557c5ff422687fc5f0129d621b80675c176758ebabfc0426cf4cbb1f1` |

Public domain: every edition above was printed before 1931
(1853–1921); translators/editors as named. The IA files are OCR of
those printings — OCR error is part of the frozen witness and is
declared, not silently corrected (see Limits).

**Letters choice, declared:** Dalton 1902 selection (60 letters,
No. I–LX) counted, declared as a selection. The Stanbrook complete
edition (4 vols., 1919–24, US PD under pre-1931 line) was not
cleanly machine-readable as one verified text in this build; it is
a named gap for a later version, not substituted silently.

**Way redaction, declared:** Valladolid redaction, 42 chapters, as
printed by Stanbrook 1919 (Escorial variants in its notes are
apparatus and stripped). The Escorial 73-chapter first redaction is
not counted in this build; named gap.

**Correction to queue, printed:** queue said Exclamations I–XVII.
This edition's contents and body give **16** Exclamations (I–XVI).
Counted as printed: 16.

## Strata and statement units (never merged)

| Stratum | Unit | Expected n | Band |
|---|---|---|---|
| life-chapters | Prologue + chapter I–XL | 41 | pair 85–100%, Lite 95–100% |
| life-relations | Relation I–XI | 11 | unbanded |
| castle-chapters | Preface + mansion.chapter (7 Mansions, 27 chapters; II = only chapter) | 28 | pair 85–100%, Lite 95–100% |
| castle-paragraphs (fine) | numbered paragraph within Castle chapters | hundreds | pair 85–100%, Lite 95–100% |
| way-chapters | chapter I–XLII (Valladolid) | 42 | pair 85–100%, Lite 95–100% |
| foundations-chapters | Prologue + chapter I–XXXI | 32 | pair 85–100%, Lite 95–100% |
| letters-dalton | letter No. I–LX (selection) | 60 | pair 85–100%, Lite 95–100% |
| exclamations | Exclamation I–XVI | 16 | unbanded |
| conceptions | her Introduction + chapter I–VII | 8 | unbanded |
| poems | Poem 1–36 as printed (attribution varies, Zimmerman flags) | 36 | pair 85–100%, Lite 95–100% |
| maxims | numbered maxim | as printed | banded iff n≥20 |
| maxims-additional | numbered additional maxim | as printed | banded iff n≥20 |

Bands are Beacon's, attributed: chapter/letter strata pair
85–100%, Lite 95–100% where n≥20; smaller strata unbanded —
near-100% at small n proves almost nothing and is reported as
record. The Mansions are Teresa's own architecture; chapter
arguments in Life/Foundations are in her hand (Zimmerman), printed
Castle/Way headings and Lewis paragraph numbering are editorial.
All declared here, not assumed.

## Cleaning rules (declared, consistent across works)

Counted: body text of each statement only.
Stripped and logged by count, never silently:
- chapter headings, titles, and **arguments/summaries — stripped
  consistently in every work**, including where they are Teresa's
  own (Life, Foundations), because they are summaries of the body,
  not the body; the rule is one rule for all works.
- footnotes/endnotes and footnote markers; introductions, notes,
  contents, indexes, appendices, editorial summaries in brackets
  (Letters), running heads, page numbers, "Digitized by" lines,
  Gutenberg/CCEL headers and licence, Zimmerman's Introductory
  Note to Castle VI.III.
- Excluded matter named: Way Protestation and Subject Matter;
  Foundations volume's Granada appendix, Visitation of Nunneries,
  Rule and Constitutions (hers, but separate works — named gap,
  not counted in this build); Minor Works miscellaneous/witness
  pieces (breviary papers, last days, manifestations, canonisation
  bull); Letters appendices.
- IA OCR: hyphenated line-breaks rejoined; spaced type collapsed
  by letter extraction; footnote paragraphs at page foot stripped
  by declared heuristic (paragraph opening with footnote siglum
  pattern, not body paragraph number); running heads stripped by
  pattern. Residual OCR/footnote contamination is a stated limit
  of the IA strata (Way, Foundations, Letters, Minor Works), not
  repaired by hand.

## Table and pins

Table a1z26 on English letters only: case folded, accents folded
to base letter (á→a, ñ→n), æ→ae, œ→oe; all non-letters dropped.
Pair pin (L, T): L = letter count, T = sum of values.
Lite pin (L, S mod 1,000,003): S = sum of position × value,
positions from 1. Uniqueness = distinct pins / n. Counted two
ways (independent recount from staged TSV letter sequences is not
possible — TSVs carry pins; second count is an independent
re-parse with a separate implementation of pin arithmetic and
collision counting, exact agreement required). Lean spot pins by
`decide`, no sorry, no axioms.
