# m[Hg] carry both, named — ruling C, 2026-12-27

David ruling C. Declaration frozen before building: conversion
returns the essence value; the exact physical value is carried
beside it as a named annotation, the difference printed, never
silently substituted. Wrong if conversion returns the exact
value claiming essence, the difference is dropped, the previous
220 regress, or grain/scorer are touched.

## Constants, verbatim

- Essence: `m[Hg] = 133.3220 kPa` = **133322 Pa exactly**.
  Source: pinned essence v2.3, SHA-256
  `950c302aa4c2f5cc9409da6f94130874093b934f67af8bcd2a05f1e8c76d0784`
  (table not bundled); ledger locations
  `docs/BELT3-CORRECTION-2026-12-27.md` §C and
  `docs/INTERIM-BELT-S14-2026-12-27.md` §1
  ("m[Hg]->kPa Steward exact 133.322387415 vs essence/lhc
  rounded 133.322"); belt pair essence_value `133.3220`.
- Exact conventional value previously carried as the Steward
  conversion factor (`Measure.lean`, formerly line 572):
  `⟨26664477483, 200000⟩ Pa = 133322.387415 Pa`
  (= 133.322387415 kPa).
- Difference (exact − essence): **0.387415 Pa**
  = `⟨77483, 200000⟩ Pa`; relative to essence
  `77483/26664400000 ≈ 2.906e-6`.
- `mm[Hg]` comparison, **no change**: `Measure.lean` line 309
  `⟨133322387415, 1000000000⟩ = 133.322387415 Pa`, the
  conventional exact factor. Essence-derived `m[Hg]/1000`
  would be 133.322 Pa; mm[Hg] is therefore no longer exactly
  m[Hg]/1000 — printed gap 0.000387415 Pa, theorem-decided
  (`mmHg_unchanged_by_ruling_c`), not smoothed.

## Built

- `Steward/Steward/Measure.lean`: `m[Hg]` factor
  `⟨26664477483, 200000⟩` → `⟨133322, 1⟩` Pa. New named
  annotation structure `CarriedExactValue` and value
  `mHgCarriedExact` carrying code, essence value, exact
  value, difference, and note beside the conversion.
  Theorems: `mHg_conversion_returns_essence` (Pa and kPa),
  `mHg_exact_carried_beside` (essence + difference = exact,
  exactly), `mHg_difference_printed` (difference nonzero,
  relative value exact), `mmHg_unchanged_by_ruling_c`.
  Grain fences and scorer untouched; no other factor changed.
- `Steward/Audit.lean`: +4 `#print axioms` (592 → 596).
- `Steward/Steward/Benchmark.lean`: +1 task
  `mhg-carry-both-named` (86 → 87 tasks, max 344 → 348).
- `Steward/README.md`: StewardBench count updated.
- Build: `lake build` clean, 44/44 (pre-existing
  UCUMCanonical linter warnings only).
  `lake env lean Audit.lean`: 596 lines, zero `sorryAx`.
  No sorry/axiom/`:= True`/`native_decide` introduced.

## Frozen belt3 re-run, unchanged scorer — unsmoothed

Same `pairs.json` (SHA-256 `93720fd8…`), same frozen
`lhc.json` (SHA-256 `3241e366…`), same `BeltTest3.lean`,
same 1e-6 grain, re-run against the corrected tree:

- **External frozen scorer: 213/236 = 90.25% PASS** —
  unchanged total, **not** the expected 214. The m[Hg] row
  flipped FACTOR → AGREE (Steward now 133322/1000 = 133.322
  kPa), but exactly one dependent row flipped the other way:
  `[in_i'Hg] -> m[Hg].[in_i]/m`, essence_value 1, previously
  AGREE by exact cancellation, now FACTOR at
  33863886403410000/33863788000000000 ≈ 1 + 2.906e-6,
  because `[in_i'Hg]` still carries its exact physical
  factor while its essence definition target now contains
  the essence-valued `m[Hg]`. Row-level diff vs the previous
  frozen results is exactly these two rows. Splits:
  isMetric 59/74 (was 58/74), non-metric 154/162
  (was 155/162).
- **Internal exactness: 220/236** — unchanged, **not** 221;
  the previous 220 did not regress. Remaining 16 =
  11 grain fences (`sr lm Bq Gy Sv RAD REM osm sph
  [car_Au] bit`, pi family now exact in the symbolic layer)
  + 5 FACTOR (`[k]`, `[G]`, `ph`, `[LPF]`, and the new
  dependent `[in_i'Hg]`). Of the 5, four are the known
  scorer/constant-vintage faults; `[in_i'Hg]` is an
  essence-internal inconsistency created by this ruling's
  scope, printed as such.

Passes beside fails: internal 220 pass / 16 fail;
external 213 pass / 23 fail. No blending.

## Limits / reprice

- Scope was m[Hg] only, per ruling C. `[in_i'Hg]` (and any
  other exact-physical factor defined through m[Hg]) was not
  changed; carrying it both-named on the same terms is a
  separate ruling, which would be expected to restore that
  one row (214/236 external, 221/236 internal) — stated as a
  reprice condition, not done silently here.
- `[PRU]`/`[wood'U]` define through `mm[Hg]`, unchanged,
  and their belt rows still agree.
- Essence table not bundled; essence value cited by pin
  hash and ledger location above, not transcribed beyond
  the single declared constant.
