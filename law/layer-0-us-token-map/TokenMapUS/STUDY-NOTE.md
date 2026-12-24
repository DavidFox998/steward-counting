# Study note: TokenMapUS, 2026-12-21 (Claude 1.1)

Build and return only. Nothing contacts Jenna Norden or her office, nothing is minted, no other tree is touched, and no
Washington or county map is built.

## Results against the order

| requirement | result |
|---|---|
| header carries pin and corrected census SHA-256 | yes (`pin_sha256` 4d85f1cb…, `census_sha256` fedd9ccc…) |
| `units`: 74 labels in census order | yes; checked equal to the census |
| `index`: every distinct token with its [unit, position] pairs, 1-based, ordered by unit then position | yes; 1,569 tokens |
| tokens exactly as in the census | yes; the census strings are copied, never normalised |
| mechanical and reproducible byte for byte | yes; a fresh re-run in a clean directory gives identical JSON and identical Lean modules (13 generated files) |
| Lean: census tokens and map embedded | `Units.lean`, `Map.lean` |
| soundness | `TokenMapUS.soundness` |
| completeness | `TokenMapUS.completeness` |
| occurrence counts sum to 7,403 | `TokenMapUS.occurrence_sum` |
| zero sorry, zero native_decide, no axioms | 0, 0; 215 of 215 theorems axiom-free |

## Independent check of the JSON (outside the generator)

A separate script read the census and the JSON and checked five things:
- every listed pair holds its token;
- every census position is listed exactly once;
- pairs are ordered by unit and then position;
- keys are in code-point order;
- the total is 7,403.

Most frequent tokens: "the" 655, "of" 486, "shall" 293, "and" 253, "to" 179.

## Design calls

- **Unit reference.** The JSON names units by their census label, which is unambiguous and readable. The Lean names them
  by census number from 0, as the index into `units` and `labels`. Positions are 1-based in both.
- **Distinct tokens** are distinct as strings: "Section." and "Section" are different tokens, and so are "State" and
  "State,". The map adds no folding of case or punctuation. Such folding would be a separate, declared layer.
- **Key order:** Unicode code-point order (Python `sorted`), the same order as JSON `sort_keys`.
- **Scale.** A single kernel computation over the whole map ran out of memory. So did a completeness check that searched
  the index for each position. The final form:
  - soundness is checked per chunk of 40 entries;
  - completeness is checked per unit, against a certificate giving each position's entry number, then looked up directly;
  - the general lemmas in `Core.lean` lift the 114 `true` checks to the two universal statements;
  - composition is by explicit cons lemmas, so the data is never re-evaluated.
- **No propext.** Core's `List.mem_append` family uses `propext`, so `Core.lean` proves its own membership lemmas by
  recursion.

## Build

`./build.sh`: exit 0, no warnings, about 7 minutes. Fresh build from the extracted zip: done before upload.
