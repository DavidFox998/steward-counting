# DRAFT build order for Claude — Law Steward, Layer 2: RCW Title 9A

**DRAFT — prepared locally 2026-12-22, not uploaded, not sent.**
David carries this on his word, and it queues after the Superseded
rebuild and the Layer 1 token map, per his choice of 2026-12-22
20:48. Pattern as before: Talitha pins and censuses, Claude builds,
Talitha gates. Nothing published, pushed, minted, or sent; the
package parks for the gate.

## Inputs (local, `~/workspace/law-steward-2026-12-21/rcw/`)

Check each SHA-256 before building, as with the county and Layer 1
files. Upload route and filenames are David's call at carrying time;
the hashes below are the census as settled.

| File | Bytes | SHA-256 |
|---|---:|---|
| `census/census.json` | 1,819,176 | `280e570acd959a88f217a766332948ebeaf2e2782782e18cefad107c2fa9ee2f` |
| `CENSUS.md` | 12,286 | `574de80b994fc28d17a33da8aa46617c9226e0cefb1393ea7e2cae0f9a16640c` |
| `census/RULES.md` | 5,732 | `9c570c4f02fc2a0fde550285c4fdfff574c21d5da7abec28e95123cbb19681f9` |
| `census/parse_9a.py` | 14,236 | `ab03286d3b97c4ea311bf7bfd9442f8ac236400a353aa5aa686bfb218d722b4c` |
| `census/verify_9a.py` | 12,721 | `cb7c74fcc6fc98086aeddcd1234d8852c6f52d7197fc3f9a412892354613313e` |
| `census/extract-default.txt` | 722,209 | `9073a02b5f6c85d8e4759b6913bb16dc46193af1a95620795f9a300e6f17ef7d` |
| `census/extract-layout.txt` | 750,203 | `7826c4021d49249fae9d9201d2f042bf2d3a9798ab27b04b5086e334ff1f12f2` |
| `source/rcw-title-9a.pdf` (the pin) | 3,695,582 | `1fff8b12ab6c4335d8ec613671b2c55d7dd2a865ad35c04355b0805590a855c8` |

`census.json` carries, per chapter: certification date, apparatus
words, listed sections, cross-reference apparatus, and per section
the caption with title/body/hist/note token lists and counts, plus
superseded printings apart (empty at this pin). Every token list's
length equals its census count (verified across all 402 sections).
Build only from these files — do not re-extract from the PDF.

## The corpus and gate figures

RCW Title 9A, Washington Criminal Code, at the pin above: **32
chapters, 402 sections. Gate figures: body 91,209; title words
2,092; history 6,460; notes 12,093; chapter apparatus 2,992;
superseded 0 sections / 0 words.** Per-chapter figures and
certification dates are in `CENSUS.md`'s table and in
`census.json`; the package proves the totals up from the sections,
chapter by chapter.

The pin is a bundle: chapter printings certified 7/12/2024 (20
chapters), 8/15/2025 (9A.36, 9A.40, 9A.44, 9A.72), and 7/15/2026 (8
chapters), bound in one combined-title PDF as published. The
package states each chapter's certification date with its data; no
chapter is updated past its date.

## Rulings the build must carry

- **No section is printed twice; superseded is zero.** Six
  heading-shaped cross-references inside host bodies (to 9A.40.060,
  9A.44.128, 9A.44.130, 9A.46.060, 9A.46.110, and 9A.44.010 in
  chapter 9A.86) are body text of their hosts, already counted
  there. The superseded-printings field stands in the data empty;
  build the shape so a later title's superseded printings enter
  apart, governing last, without restructuring.
- **9A.98.010** has no history line; its post-caption citation is
  body (8 words), by the census's one hand-rule. Do not manufacture
  a history bracket for it.
- **Verdict forms** (9A.16.046, 9A.16.110): census token order is
  the default extraction's column-major order. Counts and multisets
  are gated as they stand; if the package presents the forms in
  reading order, that presentation is generated from
  `extract-layout.txt` and named as such, never silently substituted
  for the census data.
- **Hyphen-broken words count as printed** in the default
  extraction (the counts never rejoin); tokens are exact printed
  text.
- Section-number heading labels are not words and are not in the
  data; captions are title words, apart from body.

## Package shape (the county / Layer 1 pattern)

- Lean 4, v4.12.0, no dependencies. One data module per chapter;
  9A.44 (17,658 body words) and 9A.56 (11,678) split if a module
  runs past the house size.
- Per section: its tokens as data by kind, its four kind counts
  proved against the data; per chapter and for the title: totals
  built up from the sections and proved equal to the gate figures
  above, apparatus and certification dates stated.
- Examples: 9A.04.030 (State criminal jurisdiction — first words
  and full body), 9A.98.010 whole (the hand-rule section), one
  history line and one note proved word for word, and a misquote
  refused: 9A.04.030 quoted with one word changed must fail.
- The census's named limits stated in the README: the three-date
  bundle and per-chapter certification; 9A.98.010's hand-rule; the
  verdict-form token order; hyphen-broken words as printed;
  superseded zero at this pin with the governing rule standing.
- Generator reproducing every generated file byte for byte; zip
  with internal SHA256SUMS, README, study note, audit file and
  audit script (with the raised thread stack, as the county audit
  needed); build from a fresh extract must exit 0; every theorem
  axiom-free, no sorry, no native_decide.

Report the zip's SHA-256 and size with the return.

**Drive names (uploaded 2026-12-22):** the files above are in
Drive under prefixed names — `rcw9a-census.json`, `rcw9a-CENSUS.md`,
`rcw9a-RULES.md`, `rcw9a-parse_9a.py`, `rcw9a-verify_9a.py`,
`rcw9a-extract-default.txt`, `rcw9a-extract-layout.txt`, and the
pin itself as `rcw9a-pin.pdf`. Hashes are as tabled. **Queue:**
this build runs after the county Superseded rebuild and the
Layer 1 token map, in that order.
