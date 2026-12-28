# Mercury family, ruling C class — 2026-12-27

David authorized build from clone. Five named members only:
`m[Hg]`, `[in_i'Hg]`, `mm[Hg]`, `[PRU]`, `[wood'U]`.
Class C per member: conversion returns the essence value; the
exact physical value is carried beside it as a named
annotation; the difference is printed per member, never
silently substituted, never dropped.

Closure checked before building: in the 313 essence
definition pairs (pinned essence v2.3, SHA-256
`950c302aa4c2f5cc9409da6f94130874093b934f67af8bcd2a05f1e8c76d0784`,
table not bundled), exactly four atoms are defined through
mercury — `m[Hg] -> kPa` (133.3220), `[in_i'Hg] ->
m[Hg].[in_i]/m` (1), `[PRU] -> mm[Hg].s/ml` (1),
`[wood'U] -> mm[Hg].min/L` (1) — plus `mm[Hg]`, the prefixed
form of `m[Hg]`, named fifth. No sixth dependent found; had
one appeared, work would have stopped and printed it
untreated. `[Torr]` defines through `atm/760`, not mercury,
and is not treated.

## Constants, printed before building

Essence `m[Hg]` = 133.3220 kPa = 133322 Pa exactly (ledger
`MHG-RULING-C-2026-12-27.md`). Every other essence value is
derived through the essence definitions above; every exact
value is the conventional exact factor previously carried as
the conversion factor. Difference = exact − essence. The
relative difference is the same for all five members,
77483/26664400000 ≈ 2.906e-6, because each definition is
linear in the mercury factor.

| member | SI unit | essence (returned) | exact (carried beside) | difference (printed) |
|---|---|---|---|---|
| `m[Hg]` | Pa | 133322 | 26664477483/200000 = 133322.387415 | 77483/200000 = 0.387415 |
| `mm[Hg]` | Pa | 133322/1000 = 133.322 | 133322387415/1000000000 = 133.322387415 | 77483/200000000 = 0.000387415 |
| `[in_i'Hg]` | Pa | 8465947/2500 = 3386.3788 | 3386388640341/1000000000 = 3386.388640341 | 9840341/1000000000 = 0.009840341 |
| `[PRU]` | Pa.s/m3 | 133322000 | 26664477483/200 = 133322387.415 | 77483/200 = 387.415 |
| `[wood'U]` | Pa.s/m3 | 7999320 | 79993432449/10000 = 7999343.2449 | 232449/10000 = 23.2449 |

Derivations, essence side: `mm[Hg]` = `m[Hg]`/1000;
`[in_i'Hg]` = `m[Hg]`·[in_i]/m = 133322·0.0254;
`[PRU]` = `mm[Hg]`.s/ml = 133.322/10^-6;
`[wood'U]` = `mm[Hg]`.min/L = 133.322·60/10^-3.
`mm[Hg]` makes no belt3 claim: it is a prefixed form, not
one of the 313 essence atoms, so no belt3 row scores it
directly; it enters belt3 only inside the `[PRU]`/`[wood'U]`
definition targets, which must stay PASS.

## Wrong-if, frozen before building

Wrong if any member flips the opposite way (a previously
agreeing row disagrees), anything outside the five regresses,
any member's difference is dropped or zero, `[PRU]`/`[wood'U]`
stop agreeing with their `mm[Hg]` targets, or a sixth
dependent is treated without a ruling. Expected: internal
exactness 221/236, external frozen scorer 214/236, passes
beside fails, no blending.

## Built

- `Steward/Steward/Measure.lean`: factors for `mm[Hg]`,
  `[in_i'Hg]`, `[PRU]`, `[wood'U]` set to the essence values
  above (`m[Hg]` already essence from the single-member
  step). `CarriedExactValue` generalized with an `siUnit`
  field; named values `mHgCarriedExact`, `mmHgCarriedExact`,
  `inHgCarriedExact`, `pruCarriedExact`,
  `woodUCarriedExact`, and `mercuryFamilyCarriedExact`
  (exactly five, theorem-decided). Per member, three
  theorems: conversion returns essence (for `[in_i'Hg]`,
  `[PRU]`, `[wood'U]` also exact agreement with the essence
  definition target), exact carried beside with essence +
  difference = exact, difference printed nonzero at the
  common relative value. `mmHg_unchanged_by_ruling_c` from
  the single-member step is superseded by the `mmHg_*`
  family theorems; that ledger's reprice condition is
  executed here, its record left as history.
- Downstream assertions encoding the old exact `mm[Hg]`
  factor updated to essence, exact still carried beside in
  Measure: `UCUMCanonical.canonical_mmHg`
  (66661/500.kg.m-1.s-2), conformance `mm[Hg] -> kPa`
  (133322/1000000), smoke 120 mm[Hg] in kPa (15.99864).
  StewardBench `mhg-carry-both-named` wording widened to
  the family; task count unchanged (87, max 348).
- Build: `lake build` clean, 44/44 (pre-existing
  UCUMCanonical linter warnings only);
  `ucum-conformance`/`ucum-compound` build clean;
  UCUMSmoke and UCUMClinicalCorpus check clean.
  `lake env lean Audit.lean`: 608 lines (596 + 12 net),
  zero `sorryAx`. No sorry/axiom/`:= True`/`native_decide`
  introduced. Grain fences and scorer untouched; no factor
  outside the five changed.

## Frozen belt3 re-run, unchanged scorer — unsmoothed

Same `pairs.json` (SHA-256 `93720fd8…`), same frozen
`lhc.json` (SHA-256 `3241e366…`), same `BeltTest3.lean`,
same 1e-6 grain, re-run against the family tree:

- **External frozen scorer: 214/236 = 90.68% PASS** — the
  expected 214 (was 213/236 after the single-member step,
  where `m[Hg]` flipped in and `[in_i'Hg]` flipped out;
  the family ruling flips `[in_i'Hg]` back in). Row-level
  diff vs the belt3-correction frozen results is exactly
  the mercury rows: `m[Hg]` FACTOR -> AGREE at 133.322 kPa;
  `[in_i'Hg]`, `[PRU]`, `[wood'U]` AGREE at exactly 1
  against their essence targets, before and after — no
  opposite flip, nothing outside the family moved.
  Splits: isMetric 59/74, non-metric 155/162.
- **Internal exactness: 221/236** — the expected 221
  (214 external agrees + 7 pi-family exact in the symbolic
  layer). Remaining 15 = 11 grain fences (`sr lm Bq Gy Sv
  RAD REM osm sph [car_Au] bit`) + 4 FACTOR (`[k]`, `[G]`,
  `ph`, `[LPF]`, the known scorer/constant-vintage faults).
  No mercury row remains in either fail list.

Passes beside fails: internal 221 pass / 15 fail;
external 214 pass / 22 fail. No blending. `mm[Hg]` itself
has no belt3 row and claims none.

## Limits

- Essence table not bundled; essence values cited by pin
  hash and derivation from the single declared constant
  above, not transcribed beyond it.
- The exact physical values remain available only as the
  named carried annotations; conversion never returns
  them. A caller needing exact physical mercury conversion
  must read the annotation and add the printed difference
  explicitly — that friction is the ruling, not a defect.
