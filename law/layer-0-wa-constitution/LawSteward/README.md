# Law Steward: the Constitution of the State of Washington as a positional instrument

*Prepared for the Thurston County Public Defense desk; not yet delivered; nothing minted.*

## The instrument

Law Steward carries the steward-counting method from scripture to law. A legal text is frozen at a byte-exact pin,
divided into units under rules declared before counting, and indexed word by word. Each unit's words are held as
data, a Lean `List String` in reading order, so that the list index is the word's position. Every count is a theorem the
Lean kernel checks by computation. A quotation is checked by position: given an article, a section and a first and
last word, the instrument returns exactly the words printed there, or refuses the citation.

The package proves nothing about meaning. It establishes what the pinned text says, where, and how much of it there is.

## The pin

- Source: *Constitution of the State of Washington*, Code Reviser, Washington State Legislature,
  `https://leg.wa.gov/media/o3fg0ey1/washington-state-constitution.pdf`.
- Bytes: 1,939,842. SHA-256 `5f46f377eee219c6bbf8bae1761f97f5a6f2a196ed2a847ddc78ee322a76e8ff`.
- The generator refuses any other bytes (`generator/extract.py`, first lines of `main`).
- Corpus: Part (A) only, the Preamble and Articles I–XXXII in currently amended form. Parts (B) and (C) are apparatus to
  the whole document and are out of corpus.

## Counting rules

1. **Unit:** the section. Article XXVI has no numbered sections and is one whole-article unit (`whole`). Article XXVII's
   unnumbered opening paragraph is its own unit before §1 (`opening`). The Preamble is one unit.
2. **Body:** the enacted current text of the unit, heading included ("SECTION 3 PERSONAL RIGHTS. No person …").
   Editorial brackets that are not amendment notes stay in the body as printed (Art. I §33 "expect [except]";
   `[Note: …]` brackets inside current text), as does inline italic emphasis ("*Provided,*", "*bona fide*").
3. **Apparatus**, classified by kind and wherever printed, counted apart and never mixed in:
   - bracketed amendment and repeal notes (`[AMENDMENT …]`, `[Repealed by AMENDMENT …]`, `[Stricken by AMENDMENT …]`);
   - superseded versions printed in place ("Amendment N (year) — …", "Original text — …", and their printed variants);
   - the Code Reviser's cross-reference lines ("Governmental continuity during emergency periods: Art. 2 Section 42.");
   - the Reviser's notes ("Note: …", "Reviser's note: …"), from where they open (at any line start) through every paragraph
     to the next structural heading.
4. **Word:** a maximal run of non-whitespace. Punctuation stays with its word. A word hyphenated at a line end is one word,
   including across a page break.
5. **Page furniture is not text:** date stamps, "[ n ]" page numbers and running heads, all below y = 740 pt on the page.
6. **Article titles** (the all-caps lines after an ARTICLE heading) are in neither body nor apparatus. They are counted apart.
7. **The CERTIFICATE** and signers' list printed after Article XXXII belong to no article. They are out of corpus and
   counted apart.
8. **Positions** run from 1 within each unit's body, in reading order. A quotation cites (article, section, first word, last word).

## Census headline

| | units | words |
|---|---|---|
| Preamble | 1 | 23 |
| Articles I–XXXII, body | 275 | **32,571** |
| Body with the Preamble | 276 | **32,594** |
| Articles I–XXXII, apparatus | | **25,962** |
| Inventory (body + apparatus) | | 58,556 |
| Article titles | 32 | 95 |
| Certificate (excluded) | | 286 + heading = 287 |

Article I: 35 sections, body 2,016, apparatus 1,002. The longest is §22 (Rights of the Accused) at 210 words; the shortest
is §15 at 16 words. The full per-unit table is in `CENSUS.md` and `census-table.csv`.

## What is proved, and how

- `LawSteward/ArtNN.lean`: for every unit, `<id>_body` and `<id>_apparatus` as word lists, with `<id>_body_length` and
  `<id>_apparatus_length` proved by `decide`. Lists longer than 1,500 words (apparatus only) are held in parts, each with its
  own `decide` length theorem, and composed by `LawSteward.len_append`.
  Each article has `bodyTotal_eq` and `apparatusTotal_eq`, composed from its unit theorems by rewriting.
- `LawSteward/Corpus.lean`: `articleBody_eq` (32,571), `articleApparatus_eq` (25,962), `unitCount_eq` (275),
  `corpusBody_eq` (Preamble + articles, 32,594), and the length theorems for `titles` (95) and `certificateExcluded` (286 words; the heading word is not in the list).
- `LawSteward/Quote.lean`: `quote art sec first last : Option (List String)` and `verify`.
- `LawSteward/Examples.lean`: proved quotations.
- No `sorry`, `admit` or `native_decide` is used as a tactic anywhere. The word "admit" occurs twice in the data, as text of
  Art. II §42. All 640 theorems report `does not depend on any axioms` (`audit-axioms.lean`, output in `audit-axioms.out`).

## How a defender's desk uses it

Cite the provision by position and let the kernel check the words:

```lean
example : quote 1 "3" 16 19 = some ["due", "process", "of", "law."] := by decide
example : verify 1 "22" 7 24 ["In", "criminal", "prosecutions", "the", "accused", "shall", "have", "the",
  "right", "to", "appear", "and", "defend", "in", "person,", "or", "by", "counsel,"] = true := by decide
```

A misquotation fails (`verify 1 "3" 16 19 ["due", "process", "of", "the", "law."] = false`). A range past the end of the
section returns `none`. Article numbers are Arabic (Art. I = 1); the Preamble is article 0, section `"text"`. Section
labels are printed as they are in the text: `"1"`, `"1(a)"`, `"whole"`, `"opening"`.

## Build

Toolchain `leanprover/lean4:v4.12.0`, no dependencies. `lake build` takes about 30 s.
Regenerate from the pin:

```
python3 generator/extract.py washington-state-constitution.pdf generator/census.json
python3 generator/build_lean.py generator/census.json .
```

The generator needs PyMuPDF. The pinned PDF itself is not redistributed in this package; fetch it from the source and check its hash.
