# Dose grain-tag layer, dose family first — 2026-12-27

David ruling: named grain-tag layer, family-by-family, dose
first only. Built from steward-counting main `f96a2fdb`
(mercury family; audit 608, internal 221/236, external
frozen scorer 214/236).

## Declaration, printed before building

Closure checked first: exactly four dose atoms in the 313
essence definition pairs; no fifth dependent defines through
`Gy`/`Sv`/`RAD`/`REM` (the only essence target naming a dose
unit is `REM -> RAD` itself), and the Measure `Gy`/`Sv`
equiv families contain exactly these four. A fifth dependent
would have stopped the build, printed untreated. None found.

| unit | tag (named, carried in output) | canonical | factor to canonical | essence definition |
|---|---|---|---|---|
| `Gy` | absorbed-dose | Gy (J/kg absorbed) | 1 | 1 J/kg |
| `RAD` | absorbed-dose | Gy (J/kg absorbed) | 1/100 | 100 erg/g (= 1/100 J/kg) |
| `Sv` | dose-equivalent | Sv (J/kg equivalent) | 1 | 1 J/kg |
| `REM` | dose-equivalent | Sv (J/kg equivalent) | 1/100 | 1 RAD magnitude, tag differs |

Factors verified in current code before building: Measure
`equiv "RAD" "Gy"` at 1/100 and `equiv "REM" "Sv"` at 1/100,
`Gy`/`Sv` distinct equiv families on the same J/kg dimension
⟨2, 0, -2, 0, 0, 0, 0⟩. Within a tag, exact rational
conversion; across tags refused with the reason printed by
name, never collapsed. No other grain unit touched:
angle/light (`sr`, `lm`, `sph`, `lx`) and singletons (`Bq`,
`osm`, `[car_Au]`, `bit`) stay fenced exactly as before, and
wait for their own rulings.

## Wrong-if, frozen before building

Wrong if any cross-tag conversion collapses (Gy↔Sv,
RAD↔REM), any of the previous 221 internal passes regress,
angle/light or singleton rows move, a fifth dose dependent
is treated without a ruling, or the tag is dropped from
output or ledger. Expected: internal 221 → 225/236,
external frozen scorer 214/236 unchanged (the scorer's plain
`convertValue` collapses grain; pi-pattern declared).

## Built

- `Steward/Steward/GrainTag.lean` (new, PiFactor pattern):
  `DoseTag` (`absorbed`/`equivalent`, names `absorbed-dose`/
  `dose-equivalent`), `doseTable` exactly four units with
  tag, canonical, exact factor, essence target;
  `convertDose` within-tag exact rational with the tag
  carried in the output, across-tag refused with both tags
  named in the reason, non-dose codes refused by name;
  `toCanonical` tagged J/kg representation (Gy and Sv both
  1 J/kg, distinguished only by the named tag).
- Theorems: table exactly four; tags and factors per unit;
  within-tag exact (RAD→Gy 1/100, Gy→RAD 100, REM→Sv 1/100,
  Sv→REM 100, tag carried out); across-tag refused named in
  all four directions (Gy↔Sv, RAD↔REM); all 16 ordered pairs
  convert exactly when tags agree and always carry the
  source tag; essence rows exact in the tagged layer;
  RAD essence magnitude 100 erg/g = 1/100 J/kg checked
  against the rational layer; rational `convertValue`
  unchanged on all four dose essence rows; other grain
  fences untouched (`sr`, `lm`, `Bq`, `osm`, `bit` refuse,
  `ph -> lx` still 10000); non-dose codes refused named.
- `Steward/Steward.lean`: imports `Steward.GrainTag`.
  Audit +11 entries (608 → 619). StewardBench +1 task
  `dose-grain-tag-no-collapse` (88 tasks, max 352).
- Build: `lake build` clean (pre-existing Measure linter
  warnings only); `lake env lean Audit.lean` 619 lines,
  zero `sorryAx`. No sorry/axiom/`:= True`/`native_decide`
  introduced. `Measure.lean` itself untouched: within-tag
  rational conversion already existed via the equiv
  families; this layer names the tags, carries them to
  J/kg, and prints cross-tag refusals by name.

## Frozen belt3 re-run, unchanged scorer — unsmoothed

Same `pairs.json` (SHA-256 `93720fd8…`), same frozen
`lhc.json` (SHA-256 `3241e366…`), same `BeltTest3.lean`,
same scorer script and 1e-6 grain, re-run against this tree:

- **External frozen scorer: 214/236 = 90.68% PASS** —
  unchanged, as expected by construction: plain
  `convertValue` still refuses all four dose essence rows
  (theorem-decided above), because the scorer collapses
  the grain the tag exists to carry. Pi-pattern declared,
  not a failure of exactness. REFUSED 18 and FACTOR 4 are
  exactly the rows named in the mercury-family ledger:
  the 7 pi-chain rows, the 11 grain rows (dose 4 included,
  still refused by the grain-collapsing scorer), and the
  4 scorer faults. No row moved in either direction.
- **Internal exactness: 225/236** — the expected 225
  (221 + 4 dose rows exact in the tagged layer: Gy, Sv,
  RAD, REM). No previous pass regressed; angle/light and
  singleton rows did not move.

Passes beside fails: internal 225 pass / 11 fail;
external 214 pass / 22 fail. No blending.

## Remaining 11 internal fails, named

- Angle/light grain, 3: `sr`, `lm`, `sph` (`lx` itself
  converts; `ph -> lx` is a scorer fault below).
- Singleton grain, 4: `Bq`, `osm`, `[car_Au]`, `bit`.
- Scorer faults, 4: `[k]`, `[G]`, `ph`, `[LPF]` — Steward
  matches the essence; the frozen scorer's table is stale
  or inverted on these rows, counted against Steward per
  the frozen rules.

## Wrong-if verdict

Not wrong on any frozen condition: no cross-tag collapse
(all-pairs theorem), no regression of the 221 (external
row diff none, internal +4 exactly the dose rows), no
angle/light or singleton movement (theorem + frozen
re-run), no fifth dependent found or treated, tag carried
in every converted output and printed in every refusal
and in this ledger.

## Limits

- Dose family only. The other grain families have no tag
  layer until David rules them, one family at a time;
  `convertDose` refuses their codes by name rather than
  guessing.
- Prefixed dose forms (e.g. mGy) are not in the tagged
  table; the table is the four essence atoms ruled here.
  The rational layer's prefix handling is unchanged.
- Essence table not bundled; essence definitions cited by
  the pinned pairs and the factors already in Measure.
