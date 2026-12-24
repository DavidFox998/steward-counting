# TokenMapUS: the token map of the U.S. Constitution

*Law Steward layer. Prepared for the Thurston County Public Defense desk; not yet delivered; nothing minted.*

## What it is

A concordance with proof. For every distinct word in the census of record it lists every place the word stands, as
(unit, position). It is derived mechanically from the census, and the Lean kernel checks that it is exactly the census,
indexed: nothing listed that is not there, and nothing there that is not listed.

## Sources

- **Pin:** GPO *Literal Print*, `us-constitution-literal-print.pdf`, SHA-256
  `4d85f1cbfcb9789f10bf306e379e97ff150ea235249190a188b0c05923fd6f19`. Carried in the map's header; not redistributed.
- **Census of record:** the corrected `us-census.json`, 100,760 bytes, SHA-256
  `fedd9ccc33236005297ec7fd454a1af1bf0622bb5ca061ca31924a0bc782b4a2`, in `generator/`. The generator refuses any
  other census (it checks the hash first and stops on a mismatch).

## `token-map-us.json`

- `pin_sha256` and `census_sha256`: the two hashes above.
- `units`: the 74 census labels in census order.
- `distinct_tokens` (1,569) and `occurrences` (7,403).
- `index`: each distinct token mapped to its `[unit label, position]` pairs. Positions count from 1, as in the census.
  Pairs are ordered by unit order, then position. Tokens appear exactly as the census holds them (punctuation attached,
  case kept), keyed in Unicode code-point order, one token per line.

The file is UTF-8, 206,682 bytes, SHA-256 `8363516a89e3c437dd5d823187ec2e44e13d581a4d41c6991f0c8eac4fccb3e1`.
Re-running the generator reproduces it byte for byte.

## The Lean package `TokenMapUS`

In Lean a unit is its number in census order, from 0 (`labels` gives the label). A position counts from 1.

- `Units.lean`: the 74 word lists `u0` … `u73`, with each length and the body total (7,403) proved.
- `Map.lean`: the map as data. Entries `(token, [(unit, position)])` are held in 40 chunks `c0` … `c39` of 40 entries,
  with `index := chunks.join`. It also holds per-unit certificates `k0` … `k73`: for each position, the entry number of
  its token. A certificate is only a hint for the check. If one were wrong, the check would fail; it cannot make the
  check pass.
- `Core.lean`: the definitions (`posAt`, `memb`, the checks) and the general lemmas that carry a `true` check to the
  statements. All are proved by structural recursion, without core lemmas that use `propext`.
- `Sound0`–`Sound3`, `Comp0`–`Comp4`: one `decide` per chunk (soundness) and one per unit (completeness), split across
  modules to bound memory. `Checks.lean` composes them.
- `Theorems.lean`:
  - `soundness : ∀ e ∈ index, ∀ x ∈ e.2, posAt units x.1 x.2 = some e.1`: every listed (unit, position) holds that token;
  - `completeness : ∀ u p t, posAt units u p = some t → ∃ occs, (t, occs) ∈ index ∧ (u, p) ∈ occs`: every position of
    every unit is listed under its own token;
  - `occurrence_sum`: the occurrence counts sum to 7,403, the body total;
  - `index_length`: 1,569 entries.

**Audit:** sorry 0, native_decide 0, no `axiom` declarations. All 215 theorems report `does not depend on any axioms`
(`audit-axioms.lean`, `audit-axioms.out`).

## Build

Toolchain `leanprover/lean4:v4.12.0`, no dependencies. Run `./build.sh`, which builds module by module to stay within
memory, then the whole library. It takes about 7 minutes on two cores (`build.log`). Regenerate with:

    python3 -I generator/build_token_map.py generator/us-census.json . \
      4d85f1cbfcb9789f10bf306e379e97ff150ea235249190a188b0c05923fd6f19 \
      fedd9ccc33236005297ec7fd454a1af1bf0622bb5ca061ca31924a0bc782b4a2 TokenMapUS

The generator takes any census in the Law Steward format. The Washington and county maps are not built here; they wait on
their census data.
