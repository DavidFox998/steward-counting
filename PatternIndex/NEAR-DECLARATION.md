# Steward Pattern Index — subsequence near-matcher declaration

Declared 2026-12-13 01:44 PST, before counting. David's order, same night.
Follows Pattern Index v1 (commit `d4654dc9`), whose Q6 failed: no cuneiform
hymn partial within the declared 0.10 whole-sequence edit band of any clean
division (median nearest normalized 0.54). David's ruling: a broken division
is a clean division with units missing; the near metric must compare on the
legible remainder, not punish the whole sequence for the gap. This is the
next declared test, not a silent repair of Q6.

## Data

- Clean comparison set: the 37 primary (poison-rule) divisions of the pooled
  hymns count, `pool-statements.tsv` rows with `counted=1`
  (staged `cuneiform-pool-count/Cuneiform/`).
- Partial set: the 38 partial-stratum divisions (legibility ≥ 50%),
  `partial-statements.tsv` rows with `counted_partial=1`
  (staged `cuneiform-partial/Cuneiform/`), bad units marked in place with
  positions; legible sign sequence and legible wedge values as staged.
- Verified before declaration: 76 pool rows / 37 counted; 39 partial rows /
  38 counted; sign-token and value list lengths agree on every counted row;
  legibility range 0.5161–0.9968.

## Comparison-set structure — stated so the result reads correctly

The clean and partial sets are disjoint divisions: no (text, division) key
appears in both. A partial's own intact original is therefore NOT in the
clean comparison set. A match under the rule below would be a cross-division
pattern-family discovery (a partial whose legible remainder is, up to one
edit, a contiguous piece of some *other* clean division). No match is a
possible honest outcome and does not by itself show the metric is wrong; it
would show damage-plus-distinctness exceeds the band. The secondary score
distribution is declared so that a no-match result still measures how close
the nearest family lies, and where (refrain-sharing divisions are the
expected nearest neighbours).

## Rule (David's spec)

- Alphabet, primary: sign tokens (the units). Secondary, reported
  separately: wedge-count values (the v1 table), for continuity with Q6.
- A partial P matches a clean division C if P's legible unit sequence
  aligns to a contiguous subsequence (window) of C's unit sequence with
  **≤ 1 edit on legible units only**, where one edit is one substitution,
  insertion, or deletion of a legible unit in the alignment. Bad units are
  absent from P by construction and cost nothing; units of C outside the
  window cost nothing.
- Band: edit ≤ 1, legibility ≥ 50% (already the partial stratum's rule).
- Every partial is compared against every clean division: 38 × 37 = 1,406
  pairs per alphabet.
- Matches are reported separately from exact matches; the partial stratum
  label stays attached to every reported pair.

## Secondary declared measure

For every pair, the longest common contiguous run (longest common substring
of the two unit sequences) and its score: run length / legible length of
the partial. Reported per partial as best-over-clean score, with the
distribution (min / quartiles / median / max) and the nearest pairs named.
This measures refrain/family sharing even if the ≤1-edit band finds nothing.

## Predictions, declared before counting

- N1: Zero matches under the primary (sign) rule. Reasoning: the comparison
  set excludes each partial's own original, divisions are distinct
  compositions/sections, and whole-remainder contiguity at ≤1 edit is a
  near-identity demand. A match, if found, is a discovery and will be
  verified two ways.
- N2: Zero matches under the secondary (wedge-value) rule as well, despite
  the value alphabet being far smaller (mostly 1–4); lengths (legible
  7–415 units) make accidental whole-remainder contiguity implausible except
  possibly for the shortest partials, which will be named if they match.
- N3: Best-run scores will be highest for Kesh Temple Hymn partials against
  clean Kesh divisions (shared refrain tail), and the overall median
  best score will be well under 0.5 — family sharing is real but partial,
  i.e. damage here is not the only thing separating the sets; distinctness is.

## Verification

Any match is rechecked by an independent second implementation (brute-force
window alignment, distinct from the DP semi-global alignment used for the
scan). If no match is found, the nearest pairs by edit distance and by run
score are rechecked the same way. Lean spot: a contiguous-subsequence
checker proved by `decide` on the longest common run of the nearest pair
(run is a contiguous subsequence of both sequences), no axioms, Lean 4.12.0.

## Reading, declared in advance

- Matches found → the subsequence metric recovers pattern family across
  damage at the declared band; Q6's failure was metric choice.
- No matches, high best-run scores concentrated in refrain-sharing pairs →
  damage is unit-dropping (legible remainder intact and recognisable in
  pieces) but whole-remainder contiguity against *other* divisions is the
  wrong demand; the metric belongs against a partial's own tradition/witness
  set when one exists.
- No matches, low best-run scores everywhere → subsequence-breaking at this
  dose, or divisions simply share little; printed as measured.
