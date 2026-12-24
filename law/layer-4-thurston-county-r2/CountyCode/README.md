# Law Steward, Layer 4: Thurston County Code of Ordinances (Supplement 79)

*Built for the Thurston County Public Defense desk. Not delivered, not published, nothing minted. Gated by Talitha
before anything else happens.*

## The instrument

The code proper is held in Lean 4 as data, one module per title. Each section is a unit with four token lists:
its title words, its body, its trailing history note, and its editor's or cross-reference note paragraphs. The census
is proved against that data by the Lean kernel:
- every section's four counts;
- every chapter's totals;
- every title's totals;
- the grand totals.

A quotation is checked by position: a span of a section either returns exactly the words held there, or the citation
is refused. The package records what the pinned book prints, where, and how much. It claims nothing about meaning.

## The pin

- Thurston County Code of Ordinances, Municode whole-code PDF, **Supplement 79** (online content through
  December 2, 2026; codified through Resolution No. 16654, adopted October 6, 2026).
- `thurston-county-code-supp79.pdf`: 48,544,345 bytes, 2,524 pages, SHA-256
  `5a72bdbc3f67ef017397141bd92263f43d86735711f8b9805bb30ef4ebadd11e`.
- The PDF is not redistributed here and nothing is extracted from it here.

## The census of record (Talitha, 2026-12-22), in `census/`

| file | SHA-256 |
|---|---|
| `census.json` | `978430dcff398b57b3ec5760a05af550fcde4c869ccb7530c46bef645f3e19ac` |
| `body-tokens-v2.json` | `0413015bd9274c035abeeb1177fdf9e16685e1018a55d6d6575a67221631c1fa` |
| `apparatus-tokens-v2.json` | `5c3b33cfd05abe6b779191954f5269bcb22fc131ae2eda499d6eb853ca6b8255` |
| `CENSUS.md` | `524b8d44c7e3734504dd9f1ec4ae77fb77dbc7d2f9aa04ed6e0334c4ea180737` |
| `superseded-tokens-v2.json` | `27d1586d1070f7d797f51904a47421e2c97dff88cff16ed5775b693e1d6bd4d7` |

The generator checks all four hashes and stops on any mismatch. The token files are the v2 edition, keyed
title → chapter → section, per the addendum (`census/ADDENDUM-FOR-CLAUDE-2026-12-22.md`). No earlier token file is used.

## Totals (proved, in `County/Census.lean`)

| | words |
|---|---|
| Body | **964,735** (`total_body`) |
| Section titles | **13,252** (`total_title`) |
| History notes | **37,394** (`total_hist`) |
| Note paragraphs | **8,619** (`total_note`) |

- **4,476 sections** (`total_sections`), **436 chapters** (`total_chapters`) and **26 titles** (`total_titles`).
- Chapter apparatus (25,158 words: chapter heads and Sections lists) is a census figure for a kind this package does
  not hold as data. It is stated here and not proved.
- **Superseded printings** are counted apart, in `County/Superseded.lean`: chapters 14.35 and 21.64, 14 sections,
  body 1,460 (968 + 492), titles 39 (20 + 19), history 72 (48 + 24), notes 0, total 1,571. They are proved against
  their token data (`superseded_body`, `superseded_title`, `superseded_hist`, `superseded_note`,
  `superseded_sections`, `superseded_total`). They are in no total of the code proper.

## Method, in one paragraph

The book does not yield to a flat text extraction: two-column pages interleave and tables break line order. So the
census rests on a coordinate extraction (PyMuPDF; every line with its page, column and position; two-column pages
read column-major), parsed by a state machine written for this book. Corpus: the code proper, from "Title I" to just
before the Code Comparative Table. The Charter, tables and index are excluded by kind. A word is a whitespace-delimited
token as printed. The unit is the section, keyed title.chapter.section as printed. A reserved range printed as one
heading stands as one unit.

Talitha verified the census in four ways:
- the section set, by two independent extractors and parsers;
- word conservation across the corpus (84 words, 0.008%, unaccounted);
- nine spot counts by independent routes;
- chapter rosters checked against the printed Chapters lists.

`CENSUS.md` prints all of this in full.

## Named limits (from `CENSUS.md`, stated, not smoothed)

- **Listed, not printed.** Ten sections appear only in their chapter's Sections list:
  - 5.17.020, 5.17.030 and 5.17.040;
  - 10.10.030, 10.10.070 and 10.36.050;
  - 12.105.050 and 14.33.160;
  - 15.18.050 and 15.18.060.

  Each stands with its list title, an empty body and `listedOnly = true`, proved per section (`s_<key>_listed_only`).
- **Printed, not listed.** These are found units and stand as found: 6.42.030/.040 (the list's glyphs are damaged at
  those entries), 18.48.040, 21.58.010, 22.04.201, 22.04.448, 22.04.532, 22.04.567.5, 21.06.670.5, 21.06.696.5 and
  23.04A.050.
- **Title 20's roster ghost.** The roster lists ch. 20.04, which the book does not print, so it is not a chapter here.
  Ch. 20.35 is printed but missing from the roster, and it stands here as printed.
- **5.36.040 inside ch. 8.36.** It is printed under that number in the list and in the body heading alike, and stands
  under its printed number in ch. 8.36's sequence, with a comment in the data.
- **Chapter 23.05A is not split out.** It has 13 section headings but no chapter heading line of its own. The census
  counts its span inside ch. 23.05, and so does this package (comment on `c_23_05`).
- **Table chapters.** The development-code use tables (chs. 23.04, 23.05, 23.06 and kin) rest on the coordinate parse
  and the spot counts, not on the two-extractor agreement that covers the prose chapters.
- **Reserved.** Titles 4, 7 and 11 print no chapters and stand as empty titles. Twenty-two chapters print no sections
  and stand as chapters with none: 2.08, 2.41, 2.42, 2.44, 2.52, 2.54, 2.64, 2.66, 2.68, 2.76, 2.80, 5.24, 13.28, 13.52,
  14.40, 14.42, 14.45, 15.11, 15.13, 21.13, 22.21 and 22.28. Three reserved ranges stand as single units, keyed as
  ranges: 5.68.060-120, 18.10.060-090 and 24.30.100-420.
- **Out-of-order sections** (e.g. 20.07.020, 21.53.030) stand under their own numbers where they print.
- **Title order.** The titles follow the census order, in which Title 26 prints after Title 17.
- **Superseded printings: data-backed (completed 2026-12-22).** The first build recorded the superseded printings'
  totals as counts only, because the census files then carried no token lists for them. With
  `superseded-tokens-v2.json` (SHA-256 `27d1586d…d4d7`), `Superseded.lean` now holds each superseded section's four
  token lists, its counts proved against them, the two chapters' totals, and the combined totals, built up the same
  way as the titles. Their constants are `ss_<key>` and `cs_<chapter>`, apart from the governing sections, which share
  their keys.

## Layout

- `County/Core.lean`: the structures (`Sec`, `Chapter`, `Title`), the sums, the composition lemmas and the desk tool
  (`Sec.quote`, `Sec.verify`). Hand-written.
- `County/T01.lean` … `T26.lean`: the data, one module per title, each ending in its `title_NN` record. Titles 20, 21,
  23 and 24 run past 100,000 tokens and are split at chapter boundaries into `TNNP1` and `TNNP2`, which `TNN` imports.
  Lists longer than 1,500 words are held as joined pieces (58 bodies).
- `County/Census/T01.lean` … `T26.lean` (with the same parts): per-section counts, per-chapter totals and section
  counts, and the title roll-ups. `County/Census.lean` holds the grand totals.
- `County/Superseded.lean` and `County/Examples.lean`.

Section `1.04.010` is the constant `s_1_04_010`. Its chapter is `c_1_04` and its title is `title_01`.

## The desk tool

```lean
theorem q_1_04_010_first : s_1_04_010.quote .body 1 6 =
  some ["The", "auditor", "is", "empowered", "to", "procure"] := by decide
theorem misquote_1_04_010 :
  s_1_04_010.verify .body 1 4 ["The", "auditor", "is", "authorized"] = false := by decide
```

`Examples.lean` quotes the following, all exactly:
- 1.04.010: its first words, its full body, its title and its history note;
- the full bodies of 5.68.050 and 15.12.120.

It also proves four checks: a misquote of 1.04.010 that does not check, the correct quote that does, an out-of-range
refusal, and the listed-only section 5.17.020.

The body of 5.68.050 is quoted as the census holds it. The printed line break "admin- ister" stands as two tokens, and
an older ordinance parenthetical printed inside the body text is body.

## Audit

sorry 0, native_decide 0, no `axiom` declarations. Every theorem reports `does not depend on any axioms`
(`audit-axioms.lean`, `audit-axioms.out`; the count is in STUDY-NOTE.md).

## Build

Toolchain `leanprover/lean4:v4.12.0`, no dependencies. Run `./build.sh`, which builds module by module, then the whole
library (`build.log`). To regenerate: `python3 -I generator/build_county.py .`
