# TokenMapRules: the token map of the Washington court rules (Law Steward, Layer 1)

*A separate, self-contained package beside the Layer 1 rules package. Not delivered, not published; nothing minted.
Talitha gates the return.*

## What it is

A concordance with proof over the court-rules corpus of census v3 (corrected). For every distinct word it lists every
place the word stands. The Lean kernel checks that the map is exactly the corpus, indexed:
- **soundness:** nothing is listed that is not there;
- **completeness:** nothing that is there is left out;
- **corollary:** the occurrences sum to **316,403**.

## The corpus

- **Four books, 793 units, in this order:**
  - the eight statewide sets in census order (CrR, CrRLJ, ER, JuCR, RAP, RALJ, IRLJ, GR: 600 rules);
  - Thurston Superior combined (91);
  - Thurston Superior individual PDFs (91);
  - Thurston District combined (11).
- **A unit's stream** is its counted words in census order: title words, then body, then history, then notes. The text
  is exact as printed, and positions count from 1 across the whole concatenation.
- **Totals:** 316,403 occurrences of 18,234 distinct tokens. The most frequent is "the", at 20,997.

## Inputs (in `census/`; the generator checks their hashes and stops on a mismatch)

| File | SHA-256 |
|---|---|
| `rules-census.json` | `dfa55cd773ca83e9129cc54af459212e039fcb5efc659ddde6a145c9697280a4` |
| `rules-body-tokens.json` | `f26e8fdc91a18ce1b60732668888bfcdb9ab65c13a612a0798d765177db1c098` |
| `rules-apparatus-tokens.json` | `7f7fd1ac3148e8e2c28df3a10f2fbc74beb11455fa1e70c640952716cd145c33` |
| `rules-book-superior-tokens.json` | `2d0b85ab8e96944f7c7a6ecf5e27c4d29969e473e028af185136586f5431c63f` |
| `rules-book-district-tokens.json` | `80df8091ca88806255c67956a246e0479a8171d8d3dd3020af98c3c80a80b72e` |

## `token-map-rules.json`

- **Header:**
  - the corpus;
  - the five input hashes;
  - the stream definition;
  - the book order;
  - `units`, each unit's [book, census label] in order;
  - the two totals.
- **`index`:** each token mapped to its occurrences as `[book, unit, position]`, ordered by book, then by unit in census
  order, then by position. Tokens are keyed in Unicode code-point order, one per line, in UTF-8.
- The file is 10,507,430 bytes, SHA-256 `5394406842cf58c0c7734b20311b5f81a9ed9e2c9de799b73317153cad8c1a3c`.

## Judgement calls

- **JSON units by census label.** A statewide unit's label is its set and rule number, as in "CrR 3.3". A Thurston
  unit's label is its local code ("LGR 15"). For the individual-PDF book, the code is the leading part of the census key
  ("LGR 7" from "LGR 7 Local Rules-Filing and Effective Date"), so the two Superior books' units carry the same labels.
- **Lean units numbered from 0 in census order.** That is the order of the `units` list in the JSON, and
  `unitLabels` in Lean gives each number's [book, label].
- **Positions count from 1,** in both the JSON and the Lean.

## The Lean package `TokenMapRules`

- **`Core.lean`** holds the definitions and the lemmas. It is hand-written and every lemma is axiom-free.
  - The plain objects: `streams UB` (the corpus, one word list per unit), `index EC` (the map), `posAt` (the word at a
    position) and `occTotal`.
  - The checks, and the lemmas that carry their `true` results to the plain statements.
- **`Data/`** holds the census data as held for checking.
  - Unit streams are held in segments of 1,024 words, made of blocks of 64.
  - Map entries are held in chunks of 32 and superchunks of 32. Each entry's occurrences are held in groups of 32 blocks
    of 64.
  - Every literal list is built directly as a kernel term by small commands in `Commands.lean` (see below).
- **`Checks/`** holds two kinds of check, each a small kernel decision:
  - **completeness**, one per segment: each position's certificate names its entry and its occurrence slot, and the
    check confirms the entry's token is the word and the slot holds this position;
  - **soundness**, per chunk, per entry, or per group of a large entry: each occurrence is checked at the coordinates
    its own position gives.
- **`Proofs.lean`** composes the checks and states:
  - `soundness : ∀ e ∈ tokenMap, ∀ x ∈ e.2, posAt corpus x.1 x.2 = some e.1`;
  - `completeness : ∀ u p t, posAt corpus u p = some t → ∃ occs, (t, occs) ∈ tokenMap ∧ (u, p) ∈ occs`;
  - `occurrence_sum : occTotal tokenMap = 316403`.

**On the commands in `Commands.lean`.** At 316,403 occurrences, ordinary elaboration of the literal data ran out of
memory, and so did `decide`'s elaborator-side evaluation. Four small commands add the same declarations without that
overhead:
- `str_list`, `nat_pairs` and `nat_list` define literal lists, built directly as `List.cons` terms;
- `kernel_decide n : p` adds `theorem n : p := of_decide_eq_true (Eq.refl true)`, the term `decide` itself produces;
- `kernel_thm n : T := e` adds a theorem whose proof term the kernel checks against the stated type.

Every declaration they add is type-checked by the Lean kernel, exactly as an ordinary `def` or `theorem` is. None adds
an axiom, and none uses `native_decide`.

**Audit:** sorry 0, native_decide 0, no `axiom` declarations. Every theorem reports `does not depend on any axioms`
(`audit-axioms.lean`, `audit-axioms.out`; run with `./audit.sh`).

## Named limits (from the census, stated)

- **Four ruled extraction artifacts:** JuCR 7.7 (form numerals), RAP 1 and RAP 13 (form-caption punctuation), and
  GR 40 (`-layout` interleaves a two-column page mid-word). In each case the counts and tokens stand from the default
  extraction.
- **The District book's currency.** It is the 9/1/2024 edition, the newest the courts.wa.gov index carries. Its
  currency past that index is unverified; the clerk of court holds the official record (GR 7(d)).
- **The two Superior printings stand apart,** neither governing. Both are in the map as separate books, under the same
  labels. Where their texts differ, the map shows it: the same word at different positions, or a word present in one
  printing only.
- **Labels and comments.** Rule-number labels are counted in no kind (census v3), so they are not in any stream.
  Terminal "Comment <number>" blocks are notes, so they come last in the stream.

## Build

Toolchain `leanprover/lean4:v4.12.0`, no dependencies. Run `./build.sh`, which takes about 25 minutes on two
cores; each module stays under about 2 GB (`build.log`). The audit (`./audit.sh`) takes about 17 minutes. The lakefile passes `--tstack=4000000`, as the rules package
does.

To regenerate: `python3 -I generator/build_token_map_rules.py .` Re-running reproduces the JSON and every generated
module byte for byte.
