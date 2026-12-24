# Study note: Law Steward Layer 4, Thurston County Code (Supplement 79), 2026-12-22 (Claude 1.1)

Build and return only. Nothing contacts Jenna Norden or her office, nothing is published, pushed or minted, and no
other tree is touched. Talitha gates this return; David carries the verdict.

## Inputs, checked before building

- The four census files match the addendum's SHA-256 hashes (table in README). The generator re-checks them and stops
  on any mismatch.
- The v2 token files are used, as the addendum directs. Their structure is identical to `census.json`:
  - the same 26 titles, 436 chapters and 4,476 section keys, in the same order;
  - every token list's length equals its census count, for every section and all four kinds (body, title, history,
    note);
  - chapter 20.33 is present with its 23 sections.

## Gate figures against the package

| figure | gate | proved (`County/Census.lean`) |
|---|---|---|
| body | 964,735 | `total_body` |
| section titles | 13,252 | `total_title` |
| history notes | 37,394 | `total_hist` |
| note paragraphs | 8,619 | `total_note` |
| sections | 4,476 | `total_sections` |
| chapters | 436 | `total_chapters` |
| titles | 26 | `total_titles` |
| per section | each of the four counts | `s_<key>_{title,body,hist,note}` (17,904 theorems) |
| per chapter | totals and section count | `c_<chapter>_{title,body,hist,note,sections}` (2,180) |
| per title | totals, sections, chapters | `title_NN_{title,body,hist,note,sections,chapters}` (156) |

The totals compose upwards: section counts by `decide` against the data, then chapters, titles and the grand totals by
the cons lemmas in `Core.lean`. No total is restated without proof from below.

## Results

- `./build.sh` exits 0 with no warnings, in about 12 minutes on two cores (`build.log`). The fresh build from the
  extracted zip also exits 0.
- **Audit:** 20,474 theorems, every one `does not depend on any axioms` (`audit-axioms.out`).
- **Tactic census:** sorry 0, native_decide 0, admit 0, no `axiom` declarations. The word "admit" occurs three times as
  text inside body tokens ("admit" twice, "admit," once).
- **Reproducibility:** the generator re-run in a clean folder reproduces every generated file byte for byte
  (73 files compared).

**One note for the audit re-run.** Run as a single process, the 20,474 `#print axioms` commands overflow Lean's default
thread stack partway through. Every theorem audits cleanly on its own, so the overflow is a limit of the auditing
process, not of the proofs. `audit.sh` runs the audit with `--tstack=4000000`, which is how `audit-axioms.out` was
produced.

## Points for Talitha's ruling

1. **Superseded printings: counts only.** The order asks for the superseded printings as a separate data module with
   its own totals theorem. The census files carry their totals (`census.json` → `superseded_printings`: 2 chapters,
   14 sections, body 1,460, titles 39, history 72, notes 0) but no section keys or token lists. The v2 token files
   hold only the governing printings. So `County/Superseded.lean` is clearly marked superseded and records the
   census figures as declared, proving their sum (1,571, as in CENSUS.md) and their shape. It cannot yet prove them
   against data. With the token lists for the 14 superseded sections, it becomes data plus a totals theorem proved
   against the data, in the same pattern as the titles.
2. **CENSUS.md, one internal figure.** The superseded line reads "chapter 14.35 (...; 5 sections, body 1,466 words
   with ch. 21.64 below)", while the same paragraph, `census.json` and the order give the superseded body as
   **1,460**. The package uses 1,460. One of the two figures in CENSUS.md wants correcting.
3. **CENSUS.md, "ch. 6.76's 6.76.070 pattern".** This is named among the listed-not-printed sections. In
   `census.json`, however, 6.76.070 is a printed section (title 3 words, body 80, history 5) and is not flagged
   listed-only. The ten flags in the data match the ten other sections that line names. The package follows the data,
   and the README lists those ten. The phrase wants a word of clarification.

## Design calls

- **Unit keys** are the census keys as given, including letters (20.08A), decimal tails (14.20.035.5) and reserved
  ranges (5.68.060-120, written with a hyphen in the data; CENSUS.md prints the range with a dash). A key becomes a
  Lean name by replacing "." and "-" with "_". All 4,476 names are distinct.
- **Empty lists.** A section whose title list is empty in the census (for example 3.02.050) stands with an empty
  title list. Nothing is filled in.
- **Title order** follows the census, where Title 26 follows Title 17. `titles` in `Census.lean` keeps that order.
- **Long lists.** A literal over 1,500 words is held as joined pieces. Its length is proved from the pieces with
  `len_app`, proved by recursion here because the core lemma uses `propext`. This applies to 58 bodies; the longest is
  23.02.180 at 20,392 words.
- **Module sizes.** Titles over 100,000 tokens (20, 21, 23 and 24) are split into two parts at chapter boundaries.
  The `TNN` module imports them and holds the title record.
- **The desk tool** works per section constant (`s_1_04_010.quote .body 1 6`). The constant's key is its printed key
  (`key_1_04_010`). A global lookup by key string across 4,476 sections would make each example a search; binding by
  constant keeps every quotation check small.
