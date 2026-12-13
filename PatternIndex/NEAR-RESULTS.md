# Steward Pattern Index — subsequence near-matcher results

Declaration: `NEAR-DECLARATION.md`, 2026-12-13 01:44 PST, before counting.
Run: 38 partial divisions (legibility ≥ 50%) × 37 clean divisions =
1,406 pairs, both alphabets. Full pair table: `near-matches.tsv`.
Script: `near_match.py` (semi-global edit DP + suffix-automaton longest
common run; self-tested against naive DP on 300 random cases).

## Matches under the declared band (edit ≤ 1, contiguous window)

**Primary (sign tokens): zero matches.** Minimum edit distance over all
1,406 pairs is 4, and that is the shortest partial in the stratum
(Q000426 cagbatuku A, 7 legible signs). Among partials with ≥ 50 legible
signs (22 of 38), the minimum edit distance to any clean division is 46;
the median per-partial minimum is 54.5 edits. No partial's legible
remainder is, up to one edit, a contiguous piece of any clean division.

**Secondary (wedge values): 16 matches, all one partial.** Every value
match is Q000426 cagbatuku A (7 legible units, values 2 2 1 1 2 1 1,
legibility 0.778) against 16 different clean divisions, 15 at edit 1 and
one exact (edit 0, vs Q000484 uru H). This is the small-alphabet/short-dose
effect named in prediction N2: a 7-unit sequence over values mostly 1–2
fits somewhere in almost any long division. It is not pattern family; the
sign alphabet separates all 16 (edit ≥ 4). No other partial matches on
values.

## Secondary measure: longest common contiguous run

Best-over-clean run score (run length / legible length), per partial,
sign alphabet: min 0.019, Q1 0.050, **median 0.092**, Q3 0.241, max 0.444.
The top scores are the shortest partials (Q000426 unknown C, 9 legible,
run 4, score 0.444; Q000426 cagbatuku A, 7 legible, run 3, score 0.429) —
short-dose arithmetic, not family.

Longest absolute runs are exactly where prediction N3 pointed: Kesh Temple
Hymn refrain sharing. Partial Q000751 e G (188 legible) shares a 53-sign
contiguous run with clean e H and with clean e I (score 0.282); partial
e E (183 legible) shares 49 signs with clean e C (score 0.268), 40 with
e F, 38 with e B. The run is the refrain tail
(|ŠU₂.AN.HI×GAD| KI DIM₂ KAL BA … E₂ DIŠ DIŠ DIŠ DIŠ DIŠ DIŠ). Family
sharing is real, long, and contiguous — and it is a *piece* of each
division, roughly a quarter of the legible remainder, not the remainder
whole.

## Predictions vs measured

- **N1 PASS** — zero sign-alphabet matches, as declared.
- **N2 PASS with the named exception realised** — value matches only from
  the shortest partial, named above; zero from every other partial.
- **N3 PASS in substance, one clause corrected** — median best score
  0.092, well under 0.5, as declared. Kesh partials hold the longest
  absolute runs (53, 49 signs) as declared; by *score* the shortest
  partials rank above them, which the declaration's wording did not
  distinguish. Printed as measured.

## Verification, two ways

The 20 nearest/matching pairs (all 16 value matches, nearest 5 by sign
edit, nearest 5 by sign score, union) were rechecked by independent
brute-force window alignment and naive longest-common-substring DP:
edit distances and run lengths agree on all 20. The scan implementations
were self-tested against naive DP before the run (300 random cases, exact).

Lean spot (`StewardPatternIndexNear.lean`, Lean 4.12.0, `decide`,
`#print axioms` none on all five theorems): the 53-sign refrain run is a
contiguous subsequence of partial e G's legible remainder (offset 133) and
of clean e H (offset 63), by checker and by explicit witness; the whole
188-sign remainder is not a contiguous subsequence of e H.

## Reading

Per the declaration's pre-registered readings, this is the middle outcome.
Damage in these partials is unit-dropping: legible remainders are intact
and recognisable in pieces — a 53-sign refrain survives verbatim across
divisions — so Q6's whole-sequence edit metric was indeed punishing the
gap. But whole-remainder contiguity against *other* divisions is the wrong
demand: the comparison set excludes each partial's own original, divisions
are distinct, and what they share is refrain/formula pieces (median best
score 0.092), not near-identity. The subsequence metric is the right shape;
its natural comparison set is a partial against its own tradition — other
witnesses/copies of the same division — which this corpus does not hold.
Against distinct divisions, the honest near signal is the run score, and
at the declared ≤1-edit band the answer is: no family at near-identity,
family at refrain-piece level, measured.

Stratum labels: every pair above is partial-stratum × primary-clean;
nothing here merges with the exact-match index results.
