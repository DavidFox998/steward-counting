# Study note: Law Steward Layer 1, Washington court rules, 2026-12-22, regeneration on census v3 (Claude 1.1)

Build and return only. Nothing contacts Jenna Norden or her office, nothing is published, pushed or minted, and no
other tree is touched. Talitha gates this return; David carries the verdict. This regeneration supersedes the zip
built on the census as first issued (`law-steward-court-rules-2026-12-22.zip`, SHA-256 `77f8e83c…4579`).

## Inputs, checked before building

- All eight files (the seven census files and the v3 addendum) match the addendum's SHA-256 hashes. The generator
  re-checks the seven and stops on any mismatch; it refused the v3 files until its pins were updated, as it should.
- Every token list's length equals its census count, for all four kinds, across all 793 units.

## What changed from the first issue, checked token by token

Every unit was compared with its first-issue version. The only differences are these two:

1. **Label tokens taken off the front of bodies: 1,520.** CrR 126, CrRLJ 150, ER 134, JuCR 160, RAP 310, RALJ 90,
   IRLJ 52 and GR 112 (1,134 statewide); Superior combined 182, Superior individual 182 and District 22. In every
   unit, the removed tokens are a prefix of the old body. Nothing else in the body moved.
2. **Tokens moved from the end of ER bodies to the start of their notes: 429.** In every case they are a suffix of
   the old body. The notes gained exactly those tokens.

Titles and histories are unchanged in every unit. The two Superior books' body difference stays at 364.

## Gate figures against the package

| figure | gate (v3) | proved |
|---|---|---|
| statewide rules / body / titles / history / notes | 600 / 227,518 / 2,214 / 7,567 / 9,363 | `statewide_rules`, `statewide_body`, `statewide_title`, `statewide_hist`, `statewide_note` |
| each statewide set, all four kinds | CENSUS.md table (e.g. ER body 9,853, notes 429) | `book_<set>_<kind>`, `book_<set>_rules` |
| Superior combined | 91 / 31,674 / 268 / 1,280 / 108 | `SuperiorCombined_totals` |
| Superior individual | 91 / 32,038 / 268 / 1,281 / 106 | `SuperiorIndividual_totals` |
| District combined | 11 / 2,613 / 49 / 56 / 0 | `DistrictCombined_totals` |
| per rule | four counts | `r_<book>_<rule>_<kind>` (3,172 theorems) |

The rules' counts are proved by `decide` against the data. Book totals are composed from them, and the statewide
totals from the books. The apparatus figures (1,066 and 84) stay recorded as census figures, not proved: the files
carry no apparatus tokens.

## Results

- `./build.sh` exits 0 with no warnings, in about 3.5 minutes. The fresh build from the extracted zip also exits 0.
- **Audit:** 3,336 theorems, every one `does not depend on any axioms`. The new one is `er_101_note`.
- **Tactic census:** sorry 0, native_decide 0, admit 0, no `axiom` declarations. The word "admit" appears 8 times as
  text in the rule tokens.
- **Reproducibility:** a generator re-run in a clean folder reproduces every generated file byte for byte
  (26 files compared).
- **Thread stack:** as before, the lakefile passes `--tstack=4000000` for the CrR 3.3 full-body check, now
  1,964 words.

## Examples, after the correction

- CrR 3.3's body now opens "(a) General Provisions. (1) Responsibility of Court. It shall be …".
  - The first 12 words, the caption and the full body (1,964 words) are proved exactly.
  - The misquote changes word 9, the first "shall", to "may", across the whole body, and is refused.
  - The history note is proved word for word.
- ER 101's body is its 23 operative words. Its terminal block "Comment 101 [Deleted effective September 1, 2006.]"
  is now a 7-word note, proved as `er_101_note`.

## Design calls (unchanged)

- **Keys.**
  - Statewide rules are keyed "<set> <rule>" from the census keys, including "3.1 Stds", "14_Appx", "11.4-11.20"
    and "18.18 - 18.20".
  - The combined books use their rule codes.
  - The individual-PDF book keeps its census keys verbatim (code and caption). Its Lean constants are named from the
    code alone (`r_SI_LGR_7`), so the two Superior books' same rule have matching names.
- **RAP forms.** RAP 1 to 25 (the forms) and RAP 1.1 to 18.24 (the rules) are distinct keys in one book.
- **Long lists** over 1,500 words are held as joined pieces, with lengths proved through `len_app` (31 lists). The
  longest is CrR 4.2's body, at 12,923 words.
