# Law Steward Phase 1 — U.S. Constitution census

Counted 2026-12-21. This is the federal floor beside the Washington
constitution census reconciled earlier today (body 32,594, apparatus
25,962, 276 units).

## Pin

- Literal Print of the Constitution of the United States of America,
  U.S. Government Publishing Office, reflecting the National Archives
  high-resolution downloads (text, spelling, punctuation).
- File: `us-constitution-literal-print.pdf`, 225,482 bytes, 20 pages.
- SHA-256: `4d85f1cbfcb9789f10bf306e379e97ff150ea235249190a188b0c05923fd6f19`

## Declared rules (before counting)

- Corpus: Preamble, Articles I–VII, Amendments I–XXVII.
- Excluded, by kind: covers, the two editorial intro notes, running
  heads, page numbers, the attestation/signature page, and the
  Ratification Resolution printed after Article VII.
- Unit: the section where sections are printed; the whole article or
  amendment where none are (Articles V, VI, VII; Amendments I–XII,
  XVI, XVII, XIX, XXVII).
- Section headings are body ("Section 1." = 2 words, as printed, with
  or without the period after "Section"). Article and Amendment
  headings are titles, counted apart: 34 headings × 2 = 68 words.
- Word: maximal non-whitespace run; punctuation rides with its word.
  A word broken by an end-of-line hyphen in the print is one word
  (17 such breaks in corpus; "two-thirds" in Amendment XXV §4 keeps
  its hyphen and counts once).
- Positions: words numbered from 1 within each unit; the token list
  per unit is in `us-census.json`.

## Result — two extraction modes, token-identical

`pdftotext -layout` and `pdftotext -raw` extractions, parsed
independently, agree on every token in all 74 units. A third check,
`wc -w` on the emitted token file, gives the same body total.

- **74 units. Body 7,403 words. Titles 68 words.**
- Preamble + Articles I–VII: 4,358 words (Preamble 52; I 2,266;
  II 1,022; III 369; IV 328; V 143; VI 154; VII 24).
- Amendments I–XXVII: 3,045 words.
- Longest unit: Article II §1, 665 words. Shortest unit:
  Amendment XIII §2, 13 words; shortest whole amendment:
  Amendment VIII, 16 words. Amendment I is 45, II is 27, IV is 54,
  V is 108, VI is 81 — the defender's shelf, counted.

Per-unit table: `us-census.json` (counts and token lists);
`body-tokens.txt` SHA-256
`ec7b2479b95b2dbdcb893f4495b4cc6b5a1ca5cfc3c1863958b665450be679a0`
(corrected edition — see Corrections).

## Corrections (2026-12-21, gate of the U.S. package)

Two corrections, both found by the builder (Claude) against the pin
and verified by Talitha against the pin and the census data:

1. The Result line above originally read "Shortest: Amendment VIII,
   16 words." That mixed types: the shortest *unit* is Amendment
   XIII §2 at 13 words; Amendment VIII is the shortest *whole
   amendment*. Corrected in place above.
2. The 21 Article section headings print as "Section." (with the
   full stop); the census tokens carried the bare "Section". The
   Amendment section headings print as "Section" (no stop) and were
   already correct. The 21 Article heading tokens are corrected to
   the printed form in `us-census.json`; every count is unchanged
   (one word either way). Corrected `us-census.json` SHA-256:
   `fedd9ccc33236005297ec7fd454a1af1bf0622bb5ca061ca31924a0bc782b4a2`.
   The U.S. package as first built stands gated against the
   original census; it regenerates from this corrected edition as a
   data-only change.

## Next

Court rules next on the same bench (CrR, CrRLJ, Evidence Rules,
Thurston County local rules), each pinned and censused the same way,
ready for Claude's Lean layer in turn. Nothing sent to Jenna; the
Christmas letter still waits on David's word on its shape.
