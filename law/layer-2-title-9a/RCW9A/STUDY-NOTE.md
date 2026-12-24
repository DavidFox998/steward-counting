# Study note: Law Steward Layer 2, RCW Title 9A, 2026-12-23 (Claude 1.1)

Build and return only. Nothing contacts Jenna Norden or her office, nothing is published, pushed or minted, and no
other tree is touched. Talitha gates this return; David carries the verdict. Started on David's word of 2026-12-23,
in parallel with the Layer 1 token map's gate.

## Inputs, checked before building

- All eight files match the order's SHA-256 hashes and byte sizes, the pin included. The generator re-checks them and
  stops on a mismatch.
- Every token list's length equals its census count, for all four kinds, across all 402 sections.
- Each chapter's section keys equal its Sections list, in order.
- Every chapter's figures equal its row in CENSUS.md's table: date, sections, title, body, hist, note and apparatus.
- The certification dates split 20 / 4 / 8.
- `superseded_printings` is empty in every chapter. The generator asserts this and stops if a later census brings
  superseded printings without the data emission being extended.

## Gate figures against the package

| figure | gate | proved |
|---|---|---|
| body / title / hist / note | 91,209 / 2,092 / 6,460 / 12,093 | `total_body`, `total_title`, `total_hist`, `total_note` |
| sections / chapters | 402 / 32 | `total_sections`, `total_chapters` |
| chapter apparatus | 2,992 (declared) | `total_apparatus`, the sum of the declared chapter figures |
| superseded | 0 sections / 0 words | `superseded_sections`, `superseded_<kind>` |
| per chapter | CENSUS.md table | `c_<chapter>_<kind>`, `_sections`, `_listed`, `_certified`, `_apparatus`, `_superseded` |
| per section | four counts | `s_<key>_<kind>` (1,608 theorems) |
| certification dates | 20 / 4 / 8 | `certified_7_12_2024`, `certified_8_15_2025`, `certified_7_15_2026` |

## Results

- `./build.sh` exits 0 with no warnings, in about 80 seconds. The fresh build from the extracted zip also exits 0.
- **Audit:** 2,068 theorems, every one `does not depend on any axioms`.
- **Tactic census:** sorry 0, native_decide 0, no `axiom` declarations. The word "admitted" appears six times as text
  in the data.
- **Reproducibility:** a generator re-run in a clean folder reproduces every generated file byte for byte
  (68 files compared).

## Design calls

- **The chapter record** carries the census's chapter-level facts beside the sections: the certification date, the
  declared apparatus count, the Sections list, and the superseded printings. The superseded field is the shape the
  order asked for: a later title's superseded printings enter there and are summed by `supSum` and `supCount`, apart
  from `chSum` and `secCount`, with no restructuring. At this pin it is empty, and its zero totals are proved.
- **Apparatus is declared, not tokenised.** `census.json` carries each chapter's apparatus count and its
  cross-reference text, but not apparatus token lists. As in the county and court-rules packages, the figure is held as
  the census declares it and summed. Proving it against tokens would need the apparatus token lists.
- **No module split.** The order allowed splitting 9A.44 and 9A.56 if a module ran past the house size. The largest
  chapter module holds 22,127 tokens, under the roughly 100,000-token house size, so every chapter is one module.
- **Examples.**
  - The misquote changes word 10 of 9A.04.030's body (the first "person") to "individual", checked over the whole
    216-word body.
  - 9A.04.030 carries no note, so the note example is 9A.16.030's (8 words).
  - The verdict forms are not presented in reading order (see README).
