# Study note: TokenMapRules (Layer 1 token map), 2026-12-22 (Claude 1.1)

Build and return only: nothing published, pushed, minted or sent. Talitha gates the return; David carries the verdict.
The order ran after the county Superseded rebuild, as it asked.

## Inputs

All five inputs match the order's hashes, and the generator checks them before writing anything. They are the same
v3 files as in the regenerated rules package (`law-steward-court-rules-2026-12-22-v3.zip`).

## The corpus reproduced

- 793 units in the order's book order.
- Each unit's stream is its title words, then body, then history, then notes.
- The streams total **316,403** tokens, as the order states. Every unit's kind lengths match the census counts.
- There are 18,234 distinct tokens. The most frequent are "the" (20,997), "of" (12,036), "to" (8,124), "a" (7,293)
  and "or" (6,581).

## The JSON, checked independently

A separate script, not the generator, rebuilt the index from the five census files with its own parse. The rebuilt
index equals the JSON's `index` exactly, as whole objects: every token, every occurrence, in order. The `units` list and
the key order (code points) also match.

## How the proof scales (the design calls, stated)

The U.S. token map's method (one `decide` per chunk, random lookups into the streams) does not scale to 316,403
occurrences. Three probes showed why:
- elaborating the literal data the ordinary way ran out of memory (about 6 GB) on a single entry's occurrence list;
- soundness for "the" by random access into the plain streams ran out of memory in the kernel;
- a kernel sort of even 20,000 numbers ran out of memory.

So the package:
1. **Builds the literal data directly as kernel terms** (`str_list`, `nat_pairs`, `nat_list` in `Commands.lean`). The
   kernel type-checks every definition; the data builds in about 90 seconds and under 1.6 GB.
2. **Checks with the kernel alone** (`kernel_decide`, `kernel_thm`). The proof term is the one `decide` produces, and
   the composition theorems' terms are checked by the kernel against their stated types.
3. **Holds the data in blocks** so that every lookup is short:
   - unit streams in segments of 1,024 words and blocks of 64;
   - entries in chunks of 32 and superchunks of 32;
   - occurrences in groups of 32 blocks of 64.
4. **Uses the bare list recursor** for every function the kernel evaluates. Pattern-matching recursion compiles to a
   form the kernel reduces slowly; on the recursor, lookups ran about four times faster.
5. **Completeness** is checked per segment. Each position's one-number certificate names its entry and occurrence
   slot, and the check confirms the entry's token is the word and the slot holds this (unit, position).
6. **Soundness** needs no certificate. The occurrence's own position gives its segment, block and word, and the check
   verifies both the coordinates and the word.
7. **The lemmas in `Core.lean`** carry the checks to the plain statements: `soundness_of`, `completeness_of` and
   `occTotal_index`. They are proved by recursion, with own versions of the core list and arithmetic lemmas that depend
   on `propext` (for example `List.append_assoc`, `Nat.sub_add_cancel` and `List.get?_append`).

The theorems are stated on the plain objects: `corpus = streams UB` (one `List String` per unit) and
`tokenMap = index EC` (a `List (String × List (Nat × Nat))`). The held forms appear only inside the proofs.

8. **The occurrence-count sums are composed by rewriting**, with `occS_cons` and the per-chunk counts, not by
   definitional unfolding. Unfolding made the kernel reduce `occC chunk + …` to a numeral, re-counting every chunk
   through the core `join` and `length`, and ran out of memory.
9. **Two count statements were dropped:** `corpus.length = 793` and `tokenMap.length = 18234`. The order does not ask
   for them, and proving them by `decide` runs the core `map` and `join` over the whole corpus in the kernel, which
   ran out of memory. Both counts are in the JSON header and the README.

## Results

- `./build.sh` exits 0, in about 25 minutes on two cores, with every module under about 2 GB. The fresh build from the
  extracted zip also exits 0.
- **Audit:** 4,110 theorems (every `theorem`, `kernel_decide` and `kernel_thm` in the package). Every one reports
  `does not depend on any axioms`, including `soundness`, `completeness` and `occurrence_sum`. The audit takes about
  17 minutes (`./audit.sh`, with the raised stack).
- **sorry and native_decide:** 0 and 0. There are no `axiom` declarations, `implemented_by` or `extern`.
- **Reproducibility:** a generator re-run in a clean folder reproduces the JSON and every generated module byte for
  byte.
- **The JSON** equals the independent rebuild exactly.
