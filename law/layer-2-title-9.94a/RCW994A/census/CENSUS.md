# Census — RCW 9.94A, Sentencing Reform Act of 1981 (Law Steward, Layer 2)

Counted 2026-12-23 by Claude, on the order of 2026-12-23 (pin, census and build on Claude's side; Talitha gates).
Machine-readable census: `census/census.json` (per-section tokens and counts, superseded printings apart). Counting
rules: `census/RULES.md` (the Title 9A rules, with the amendments this chapter required). Parser: `census/parse_994a.py`.
Verification: `census/verify_994a.py`, with its output in `census/verify-output.txt`. Both are adapted from Talitha's
Title 9A parser and verifier.

## The pin

The Code Reviser's combined-chapter PDF for chapter 9.94A, as published.
- File: `source/rcw-9.94A.pdf`, **1,315,535 bytes, 229 pages, SHA-256
  `abb7cd44bd04a0af02b2d88ec070d9c1ca398038f908660097a87c65d8231bee`**.
- Talitha fetched it from lawfilesext.leg.wa.gov on 2026-12-23 and passed it through Drive as `rcw994a-pin.pdf`.
- It was hashed on receipt and matched the order's table before anything was counted. The page count agrees by
  `pdfinfo` and by the 229 page footers.

**One certification date, whole chapter:** every one of the 229 footers reads "Certified on 12/7/2026". The pin has no
title front matter. 9.94A is a chapter of Title 9, taken as its own phase. A re-certification after this pin is a new
pin and a delta census, never a silent update.

## The count

A word is a whitespace-delimited token as printed in the default extraction. Hyphen-broken words count as printed and
are never rejoined in the counts. The kinds are:
- **TITLE WORDS:** the section caption, counted apart;
- **BODY:** the operative text;
- **HIST:** the trailing bracketed history line;
- **NOTE:** reviser's and editorial notes standing with the section;
- **chapter apparatus:** the chapter title, the Sections list, and the eleven part headings in both their printings,
  counted apart.

Section-number labels, the chapter heading line and page furniture are counted in no kind, and are accounted for in
the conservation check.

**Chapter 9.94A — 165 sections:**

| Measure | Count |
|---|---:|
| Body — the sections' operative words | 77,483 |
| Title words (captions) | 990 |
| History lines (apparatus) | 5,388 |
| Notes (apparatus) | 17,934 |
| Chapter apparatus | 1,221 |
| Superseded printings | 0 sections, 0 words |

- 141 sections carry notes and 24 carry none. Every section carries a history line.
- The longest body is 9.94A.745 (Interstate compact for adult offender supervision), 5,707 words, then 9.94A.030
  (Definitions), 5,445. The shortest is 9.94A.520 (Offense seriousness level), 11 words.
- All four kinds together: 101,795 tokens.

| Chapter | Certified | Sections | Title | Body | Hist | Note | Apparatus |
|---|---|---:|---:|---:|---:|---:|---:|
| 9.94A Sentencing Reform Act of 1981 | 12/7/2026 | 165 | 990 | 77,483 | 5,388 | 17,934 | 1,221 |
| **Total** | | **165** | **990** | **77,483** | **5,388** | **17,934** | **1,221** |

## What the book itself required — findings

- **No section is printed twice; superseded is zero.** There are 165 sections listed and 165 printed body-bearing, in
  listed order. None was listed-not-printed or printed-not-listed, and there are no misnumberings. Two heading-shaped
  cross-references are body text of their hosts: a wrapped sentence beginning a line with "RCW 9.94A.740" inside
  9.94A.171, and one beginning "RCW 9.94A.535" inside 9.94A.537. Both were read by eye. The
  governing-printing rule stands in the parser and fires zero times.
- **Part headings.** Eleven all-caps part headings group the sections. Each prints in the Sections list and once in
  the body before its part's first section; both printings are counted in apparatus.
- **Table headings print the number alone.** The four table sections (9.94A.510, .515, .517, .518) print their RCW
  number on its own line, with the caption after the page break.
- **Displaced caption fragments.** At 9.94A.515 the default extraction emits "level." (the end of its caption) ahead
  of the caption, and at 9.94A.517 "(1)" (the body's first subsection mark). Both were restored to reading order,
  which the `-layout` extraction confirms. The tokens are the default extraction's.
- **Displaced history brackets.** In four sections the default extraction emits a history bracket's head after its
  tail: 9.94A.520, 9.94A.645, 9.94A.7703 and 9.94A.833. The 9A repair restores the order; tokens and counts are the
  default extraction's.
- **One correction against the first run.** The first run read 9.94A.74504 wrong. The note after its history line
  opens with a lead the 9A note-lead pattern did not admit (a hyphen, and more than 60 characters). So the parser took
  a bracket inside the notes as the history line, and 69 note and history words stood in the body. The classification
  audit caught it (a history-pattern bracket stood in a body), and the amended pattern (RULES.md) corrects it:
  9.94A.74504 now reads body 63, history 17, notes 98. No other section moved. The figures above supersede the first
  run, whose numbers were never census figures.
- **Grid cells printed without a space.** In Table 1 two pairs of adjacent cells print with no space between them:
  "32y10m36y" in row XV, and "17y11m20y5m". The PDF's word boxes read each as one word, and so do both extractions.
  Each counts as one token, as printed.

## How it was verified

`census/verify_994a.py` re-derives everything it can a second way (output in `census/verify-output.txt`):

- **Two independent extractions agree.** The `-layout` extraction is segmented by its own typesetting (indented body
  headings; the Sections list as number-plus-caption lines; part headings read from its own head) and classified by
  the same kind rules. Per section, the canonical token multiset agrees with the census for the whole unit and for each
  kind separately: **165 of 165 sections, no disagreements**. The chapter apparatus multiset also agrees. (For this
  comparison only, hyphen-broken words are rejoined and hyphens stripped.)
- **Count differences are hyphen tokenization alone.** Kind counts differ in 21 sections, by 26 tokens; the `-layout`
  mode splits line-break hyphens that the default mode glues. Counts stand from the default extraction, as in Title 9A
  and the court rules.
- **Token order differs in the five table sections only:** 9.94A.510, .515, .517, .518 and .550. That is named below.
- **Word conservation closes exactly, in both extractions.**
  - Default: 105,410 tokens = furniture 2,061 + chapter heading 3 + apparatus 1,221 + section labels 330 + title 990
    + body 77,483 + hist 5,388 + note 17,934 + superseded 0; residual **0**.
  - Layout: 105,436 tokens = furniture 2,061 + chapter heading 3 + apparatus 1,221 + section labels 330 + title 990
    + body 77,507 + hist 5,388 + note 17,936; residual **0**. The 26-token difference is the hyphen tokenization above.
- **The section set matches the book's own list,** in both extractions: 165 listed, 165 printed, in listed order.
- **The certification date** read from the `-layout` footers agrees with the census.
- **Totals were recomputed independently** from `census.json`'s per-section token lists. Every per-section count
  equals its token list's length.
- **Classification audit.**
  - No history-pattern bracket stands in any body, no body ends in a bracket, and no note phrase ("See note following
    RCW …") stands in a body.
  - Every history line is a single well-formed history bracket, and every note opens as a note.
  - Parser flags: zero. The findings above are printed by the parser and recorded in `census.json`.

## Named limits

- **Table token order.** In the five table sections the census token order is the default extraction's order, not
  reading order. The default extraction reads:
  - **Table 1** (the sentencing grid) by grid row, with each cell's years-and-months line before the row's
    month-range lines;
  - **Tables 2 and 4** with each page's block of seriousness-level labels ahead of that page's list of crimes;
  - **Table 3** (the drug grid) column by column;
  - **the fines ranges in 9.94A.550** with the three class headings before the three amounts.

  Counts and multisets are verified against the `-layout` reading. A build that needs a table in reading order takes
  it from `extract-layout.txt`, named as such, never silently substituted.
- **Grid cells printed without a space** count as one token each, as printed (two in Table 1).
- **Hyphen-broken words count as printed** in the default extraction.
- **One date.** The chapter stands as certified 12/7/2026. Currency past that date is a delta census.
- This census counts chapter 9.94A as pinned on 2026-12-23. The remaining Layer 2 titles are their own phases.
