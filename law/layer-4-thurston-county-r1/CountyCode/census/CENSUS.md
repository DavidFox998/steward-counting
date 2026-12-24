# Census — Thurston County Code of Ordinances, Supplement 79

Counted 2026-12-22 by Talitha, from the pinned publication. This is
Layer 4 of the Law Steward, counted ahead of the court rules and the
RCW core on David's ruling of 2026-12-21. Machine-readable census:
`census.json` in this folder; per-section body text: `census/`
working papers (`method-a-final-tokens.json`).

## The pin

- Thurston County Code of Ordinances, Municode Library whole-code
  publication PDF, **Supplement 79** (online content through
  December 2, 2026; codified through Resolution No. 16654, adopted
  October 6, 2026).
- File: `source/thurston-county-code-supp79.pdf`, 48,544,345 bytes,
  2,524 pages, SHA-256
  `5a72bdbc3f67ef017397141bd92263f43d86735711f8b9805bb30ef4ebadd11e`.
- Pin doctrine: a new supplement is a new pin; the difference between
  pins prints as a delta census. The Charter and the comparative /
  disposition tables and index stand outside the code titles and are
  excluded by kind.

## The count

Corpus = the code proper, from the "Title I" heading to just before
the Code Comparative Table. A word is a whitespace-delimited token as
printed. Units are sections, keyed title.chapter.section (a chapter
number may carry a letter, 20.08A; a section number may carry a
decimal tail, 14.20.035.5; a reserved range printed as one heading,
e.g. 5.68.060—5.68.120, stands as one unit as published).

| Kind | Words |
|---|---|
| Body (the sections' own words) | **964,735** |
| Section titles (heading lines, tallied apart) | 13,252 |
| History notes (trailing ordinance parentheticals) | 37,394 |
| Editor's / cross-reference note paragraphs | 8,619 |
| Chapter apparatus (chapter heads, Sections lists) | 25,158 |
| **Governing total classified** | **1,049,158** |
| Superseded printings (counted apart, below) | 1,571 |

- **4,476 sections** in **436 chapters** across **26 titles**
  (titles 4, 7, 11 are Reserved and print no chapters; 22 of the 436
  chapters are reserved chapters with no sections, as published).
- Two chapters are printed twice (looseleaf reprints). The later
  printing governs; the superseded printings are counted apart:
  chapter 14.35 (Supp. printing superseded; 5 sections, body 1,466
  words with ch. 21.64 below) and chapter 21.64 (Supp. No. 53 printing
  superseded by Supp. No. 71; 9 sections). Superseded totals: body
  1,460, titles 39, history 72.
- Largest chapters by body words: ch. 1.08 (election precincts,
  52,109 across 345 sections — mostly boundary descriptions),
  ch. 23.02 (21,523), ch. 23.05 (20,894, including the 23.05A span
  named below), ch. 24.25 (18,778), ch. 24.30 (18,073).

## How it was verified

This book does not yield to a flat text extraction (two-column pages
interleave, tables break line order), so the count rests on a
coordinate extraction (PyMuPDF; every line with page, column, and
position; two-column pages read column-major), parsed by a state
machine written for this book (`census/parse_final_a2.py`). Checks:

1. **Section set, two ways.** An independent parse of a plain
   pdftotext extraction (different extractor, different code)
   produced 4,477 sections; 4,473 are common to both, and every
   difference was inspected and ruled (extraction garbles and
   running-head repeats, listed in the working papers).
2. **Word conservation.** The corpus holds 1,066,863 words;
   11,630 are page furniture (folios, supplement footers, catchlines).
   Of the remaining 1,055,233, the census classifies 1,050,729; the
   residual 4,504 is unit-label tokens (section numbers and title
   headings are labels, not words) plus 84 words (0.008%) unaccounted.
3. **Spot counts.** Nine sections recounted by independent routes
   (fresh page extractions and boundary-to-boundary span counts):
   six exact (1.04.010, 1.08.1457, 2.03.010, 5.36.040, 15.12.120,
   21.64.020), one off by a single running-head token (20.07.020),
   two differing only by material the recount's span included and
   the census classifies elsewhere (5.68.050, 12.68.005).
4. **Chapter rosters.** Each title's printed Chapters list was
   compared against the census's chapters: agreement except the
   source features named below.

## Source features and named limits (printed, not smoothed)

- **Listed, not printed.** Some sections appear in their chapter's
  Sections list and nowhere else in the book (verified: the number
  occurs exactly once in the whole publication): 5.17.020–.040,
  10.10.030, 10.10.070, 10.36.050, 12.105.050, 14.33.160,
  15.18.050, 15.18.060, and ch. 6.76's 6.76.070 pattern. They stand in
  the census as listed-only units (list title words, zero body).
- **Printed, not listed.** Some bodies exist that their chapter's
  list omits: 6.42.030/.040 (the list's glyphs are damaged in the
  PDF at exactly those entries), 18.48.040, 21.58.010, 22.04.201,
  22.04.448, 22.04.532, 22.04.567.5, 21.06.670.5, 21.06.696.5,
  23.04A.050. They stand as found units.
- **No-list chapters.** Chapters 10.30 and 14.22 print no Sections
  list; their sections stand on their body headings. Chapter 14.22
  is an adopted uniform code with subchapters.
- **Roster ghosts.** Title 20's roster lists ch. 20.04, which does
  not exist in the book (no heading, no sections); ch. 20.35 exists
  but is missing from the roster as printed.
- **An anomalous number.** Inside ch. 8.36, one section is printed —
  in the list and in its body heading alike — as **5.36.040**. It is
  counted as printed, inside ch. 8.36's sequence.
- **Chapter 23.05A** (Urban Village design guidelines) is listed in
  Title 23's roster and its 13 section headings print, but the
  chapter has no chapter heading line of its own and is set in a
  different layout; its text is counted within ch. 23.05's span in
  this census. Separating it is future work at the next pin.
- **Table chapters.** The development-code use tables (chs. 23.04,
  23.05, 23.06 and kin) are counted from the coordinate reading; a
  plain-text extraction loses much of their text, so their figures
  rest on the coordinate parse and the spot counts, not on the
  two-extractor agreement that covers the prose chapters.
- **Out-of-order sections.** A few sections print out of numeric
  order on the page (e.g. 20.07.020, 21.53.030); they are counted
  under their own numbers wherever they stand.

## Files

- `census.json` — the census: pin, totals, every section's title /
  body / history / note word counts, listed-only flags.
- `census/method-a-final-tokens.json` — every section's body token
  stream (the quotation-check source for this book).
- `census/RULES.md` — the counting rules as declared before counting,
  with the amendments the book itself required.
- `source/PIN.md`, `PHASE-NOTE.md` — the pin record and the layer
  ruling.
