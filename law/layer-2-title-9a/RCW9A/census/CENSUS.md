# Census — RCW Title 9A, Washington Criminal Code (Law Steward, Layer 2)

Counted 2026-12-22 by Talitha, on David's word to take the layers in
order and open Layer 2 with Title 9A. Machine-readable census:
`census/census.json` (per-section tokens and counts, superseded
printings apart); counting rules: `census/RULES.md` (declared before
counting, with the amendments the title required); parser:
`census/parse_9a.py`; verification: `census/verify_9a.py`.

## The pin

The Code Reviser's combined-title PDF for Title 9A, as published:
`rcw/source/rcw-title-9a.pdf`, **3,695,582 bytes, 265 pages,
SHA-256 `1fff8b12ab6c4335d8ec613671b2c55d7dd2a865ad35c04355b0805590a855c8`**
(hash and size re-verified at counting; page count by `pdfinfo` and
by the 265 page footers in the extraction, which agree).

**The pin is a bundle, and the bundle's chapters are certified at
three different dates.** Every chapter is uniform at its own date on
every page footer; the combined-title PDF binds the printings
together as published, and the pin is that bundle:

- **Certified 7/12/2024 — 20 chapters:** 9A.08, 9A.12, 9A.20, 9A.28,
  9A.32, 9A.42, 9A.46, 9A.49, 9A.50, 9A.52, 9A.58, 9A.61, 9A.64,
  9A.68, 9A.76, 9A.80, 9A.84, 9A.86, 9A.90, 9A.98.
- **Certified 8/15/2025 — 4 chapters:** 9A.36, 9A.40, 9A.44, 9A.72.
- **Certified 7/15/2026 — 8 chapters:** 9A.04, 9A.16, 9A.48, 9A.56,
  9A.60, 9A.82, 9A.83, 9A.88.

The title front matter is certified 7/15/2026. Per the version
doctrine, a chapter re-certified after this pin is a new pin and a
delta census — for a case, the pin is chosen by the offense date —
never a silent update of this census.

## The count

A word is a whitespace-delimited token as printed in the default
extraction; hyphen-broken words count as printed and are never
rejoined in the counts. Kinds: **TITLE WORDS** (the section caption,
apart), **BODY** (the operative text), **HIST** (the trailing
bracketed history line), **NOTE** (reviser's and editorial notes
standing with the section), and chapter **apparatus** (chapter
titles, Sections lists, cross-reference lines), tallied apart.
Section-number heading labels, chapter heading lines, front matter,
and page furniture are counted in no kind and are accounted in the
conservation check below.

**Title 9A — 32 chapters, 402 sections:**

| Measure | Count |
|---|---:|
| Body — the sections' operative words | 91,209 |
| Title words (captions) | 2,092 |
| History lines (apparatus) | 6,460 |
| Notes (apparatus) | 12,093 |
| Chapter apparatus | 2,992 |
| Superseded printings | 0 sections, 0 words |

239 sections carry notes; 163 carry none. Every section carries a
history line except 9A.98.010 (named limit below). The longest body
is 9A.44.130 (Registration of sex offenders and kidnapping
offenders), 2,851 words; the shortest are 9A.36.161 and 9A.98.010,
8 words each.

| Chapter | Certified | Sections | Title | Body | Hist | Note | Apparatus |
|---|---|---:|---:|---:|---:|---:|---:|
| 9A.04 Preliminary article | 7/15/2026 | 11 | 48 | 3,362 | 306 | 865 | 62 |
| 9A.08 Principles of liability | 7/12/2024 | 4 | 16 | 1,260 | 53 | 129 | 24 |
| 9A.12 Insanity | 7/12/2024 | 1 | 1 | 96 | 12 | 0 | 4 |
| 9A.16 Defenses | 7/15/2026 | 15 | 87 | 3,298 | 203 | 156 | 104 |
| 9A.20 Classification of crimes | 7/12/2024 | 5 | 37 | 1,179 | 93 | 280 | 54 |
| 9A.28 Anticipatory offenses | 7/12/2024 | 4 | 15 | 662 | 55 | 114 | 22 |
| 9A.32 Homicide | 7/12/2024 | 8 | 31 | 855 | 144 | 293 | 53 |
| 9A.36 Assault—Physical harm | 8/15/2025 | 21 | 95 | 4,599 | 366 | 884 | 119 |
| 9A.40 Kidnapping, unlawful imprisonment, custodial interference, luring, trafficking, and coercion of involuntary servitude | 8/15/2025 | 15 | 96 | 4,663 | 212 | 317 | 124 |
| 9A.42 Criminal mistreatment | 7/12/2024 | 16 | 95 | 2,406 | 205 | 513 | 116 |
| 9A.44 Sex offenses | 8/15/2025 | 46 | 337 | 17,658 | 1,122 | 3,010 | 405 |
| 9A.46 Harassment | 7/12/2024 | 16 | 54 | 4,230 | 301 | 437 | 76 |
| 9A.48 Arson, reckless burning, and malicious mischief | 7/15/2026 | 13 | 60 | 1,504 | 217 | 210 | 84 |
| 9A.49 Lasers | 7/12/2024 | 6 | 24 | 798 | 30 | 0 | 32 |
| 9A.50 Interference with health care facilities or providers | 7/12/2024 | 10 | 26 | 934 | 55 | 8 | 44 |
| 9A.52 Burglary and trespass | 7/12/2024 | 15 | 70 | 2,619 | 240 | 142 | 88 |
| 9A.56 Theft and robbery | 7/15/2026 | 52 | 286 | 11,678 | 810 | 1,966 | 422 |
| 9A.58 Identification documents | 7/12/2024 | 4 | 17 | 490 | 20 | 0 | 24 |
| 9A.60 Fraud | 7/15/2026 | 10 | 49 | 2,204 | 175 | 164 | 171 |
| 9A.61 Defrauding a public utility | 7/12/2024 | 7 | 35 | 545 | 35 | 0 | 47 |
| 9A.64 Family offenses | 7/12/2024 | 3 | 5 | 494 | 59 | 78 | 11 |
| 9A.68 Bribery and corrupt influence | 7/12/2024 | 6 | 19 | 945 | 71 | 99 | 136 |
| 9A.72 Perjury and interference with official proceedings | 8/15/2025 | 16 | 67 | 2,183 | 267 | 526 | 98 |
| 9A.76 Obstructing governmental operation | 7/12/2024 | 27 | 161 | 3,286 | 419 | 479 | 199 |
| 9A.80 Abuse of office | 7/12/2024 | 1 | 2 | 65 | 19 | 19 | 7 |
| 9A.82 Criminal profiteering act | 7/15/2026 | 26 | 152 | 8,631 | 496 | 635 | 187 |
| 9A.83 Money laundering | 7/15/2026 | 4 | 9 | 978 | 50 | 28 | 16 |
| 9A.84 Public disturbance | 7/12/2024 | 4 | 9 | 761 | 58 | 198 | 16 |
| 9A.86 Disclosing intimate images | 7/12/2024 | 3 | 11 | 1,175 | 32 | 9 | 18 |
| 9A.88 Indecent exposure—Prostitution | 7/15/2026 | 19 | 122 | 5,336 | 255 | 435 | 152 |
| 9A.90 Washington cybercrime act | 7/12/2024 | 12 | 48 | 2,277 | 73 | 99 | 64 |
| 9A.98 Laws repealed | 7/12/2024 | 2 | 8 | 38 | 7 | 0 | 13 |
| **Total** | | **402** | **2,092** | **91,209** | **6,460** | **12,093** | **2,992** |

## What the book itself required — findings

- **No section is printed twice.** An earlier working note for this
  census read five sections (9A.40.060, 9A.44.128, 9A.44.130,
  9A.46.060, 9A.46.110) as printed twice, to be handled by the
  county governing-printing rule. On inspection of both extractions
  that reading is wrong, and it is corrected here: each of the five
  is a heading-shaped cross-reference — a wrapped sentence inside
  another section's body that happens to begin a line with
  "RCW 9A.…". The -layout extraction shows the distinction in the
  typesetting: body-bearing headings are indented, the
  cross-reference continuations sit at the margin. There is a sixth,
  to 9A.44.010 inside chapter 9A.86. The governing-printing rule
  (last body-bearing printing governs, earlier printings superseded
  apart) stands in the parser for later titles; at this pin it
  fires zero times, every section prints exactly once body-bearing
  in listed order, and superseded is zero. Counting the
  cross-reference fragments as superseded printings would have
  stolen body words from their host sections — 9A.46.055 above all,
  whose body a naive spine parse truncates at the cross-reference
  to 9A.46.060.
- **Displaced history brackets.** In five sections the default
  extraction emits a history bracket's head after its tail
  (9A.46.055, 9A.48.020, 9A.56.360, 9A.68.010, 9A.90.110); the
  -layout extraction reads them in order. The head line is restored
  before its tail before classification; tokens and counts are the
  default extraction's. One chapter-apparatus fragment is displaced
  the same way (the last cross-reference in chapter 9A.60); its
  tokens stand in the apparatus, order as extracted.
- **Caption alignment.** The Sections list of chapter 9A.44 assigns
  cleanly only by backtracking against the body headings:
  9A.44.902's caption contains a period ("Effective date—1979 ex.s.
  c 244."), and a naive period split shifts 9A.44.903 and 9A.44.904
  by one caption. 9A.44.210's caption is matched under the
  hyphen-strip fallback (listed "no-contact", body "nocontact").
  All 402 listed captions match their body headings under the
  amended rules.
- **Corrections against the provisional run.** The provisional
  Method A run that preceded these amendments misclassified words
  in exactly ten sections, and no words themselves were wrong:
  caption words standing in body at 9A.44.210 (11), 9A.44.902 (2),
  9A.44.903 (4), and 9A.44.904 (9); the 9A.46.055/9A.46.060
  segmentation above (1,004 words re-homed between the two sections
  and their kinds); and the displaced-bracket sections, where
  history and note words stood in body (9A.48.020: 25; 9A.56.360:
  16, with 3 history words re-drawn; 9A.68.010: 12; 9A.90.110: 5).
  The figures in this census supersede the provisional run, whose
  numbers were never census figures.

## How it was verified

`census/verify_9a.py` re-derives everything it can a second way:

- **Two independent extractions agree.** The -layout extraction is
  segmented by its own typesetting (indented body headings; Sections
  lists as number-plus-caption lines) and classified by the same
  kind rules. Per section, the canonical token multiset (hyphen-
  broken words rejoined and hyphens stripped for the comparison
  only) agrees with the census for the whole unit and for each kind
  separately: **402 of 402 sections, no disagreements**. Every
  chapter's apparatus multiset agrees: **32 of 32**. Kind counts
  differ between the extractions in 17 sections, by hyphen
  tokenization alone (21 tokens; the -layout mode splits line-break
  hyphens the default mode glues); counts stand from the default
  extraction, as in the court-rules census. This check covers
  extraction, segmentation, caption assignment, and kind
  classification against a second reading of the pin; the kind
  rules themselves are the declared rules, audited below.
- **Word conservation closes exactly, both extractions.** Default:
  118,273 tokens = furniture 2,387 + front matter 140 + chapter
  headings 96 + apparatus 2,992 + section labels 804 + title 2,092
  + body 91,209 + hist 6,460 + note 12,093 + superseded 0; residual
  **0**. Layout: 118,294 = furniture 2,384 + front matter 143 +
  chapter headings 96 + apparatus 2,992 + section labels 804 +
  title 2,093 + body 91,229 + hist 6,460 + note 12,093; residual
  **0**. (The 21-token difference between the extractions is the
  hyphen tokenization above; the front-matter/furniture split
  differs by the title line's placement between modes.)
- **Section set against the book's own lists.** Listed 402,
  printed body-bearing 402, in listed order in both extractions;
  listed-not-printed: none; printed-not-listed: none. The
  cross-reference lines left over after caption assignment in 11
  chapters were read by eye: every one is a reviser's
  cross-reference, counted in apparatus.
- **Totals recomputed independently.** A separate summation over
  `census.json`'s per-section token lists reproduces every grand
  total and every per-section count equals its token list's length.
- **Classification audit.** No history-pattern bracket stands in any
  body, no history line contains a nested bracket, no body ends in
  a bracket, and every section but 9A.98.010 carries a history line.
  Parser flags: zero. Findings (the six heading-shaped
  cross-references and five displaced bracket heads) are printed by
  the parser and recorded in `census.json`.

## Named limits

- **9A.98.010** prints no history bracket. Its post-caption
  citation ("See 1975 1st ex.s. c 260 s 9A.92.010.") is counted as
  body under a hand-rule, the one hand-rule in the title, with the
  default extraction's displaced fragment restored to reading order.
- **Verdict forms.** In 9A.16.046 and 9A.16.110 the default
  extraction reads the printed verdict form column-major, so the
  census token order inside those bodies is extraction order, not
  reading order. Counts and token multisets are verified against
  the -layout reading; a build that needs the form in reading order
  takes it from the -layout extraction, named here.
- **The bundle's dates are the census's dates.** Chapters certified
  in 2024 stand in this census as certified in 2024, beside chapters
  certified in 2026. That is the pin as published; currency past
  each chapter's certification date is a delta census, not a
  correction to this one.
- This census counts Title 9A as pinned on 2026-12-22. The
  remaining Layer 2 titles (9.94A, 10, 9, 13, 46, 69.50, and the
  rest of the plan's order) are their own phases: pin, census,
  build, gate.
