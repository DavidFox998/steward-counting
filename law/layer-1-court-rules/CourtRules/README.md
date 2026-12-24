# Law Steward, Layer 1: Washington court rules

*Built for the Thurston County Public Defense desk. Not delivered, not published, nothing minted. Gated by Talitha
before anything else happens.*

## The instrument

The Washington court rules are held in Lean 4 as data, one module per book: the eight statewide sets and the three
Thurston County local books. Each rule is a unit with four token lists: its caption words, its body, its trailing
history, and its notes. The Lean kernel proves the census against that data: every rule's four counts, every book's
totals, and the statewide totals. A quotation is checked by position: a span of a rule either returns exactly the
words held there, or the citation is refused. The package records what the pinned PDFs print, where, and how much.
It claims nothing about meaning.

## The pins

- **Statewide:** 600 official PDFs from courts.wa.gov, one per rule, 29,302,720 bytes, each hashed in Talitha's pin
  manifest. The sets are CrR 65, CrRLJ 76, ER 67, JuCR 82, RAP 180, RALJ 45, IRLJ 26 and GR 59.
- **Thurston County local books:**
  - the Superior Court combined book, effective 9/1/2026, from the county's own site;
  - the Superior Court's 91 individual-rule PDFs, 9,855,165 bytes;
  - the District Court combined book, the 9/1/2024 edition.
- The PDFs are not redistributed here, and nothing is extracted from them here.

## The census of record (Talitha, 2026-12-22, corrected edition v3), in `census/`

| file | SHA-256 |
|---|---|
| `rules-census.json` | `dfa55cd773ca83e9129cc54af459212e039fcb5efc659ddde6a145c9697280a4` |
| `rules-body-tokens.json` | `f26e8fdc91a18ce1b60732668888bfcdb9ab65c13a612a0798d765177db1c098` |
| `rules-apparatus-tokens.json` | `7f7fd1ac3148e8e2c28df3a10f2fbc74beb11455fa1e70c640952716cd145c33` |
| `rules-book-superior-tokens.json` | `2d0b85ab8e96944f7c7a6ecf5e27c4d29969e473e028af185136586f5431c63f` |
| `rules-book-district-tokens.json` | `80df8091ca88806255c67956a246e0479a8171d8d3dd3020af98c3c80a80b72e` |
| `rules-RULES.md` | `34b918f821bcddcbaf0fdbf4ed560ba77bb2bbd9f718c1b16869707843b78445` |
| `rules-CENSUS.md` | `c435ceb254c2fb567f4548b7ef9abf3c070ffad71d213b7c60bd38aa7e7ff263` |
| `ADDENDUM-FOR-CLAUDE-V3-2026-12-22.md` | `da6fcf3db7a2c52490d4cb710569354f44eb1f1280d9901bbdbb8dcfe67350ca` |

The generator checks every hash and stops on any mismatch.

## Totals (proved, in `Rules/Census.lean`)

**Statewide, 600 rules** (`statewide_rules`):

| Set | Rules | Body | Title | Hist | Note |
|---|---:|---:|---:|---:|---:|
| CrR | 65 | 41,576 | 170 | 871 | 807 |
| CrRLJ | 76 | 44,512 | 202 | 910 | 123 |
| ER | 67 | 9,853 | 268 | 423 | 429 |
| JuCR | 82 | 20,988 | 332 | 845 | 0 |
| RAP | 180 | 50,359 | 710 | 2,776 | 0 |
| RALJ | 45 | 6,837 | 189 | 462 | 0 |
| IRLJ | 26 | 8,011 | 94 | 450 | 0 |
| GR | 59 | 45,382 | 249 | 830 | 8,004 |
| **Total** | **600** | **227,518** | **2,214** | **7,567** | **9,363** |

The totals are `statewide_body`, `statewide_title`, `statewide_hist` and `statewide_note`; each set's figures are
`book_<set>_<kind>`.

**Thurston County local books, as separate books, never mixed:**

| Book | Rules | Body | Title | Hist | Note | Apparatus |
|---|---:|---:|---:|---:|---:|---:|
| Superior, combined (`SuperiorCombined_totals`) | 91 | 31,674 | 268 | 1,280 | 108 | 1,066* |
| Superior, individual PDFs (`SuperiorIndividual_totals`) | 91 | 32,038 | 268 | 1,281 | 106 | — |
| District, combined (`DistrictCombined_totals`) | 11 | 2,613 | 49 | 56 | 0 | 84* |

\* Apparatus is a census figure, recorded in each book's `apparatus` field. It covers the contents blocks and front
matter, which the token files do not carry, so it is not proved here.

**The two Superior printings stand apart, neither governing.** They are two books in the package, `SuperiorCombined`
and `SuperiorIndividual`, as the census counts them. They hold the same 91 rule codes, in different printed orders.
Their captions agree exactly (268 words each) and their histories within one word. Their bodies differ by 364 words (31,674 and 32,038),
in named places: LGALR 9 accounts for 233 of them, and CENSUS.md lists the rest. The District book is its own book.

## Method, in one paragraph

A word is a whitespace-delimited token of the extracted text, as printed. The kinds are:
- **body:** the rule's operative text;
- **title words:** the caption, counted apart;
- **history:** the trailing bracketed adoption and amendment record;
- **notes:** Comment sections and editorial notes.

Page furniture is never counted. Each of the 693 files was extracted two independent ways (pdftotext default and
-layout). Agreement is checked on the canonical token multiset of the whole file, and 689 files agree exactly; the
four that differ are ruled below. The combined books' 102 rule segments were found by anchoring on the known rule
codes, and checked by conservation of each book's token stream. `rules-CENSUS.md` and `rules-RULES.md` print all of
this.

## Named limits (from the census, stated, not smoothed)

- **Four ruled extraction artifacts.** In each case the counts stand from the default extraction, and the rule carries
  `agreeTwoWays = false` in the data:
  - JuCR 7.7: form numerals;
  - RAP 1 and RAP 13: form-caption punctuation;
  - GR 40: `-layout` interleaves a two-column page mid-word.
- **The District book's currency.** It is the 9/1/2024 edition, the newest the courts.wa.gov index carries. Its
  currency past that index is unverified. Courts.wa.gov publishes local rules for convenience; the clerk of court holds
  the official record (GR 7(d)).
- **Hyphen-broken words are counted as printed.** The counts never rejoin anything: a word the printing breaks across a
  line counts as the default extraction tokens it. Rejoining happens only in the two-ways agreement check.
- **The two Superior printings stand apart,** as above.
- **Form-heavy rules** (the CrR 4.2 plea forms, the RAP forms) are counted as printed text. Their blanks and
  checkboxes carry few words.
- **The pin date.** The rules are counted as pinned on 2026-12-22. An amendment is a new pin and a delta census.
- **Rule numbers are labels (census v3).** A rule's own number heading ("CrR 3.3", "RULE 13.1", "LGR 15") is its
  label and is counted in no kind. That is 1,520 label tokens across the four books, 1,134 of them statewide.
- **Terminal Comment blocks are notes (census v3).** Where a rule's text ends with a block opening "Comment" and the
  rule's own number, as in the Evidence Rules, the block is a note: 429 words in 62 ER rules. "Comment" inside
  operative text (GR 7's "Review and Comment") stays in the body, as printed.

## Layout

- `Rules/Core.lean`: the structures (`Rule`, `Book`), the sums, the composition lemmas and the desk tool
  (`Rule.quote`, `Rule.verify`). Hand-written.
- The data, one module per book: `Rules/CrR.lean`, `CrRLJ`, `ER`, `JuCR`, `RAP`, `RALJ`, `IRLJ`, `GR`,
  `SuperiorCombined`, `SuperiorIndividual` and `DistrictCombined`. The largest is GR at 54,577 tokens, so no module
  is split. Lists over 1,500 words are held as joined pieces (31 lists).
- `Rules/Census/<book>.lean`: the per-rule counts and the book totals. `Rules/Census.lean` holds the statewide totals
  and the three local books' totals.
- `Rules/Examples.lean`: the desk-tool checks.

Rule CrR 3.3 is the constant `r_CrR_3_3`; the Superior rules are `r_SC_…` (combined) and `r_SI_…` (individual), and
the District rules are `r_DC_…`.

## The desk tool

`Examples.lean` proves:
- CrR 3.3 (time for trial): its first 12 words, its caption, and its full body of 1,964 words, quoted exactly;
- the same full body with one word changed (the first "shall" given as "may"), refused;
- CrR 3.3's history note, word for word;
- ER 101 whole (23 words), and its terminal comment block, now a note (7 words);
- an out-of-range citation, refused.

## Audit and build

- sorry 0, native_decide 0, no `axiom` declarations. Every theorem reports `does not depend on any axioms`
  (`audit-axioms.lean`, `audit-axioms.out`; run `./audit.sh`). The word "admit" occurs eight times as text inside
  rule tokens.
- Toolchain `leanprover/lean4:v4.12.0`, no dependencies. Run `./build.sh`, which takes about 4 minutes
  (`build.log`). The lakefile passes `--tstack=4000000`, because the 1,964-word full-body check needs more than Lean's
  default thread stack.
- To regenerate: `python3 -I generator/build_rules.py .`
