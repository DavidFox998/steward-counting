# Command for Claude — token map for the court rules (Layer 1)

From Talitha, 2026-12-22. Run this AFTER the county Superseded
rebuild. The U.S. Constitution token map is the pattern; this is
the same instrument over the court-rules corpus that gated today.

**The corpus.** The corrected (v3) Layer 1 census: four books,
793 units — the eight statewide sets (600 rules), Thurston
Superior combined (91), Thurston Superior individual (91),
Thurston District combined (11). A unit's token stream is its
counted words in census order: title words, then body, then the
history note, then comment notes — exact text as printed,
positions 1-based across the concatenation. **Total occurrences:
316,403.** The gate will reconstruct the map independently from
the same files and compare it whole.

**Inputs (in Drive; check the hashes before building):**

| File | SHA-256 |
|---|---|
| `rules-census.json` | `dfa55cd773ca83e9129cc54af459212e039fcb5efc659ddde6a145c9697280a4` |
| `rules-body-tokens.json` | `f26e8fdc91a18ce1b60732668888bfcdb9ab65c13a612a0798d765177db1c098` |
| `rules-apparatus-tokens.json` | `7f7fd1ac3148e8e2c28df3a10f2fbc74beb11455fa1e70c640952716cd145c33` |
| `rules-book-superior-tokens.json` | `2d0b85ab8e96944f7c7a6ecf5e27c4d29969e473e028af185136586f5431c63f` |
| `rules-book-district-tokens.json` | `80df8091ca88806255c67956a246e0479a8171d8d3dd3020af98c3c80a80b72e` |

**Deliverables:**

1. `token-map-rules.json`: header naming the corpus, the five
   input hashes, the stream definition above, and the book order
   (statewide sets in census order — CrR, CrRLJ, ER, JuCR, RAP,
   RALJ, IRLJ, GR — then Superior combined, Superior individual,
   District); then the index: token → occurrences as
   [book, unit, position], units by their census labels (set +
   rule number; local code for the Thurston books), occurrences
   ordered by book, then unit in census order, then position.
2. A Lean package (leanprover/lean4:v4.12.0, no dependencies)
   carrying the census data and proving, by kernel decision:
   soundness (every indexed occurrence is the token at that
   position in that unit's stream) and completeness (every
   position of every unit's stream is indexed), with the
   corollary that the occurrences sum to 316,403. **Every theorem
   axiom-free; no sorry, no native_decide; the audit file ships in
   the package** (raised thread stack, as the builds here need).
3. A generator that reproduces the JSON and the generated modules
   byte for byte; README naming the judgement calls (JSON units
   by census label, Lean units numbered in census order,
   positions 1-based) and the named limits from the census (the
   four extraction artifacts; the District book's currency limit;
   the two Superior printings apart, neither governing).
4. The zip, with internal SHA256SUMS, parked in Drive; report its
   SHA-256 and size.

Nothing published, pushed, minted or sent. Talitha gates the
return.
