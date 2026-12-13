# Cuneiform K14 — pooled-hymns held-out test, declaration

Written 2026-12-12 23:26 PST, before counting. David declared the pool
2026-12-12, with the line held on both judgment calls from the survey
(`POOL-SURVEY.md`). This declaration precedes the count; results are in
`POOL-RESULTS.md`, failures beside passes. Nothing in this file was
edited after counting.

## The test

Does natural-statement generalization survive a genre change? The King
List reign-entry cell measured pair 96.77% / Lite 100% at n=62 on a
list. This pool is hymns — Kesh temple hymn plus eleven adab/tigi royal
praise hymns — with statement = a division each composition marks
itself. No imposed segmentation, no line-blocks, no hand-cut stanzas.

## Pool — 12 texts, n=76 divisions

Clean rubric-letter marking, ≥5 divisions, full coverage from line 1,
same frozen epsd2/literary release as the King List and Kesh work
(`epsd2-literary-20220921.zip`, CC0, 2021-12-21; provenance and hashes
in `SLICE-MANIFEST.md`).

| Q | Composition | ETCSL | Divisions |
|---|---|---|---|
| Q000751 | The Keš temple hymn | 4.80.2 | 10 |
| Q000444 | An adab to Nergal for Šu-ilišu (Šu-ilišu A) | 2.5.2.1 | 8 |
| Q000427 | An adab (?) to Suen for Šu-Suen (Šu-Suen F) | 2.4.4.6 | 7 |
| Q000483 | An adab to An for Lipit-Eštar (Lipit-Eštar C) | 2.5.5.3 | 7 |
| Q000439 | A tigi to Nanaya for Išbi-Erra (Išbi-Erra C) | 2.5.1.3 | 6 |
| Q000449 | An adab to Ningublaga for Iddin-Dagan (Iddin-Dagan C) | 2.5.3.3 | 6 |
| Q000484 | An adab to Ninurta for Lipit-Eštar (Lipit-Eštar D) | 2.5.5.4 | 6 |
| Q000492 | An adab to Ninurta for Ur-Ninurta (Ur-Ninurta C) | 2.5.6.3 | 6 |
| Q000425 | A tigi (?) to Ninurta for Šu-Suen (Šu-Suen D) | 2.4.4.4 | 5 |
| Q000426 | An adab to An for Šu-Suen (Šu-Suen E) | 2.4.4.5 | 5 |
| Q000494 | An adab to An for Ur-Ninurta (Ur-Ninurta E) | 2.5.6.5 | 5 |
| Q000500 | An adab to Nanna for Gungunum (Gungunum A) | 2.6.2.1 | 5 |

Total 76 divisions over 737 lines. Division sizes in this 12-text pool:
min 2, median 7, max 31 lines. (The survey's 2/7/33 described the
13-text pool; the max-33 division was in the excluded Q000463.) Dose is
shorter than Kesh alone (7/16/24) and shorter than King List reign
entries. The band below is a genuine risk; that is the point of the
test.

## Exclusions — line held, reasons printed

- **Q000463 Išme-Dagan M — OUT.** Division letters restart mid-text
  (`…uru F, unknown A, sa-jara B, uru D`); the marking is not one
  consistent sequence. Including it would need a second rule for the
  restart — an imposed repair. Excluded.
- **Q000752 E-kur temple hymn — OUT.** 3 divisions, under the ≥5
  threshold. Genre kinship to Kesh does not move the threshold. No
  exceptions.
- **Seg-marked texts — OUT.** ETCSL editorial segmentation, not
  self-marking. Flagged in the survey, not quietly included.

## Corpus and licence

Licence verbatim from the project's `metadata.json` in the data release:
"This data is released under the CC0 license"
(https://creativecommons.org/publicdomain/zero/1.0/), release timestamp
2021-12-21T02:52:54. Each pool text's corpusjson file carries the same
licence line. Honest note for the gate, restated: the epsd2/literary
project page states the ETCSL core data was made available under
CC BY-NC-SA 3.0 by its Oxford copyright holders; the Oracc data release
counted here declares CC0 in its own metadata. Both statements stand;
the tension is Talitha's to rule on before any mint.

These are composite editions, not physical tablets. The units counted
are editorial graphemes in each edition's reading order. The recognition
fence applies: steward pins the declared sequence; it does not decide
what sign any wedge cluster on any tablet is.

## Statement rule — exact

- Unit = sign. Statement = one rubric-letter division. Reading order =
  line-start markers in document order, graphemes in token order,
  divisions in document order.
- A division is the maximal contiguous run of lines under one
  (rubric, letter) key parsed from line-start labels
  (`^(.+?) ([A-ZŠŊ]+), (\d+.*)$`, e.g. `e A, 1`, `sa-gida A, 1`,
  `barsud C, 35`).
- Unlabeled or plain-numeric lines fall inside the open division by
  position (the Kesh convention). No pool text has lines before its
  first division.
- Sign resolution against the frozen OSL exactly as declared for the
  first count: R1 variant preference, R2 digraph normalization
  (sz→š, s,→ṣ, t,→ṭ, j→ŋ), R3 numeral qualifier strip. Numerals expand
  coefficient × sign — including the non-sexified encoding
  (`1(AŠ)` with seq [{r:1},{s:AŠ}], 2 units in Q000494), same declared
  convention, different encoding. Determinatives counted. Compound
  signs count their components in order; a qualified reading counts its
  qualified compound's components; an editorial correction counts the
  corrected form only. Breaks counted as the edition restores them;
  break status is not in the pin. Declared limit, unchanged.
- **Poison rule.** A line containing an unknown sign (X), an ellipsis
  for missing text, an unresolved or ambiguous value, or an unhandled
  grapheme form poisons its whole division: the division is excluded
  from the pin count, listed with its reason in `pool-counts.tsv`,
  never silently dropped, never repaired. The counted n is therefore
  76 minus poisoned divisions, stated in the results.

## Table — v1 wedge count, unchanged

The v1 table and derivation, exactly as declared for the first count:
Noto Sans Cuneiform glyph outlines (Neo-Assyrian canonical forms,
SIL OFL 1.1), outer-contour count via fontTools, compound signs without
Unicode encoding as component sums (R4). A lower bound on wedge
impressions; touching wedges merge (AN = 1, KI = 1); period variation
declared. No hand-repair.

The pool uses 314 distinct resolved signs. 163 are already in the v1
King List table; re-derivation reproduces every one of those values
exactly — the table is unchanged, verified. 151 signs are new to the
pool; their values are derived by the same declared method. Coverage:
**314 of 314** — 256 direct glyph, 58 compound-sum (R4); of the 151
new signs, 102 direct, 49 compound-sum. Values range 1–22.

## Pins and declared bands

- Pair pin (L, T): L = units in division, T = Σ wedge values.
- Lite pin (L, S mod 1,000,003): S = Σ position × value, positions
  1-based in reading order across the whole division.

David's bands, declared before counting:

- **Pair uniqueness 85–100%.**
- **Lite uniqueness 95–100%.**

Comparison, stated in advance: King List reign-entry cell 96.77% /
100% at n=62, longer statements, list genre. This pool's median
division is 7 lines against Kesh's 16; if the band fails, the dose —
shorter statements, section-kind divisions, breakage exclusions — is
where the failure will be read, printed beside the declaration.

Mint only on Talitha gate PASS + David's word + licence clearance.
Staged, not pushed, until Beacon verifies.
