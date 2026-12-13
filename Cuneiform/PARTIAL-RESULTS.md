# Cuneiform K14 — pooled hymns, secondary partial stratum, results

Counted 2026-12-12 under `PARTIAL-DECLARATION.md` (written 23:32 PST,
before counting, unedited). Population: the 39 divisions the primary
poison rule excluded whole. Primary untouched and not merged: 37 of 76,
pair 100% / Lite 100% (`POOL-RESULTS.md`). This stratum is reported
separately, as David ruled.

## Headline — 38 of 39 recovered, both bands pass

- **Recovered: 38 of 39 divisions** meet legible/total ≥ 0.50.
  Legible units recovered: 4,392 of the 4,413 legible units in the 39
  (99.5%); counted divisions hold 4,786 total units, 394 of them bad.
- **Pair: 38 distinct pins, 38 unique, uniqueness 100.00%, max class 1
  — PASS (band 85–100%).**
- **Lite: 38 distinct pins, 38 unique, uniqueness 100.00%, max class 1
  — PASS (band 95–100%).**
- No collisions at all — stronger: no two counted partials share even
  Lite S alone or pair T alone at different L.

Counted two ways — primary count, and an independent recount from the
staged `partial-statements.tsv` value sequences — agreement exact,
zero pin mismatches against `partial-counts.tsv`.

The one division still excluded: **Q000449 barsud C**, legibility
0.467 (21 legible of 45 units; 6 ellipses, 18 unknown signs) — the
only division in the pool below the declared threshold.

## The honest reading

**At this dose, breakage is a coverage loss, not a measurement
change.** The partial pins separate exactly as the clean pins did:
100% / 100% here at n=38 against the primary's 100% / 100% at n=37.
If partials were going to collide more than clean divisions, they had
every chance: effective lengths run down to L_legible = 7
(Q000426 cagbatuku A), 9, 14, 16; eleven counted divisions are below
75% legible; the most damaged counted division (Q000500 unknown C,
legibility 0.516, 15 bad units of 31) still pins uniquely under both
pins. Q000425 Šu-Suen D and Q000426 Šu-Suen E — the two texts that
contributed zero to the primary — recover all 5 divisions each.

Four qualifications, printed beside the pass:

1. **The 50% threshold barely binds.** Legibility across the 39 runs
   min 0.467 / median 0.907 / max 0.997; 27 divisions are above 75%
   legible, 11 in 50–75%, 1 below 50%. The poison rule was excluding
   mostly-intact divisions — one unknown sign poisoned Q000483
   sa-jara G at 307 legible units of 308. Bad units are sparse
   (418 of 4,831 units in the 39, 8.7%), so recovery was always going
   to be near-total; this test shows the pins survive that sparsity,
   it does not show they survive a half-destroyed text. Only the
   50–75% band (11 divisions) is a real damage dose, and it separated.
2. **Legibility is in edition units, not text fraction.** An ellipsis
   counts as one unit however much text it hides, per the declared
   convention. True completeness is lower than the legibility figures,
   by an amount the edition does not state. The pins are over what is
   legible; the legibility number should not be read as "90% of the
   hymn survives."
3. **Length still does the work.** Counted partials run L_legible
   7 / 68.5 / 415 (min/median/max) — median essentially the primary's
   median L of 70. At that length and n=38, ceiling uniqueness is what
   occupancy predicts, same caveat as the primary. The informative
   cases are the short, damaged tail, and they held.
4. **Cross-stratum collisions are untested, by design.** Uniqueness is
   within this stratum only; whether a partial pin could coincide with
   a primary clean pin was not measured, because merging was ruled
   out. A partial pin is also not the pin the intact division would
   have carried — positions compress where units are missing
   (declared in advance) — so partial pins witness the legible
   remainder, not the composition. Anyone using them as identifiers
   must keep the stratum label attached.

What this buys: the pool's countable coverage under a declared
≥50%-legible rule would be 37 clean + 38 partial = 75 of 76 divisions
— stated as arithmetic across strata, not as a merged result. The
poison rule remains the primary because it was declared first; this
stratum shows what a completeness threshold, declared before counting,
recovers without measurable collision cost at this damage level.

## Legibility distribution

| Stratum | n | Legibility min/med/max | L_legible min/med/max | Lines min/med/max |
|---|---|---|---|---|
| All 39 excluded | 39 | 0.467 / 0.907 / 0.997 | 7 / 68 / 415 | 2 / 7 / 31 |
| Counted partial | 38 | 0.516 / 0.913 / 0.997 | 7 / 68.5 / 415 | 2 / 8 / 31 |
| Still excluded | 1 | 0.467 | 21 | 5 |

Bad units: 418 total (209 ellipses, 207 unknown X, 2 unresolved
`sed`, both in Q000444 sa-jara H, recovered at legibility 0.978).
394 bad units sit inside counted partials, each listed per-unit with
position in `partial-statements.tsv`.

## Per-text breakdown

| Q | Composition | Excluded by poison | Recovered partial | Still out |
|---|---|---|---|---|
| Q000751 | The Keš temple hymn | 3 | 3 | — |
| Q000444 | Šu-ilišu A | 2 | 2 | — |
| Q000427 | Šu-Suen F | 6 | 6 | — |
| Q000483 | Lipit-Eštar C | 2 | 2 | — |
| Q000439 | Išbi-Erra C | 2 | 2 | — |
| Q000449 | Iddin-Dagan C | 4 | 3 | barsud C (0.467) |
| Q000484 | Lipit-Eštar D | 3 | 3 | — |
| Q000492 | Ur-Ninurta C | 3 | 3 | — |
| Q000425 | Šu-Suen D | 5 | 5 | — |
| Q000426 | Šu-Suen E | 5 | 5 | — |
| Q000500 | Gungunum A | 4 | 4 | — |
| **Stratum** | | **39** | **38** | **1** |

(Q000494 Ur-Ninurta E had no poison-excluded divisions; it is not in
this stratum's population.) Every recovered division is unique in the
stratum under both pins, in every text.

## Lean spots

`StewardCuneiformPartial.lean` recomputes five partial Lite pins by
`decide` (Q000426 cagbatuku A, legibility 0.778, L=7; Q000500
unknown C, 0.516; Q000425 barsud C, 0.569; Q000449 barsud A, 0.727;
Q000751 e D, 0.976), Lean 4.12.0, core only. `#print axioms` — "does
not depend on any axioms" for all five. No sorry. Verified by running.

## Files

`PARTIAL-DECLARATION.md`, `PARTIAL-RESULTS.md` (this file),
`partial-statements.tsv` (39 divisions: sequences with bad units marked
in place, bad positions, legible sign/value sequences),
`partial-counts.tsv` (39 divisions: legibility, counted/excluded,
partial pins, bad-unit breakdown), `StewardCuneiformPartial.lean`,
`lean-toolchain`. Staged for Beacon's verification; not pushed. Mint
only on Talitha gate PASS + David's word + licence clearance,
including her ruling on the ETCSL CC BY-NC-SA note.
