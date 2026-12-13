# Cuneiform K14 — pooled hymns, secondary partial-statement stratum, declaration

Written 2026-12-12 23:32 PST, before counting. David ruled 2026-12-12:
the primary poison-rule result stands untouched (37 of 76 divisions
counted, pair 100% / Lite 100%, `POOL-DECLARATION.md` /
`POOL-RESULTS.md`, commit 839dc489); changing the rule after seeing that
51% of divisions were excluded would be post-hoc. The breakage finding
gets its own declared test instead — this secondary stratum, declared
before counting, reported separately, **never merged with the primary**.
Nothing in this file was edited after counting.

## The question

Is breakage only a coverage loss, or does it change the measurement?
If partial divisions collide more than clean divisions, breakage lowers
uniqueness. If they still separate, the pins survive damage.

## Population — the 39 poison-excluded divisions only

The pool is unchanged: 12 rubric-letter hymn texts, 76 divisions, same
frozen epsd2/literary release (`epsd2-literary-20220921.zip`, CC0,
2021-12-21; licence verbatim from the data: "This data is released
under the CC0 license"; the ETCSL CC BY-NC-SA 3.0 tension restated in
`POOL-DECLARATION.md` stands, Talitha's to rule on before any mint).

This stratum's population is exactly the 39 divisions the primary
poison rule excluded whole (418 bad units: 209 ellipses, 207 unknown
signs X, 2 unresolved values). The primary 37 are **not** recounted
here, and no combined/merged figure is reported: the two strata answer
different questions and merging them would contaminate the clean
primary. Per-text excluded-division lists are in `POOL-RESULTS.md`.

## Legibility rule — exact

- A division enters this stratum's count only if **legible units /
  total units ≥ 0.50**.
- Total units = all units in the division, including ellipses,
  unknown signs, and unresolved values, each counting as one unit.
- Legible units = resolved sign units (sign resolved against the
  frozen OSL under the primary's declared rules R1–R3).
- Unit counting is the primary's convention unchanged: unit = sign;
  numerals expand coefficient × sign (including the non-sexified
  `1(AŠ)` encoding); determinatives counted; compound signs count
  their components in order; editorial corrections count the corrected
  form only; breaks counted as the edition restores them. An ellipsis
  or unknown sign is one unit in the denominator and contributes
  nothing to any pin.
- Divisions below 50% legible stay excluded, listed with their
  legibility in `partial-counts.tsv`. Every division in the stratum,
  counted or not, has its ellipses/unknowns/unresolved units listed
  per-unit (status and count, in `partial-counts.tsv`; positions in
  `partial-statements.tsv`).
- Recovery is reported two ways: divisions meeting ≥50% of the 39,
  and legible units recovered.

## Partial pin — exact

For a counted partial division, over its legible units only, in
original reading order:

- Pair pin (L_legible, T): L_legible = number of legible units,
  T = Σ v1 wedge values over legible units.
- Lite pin (L_legible, S mod 1,000,003): S = Σ position × value,
  positions 1-based **counted over the legible sequence only**.

Declared choice and its consequence: positions compress where units
are missing — a legible unit after a gap takes the next legible
position, not its original position in the full division. The partial
Lite pin therefore does not encode where the damage is; two divisions
differing only in gap placement could pin identically. That is a
known weakness of this stratum's pin, declared in advance, not
discovered after. (A position-preserving variant would be a different
declared test.)

Table: v1 wedge count, unchanged — the same 314-sign pool table
(`wedge-table-pool.json` derivation declared in `POOL-DECLARATION.md`;
163 signs identical to the King List v1 table, 151 derived by the same
method, coverage 314/314, no hand-repair). Every legible sign in this
stratum is already in that table; no new derivation is needed or done.

## Band — declared separately, same numbers

- **Pair uniqueness 85–100%.**
- **Lite uniqueness 95–100%.**

These are the primary's numbers, reused for direct comparison —
Beacon's choice, stated as such; David's ruling required a band of its
own, declared before counting, and sameness is what makes the
comparison readable. Uniqueness is judged within this stratum only
(n = recovered divisions), never against the primary 37.

Comparison stated in advance: primary clean stratum 100% / 100% at
n=37; King List reign-entry 96.77% / 100% at n=62. Partial divisions
carry shorter effective length (L_legible < L) and compressed
positions, so some collision risk is real; if the band fails, that is
the measurement — breakage changes the pins, not only the coverage —
printed beside this declaration.

Mint only on Talitha gate PASS + David's word + licence clearance.
Staged, not pushed, until Beacon verifies.
