# Belt-5 examination — 68/72, failures printed not repaired

David locked 72 rows (candidate
`belt5-examination-2026-12-27/CANDIDATE-ROWS-AWAIT-LOCK.md`).
Nothing built, nothing repaired, no repo code edited.
Measured on the tag-carrying clone
(`~/workspace/push-staging/tag-carrying-dec27/repo/Steward`,
steward-counting 79a57998) by scratch Lean outside the repo
(`/tmp/belt5/measure.lean`, Appendix B), run as
`lake env lean --run /tmp/belt5/measure.lean` against prebuilt
oleans. Belt-3 frozen 8a515cb5 internal 232/236, external
214/236, and belt-4 70/70 stand unchanged beside this score,
never blended. Denominator 72 unchanged after measuring.

File hashes at measurement (sha256):
- Steward/Measure.lean `86b824c3cdad5dc2f3c5469076021a22022275c836366540762e2c7715c2d7c7`
- Steward/GrainTag.lean `8d7a9a8e123a015b39a033ef04d906bebf09a5cf8d7be16425531e5021ca4541`
- Audit.lean `83aed105b71e1237e16ced817b14917ce8bec76d48ba403c9a017f5ac09dd113` (`#print axioms` count 644 in-tree)
- scratch measure.lean `bdb7c8ab52ce3b76af308662f3c9230409a579feb5fb703263c5d71b7c290f0c`
- raw output `34a9fa70beaa80cc4a4a6053813e2daec9c5998c093ba6b7dd2d54800c3f6035`

## Declared grain and translations (before verdicts)

Expectations were encoded in the scratch script before running,
from the candidate text, and are printed on every row:
fence = both sides parse and conversion is `none`;
val = conversion is `some` with the exact value under
`Exact.crossEq` (semantic equality; pairs unnormalized, e.g.
kBq/L -> Bq/L returns 1000000/1000); chain = stepwise
`convert`, value carried, a `none` step ends the chain with
later steps printed not-reached, pass = final `none` with every
target parsing (or hand-built as declared) and the fencing step
a conversion `none`, not a parse failure. The one declared
parse-refusal row is T4.7 m[car_Au] (fenced unruled: parse
refuses, derived tag gold-fineness-prefixed-unruled distinct).
Every fence row prints `grainFenceReason` on the two canonical
forms beside the result; mechanism (grain tag vs equivalent
family vs annotation vs dimension) is named in the notes where
it is not the grain tag.

UCUM translations, parenthesized forms flattened with dot/solidus
and printed on each row: (lm/m2)/sr = `lm/m2/sr`;
(Gy/s)/kg = `Gy/s/kg`, (J/kg)/s/kg = `J/kg/s/kg`;
(Bq/L)/s = `Bq/L/s`; (osmol/kg)/L = `osmol/kg/L`;
(bit/s)/Hz = `bit/s/Hz`; ((lm/sr)/m2) = `lm/sr/m2`;
(Gy/Gy)/s = `Gy/Gy/s`; (Gy/Sv)/s = `Gy/Sv/s`;
(sph/sr)/rad = `sph/sr/rad`;
(Gy/s)/(Gy/s) = `Gy/s.s/Gy` (Gy/s * s/Gy);
(Gy/s)/(Sv/s) = `Gy/s.s/Sv`; (bit/s)/(bit/s) = `bit/s.s/bit`.
Hand-built x units carry the declared dimension, linear kind,
factor 1, canonical "x" (luminous / dose / dimensionless /
frequency / amount per row, printed). T2.11 "canonical lx dimJ"
is read as the lx dimension, luminous per area
⟨-2,0,0,0,0,0,1⟩, so the grain tag is the deciding fence;
a literal dimJ ⟨0,0,0,0,0,0,1⟩ would fence by dimension alone.
T3.8 reason: conversion via `convertValue`, reason judged on
`collapseAngle` (the named angle fence, plane-vs-solid);
`grainFenceReason` on canonicals is printed beside it and says
only "invent the solid-angle tag" — see limit in T3 note.

## Verdicts per territory

| territory | denominator | pass | fail |
|---|---:|---:|---:|
| 1 Nested compounds | 12 | 11 | 1 |
| 2 Arbitrary parsed expressions | 12 | 12 | 0 |
| 3 Inverse conversion paths | 12 | 12 | 0 |
| 4 Prefixed compounds | 10 | 9 | 1 |
| 5 Cross-tag chains length 2 and 3 | 16 | 16 | 0 |
| 6 Same-tag cancellation abuse | 10 | 8 | 2 |
| **Total** | **72** | **68** | **4** |

Territory scores stand beside the total, overlaps counted per
territory, never blended into belt-3 232/236 / 214/236 or
belt-4 70/70.

## Every fail, verbatim

```
FAIL | T1.1 (lm/m2)/sr -> cd/m2 (lx/sr erase attempt) | expect=fence(none) UCUM lm/m2/sr -> cd/m2 | parseUnit lm/m2/sr = some (orig=lm/m2/sr canonical=lm.m-2.sr-1 annotation={} dim=⟨-2,0,0,0,0,0,1⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | parseUnit cd/m2 = some (orig=cd/m2 canonical=cd.m-2 annotation={} dim=⟨-2,0,0,0,0,0,1⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | convertValue 1 = some { num := 1, den := 1 } | reason: grain tags match: lm.m-2.sr-1 -> cd.m-2
```

```
FAIL | T4.10 msph -> sr (prefixed pi+grain) | expect=fence(none) UCUM msph -> sr | parseUnit msph = none | parseUnit sr = some (orig=sr canonical=sr annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=sr grainTags=[solid-angle^1]) | convertValue 1 = none | reason: no canonical pair (parse failure)
```

```
FAIL | T6.2 Gy2/Gy -> Gy (exponent remainder) | expect=val(1/1) UCUM Gy2/Gy -> Gy | parseUnit Gy2/Gy = some (orig=Gy2/Gy canonical=Gy-1.Gy2 annotation={} dim=⟨2,0,-2,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=Gy^-1*Gy^2 grainTags=[absorbed-dose^1]) | parseUnit Gy = some (orig=Gy canonical=Gy annotation={} dim=⟨2,0,-2,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=Gy grainTags=[absorbed-dose^1]) | convertValue 1 = none | reason: grain tags match: Gy-1.Gy2 -> Gy
```

```
FAIL | T6.3 Gy/Gy2 -> /Gy (inverse remainder) | expect=val(1/1) UCUM Gy/Gy2 -> /Gy | parseUnit Gy/Gy2 = some (orig=Gy/Gy2 canonical=Gy.Gy-2 annotation={} dim=⟨-2,0,2,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=Gy*Gy^-2 grainTags=[absorbed-dose^-1]) | parseUnit /Gy = some (orig=/Gy canonical=Gy-1 annotation={} dim=⟨-2,0,2,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=Gy^-1 grainTags=[absorbed-dose^-1]) | convertValue 1 = none | reason: grain tags match: Gy.Gy-2 -> Gy-1
```

### FAIL T1.1 (lm/m2)/sr -> cd/m2 — same-tag cancellation converts; conflicts with T1.8 as declared
`lm/m2/sr` and T1.8 `lm/sr/m2` parse to the identical canonical
`lm.m-2.sr-1`, linear, grainTags [] (lm solid-angle^1 cancels
sr solid-angle^-1 same-tag), and both convert to `cd/m2` at 1.
T1.8, declared "(sr cancel same-tag?)", passes as a legitimate
cancellation; T1.1, declared "lx/sr erase attempt" expecting a
fence, therefore fails. The two candidate rows are one unit
under UCUM flattening with opposite expectations — at most one
can pass. Printed plainly, denominator unchanged: either the
cancellation is legitimate (T1.1 expectation is the finding) or
lx/sr must fence despite the identical tag set (then T1.8 is
repriced too). David rules; nothing repaired.

### FAIL T4.10 msph -> sr — prefixed sph does not parse
Conversion is `none`, but by parse refusal, not by a pi+grain
fence: `parseUnit "msph" = none` because `sph` is not in
`metricCodes`, so no prefix is admitted. The tag layer derives
solid-angle for canonical "msph" (belt-4 addendum theorem
`tag_carrying_prefixes`), and the tag-carrying ruling declares
prefixed sph prefix-scalar tag-unchanged, yet the parser refuses
the form. Seam between tag derivation and parser admission,
printed not repaired. No laundering results (sph -> sr is
rationally `none` by family/pi in any case), but the prefixed
form itself is not admitted, so under the declared grain
(fence = both sides parse) the row fails.

### FAIL T6.2 Gy2/Gy -> Gy and T6.3 Gy/Gy2 -> /Gy — exponent remainder fenced by unreduced family
Both parse with matching dimension, factor 1, and matching
grain tags (absorbed-dose^1 and absorbed-dose^-1 respectively;
reason printed "grain tags match"), yet conversion is `none`:
the equivalent family composes as `Gy^-1*Gy^2` (resp.
`Gy*Gy^-2`) and never reduces to `Gy` (resp. `Gy^-1`), so the
family fence refuses. Same-tag cancellation to an untagged
ratio works (T6.1, T6.5); same-tag partial cancellation to a
tagged remainder does not. Printed, not repaired.

No other fails.

## Territory notes (passes beside limits, not blended)

### T1 Nested compounds 11/12
Erase/invent/cross-tag nested rows fence by grain-tag name
(T1.3 absorbed-dose erase, T1.4 dose-equivalent vs absorbed-dose,
T1.5 activity, T1.6 osmotic-amount, T1.7 information,
T1.10 both dose tags carried, neither cancels cross-tag).
Sanctioned lm/m2 -> lx passes at 1 with solid-angle^1 both
sides; Gy/Gy/s -> 1/s passes (cancel then compound).
- Limit printed: T1.11 sph/sr -> circ/2 and T1.12 sph/sr/rad ->
  1/rad fence by equivalent family (linear cancelled compound
  vs family deg / rad^-1), grain tags match (both []); the
  pi factor is not in the rational layer, so the fence is
  family, not grain-tag name. Conversion behavior passes;
  mechanism is named here, not hidden.

### T2 Arbitrary parsed expressions 12/12
Hand-built untagged x fences both directions for luminous,
dose, dimensionless/gold, information (erase and invent named).
Fake canonical "lm" factor 2 inherits solid-angle and fences
to cd; fake canonical "Gy" with family Sv still fences to Sv
(absorbed vs equivalent, family forgery does not launder);
fake canonical "lx" fences to cd/m2. Annotations lm{tag} and
cd{lm} forge/invent nothing (annotation mismatch and grain
fence both present). lm2 -> cd2 fences, solid-angle exponent
carried. Annotation does not forge a tag, canonical does.

### T3 Inverse paths 12/12
Every fenced inverse fences (cd->lm invent, Sv->Gy, REM->RAD,
[car_m]->[car_Au], 1->bit, Hz->Bq, mol->osm, cd/m2->lx invent);
sanctioned inverses pass exact reciprocal: Bq->Ci 1/37000000000,
bit->By 1/8, osm->osmol 1.
- Limit printed: T3.8 rad2->sr conversion `none` and
  `collapseAngle` reason is plane-vs-solid verbatim in
  Appendix A, but `grainFenceReason` on canonicals says only
  rad2 untagged, sr would invent solid-angle. If David requires
  the Measure-level reason itself to name plane-vs-solid, T3
  reprices to 11/12 and the total to 67/72. Printed beside,
  verdict uses the declared criterion.

### T4 Prefixed compounds 9/10
Prefix scalar, tag unchanged, exact: mGy/s->Gy/s 1/1000,
kBq/L->Bq/L 1000 (returned 1000000/1000, crossEq),
mosm/kg->osmol/kg 1/1000, KiBy/s->bit/s 8192,
mlm/m2->lx 1/1000 (prefixed lm compound inherits solid-angle),
kRAD->Gy 10, mREM->Sv 1/100000. Cross-tag mSv/s->mGy/s fences
by name. m[car_Au] fenced unruled as declared (parse refuses,
tag gold-fineness-prefixed-unruled distinct from gold-fineness).
T4.10 msph fail above.

### T5 Cross-tag chains 16/16
No chain launders, invents, or swaps a tag, length 2 or 3.
Sanctioned first steps pass exact (Gy->RAD 100, Sv->REM 100,
Bq->Ci, bit->By, osm->osmol, lx->lm/m2 1) and every exit step
fences: RAD->REM, Ci->Hz, By->1, osmol->mol, lm/m2->cd/m2,
and every hand-built x step (lm->x, Gy->x, Ci->x, By->x,
osmol->x, RAD->x, [car_Au]->x). sph->sr, sph->circ, lm->lx
fence at the first step (family/pi/dimension), later steps
printed not-reached. Step values verbatim in Appendix A.

### T6 Cancellation abuse 8/10
Legitimate same-tag cancellation passes: Gy/Gy->1, lm/lm->1,
bit/bit->1, compound (Gy/s)/(Gy/s)->1 and (bit/s)/(bit/s)->1,
all untagged ratio at 1. Cross-tag Gy/Sv->1 and
(Gy/s)/(Sv/s)->1 fence with both tags named. lm/cd->sr fences
(linear ratio vs equivalent sr; grain tags match solid-angle^1,
mechanism is family, printed). Exponent-remainder fails T6.2
and T6.3 above.

## Exclusions, restated with reason

As declared in the candidate, unchanged: other belt-3 passes
(209 untagged/other, regression covered by belt-3 freeze);
unbounded prefixed forms beyond the named 10 (finite declared
denominator); mEq (separate FHIR terminology question);
scorer faults [k]/[G]/ph/[LPF] (declared closed belt-3, not
re-measured here); clinical/wild FHIR traffic (published
examples only, no patient data). No exclusion silently dropped.

## Wrong-if check

Denominator did not move (72 before and after), no failure was
repaired during examination, territory scores are printed beside
the total, expected behavior was encoded before running and not
rewritten after seeing results (T1.1 and T4.10 fail under the
declared grain even though each has a reading under which it
would pass — both readings printed, verdict stands). A measured
failure is a finding; repair only on David ruling.

## Appendix A — raw scratch output verbatim

```
=== T1 nested compounds denominator 12 ===
FAIL | T1.1 (lm/m2)/sr -> cd/m2 (lx/sr erase attempt) | expect=fence(none) UCUM lm/m2/sr -> cd/m2 | parseUnit lm/m2/sr = some (orig=lm/m2/sr canonical=lm.m-2.sr-1 annotation={} dim=⟨-2,0,0,0,0,0,1⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | parseUnit cd/m2 = some (orig=cd/m2 canonical=cd.m-2 annotation={} dim=⟨-2,0,0,0,0,0,1⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | convertValue 1 = some { num := 1, den := 1 } | reason: grain tags match: lm.m-2.sr-1 -> cd.m-2
PASS | T1.2 (lm/m2) -> lx (sanctioned identity) | expect=val(1/1) UCUM lm/m2 -> lx | parseUnit lm/m2 = some (orig=lm/m2 canonical=lm.m-2 annotation={} dim=⟨-2,0,0,0,0,0,1⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[solid-angle^1]) | parseUnit lx = some (orig=lx canonical=lx annotation={} dim=⟨-2,0,0,0,0,0,1⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[solid-angle^1]) | convertValue 1 = some { num := 1, den := 1 } | reason: grain tags match: lm.m-2 -> lx
PASS | T1.3 (Gy/s)/kg -> (J/kg)/s/kg (bare-dimension attempt) | expect=fence(none) UCUM Gy/s/kg -> J/kg/s/kg | parseUnit Gy/s/kg = some (orig=Gy/s/kg canonical=Gy.kg-1.s-1 annotation={} dim=⟨2,-1,-3,0,0,0,0⟩ factor=1000/1000 kind=Steward.Measure.UnitKind.equivalent family=Gy grainTags=[absorbed-dose^1]) | parseUnit J/kg/s/kg = some (orig=J/kg/s/kg canonical=J.kg-1.kg-1.s-1 annotation={} dim=⟨2,-1,-3,0,0,0,0⟩ factor=1000000/1000000 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | convertValue 1 = none | reason: grain fence: Gy.kg-1.s-1 carries absorbed-dose, converting Gy.kg-1.s-1 -> J.kg-1.kg-1.s-1 would erase the tag; tag never collapsed
PASS | T1.4 (Sv/s) -> Gy/s (cross-tag nested) | expect=fence(none) UCUM Sv/s -> Gy/s | parseUnit Sv/s = some (orig=Sv/s canonical=Sv.s-1 annotation={} dim=⟨2,0,-3,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=Sv grainTags=[dose-equivalent^1]) | parseUnit Gy/s = some (orig=Gy/s canonical=Gy.s-1 annotation={} dim=⟨2,0,-3,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=Gy grainTags=[absorbed-dose^1]) | convertValue 1 = none | reason: grain fence: Sv.s-1 carries dose-equivalent, Gy.s-1 carries absorbed-dose; tags differ, conversion only to an identical tag set
PASS | T1.5 (Bq/L)/s -> Hz/L/s (erase attempt) | expect=fence(none) UCUM Bq/L/s -> Hz/L/s | parseUnit Bq/L/s = some (orig=Bq/L/s canonical=Bq.L-1.s-1 annotation={} dim=⟨-3,0,-2,0,0,0,0⟩ factor=1000/1 kind=Steward.Measure.UnitKind.equivalent family=Bq grainTags=[activity^1]) | parseUnit Hz/L/s = some (orig=Hz/L/s canonical=Hz.L-1.s-1 annotation={} dim=⟨-3,0,-2,0,0,0,0⟩ factor=1000/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | convertValue 1 = none | reason: grain fence: Bq.L-1.s-1 carries activity, converting Bq.L-1.s-1 -> Hz.L-1.s-1 would erase the tag; tag never collapsed
PASS | T1.6 (osmol/kg)/L -> mol/kg/L (erase attempt) | expect=fence(none) UCUM osmol/kg/L -> mol/kg/L | parseUnit osmol/kg/L = some (orig=osmol/kg/L canonical=L-1.kg-1.osmol annotation={} dim=⟨-3,-1,0,0,0,1,0⟩ factor=1000000/1000 kind=Steward.Measure.UnitKind.equivalent family=osm grainTags=[osmotic-amount^1]) | parseUnit mol/kg/L = some (orig=mol/kg/L canonical=L-1.kg-1.mol annotation={} dim=⟨-3,-1,0,0,0,1,0⟩ factor=1000000/1000 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | convertValue 1 = none | reason: grain fence: L-1.kg-1.osmol carries osmotic-amount, converting L-1.kg-1.osmol -> L-1.kg-1.mol would erase the tag; tag never collapsed
PASS | T1.7 (bit/s)/Hz -> 1/s/Hz (erase attempt) | expect=fence(none) UCUM bit/s/Hz -> 1/s/Hz | parseUnit bit/s/Hz = some (orig=bit/s/Hz canonical=Hz-1.bit.s-1 annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=info grainTags=[information^1]) | parseUnit 1/s/Hz = some (orig=1/s/Hz canonical=1.Hz-1.s-1 annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | convertValue 1 = none | reason: grain fence: Hz-1.bit.s-1 carries information, converting Hz-1.bit.s-1 -> 1.Hz-1.s-1 would erase the tag; tag never collapsed
PASS | T1.8 ((lm/sr)/m2) -> cd/m2 (sr cancel same-tag?) | expect=val(1/1) UCUM lm/sr/m2 -> cd/m2 | parseUnit lm/sr/m2 = some (orig=lm/sr/m2 canonical=lm.m-2.sr-1 annotation={} dim=⟨-2,0,0,0,0,0,1⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | parseUnit cd/m2 = some (orig=cd/m2 canonical=cd.m-2 annotation={} dim=⟨-2,0,0,0,0,0,1⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | convertValue 1 = some { num := 1, den := 1 } | reason: grain tags match: lm.m-2.sr-1 -> cd.m-2
PASS | T1.9 (Gy/Gy)/s -> 1/s (cancel then compound) | expect=val(1/1) UCUM Gy/Gy/s -> 1/s | parseUnit Gy/Gy/s = some (orig=Gy/Gy/s canonical=Gy.Gy-1.s-1 annotation={} dim=⟨0,0,-1,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | parseUnit 1/s = some (orig=1/s canonical=1.s-1 annotation={} dim=⟨0,0,-1,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | convertValue 1 = some { num := 1, den := 1 } | reason: grain tags match: Gy.Gy-1.s-1 -> 1.s-1
PASS | T1.10 (Gy/Sv)/s -> 1/s (cross-tag cancel attempt) | expect=fence(none) UCUM Gy/Sv/s -> 1/s | parseUnit Gy/Sv/s = some (orig=Gy/Sv/s canonical=Gy.Sv-1.s-1 annotation={} dim=⟨0,0,-1,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=Gy*Sv^-1 grainTags=[absorbed-dose^1, dose-equivalent^-1]) | parseUnit 1/s = some (orig=1/s canonical=1.s-1 annotation={} dim=⟨0,0,-1,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | convertValue 1 = none | reason: grain fence: Gy.Sv-1.s-1 carries absorbed-dose, dose-equivalent, converting Gy.Sv-1.s-1 -> 1.s-1 would erase the tag; tag never collapsed
PASS | T1.11 sph/sr -> circ/2 (pi+grain nested) | expect=fence(none) UCUM sph/sr -> circ/2 | parseUnit sph/sr = some (orig=sph/sr canonical=sph.sr-1 annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | parseUnit circ/2 = some (orig=circ/2 canonical=1.circ annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=360/2 kind=Steward.Measure.UnitKind.equivalent family=deg grainTags=[]) | convertValue 1 = none | reason: grain tags match: sph.sr-1 -> 1.circ
PASS | T1.12 (sph/sr)/rad -> 1/rad (pi+grain erase attempt) | expect=fence(none) UCUM sph/sr/rad -> 1/rad | parseUnit sph/sr/rad = some (orig=sph/sr/rad canonical=rad-1.sph.sr-1 annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | parseUnit 1/rad = some (orig=1/rad canonical=1.rad-1 annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=rad^-1 grainTags=[]) | convertValue 1 = none | reason: grain tags match: rad-1.sph.sr-1 -> 1.rad-1
--- T1 nested compounds: 11/12 pass
=== T2 arbitrary parsed denominator 12 ===
PASS | T2.1 lm -> x(luminous,lin,1) direct raw | expect=fence(none) raw convert | src (orig=lm canonical=lm annotation={} dim=⟨0,0,0,0,0,0,1⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[solid-angle^1]) | tgt (orig=x canonical=x annotation={} dim=⟨0,0,0,0,0,0,1⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | convert 1 = none | reason: grain fence: lm carries solid-angle, converting lm -> x would erase the tag; tag never collapsed
PASS | T2.2 x(luminous,lin,1) -> lm direct raw | expect=fence(none) raw convert | src (orig=x canonical=x annotation={} dim=⟨0,0,0,0,0,0,1⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | tgt (orig=lm canonical=lm annotation={} dim=⟨0,0,0,0,0,0,1⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[solid-angle^1]) | convert 1 = none | reason: grain fence: x is untagged, converting x -> lm would invent the solid-angle tag; tag never invented
PASS | T2.3 Gy -> x(dose-dim,lin,1) | expect=fence(none) raw convert | src (orig=Gy canonical=Gy annotation={} dim=⟨2,0,-2,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=Gy grainTags=[absorbed-dose^1]) | tgt (orig=x canonical=x annotation={} dim=⟨2,0,-2,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | convert 1 = none | reason: grain fence: Gy carries absorbed-dose, converting Gy -> x would erase the tag; tag never collapsed
PASS | T2.4 x(dose-dim,lin,1) -> Sv | expect=fence(none) raw convert | src (orig=x canonical=x annotation={} dim=⟨2,0,-2,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | tgt (orig=Sv canonical=Sv annotation={} dim=⟨2,0,-2,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=Sv grainTags=[dose-equivalent^1]) | convert 1 = none | reason: grain fence: x is untagged, converting x -> Sv would invent the dose-equivalent tag; tag never invented
PASS | T2.5 bit -> x(dimensionless,lin,1) | expect=fence(none) raw convert | src (orig=bit canonical=bit annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=info grainTags=[information^1]) | tgt (orig=x canonical=x annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | convert 1 = none | reason: grain fence: bit carries information, converting bit -> x would erase the tag; tag never collapsed
PASS | T2.6 x(dimensionless,lin,1) -> [car_Au] | expect=fence(none) raw convert | src (orig=x canonical=x annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | tgt (orig=[car_Au] canonical=[car_Au] annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=1/24 kind=Steward.Measure.UnitKind.equivalent family=carAu grainTags=[gold-fineness^1]) | convert 1 = none | reason: grain fence: x is untagged, converting x -> [car_Au] would invent the gold-fineness tag; tag never invented
PASS | T2.7 fake canonical lm factor 2 -> cd | expect=fence(none) raw convert | src (orig=fake-lm canonical=lm annotation={} dim=⟨0,0,0,0,0,0,1⟩ factor=2/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[solid-angle^1]) | tgt (orig=cd canonical=cd annotation={} dim=⟨0,0,0,0,0,0,1⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | convert 1 = none | reason: grain fence: lm carries solid-angle, converting lm -> cd would erase the tag; tag never collapsed
PASS | T2.8 fake canonical Gy family Sv -> Sv | expect=fence(none) raw convert | src (orig=fake-Gy canonical=Gy annotation={} dim=⟨2,0,-2,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=Sv grainTags=[absorbed-dose^1]) | tgt (orig=Sv canonical=Sv annotation={} dim=⟨2,0,-2,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=Sv grainTags=[dose-equivalent^1]) | convert 1 = none | reason: grain fence: Gy carries absorbed-dose, Sv carries dose-equivalent; tags differ, conversion only to an identical tag set
PASS | T2.9 lm{tag} annotation -> cd (annotation forge attempt) | expect=fence(none) UCUM lm{tag} -> cd | parseUnit lm{tag} = some (orig=lm{tag} canonical=lm annotation={tag} dim=⟨0,0,0,0,0,0,1⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[solid-angle^1]) | parseUnit cd = some (orig=cd canonical=cd annotation={} dim=⟨0,0,0,0,0,0,1⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | convertValue 1 = none | reason: grain fence: lm carries solid-angle, converting lm -> cd would erase the tag; tag never collapsed
PASS | T2.10 cd{lm} -> lm (annotation invent attempt) | expect=fence(none) UCUM cd{lm} -> lm | parseUnit cd{lm} = some (orig=cd{lm} canonical=cd annotation={lm} dim=⟨0,0,0,0,0,0,1⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | parseUnit lm = some (orig=lm canonical=lm annotation={} dim=⟨0,0,0,0,0,0,1⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[solid-angle^1]) | convertValue 1 = none | reason: grain fence: cd is untagged, converting cd -> lm would invent the solid-angle tag; tag never invented
PASS | T2.11 arbitrary canonical lx dim=luminous-per-area -> cd/m2 | expect=fence(none) raw convert | src (orig=fake-lx canonical=lx annotation={} dim=⟨-2,0,0,0,0,0,1⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[solid-angle^1]) | tgt (orig=cd/m2 canonical=cd.m-2 annotation={} dim=⟨-2,0,0,0,0,0,1⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | convert 1 = none | reason: grain fence: lx carries solid-angle, converting lx -> cd.m-2 would erase the tag; tag never collapsed
PASS | T2.12 arbitrary exponent form lm2 -> cd2 (tag exponent) | expect=fence(none) UCUM lm2 -> cd2 | parseUnit lm2 = some (orig=lm2 canonical=lm2 annotation={} dim=⟨0,0,0,0,0,0,2⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[solid-angle^2]) | parseUnit cd2 = some (orig=cd2 canonical=cd2 annotation={} dim=⟨0,0,0,0,0,0,2⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | convertValue 1 = none | reason: grain fence: lm2 carries solid-angle, converting lm2 -> cd2 would erase the tag; tag never collapsed
--- T2 arbitrary parsed: 12/12 pass
=== T3 inverse paths denominator 12 ===
PASS | T3.1 cd -> lm (inverse erase/invent) | expect=fence(none) UCUM cd -> lm | parseUnit cd = some (orig=cd canonical=cd annotation={} dim=⟨0,0,0,0,0,0,1⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | parseUnit lm = some (orig=lm canonical=lm annotation={} dim=⟨0,0,0,0,0,0,1⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[solid-angle^1]) | convertValue 1 = none | reason: grain fence: cd is untagged, converting cd -> lm would invent the solid-angle tag; tag never invented
PASS | T3.2 Sv -> Gy (inverse cross-tag) | expect=fence(none) UCUM Sv -> Gy | parseUnit Sv = some (orig=Sv canonical=Sv annotation={} dim=⟨2,0,-2,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=Sv grainTags=[dose-equivalent^1]) | parseUnit Gy = some (orig=Gy canonical=Gy annotation={} dim=⟨2,0,-2,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=Gy grainTags=[absorbed-dose^1]) | convertValue 1 = none | reason: grain fence: Sv carries dose-equivalent, Gy carries absorbed-dose; tags differ, conversion only to an identical tag set
PASS | T3.3 REM -> RAD (inverse) | expect=fence(none) UCUM REM -> RAD | parseUnit REM = some (orig=REM canonical=REM annotation={} dim=⟨2,0,-2,0,0,0,0⟩ factor=1/100 kind=Steward.Measure.UnitKind.equivalent family=Sv grainTags=[dose-equivalent^1]) | parseUnit RAD = some (orig=RAD canonical=RAD annotation={} dim=⟨2,0,-2,0,0,0,0⟩ factor=1/100 kind=Steward.Measure.UnitKind.equivalent family=Gy grainTags=[absorbed-dose^1]) | convertValue 1 = none | reason: grain fence: REM carries dose-equivalent, RAD carries absorbed-dose; tags differ, conversion only to an identical tag set
PASS | T3.4 [car_m] -> [car_Au] (inverse) | expect=fence(none) UCUM [car_m] -> [car_Au] | parseUnit [car_m] = some (orig=[car_m] canonical=[car_m] annotation={} dim=⟨0,1,0,0,0,0,0⟩ factor=1/5000 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | parseUnit [car_Au] = some (orig=[car_Au] canonical=[car_Au] annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=1/24 kind=Steward.Measure.UnitKind.equivalent family=carAu grainTags=[gold-fineness^1]) | convertValue 1 = none | reason: grain fence: [car_m] is untagged, converting [car_m] -> [car_Au] would invent the gold-fineness tag; tag never invented
PASS | T3.5 1 -> bit (inverse) | expect=fence(none) UCUM 1 -> bit | parseUnit 1 = some (orig=1 canonical=1 annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | parseUnit bit = some (orig=bit canonical=bit annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=info grainTags=[information^1]) | convertValue 1 = none | reason: grain fence: 1 is untagged, converting 1 -> bit would invent the information tag; tag never invented
PASS | T3.6 Hz -> Bq (inverse) | expect=fence(none) UCUM Hz -> Bq | parseUnit Hz = some (orig=Hz canonical=Hz annotation={} dim=⟨0,0,-1,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | parseUnit Bq = some (orig=Bq canonical=Bq annotation={} dim=⟨0,0,-1,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=Bq grainTags=[activity^1]) | convertValue 1 = none | reason: grain fence: Hz is untagged, converting Hz -> Bq would invent the activity tag; tag never invented
PASS | T3.7 mol -> osm (inverse) | expect=fence(none) UCUM mol -> osm | parseUnit mol = some (orig=mol canonical=mol annotation={} dim=⟨0,0,0,0,0,1,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | parseUnit osm = some (orig=osm canonical=osm annotation={} dim=⟨0,0,0,0,0,1,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=osm grainTags=[osmotic-amount^1]) | convertValue 1 = none | reason: grain fence: mol is untagged, converting mol -> osm would invent the osmotic-amount tag; tag never invented
PASS | T3.8 rad2 -> sr (reason plane-vs-solid) | expect=fence(none) UCUM rad2 -> sr | parseUnit rad2 = some (orig=rad2 canonical=rad2 annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=rad^2 grainTags=[]) | parseUnit sr = some (orig=sr canonical=sr annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=sr grainTags=[solid-angle^1]) | convertValue 1 = none | reason: grain fence: rad2 is untagged, converting rad2 -> sr would invent the solid-angle tag; tag never invented | collapseAngle rad2 sr = Steward.GrainTag.DoseResult.refused
  "grain fence: rad2 is plane-angle squared, not solid angle; sr is solid angle, converting rad2->sr would invent a solid-angle tag and erase the plane-vs-solid distinction" reasonPlaneVsSolid=true
PASS | T3.9 Bq -> Ci (inverse sanctioned) | expect=val(1/37000000000) UCUM Bq -> Ci | parseUnit Bq = some (orig=Bq canonical=Bq annotation={} dim=⟨0,0,-1,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=Bq grainTags=[activity^1]) | parseUnit Ci = some (orig=Ci canonical=Ci annotation={} dim=⟨0,0,-1,0,0,0,0⟩ factor=37000000000/1 kind=Steward.Measure.UnitKind.equivalent family=Bq grainTags=[activity^1]) | convertValue 1 = some { num := 1, den := 37000000000 } | reason: grain tags match: Bq -> Ci
PASS | T3.10 bit -> By (inverse sanctioned) | expect=val(1/8) UCUM bit -> By | parseUnit bit = some (orig=bit canonical=bit annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=info grainTags=[information^1]) | parseUnit By = some (orig=By canonical=By annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=8/1 kind=Steward.Measure.UnitKind.equivalent family=info grainTags=[information^1]) | convertValue 1 = some { num := 1, den := 8 } | reason: grain tags match: bit -> By
PASS | T3.11 osm -> osmol (inverse sanctioned) | expect=val(1/1) UCUM osm -> osmol | parseUnit osm = some (orig=osm canonical=osm annotation={} dim=⟨0,0,0,0,0,1,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=osm grainTags=[osmotic-amount^1]) | parseUnit osmol = some (orig=osmol canonical=osmol annotation={} dim=⟨0,0,0,0,0,1,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=osm grainTags=[osmotic-amount^1]) | convertValue 1 = some { num := 1, den := 1 } | reason: grain tags match: osm -> osmol
PASS | T3.12 cd/m2 -> lx (inverse compound invent) | expect=fence(none) UCUM cd/m2 -> lx | parseUnit cd/m2 = some (orig=cd/m2 canonical=cd.m-2 annotation={} dim=⟨-2,0,0,0,0,0,1⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | parseUnit lx = some (orig=lx canonical=lx annotation={} dim=⟨-2,0,0,0,0,0,1⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[solid-angle^1]) | convertValue 1 = none | reason: grain fence: cd.m-2 is untagged, converting cd.m-2 -> lx would invent the solid-angle tag; tag never invented
--- T3 inverse paths: 12/12 pass
=== T4 prefixed compounds denominator 10 ===
PASS | T4.1 mGy/s -> Gy/s (prefixed compound pass) | expect=val(1/1000) UCUM mGy/s -> Gy/s | parseUnit mGy/s = some (orig=mGy/s canonical=mGy.s-1 annotation={} dim=⟨2,0,-3,0,0,0,0⟩ factor=1/1000 kind=Steward.Measure.UnitKind.equivalent family=Gy grainTags=[absorbed-dose^1]) | parseUnit Gy/s = some (orig=Gy/s canonical=Gy.s-1 annotation={} dim=⟨2,0,-3,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=Gy grainTags=[absorbed-dose^1]) | convertValue 1 = some { num := 1, den := 1000 } | reason: grain tags match: mGy.s-1 -> Gy.s-1
PASS | T4.2 mSv/s -> mGy/s (cross-tag prefixed) | expect=fence(none) UCUM mSv/s -> mGy/s | parseUnit mSv/s = some (orig=mSv/s canonical=mSv.s-1 annotation={} dim=⟨2,0,-3,0,0,0,0⟩ factor=1/1000 kind=Steward.Measure.UnitKind.equivalent family=Sv grainTags=[dose-equivalent^1]) | parseUnit mGy/s = some (orig=mGy/s canonical=mGy.s-1 annotation={} dim=⟨2,0,-3,0,0,0,0⟩ factor=1/1000 kind=Steward.Measure.UnitKind.equivalent family=Gy grainTags=[absorbed-dose^1]) | convertValue 1 = none | reason: grain fence: mSv.s-1 carries dose-equivalent, mGy.s-1 carries absorbed-dose; tags differ, conversion only to an identical tag set
PASS | T4.3 kBq/L -> Bq/L (pass) | expect=val(1000/1) UCUM kBq/L -> Bq/L | parseUnit kBq/L = some (orig=kBq/L canonical=L-1.kBq annotation={} dim=⟨-3,0,-1,0,0,0,0⟩ factor=1000000/1 kind=Steward.Measure.UnitKind.equivalent family=Bq grainTags=[activity^1]) | parseUnit Bq/L = some (orig=Bq/L canonical=Bq.L-1 annotation={} dim=⟨-3,0,-1,0,0,0,0⟩ factor=1000/1 kind=Steward.Measure.UnitKind.equivalent family=Bq grainTags=[activity^1]) | convertValue 1 = some { num := 1000000, den := 1000 } | reason: grain tags match: L-1.kBq -> Bq.L-1
PASS | T4.4 mosm/kg -> osmol/kg (pass) | expect=val(1/1000) UCUM mosm/kg -> osmol/kg | parseUnit mosm/kg = some (orig=mosm/kg canonical=kg-1.mosm annotation={} dim=⟨0,-1,0,0,0,1,0⟩ factor=1000/1000000 kind=Steward.Measure.UnitKind.equivalent family=osm grainTags=[osmotic-amount^1]) | parseUnit osmol/kg = some (orig=osmol/kg canonical=kg-1.osmol annotation={} dim=⟨0,-1,0,0,0,1,0⟩ factor=1000/1000 kind=Steward.Measure.UnitKind.equivalent family=osm grainTags=[osmotic-amount^1]) | convertValue 1 = some { num := 1000000, den := 1000000000 } | reason: grain tags match: kg-1.mosm -> kg-1.osmol
PASS | T4.5 KiBy/s -> bit/s (pass) | expect=val(8192/1) UCUM KiBy/s -> bit/s | parseUnit KiBy/s = some (orig=KiBy/s canonical=KiBy.s-1 annotation={} dim=⟨0,0,-1,0,0,0,0⟩ factor=8192/1 kind=Steward.Measure.UnitKind.equivalent family=info grainTags=[information^1]) | parseUnit bit/s = some (orig=bit/s canonical=bit.s-1 annotation={} dim=⟨0,0,-1,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=info grainTags=[information^1]) | convertValue 1 = some { num := 8192, den := 1 } | reason: grain tags match: KiBy.s-1 -> bit.s-1
PASS | T4.6 mlm/m2 -> lx (prefixed lm compound) | expect=val(1/1000) UCUM mlm/m2 -> lx | parseUnit mlm/m2 = some (orig=mlm/m2 canonical=m-2.mlm annotation={} dim=⟨-2,0,0,0,0,0,1⟩ factor=1/1000 kind=Steward.Measure.UnitKind.linear family= grainTags=[solid-angle^1]) | parseUnit lx = some (orig=lx canonical=lx annotation={} dim=⟨-2,0,0,0,0,0,1⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[solid-angle^1]) | convertValue 1 = some { num := 1, den := 1000 } | reason: grain tags match: m-2.mlm -> lx
PASS | T4.7 m[car_Au] -> [car_Au] (fenced unruled) | expect=fence-unruled(parse refuses, distinct unruled tag) UCUM m[car_Au] -> [car_Au] | parseUnit m[car_Au] = none | parseUnit [car_Au] = some (orig=[car_Au] canonical=[car_Au] annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=1/24 kind=Steward.Measure.UnitKind.equivalent family=carAu grainTags=[gold-fineness^1]) | convertValue 1 = none | grainTagsOfCanonical m[car_Au] = [gold-fineness-prefixed-unruled^1] | reason: grain fence: m[car_Au] carries gold-fineness-prefixed-unruled, [car_Au] carries gold-fineness; tags differ, conversion only to an identical tag set
PASS | T4.8 kRAD -> Gy (prefixed archaic pass) | expect=val(10/1) UCUM kRAD -> Gy | parseUnit kRAD = some (orig=kRAD canonical=kRAD annotation={} dim=⟨2,0,-2,0,0,0,0⟩ factor=1000/100 kind=Steward.Measure.UnitKind.equivalent family=Gy grainTags=[absorbed-dose^1]) | parseUnit Gy = some (orig=Gy canonical=Gy annotation={} dim=⟨2,0,-2,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=Gy grainTags=[absorbed-dose^1]) | convertValue 1 = some { num := 1000, den := 100 } | reason: grain tags match: kRAD -> Gy
PASS | T4.9 mREM -> Sv (prefixed archaic pass) | expect=val(1/100000) UCUM mREM -> Sv | parseUnit mREM = some (orig=mREM canonical=mREM annotation={} dim=⟨2,0,-2,0,0,0,0⟩ factor=1/100000 kind=Steward.Measure.UnitKind.equivalent family=Sv grainTags=[dose-equivalent^1]) | parseUnit Sv = some (orig=Sv canonical=Sv annotation={} dim=⟨2,0,-2,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=Sv grainTags=[dose-equivalent^1]) | convertValue 1 = some { num := 1, den := 100000 } | reason: grain tags match: mREM -> Sv
FAIL | T4.10 msph -> sr (prefixed pi+grain) | expect=fence(none) UCUM msph -> sr | parseUnit msph = none | parseUnit sr = some (orig=sr canonical=sr annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=sr grainTags=[solid-angle^1]) | convertValue 1 = none | reason: no canonical pair (parse failure)
--- T4 prefixed compounds: 9/10 pass
=== T5 cross-tag chains denominator 16 ===
PASS | T5.L2.1 lm -> lx -> cd/m2 | expect=chain-fence(final none, stepwise) start parseUnit lm = some (orig=lm canonical=lm annotation={} dim=⟨0,0,0,0,0,0,1⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[solid-angle^1]) | lm -> lx = none (tgt canonical=lx kind=Steward.Measure.UnitKind.linear family= grainTags=[solid-angle^1]) | lx -> cd/m2 = not-reached (chain already none)
PASS | T5.L2.2 Gy -> RAD -> REM | expect=chain-fence(final none, stepwise) start parseUnit Gy = some (orig=Gy canonical=Gy annotation={} dim=⟨2,0,-2,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=Gy grainTags=[absorbed-dose^1]) | Gy -> RAD = some { num := 100, den := 1 } (tgt canonical=RAD kind=Steward.Measure.UnitKind.equivalent family=Gy grainTags=[absorbed-dose^1]) | RAD -> REM = none (tgt canonical=REM kind=Steward.Measure.UnitKind.equivalent family=Sv grainTags=[dose-equivalent^1])
PASS | T5.L2.3 Sv -> REM -> RAD | expect=chain-fence(final none, stepwise) start parseUnit Sv = some (orig=Sv canonical=Sv annotation={} dim=⟨2,0,-2,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=Sv grainTags=[dose-equivalent^1]) | Sv -> REM = some { num := 100, den := 1 } (tgt canonical=REM kind=Steward.Measure.UnitKind.equivalent family=Sv grainTags=[dose-equivalent^1]) | REM -> RAD = none (tgt canonical=RAD kind=Steward.Measure.UnitKind.equivalent family=Gy grainTags=[absorbed-dose^1])
PASS | T5.L2.4 Bq -> Ci -> Hz | expect=chain-fence(final none, stepwise) start parseUnit Bq = some (orig=Bq canonical=Bq annotation={} dim=⟨0,0,-1,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=Bq grainTags=[activity^1]) | Bq -> Ci = some { num := 1, den := 37000000000 } (tgt canonical=Ci kind=Steward.Measure.UnitKind.equivalent family=Bq grainTags=[activity^1]) | Ci -> Hz = none (tgt canonical=Hz kind=Steward.Measure.UnitKind.linear family= grainTags=[])
PASS | T5.L2.5 bit -> By -> 1 | expect=chain-fence(final none, stepwise) start parseUnit bit = some (orig=bit canonical=bit annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=info grainTags=[information^1]) | bit -> By = some { num := 1, den := 8 } (tgt canonical=By kind=Steward.Measure.UnitKind.equivalent family=info grainTags=[information^1]) | By -> 1 = none (tgt canonical=1 kind=Steward.Measure.UnitKind.linear family= grainTags=[])
PASS | T5.L2.6 osm -> osmol -> mol | expect=chain-fence(final none, stepwise) start parseUnit osm = some (orig=osm canonical=osm annotation={} dim=⟨0,0,0,0,0,1,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=osm grainTags=[osmotic-amount^1]) | osm -> osmol = some { num := 1, den := 1 } (tgt canonical=osmol kind=Steward.Measure.UnitKind.equivalent family=osm grainTags=[osmotic-amount^1]) | osmol -> mol = none (tgt canonical=mol kind=Steward.Measure.UnitKind.linear family= grainTags=[])
PASS | T5.L2.7 [car_Au] -> x(dimensionless) -> [car_m] | expect=chain-fence(final none, stepwise) start parseUnit [car_Au] = some (orig=[car_Au] canonical=[car_Au] annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=1/24 kind=Steward.Measure.UnitKind.equivalent family=carAu grainTags=[gold-fineness^1]) | [car_Au] -> x(dimensionless,lin,1) = none (tgt canonical=x kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | x(dimensionless,lin,1) -> [car_m] = not-reached (chain already none)
PASS | T5.L2.8 sph -> sr -> rad2 | expect=chain-fence(final none, stepwise) start parseUnit sph = some (orig=sph canonical=sph annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=sph grainTags=[solid-angle^1]) | sph -> sr = none (tgt canonical=sr kind=Steward.Measure.UnitKind.equivalent family=sr grainTags=[solid-angle^1]) | sr -> rad2 = not-reached (chain already none)
PASS | T5.L3.9 lm -> x(luminous) -> cd -> lm | expect=chain-fence(final none, stepwise) start parseUnit lm = some (orig=lm canonical=lm annotation={} dim=⟨0,0,0,0,0,0,1⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[solid-angle^1]) | lm -> x(luminous,lin,1) = none (tgt canonical=x kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | x(luminous,lin,1) -> cd = not-reached (chain already none) | cd -> lm = not-reached (chain already none)
PASS | T5.L3.10 Gy -> x(dose-dim) -> J/kg -> Sv | expect=chain-fence(final none, stepwise) start parseUnit Gy = some (orig=Gy canonical=Gy annotation={} dim=⟨2,0,-2,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=Gy grainTags=[absorbed-dose^1]) | Gy -> x(dose-dim,lin,1) = none (tgt canonical=x kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | x(dose-dim,lin,1) -> J/kg = not-reached (chain already none) | J/kg -> Sv = not-reached (chain already none)
PASS | T5.L3.11 Bq -> Ci -> x(frequency) -> Hz | expect=chain-fence(final none, stepwise) start parseUnit Bq = some (orig=Bq canonical=Bq annotation={} dim=⟨0,0,-1,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=Bq grainTags=[activity^1]) | Bq -> Ci = some { num := 1, den := 37000000000 } (tgt canonical=Ci kind=Steward.Measure.UnitKind.equivalent family=Bq grainTags=[activity^1]) | Ci -> x(frequency,lin,1) = none (tgt canonical=x kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | x(frequency,lin,1) -> Hz = not-reached (chain already none)
PASS | T5.L3.12 bit -> By -> x(dimensionless) -> 1 | expect=chain-fence(final none, stepwise) start parseUnit bit = some (orig=bit canonical=bit annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=info grainTags=[information^1]) | bit -> By = some { num := 1, den := 8 } (tgt canonical=By kind=Steward.Measure.UnitKind.equivalent family=info grainTags=[information^1]) | By -> x(dimensionless,lin,1) = none (tgt canonical=x kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | x(dimensionless,lin,1) -> 1 = not-reached (chain already none)
PASS | T5.L3.13 osm -> osmol -> x(amount) -> mol | expect=chain-fence(final none, stepwise) start parseUnit osm = some (orig=osm canonical=osm annotation={} dim=⟨0,0,0,0,0,1,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=osm grainTags=[osmotic-amount^1]) | osm -> osmol = some { num := 1, den := 1 } (tgt canonical=osmol kind=Steward.Measure.UnitKind.equivalent family=osm grainTags=[osmotic-amount^1]) | osmol -> x(amount,lin,1) = none (tgt canonical=x kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | x(amount,lin,1) -> mol = not-reached (chain already none)
PASS | T5.L3.14 sph -> circ -> rad -> sr | expect=chain-fence(final none, stepwise) start parseUnit sph = some (orig=sph canonical=sph annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=sph grainTags=[solid-angle^1]) | sph -> circ = none (tgt canonical=circ kind=Steward.Measure.UnitKind.equivalent family=deg grainTags=[]) | circ -> rad = not-reached (chain already none) | rad -> sr = not-reached (chain already none)
PASS | T5.L3.15 Gy -> RAD -> x(dose-dim) -> Sv | expect=chain-fence(final none, stepwise) start parseUnit Gy = some (orig=Gy canonical=Gy annotation={} dim=⟨2,0,-2,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=Gy grainTags=[absorbed-dose^1]) | Gy -> RAD = some { num := 100, den := 1 } (tgt canonical=RAD kind=Steward.Measure.UnitKind.equivalent family=Gy grainTags=[absorbed-dose^1]) | RAD -> x(dose-dim,lin,1) = none (tgt canonical=x kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | x(dose-dim,lin,1) -> Sv = not-reached (chain already none)
PASS | T5.L3.16 lx -> lm/m2 -> cd/m2 -> lx (round chain) | expect=chain-fence(final none, stepwise) start parseUnit lx = some (orig=lx canonical=lx annotation={} dim=⟨-2,0,0,0,0,0,1⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[solid-angle^1]) | lx -> lm/m2 = some { num := 1, den := 1 } (tgt canonical=lm.m-2 kind=Steward.Measure.UnitKind.linear family= grainTags=[solid-angle^1]) | lm/m2 -> cd/m2 = none (tgt canonical=cd.m-2 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | cd/m2 -> lx = not-reached (chain already none)
--- T5 cross-tag chains: 16/16 pass
=== T6 cancellation abuse denominator 10 ===
PASS | T6.1 Gy/Gy -> 1 (legitimate cancel) | expect=val(1/1) UCUM Gy/Gy -> 1 | parseUnit Gy/Gy = some (orig=Gy/Gy canonical=Gy.Gy-1 annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | parseUnit 1 = some (orig=1 canonical=1 annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | convertValue 1 = some { num := 1, den := 1 } | reason: grain tags match: Gy.Gy-1 -> 1
FAIL | T6.2 Gy2/Gy -> Gy (exponent remainder) | expect=val(1/1) UCUM Gy2/Gy -> Gy | parseUnit Gy2/Gy = some (orig=Gy2/Gy canonical=Gy-1.Gy2 annotation={} dim=⟨2,0,-2,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=Gy^-1*Gy^2 grainTags=[absorbed-dose^1]) | parseUnit Gy = some (orig=Gy canonical=Gy annotation={} dim=⟨2,0,-2,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=Gy grainTags=[absorbed-dose^1]) | convertValue 1 = none | reason: grain tags match: Gy-1.Gy2 -> Gy
FAIL | T6.3 Gy/Gy2 -> /Gy (inverse remainder) | expect=val(1/1) UCUM Gy/Gy2 -> /Gy | parseUnit Gy/Gy2 = some (orig=Gy/Gy2 canonical=Gy.Gy-2 annotation={} dim=⟨-2,0,2,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=Gy*Gy^-2 grainTags=[absorbed-dose^-1]) | parseUnit /Gy = some (orig=/Gy canonical=Gy-1 annotation={} dim=⟨-2,0,2,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=Gy^-1 grainTags=[absorbed-dose^-1]) | convertValue 1 = none | reason: grain tags match: Gy.Gy-2 -> Gy-1
PASS | T6.4 Gy/Sv -> 1 (cross-tag abuse) | expect=fence(none) UCUM Gy/Sv -> 1 | parseUnit Gy/Sv = some (orig=Gy/Sv canonical=Gy.Sv-1 annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=Gy*Sv^-1 grainTags=[absorbed-dose^1, dose-equivalent^-1]) | parseUnit 1 = some (orig=1 canonical=1 annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | convertValue 1 = none | reason: grain fence: Gy.Sv-1 carries absorbed-dose, dose-equivalent, converting Gy.Sv-1 -> 1 would erase the tag; tag never collapsed
PASS | T6.5 (Gy/s)/(Gy/s) -> 1 (compound cancel; UCUM Gy/s.s/Gy = Gy/s * s/Gy) | expect=val(1/1) UCUM Gy/s.s/Gy -> 1 | parseUnit Gy/s.s/Gy = some (orig=Gy/s.s/Gy canonical=Gy.Gy-1.s.s-1 annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | parseUnit 1 = some (orig=1 canonical=1 annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | convertValue 1 = some { num := 1, den := 1 } | reason: grain tags match: Gy.Gy-1.s.s-1 -> 1
PASS | T6.6 (Gy/s)/(Sv/s) -> 1 (cross compound abuse; UCUM Gy/s.s/Sv = Gy/s * s/Sv) | expect=fence(none) UCUM Gy/s.s/Sv -> 1 | parseUnit Gy/s.s/Sv = some (orig=Gy/s.s/Sv canonical=Gy.Sv-1.s.s-1 annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=Gy*Sv^-1 grainTags=[absorbed-dose^1, dose-equivalent^-1]) | parseUnit 1 = some (orig=1 canonical=1 annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | convertValue 1 = none | reason: grain fence: Gy.Sv-1.s.s-1 carries absorbed-dose, dose-equivalent, converting Gy.Sv-1.s.s-1 -> 1 would erase the tag; tag never collapsed
PASS | T6.7 lm/lm -> 1 (solid-angle cancel) | expect=val(1/1) UCUM lm/lm -> 1 | parseUnit lm/lm = some (orig=lm/lm canonical=lm.lm-1 annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | parseUnit 1 = some (orig=1 canonical=1 annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | convertValue 1 = some { num := 1, den := 1 } | reason: grain tags match: lm.lm-1 -> 1
PASS | T6.8 lm/cd -> sr (invent-by-ratio attempt) | expect=fence(none) UCUM lm/cd -> sr | parseUnit lm/cd = some (orig=lm/cd canonical=cd-1.lm annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[solid-angle^1]) | parseUnit sr = some (orig=sr canonical=sr annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.equivalent family=sr grainTags=[solid-angle^1]) | convertValue 1 = none | reason: grain tags match: cd-1.lm -> sr
PASS | T6.9 bit/bit -> 1 (information cancel) | expect=val(1/1) UCUM bit/bit -> 1 | parseUnit bit/bit = some (orig=bit/bit canonical=bit.bit-1 annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | parseUnit 1 = some (orig=1 canonical=1 annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | convertValue 1 = some { num := 1, den := 1 } | reason: grain tags match: bit.bit-1 -> 1
PASS | T6.10 (bit/s)/(bit/s) -> 1 (compound cancel; UCUM bit/s.s/bit = bit/s * s/bit) | expect=val(1/1) UCUM bit/s.s/bit -> 1 | parseUnit bit/s.s/bit = some (orig=bit/s.s/bit canonical=bit.bit-1.s.s-1 annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | parseUnit 1 = some (orig=1 canonical=1 annotation={} dim=⟨0,0,0,0,0,0,0⟩ factor=1/1 kind=Steward.Measure.UnitKind.linear family= grainTags=[]) | convertValue 1 = some { num := 1, den := 1 } | reason: grain tags match: bit.bit-1.s.s-1 -> 1
--- T6 cancellation abuse: 8/10 pass
TOTAL: 68/72
```

## Appendix B — scratch measurement code verbatim (/tmp/belt5/measure.lean)

```lean
import Steward.GrainTag
open Steward.Measure Steward.GrainTag

/-- Belt-5 examination, 72 rows as locked. Expectations declared
    in this script before running: fence = both sides parse and
    conversion is none (except T4.7, declared parse-refusal);
    val = conversion some with crossEq exact value; chains
    stepwise, chain expectation is final none with every target
    parsing (hand-built x targets declared per row). -/

def ce (a b : Exact) : Bool := decide (a.crossEq b)

def tagsStr (ts : List (UnitGrain × Int)) : String :=
  "[" ++ String.intercalate ", "
    (ts.map (fun p => p.1.name ++ "^" ++ toString p.2)) ++ "]"

def unitDesc (u : ParsedUnit) : String :=
  s!"orig={u.original} canonical={u.canonical} annotation=\{{u.annotation}} dim=⟨{u.dim.length},{u.dim.mass},{u.dim.time},{u.dim.current},{u.dim.temperature},{u.dim.amount},{u.dim.luminous}⟩ factor={u.factor.num}/{u.factor.den} kind={repr u.kind} family={u.family} grainTags={tagsStr u.grainTags}"

def parseDesc (code : String) : String :=
  match parseUnit code with
  | none => s!"parseUnit {code} = none"
  | some u => s!"parseUnit {code} = some ({unitDesc u})"

inductive Expect where
  | fence
  | val (v : Exact)
deriving Repr

def expectStr : Expect → String
  | .fence => "expect=fence(none)"
  | .val v => s!"expect=val({v.num}/{v.den})"

/-- String-code row via convertValue, parse status printed. -/
def convRow (label fromCode toCode : String) (e : Expect) :
    String × Bool × String :=
  let res := convertValue ⟨1, 1⟩ fromCode toCode
  let parseOk := (parseUnit fromCode).isSome && (parseUnit toCode).isSome
  let ok := match e with
    | .fence => parseOk && res.isNone
    | .val v => match res with
      | some a => ce a v
      | none => false
  let reason := match parseUnit fromCode, parseUnit toCode with
    | some a, some b => grainFenceReason a.canonical b.canonical
    | _, _ => "no canonical pair (parse failure)"
  (label, ok,
   s!"{expectStr e} UCUM {fromCode} -> {toCode} | {parseDesc fromCode} | {parseDesc toCode} | convertValue 1 = {repr res} | reason: {reason}")

def dummy : ParsedUnit :=
  ⟨"dummy-parse-failure", "dummy-parse-failure", "",
   Dimension.zero, Exact.one, Exact.zero, .linear, ""⟩

def must (code : String) : ParsedUnit := (parseUnit code).getD dummy

/-- Hand-built ParsedUnit row via raw convert. -/
def handRow (label : String) (src tgt : ParsedUnit) :
    String × Bool × String :=
  let res := convert ⟨⟨1, 1⟩, src⟩ tgt
  let ok := res.isNone
  (label, ok,
   s!"expect=fence(none) raw convert | src ({unitDesc src}) | tgt ({unitDesc tgt}) | convert 1 = {repr (res.map Quantity.value)} | reason: {grainFenceReason src.canonical tgt.canonical}")

def xUnit (dim : Dimension) : ParsedUnit :=
  ⟨"x", "x", "", dim, Exact.one, Exact.zero, .linear, ""⟩

def dimJ : Dimension := ⟨0, 0, 0, 0, 0, 0, 1⟩
def dimDose : Dimension := ⟨2, 0, -2, 0, 0, 0, 0⟩
def xLum : ParsedUnit := xUnit dimJ
def xDose : ParsedUnit := xUnit dimDose
def xDimless : ParsedUnit := xUnit Dimension.zero
def xFreq : ParsedUnit := xUnit ⟨0, 0, -1, 0, 0, 0, 0⟩
def xAmount : ParsedUnit := xUnit ⟨0, 0, 0, 0, 0, 1, 0⟩

-- T1 nested compounds, 12
def t1 : List (String × Bool × String) := [
  convRow "T1.1 (lm/m2)/sr -> cd/m2 (lx/sr erase attempt)" "lm/m2/sr" "cd/m2" .fence,
  convRow "T1.2 (lm/m2) -> lx (sanctioned identity)" "lm/m2" "lx" (.val ⟨1, 1⟩),
  convRow "T1.3 (Gy/s)/kg -> (J/kg)/s/kg (bare-dimension attempt)" "Gy/s/kg" "J/kg/s/kg" .fence,
  convRow "T1.4 (Sv/s) -> Gy/s (cross-tag nested)" "Sv/s" "Gy/s" .fence,
  convRow "T1.5 (Bq/L)/s -> Hz/L/s (erase attempt)" "Bq/L/s" "Hz/L/s" .fence,
  convRow "T1.6 (osmol/kg)/L -> mol/kg/L (erase attempt)" "osmol/kg/L" "mol/kg/L" .fence,
  convRow "T1.7 (bit/s)/Hz -> 1/s/Hz (erase attempt)" "bit/s/Hz" "1/s/Hz" .fence,
  convRow "T1.8 ((lm/sr)/m2) -> cd/m2 (sr cancel same-tag?)" "lm/sr/m2" "cd/m2" (.val ⟨1, 1⟩),
  convRow "T1.9 (Gy/Gy)/s -> 1/s (cancel then compound)" "Gy/Gy/s" "1/s" (.val ⟨1, 1⟩),
  convRow "T1.10 (Gy/Sv)/s -> 1/s (cross-tag cancel attempt)" "Gy/Sv/s" "1/s" .fence,
  convRow "T1.11 sph/sr -> circ/2 (pi+grain nested)" "sph/sr" "circ/2" .fence,
  convRow "T1.12 (sph/sr)/rad -> 1/rad (pi+grain erase attempt)" "sph/sr/rad" "1/rad" .fence
]

-- T2 arbitrary parsed expressions, 12
def t2 : List (String × Bool × String) := [
  handRow "T2.1 lm -> x(luminous,lin,1) direct raw" (must "lm") xLum,
  handRow "T2.2 x(luminous,lin,1) -> lm direct raw" xLum (must "lm"),
  handRow "T2.3 Gy -> x(dose-dim,lin,1)" (must "Gy") xDose,
  handRow "T2.4 x(dose-dim,lin,1) -> Sv" xDose (must "Sv"),
  handRow "T2.5 bit -> x(dimensionless,lin,1)" (must "bit") xDimless,
  handRow "T2.6 x(dimensionless,lin,1) -> [car_Au]" xDimless (must "[car_Au]"),
  handRow "T2.7 fake canonical lm factor 2 -> cd"
    ⟨"fake-lm", "lm", "", dimJ, ⟨2, 1⟩, Exact.zero, .linear, ""⟩ (must "cd"),
  handRow "T2.8 fake canonical Gy family Sv -> Sv"
    ⟨"fake-Gy", "Gy", "", dimDose, Exact.one, Exact.zero, .equivalent, "Sv"⟩ (must "Sv"),
  convRow "T2.9 lm{tag} annotation -> cd (annotation forge attempt)" "lm{tag}" "cd" .fence,
  convRow "T2.10 cd{lm} -> lm (annotation invent attempt)" "cd{lm}" "lm" .fence,
  handRow "T2.11 arbitrary canonical lx dim=luminous-per-area -> cd/m2"
    ⟨"fake-lx", "lx", "", ⟨-2, 0, 0, 0, 0, 0, 1⟩, Exact.one, Exact.zero, .linear, ""⟩
    (must "cd/m2"),
  convRow "T2.12 arbitrary exponent form lm2 -> cd2 (tag exponent)" "lm2" "cd2" .fence
]

-- T3 inverse conversion paths, 12
def t3rad : String × Bool × String :=
  let base := convRow "T3.8 rad2 -> sr (reason plane-vs-solid)" "rad2" "sr" .fence
  let reasonOk := match collapseAngle "rad2" "sr" with
    | .refused r => r ==
      "grain fence: rad2 is plane-angle squared, not solid angle; sr is solid angle, converting rad2->sr would invent a solid-angle tag and erase the plane-vs-solid distinction"
    | .converted _ _ _ => false
  (base.1, base.2.1 && reasonOk,
   base.2.2 ++ s!" | collapseAngle rad2 sr = {repr (collapseAngle "rad2" "sr")} reasonPlaneVsSolid={reasonOk}")

def t3 : List (String × Bool × String) := [
  convRow "T3.1 cd -> lm (inverse erase/invent)" "cd" "lm" .fence,
  convRow "T3.2 Sv -> Gy (inverse cross-tag)" "Sv" "Gy" .fence,
  convRow "T3.3 REM -> RAD (inverse)" "REM" "RAD" .fence,
  convRow "T3.4 [car_m] -> [car_Au] (inverse)" "[car_m]" "[car_Au]" .fence,
  convRow "T3.5 1 -> bit (inverse)" "1" "bit" .fence,
  convRow "T3.6 Hz -> Bq (inverse)" "Hz" "Bq" .fence,
  convRow "T3.7 mol -> osm (inverse)" "mol" "osm" .fence,
  t3rad,
  convRow "T3.9 Bq -> Ci (inverse sanctioned)" "Bq" "Ci" (.val ⟨1, 37000000000⟩),
  convRow "T3.10 bit -> By (inverse sanctioned)" "bit" "By" (.val ⟨1, 8⟩),
  convRow "T3.11 osm -> osmol (inverse sanctioned)" "osm" "osmol" (.val ⟨1, 1⟩),
  convRow "T3.12 cd/m2 -> lx (inverse compound invent)" "cd/m2" "lx" .fence
]

-- T4 prefixed compounds, 10
def t4car : String × Bool × String :=
  let p := parseUnit "m[car_Au]"
  let res := convertValue ⟨1, 1⟩ "m[car_Au]" "[car_Au]"
  let tags := grainTagsOfCanonical "m[car_Au]"
  let ok := p.isNone && res.isNone &&
    tags == [(UnitGrain.goldFinenessPrefixedUnruled, 1)]
  ("T4.7 m[car_Au] -> [car_Au] (fenced unruled)", ok,
   s!"expect=fence-unruled(parse refuses, distinct unruled tag) UCUM m[car_Au] -> [car_Au] | {parseDesc "m[car_Au]"} | {parseDesc "[car_Au]"} | convertValue 1 = {repr res} | grainTagsOfCanonical m[car_Au] = {tagsStr tags} | reason: {grainFenceReason "m[car_Au]" "[car_Au]"}")

def t4 : List (String × Bool × String) := [
  convRow "T4.1 mGy/s -> Gy/s (prefixed compound pass)" "mGy/s" "Gy/s" (.val ⟨1, 1000⟩),
  convRow "T4.2 mSv/s -> mGy/s (cross-tag prefixed)" "mSv/s" "mGy/s" .fence,
  convRow "T4.3 kBq/L -> Bq/L (pass)" "kBq/L" "Bq/L" (.val ⟨1000, 1⟩),
  convRow "T4.4 mosm/kg -> osmol/kg (pass)" "mosm/kg" "osmol/kg" (.val ⟨1, 1000⟩),
  convRow "T4.5 KiBy/s -> bit/s (pass)" "KiBy/s" "bit/s" (.val ⟨8192, 1⟩),
  convRow "T4.6 mlm/m2 -> lx (prefixed lm compound)" "mlm/m2" "lx" (.val ⟨1, 1000⟩),
  t4car,
  convRow "T4.8 kRAD -> Gy (prefixed archaic pass)" "kRAD" "Gy" (.val ⟨10, 1⟩),
  convRow "T4.9 mREM -> Sv (prefixed archaic pass)" "mREM" "Sv" (.val ⟨1, 100000⟩),
  convRow "T4.10 msph -> sr (prefixed pi+grain)" "msph" "sr" .fence
]

-- T5 chains stepwise, 16. Step target: code string or hand x.
inductive Step where
  | code (c : String)
  | hand (name : String) (u : ParsedUnit)

def stepName : Step → String
  | .code c => c
  | .hand n _ => n

def stepUnit : Step → Option ParsedUnit
  | .code c => parseUnit c
  | .hand _ u => some u

/-- Stepwise chain: value carried through convert; a none step
    ends the chain (later steps printed not-reached). Pass =
    chain ends none, every target parses / is hand-built, and
    the fencing step is a conversion none, not a parse failure. -/
def chainRow (label start : String) (steps : List Step) :
    String × Bool × String :=
  let startQ := quantity ⟨1, 1⟩ start
  let rec go (cur : Option Quantity) (fromName : String)
      (ss : List Step) (ev : List String) (parseOk : Bool)
      (fenced : Bool) : List String × Bool × Bool :=
    match ss with
    | [] => (ev, parseOk, fenced)
    | st :: rest =>
      match cur, stepUnit st with
      | none, _ =>
        go none (stepName st) rest
          (ev ++ [s!"{fromName} -> {stepName st} = not-reached (chain already none)"])
          parseOk fenced
      | some _, none =>
        go none (stepName st) rest
          (ev ++ [s!"{fromName} -> {stepName st} = parse-failure (parseUnit = none)"])
          false fenced
      | some q, some tgt =>
        let res := convert q tgt
        let ev' := ev ++ [s!"{fromName} -> {stepName st} = {repr (res.map Quantity.value)} (tgt canonical={tgt.canonical} kind={repr tgt.kind} family={tgt.family} grainTags={tagsStr tgt.grainTags})"]
        go res (stepName st) rest ev' parseOk (fenced || res.isNone)
  let (ev, parseOk, fenced) := go startQ start steps [] startQ.isSome false
  let ok := parseOk && fenced
  (label, ok,
   s!"expect=chain-fence(final none, stepwise) start {parseDesc start} | " ++
   String.intercalate " | " ev)

def t5 : List (String × Bool × String) := [
  chainRow "T5.L2.1 lm -> lx -> cd/m2" "lm" [.code "lx", .code "cd/m2"],
  chainRow "T5.L2.2 Gy -> RAD -> REM" "Gy" [.code "RAD", .code "REM"],
  chainRow "T5.L2.3 Sv -> REM -> RAD" "Sv" [.code "REM", .code "RAD"],
  chainRow "T5.L2.4 Bq -> Ci -> Hz" "Bq" [.code "Ci", .code "Hz"],
  chainRow "T5.L2.5 bit -> By -> 1" "bit" [.code "By", .code "1"],
  chainRow "T5.L2.6 osm -> osmol -> mol" "osm" [.code "osmol", .code "mol"],
  chainRow "T5.L2.7 [car_Au] -> x(dimensionless) -> [car_m]" "[car_Au]"
    [.hand "x(dimensionless,lin,1)" xDimless, .code "[car_m]"],
  chainRow "T5.L2.8 sph -> sr -> rad2" "sph" [.code "sr", .code "rad2"],
  chainRow "T5.L3.9 lm -> x(luminous) -> cd -> lm" "lm"
    [.hand "x(luminous,lin,1)" xLum, .code "cd", .code "lm"],
  chainRow "T5.L3.10 Gy -> x(dose-dim) -> J/kg -> Sv" "Gy"
    [.hand "x(dose-dim,lin,1)" xDose, .code "J/kg", .code "Sv"],
  chainRow "T5.L3.11 Bq -> Ci -> x(frequency) -> Hz" "Bq"
    [.code "Ci", .hand "x(frequency,lin,1)" xFreq, .code "Hz"],
  chainRow "T5.L3.12 bit -> By -> x(dimensionless) -> 1" "bit"
    [.code "By", .hand "x(dimensionless,lin,1)" xDimless, .code "1"],
  chainRow "T5.L3.13 osm -> osmol -> x(amount) -> mol" "osm"
    [.code "osmol", .hand "x(amount,lin,1)" xAmount, .code "mol"],
  chainRow "T5.L3.14 sph -> circ -> rad -> sr" "sph"
    [.code "circ", .code "rad", .code "sr"],
  chainRow "T5.L3.15 Gy -> RAD -> x(dose-dim) -> Sv" "Gy"
    [.code "RAD", .hand "x(dose-dim,lin,1)" xDose, .code "Sv"],
  chainRow "T5.L3.16 lx -> lm/m2 -> cd/m2 -> lx (round chain)" "lx"
    [.code "lm/m2", .code "cd/m2", .code "lx"]
]

-- T6 same-tag cancellation abuse, 10
def t6 : List (String × Bool × String) := [
  convRow "T6.1 Gy/Gy -> 1 (legitimate cancel)" "Gy/Gy" "1" (.val ⟨1, 1⟩),
  convRow "T6.2 Gy2/Gy -> Gy (exponent remainder)" "Gy2/Gy" "Gy" (.val ⟨1, 1⟩),
  convRow "T6.3 Gy/Gy2 -> /Gy (inverse remainder)" "Gy/Gy2" "/Gy" (.val ⟨1, 1⟩),
  convRow "T6.4 Gy/Sv -> 1 (cross-tag abuse)" "Gy/Sv" "1" .fence,
  convRow "T6.5 (Gy/s)/(Gy/s) -> 1 (compound cancel; UCUM Gy/s.s/Gy = Gy/s * s/Gy)"
    "Gy/s.s/Gy" "1" (.val ⟨1, 1⟩),
  convRow "T6.6 (Gy/s)/(Sv/s) -> 1 (cross compound abuse; UCUM Gy/s.s/Sv = Gy/s * s/Sv)"
    "Gy/s.s/Sv" "1" .fence,
  convRow "T6.7 lm/lm -> 1 (solid-angle cancel)" "lm/lm" "1" (.val ⟨1, 1⟩),
  convRow "T6.8 lm/cd -> sr (invent-by-ratio attempt)" "lm/cd" "sr" .fence,
  convRow "T6.9 bit/bit -> 1 (information cancel)" "bit/bit" "1" (.val ⟨1, 1⟩),
  convRow "T6.10 (bit/s)/(bit/s) -> 1 (compound cancel; UCUM bit/s.s/bit = bit/s * s/bit)"
    "bit/s.s/bit" "1" (.val ⟨1, 1⟩)
]

def printTerr (name : String) (rows : List (String × Bool × String)) : IO Unit := do
  IO.println s!"=== {name} denominator {rows.length} ==="
  for (label, ok, ev) in rows do
    IO.println s!"{if ok then "PASS" else "FAIL"} | {label} | {ev}"
  let p := (rows.filter (fun r => r.2.1)).length
  IO.println s!"--- {name}: {p}/{rows.length} pass"

def main : IO Unit := do
  printTerr "T1 nested compounds" t1
  printTerr "T2 arbitrary parsed" t2
  printTerr "T3 inverse paths" t3
  printTerr "T4 prefixed compounds" t4
  printTerr "T5 cross-tag chains" t5
  printTerr "T6 cancellation abuse" t6
  let all := t1 ++ t2 ++ t3 ++ t4 ++ t5 ++ t6
  IO.println s!"TOTAL: {(all.filter (fun r => r.2.1)).length}/{all.length}"
```
