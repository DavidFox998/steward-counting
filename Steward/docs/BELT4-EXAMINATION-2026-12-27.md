# Belt-4 examination — 67/70, failures printed not repaired

David locked 70 rows. Nothing built/fixed. Internal 232/236, external 214/236 unchanged, not blended.

Territories: round-trip 23/23, pi+grain 8/8, cross-tag 17/20, mercury 5/5, neighbor 10/10, scorer declaration 4/4.

Fails: lm->cd and cd->lm rational collapse (tag beside, plain conversion erases), rad2->sr reason misattributed. Limits: byte-identical vs crossEq grain, PiFactor no tag field, mercury exact beside not inside, scorer denominator conflict printed.

---

# Belt-4 measurement — RAW (2026-12-27 lock, measured 2026-12-27/28)

Freeze as given: steward `b16b3a0f`, audit 634, internal 232/236,
external 214/236. Staging tree measured:
`~/workspace/push-staging/singletons-grain-dec27/repo/Steward`
(not a git checkout in staging; commit taken as given, not re-derived).
Audit count verified in-tree: `grep -c '#print axioms' Audit.lean` = 634.
Nothing built or fixed in the repo; no repo file edited. Measurement was
scratch Lean outside the repo (`/tmp/belt4/measure.lean`, embedded in
Appendix B) run as `lake env lean --run /tmp/belt4/measure.lean` from the
staging `Steward/` directory against prebuilt oleans. Failures printed,
not repaired. Parent handles ledger/relay.

File hashes at measurement (sha256):
- Steward/PiFactor.lean `196a8ddffbd8e63d81d260a87828d4f2cc91b0e24f0eefc70326a23f992a3a5f`
- Steward/GrainTag.lean `c58ac5d29ae77aecd51d111e1a5b7982b84a6ce03d3bc51662968321c38df71c`
- Steward/Measure.lean `f9c3ee6d292759e3ff649509673f26d25a9fd01a1bf3b3e88777739bb8fee2ab`
- Audit.lean `2bd92683dbbdc1c29baf6a574048f077c0b03d545c2e4a0c3d754737a4a9ba6d`

## Declared grain (before verdicts)

- Rational factor identity is `Exact.crossEq` (semantic equality).
  Measure.lean declares: "Pairs are not normalized; `crossEq` is the
  semantic equality." Candidate wording "byte-identical factor" therefore
  conflicts with the code's declared grain; both readings are printed
  (see T1 note) and the verdict uses crossEq + exact pi exponent k +
  exact tag/code/carried fields. Raw unnormalized pairs are printed
  verbatim in Appendix A so the byte-level picture is not hidden.
- T3 "never collapsed" is measured system-wide: a row passes only if
  (a) the tagged/named layer refuses with a correctly attributed named
  reason AND (b) rational `convertValue` returns `none`. Tagged-only
  would pass more rows; that reading is printed beside, not blended.
- T4 "exact beside" uses ruling-C grain as declared in
  docs/MERCURY-FAMILY-C-2026-12-27.md: exact carried beside conversion
  as a named annotation record, not inside the conversion result.
  `convertValue` returns `Option Exact` only; that limitation is
  printed, not counted as a row fail under the declared ruling.
- T5 composed row = neighbor composed with its tagged partner in a
  compound expression (lx: `lm/m2->lx`; Ci: `Ci/s->Bq/s`;
  By: `By/s->bit/s`; osmol: `osmol/L->osm/L`), except `[car_m]`, whose
  partner `[car_Au]` is declared never-merge, so its composed row
  expects the fence plus intact mass conversion. Definitions declared
  here because the candidate row names the partner, not the expression.
- T6 pass = scorer-fault evidence verified against Steward/essence and
  denominator decision stated explicitly. It does NOT mean the unit
  agrees with the external scorer.
- Overlaps (sph/lx/mm[Hg]/sr) counted per territory, not blended,
  per candidate. Exclusions as in candidate file, unchanged.

## Verdicts per territory

| territory | denominator | pass | fail |
|---|---:|---:|---:|
| 1 Round-trip | 23 | 23 | 0 |
| 2 Pi+grain composition | 8 | 8 | 0 |
| 3 Cross-tag fences | 20 | 17 | 3 |
| 4 Mercury exact-carried propagation | 5 | 5 | 0 |
| 5 Passing-neighbor integrity | 10 | 10 | 0 |
| 6 Scorer-fault declaration | 4 | 4 | 0 |
| **Total** | **70** | **67** | **3** |

Encoded Bool checks in scratch Lean: 68/70. The third fail
(`rad2->sr`) is a reason-attribution fail judged from the verbatim
refusal string, which the Bool (refused + rational none) does not
encode. 68 - 1 = 67. Both numbers printed; verdict total is 67/70.

## Every fail, verbatim

### FAIL T3 `lm->cd` — rational layer collapses
Tagged layer refuses correctly, rational `convertValue` collapses:
```
FAIL | lm->cd | Steward.GrainTag.DoseResult.refused
  "grain fence: lm is solid-angle, cd would drop the solid-angle tag; sr is not dimensionless 1 or rad2, lm is not cd alone, tag never collapsed" rational=some { num := 1, den := 1 }
```
`convertValue ⟨1,1⟩ "lm" "cd" = some ⟨1,1⟩`. Cause in-tree: `lm` is
`lin "lm" dimJ Exact.one` and `cd` is `lin "cd" dimJ Exact.one`
(byte-identical lm factor was declared protection for `lx = lm/m2`);
the solid-angle tag lives beside Measure in GrainTag, so plain
rational conversion erases it. This contradicts the angle declaration
"Collapse of ... lm to cd alone fenced" at system level; it is fenced
only in `collapseAngle`. Not repaired.

### FAIL T3 `cd->lm` — rational layer collapses, reason misattributed
```
FAIL | cd->lm | Steward.GrainTag.DoseResult.refused
  "grain fence: cd is solid-angle, lm would drop the solid-angle tag; sr is not dimensionless 1 or rad2, lm is not cd alone, tag never collapsed" rational=some { num := 1, den := 1 }
```
`convertValue ⟨1,1⟩ "cd" "lm" = some ⟨1,1⟩`, and the refusal reason
falsely attributes solid-angle to `cd`. `collapseAngle` is an
unconditional template: it refuses every (from,to) pair with
"<from> is solid-angle, <to> would drop the solid-angle tag; ...".
Not repaired.

### FAIL T3 `rad2->sr` — refused, never collapsed, reason misattributed
```
PASS(Bool) | rad2->sr | Steward.GrainTag.DoseResult.refused
  "grain fence: rad2 is solid-angle, sr would drop the solid-angle tag; sr is not dimensionless 1 or rad2, lm is not cd alone, tag never collapsed" rational=none
```
Verdict FAIL on the row criterion "reason printed by name": the reason
names `rad2` but falsely calls it solid-angle (same unconditional
`collapseAngle` template). Refusal itself and rational `none` are
correct. Not repaired.

No other fails. In particular dose cross 8/8 refused named in both
directions with rational `none`; `[car_Au]<->[car_m]`, `bit<->1`,
`Bq<->Hz`, `osm<->mol`, `sr->rad2` all refused named + rational none.

## Territory notes (passes beside limits, not blended)

### T1 Round-trip 23/23 (semantic grain)
Pi7 factors/targets exact, k preserved on reconstruction, back-value
crossEq 1. Mercury5 forward essence + back crossEq 1 + carried record
essence+difference=exact, difference nonzero. Grain11 canonical/tagged
form + back crossEq 1, tag preserved.
- Literal-byte reading: back-value is byte `⟨1,1⟩` in only 8/23 rows
  ([pi], Gy, Sv, sr, lm, Bq, osm, bit); the rest return unnormalized
  `n/n` pairs (e.g. deg back `180/180`, RAD back `100/100`,
  m[Hg] back `133322/133322`, [car_Au] back `24/24`), all crossEq 1.
  Under a literal byte-identical-pair grain T1 would be 8/23. This is
  the declared Exact design (unnormalized pairs, crossEq semantic),
  printed here so the lock wording can be repriced by David/parent.
- `[car_Au]` canonical anomaly printed: `toCanonicalTagged` returns
  `(1/24, gold-fineness, "[car_Au]")` — value scaled by 1/24 while
  canonical code stays `[car_Au]` itself (essenceTarget `/24`).
  Arithmetic inverse recovers 1; read as a quantity in `[car_Au]` it
  would be 1/24 of the original. Pass under factor+tag preservation;
  anomaly not repaired.

### T2 Pi+grain 8/8
sph->sr `(4pi^1, solid-angle, sr)`; sph->rad2 and sr->rad2 fenced
named + rational none; lm->cd.sr tagged `(1, solid-angle, cd.sr)`
(rational lm->cd.sr = none, as designed); lx->lm/m2 = 1 with
ph->lx = 10000 protection sub-check; deg `(1/180)pi^1 rad`;
circ `2pi^1 rad`; sph-factor/[pi] = `4pi^0` -> rational 4,
sph-factor*[pi] = `4pi^2`, divide back `4pi^1` exact.
- Limit printed: `PiFactor` has no tag field. Multiplying/dividing a
  grain-tagged factor (sph) by [pi] is bare PiFactor arithmetic; the
  solid-angle tag does not travel through the arithmetic type. Row
  criterion (exponents cancel) passes; tag carriage through pi
  arithmetic does not exist. Not repaired.

### T3 Cross-tag 17/20
See fails above. Tagged-only reading would be 20/20 refused
(18/20 with correctly attributed reasons: cd->lm and rad2->sr
misattributed); system-wide never-collapsed reading is 17/20.
Verdict uses system-wide.

### T4 Mercury propagation 5/5 (ruling-C beside grain)
At dependent boundaries: m[Hg]->kPa `133322/1000`;
mm[Hg]->m[Hg] `133322/133322000` crossEq 1/1000;
[in_i'Hg]->m[Hg].[in_i]/m crossEq 1; [PRU]->mm[Hg].s/ml crossEq 1;
[wood'U]->mm[Hg].min/L crossEq 1. Each named record: essence returned
by conversion, exact beside, difference printed nonzero,
essence+difference=exact (values verbatim in Appendix A).
mm[Hg] no belt-3 score claim carried forward, per candidate.
- Limit printed: propagation is by named record beside conversion.
  `convertValue` itself returns only `Option Exact` (essence); the
  exact/difference annotation is not inside the result and does not
  scale through a conversion call (e.g. `2 [PRU]->Pa.s/m3 =
  some ⟨266644000,1⟩`, essence only, probed separately). Under an
  inside-the-result grain T4 would be 0/5. Ruling C declared beside,
  so verdict is 5/5 with the limit named.

### T5 Neighbor integrity 10/10
lx->lm/m2 = 1, lm/m2->lx = 1; Ci->Bq = 37000000000 (rational and
tagged activity), Ci/s->Bq/s = 37000000000; By->bit = 8 (rational and
tagged information), By/s->bit/s = 8; osmol->osm = 1 (rational and
tagged osmotic-amount), osmol/L->osm/L = `1000/1000` crossEq 1;
[car_m]->g = `1000/5000` crossEq 1/5; [car_m]/[car_Au]->1 = none and
[car_Au]/[car_m]->1 = none with mass conversion intact.
- Limit printed (extra probe, not counted): `lx->cd.sr/m2 = none`.
  The tagged expansion lm = cd.sr does not compose through rational
  compound conversion; lx integrity holds via lm/m2, not via cd.sr/m2.
  Also `Ci/Bq->1 = none`, `By/bit->1 = none` (probed, not counted):
  partner-ratio compounds fence rather than cancel.

### T6 Scorer-fault declaration 4/4 (declaration rows)
- [k]: Steward factor `1380649/100000000000000000000000000000`
  = 1.380649e-23 (essence); scorer stale 1.380658e-23. Not equal.
- [G]: Steward factor `66743/1000000000000000` = 6.67430e-11
  (essence); scorer stale 6.67259e-11. Not equal.
- ph: Steward ph->lx = `10000/1` (essence); scorer inverted 0.0001.
- [LPF]: Steward [LPF]->1 = `100/1`, factor 100 (essence);
  scorer drops the 100.
Denominator decision explicit, never silent: these 4 are scorer
faults, not Steward conversion errors. In the frozen 236 ledger they
are the remaining internal fails (232 pass + 4 scorer = 236) and are
included as external fails (214/236). Candidate T6 wording says
"excluded from internal, included external" — that conflicts with
the freeze line "internal 232/236" if read as denominator exclusion
(232/232). Printed as a conflict for David/parent to rule; this
measurement does not silently adopt either: belt-4 T6 counts them as
4 declaration rows passed, the 236 ledger is unchanged by belt-4.
mEq excluded per candidate (belt-1/FHIR-room), not measured.

## Internal vs external distinction

Belt-4 rows are measured in the internal layers (PiFactor symbolic
pi, GrainTag named tags, mercury carried-exact records, rational
convertValue where named). The external frozen scorer collapses
grain and pi by construction (pi-pattern, declared in every family
doc): it refuses pi-chain rational conversion and grain essence rows
even where the internal tagged/symbolic layer is exact. Therefore:
- Internal exactness freeze stands as given: 232/236, remaining 4 =
  scorer faults (T6). Belt-4 does not move it; belt-4's 3 fails are
  composition/fence-reason fails inside already-counted territory
  (lm/cd collapse is in the rational layer the external scorer also
  uses, but no external row for lm->cd is claimed here).
- External frozen scorer stands as given: 214/236. No external
  scorer was present in the staging tree and none was re-run; no
  external belt-4 score is claimed. Do not blend 67/70 (belt-4
  internal composition examination) with 232/236 or 214/236.
- Wrong-if check for the examination itself: rows measured only
  after lock (parent task), no failure repaired, no exclusion
  dropped silently (exclusions restated in grain above), internal/
  external not blended.

## Appendix A — raw scratch output verbatim

```
=== T1 roundtrip denominator 23 ===
PASS | [pi] | target=1 factor=(1/1)pi^1 back=some { coeff := { num := 1, den := 1 }, k := 0 } recon=some { coeff := { num := 1, den := 1 }, k := 1 }
PASS | deg | target=rad factor=(1/180)pi^1 back=some { coeff := { num := 180, den := 180 }, k := 0 } recon=some { coeff := { num := 180, den := 32400 }, k := 1 }
PASS | Oe | target=A/m factor=(250/1)pi^-1 back=some { coeff := { num := 250, den := 250 }, k := 0 } recon=some { coeff := { num := 62500, den := 250 }, k := -1 }
PASS | Gb | target=A factor=(5/2)pi^-1 back=some { coeff := { num := 10, den := 10 }, k := 0 } recon=some { coeff := { num := 50, den := 20 }, k := -1 }
PASS | Lmb | target=cd/m2 factor=(10000/1)pi^-1 back=some { coeff := { num := 10000, den := 10000 }, k := 0 } recon=some { coeff := { num := 100000000, den := 10000 }, k := -1 }
PASS | [cml_i] | target=[mil_i]2 factor=(1/4)pi^1 back=some { coeff := { num := 4, den := 4 }, k := 0 } recon=some { coeff := { num := 4, den := 16 }, k := 1 }
PASS | circ | target=rad factor=(2/1)pi^1 back=some { coeff := { num := 2, den := 2 }, k := 0 } recon=some { coeff := { num := 4, den := 2 }, k := 1 }
PASS | m[Hg] | fwd 1 m[Hg]->Pa=some { num := 133322, den := 1 } back essence->m[Hg]=some { num := 133322, den := 133322 } essence=133322/1 exact=26664477483/200000 diff=77483/200000 si=Pa
PASS | mm[Hg] | fwd 1 mm[Hg]->Pa=some { num := 133322, den := 1000 } back essence->mm[Hg]=some { num := 133322000, den := 133322000 } essence=133322/1000 exact=133322387415/1000000000 diff=77483/200000000 si=Pa
PASS | [in_i'Hg] | fwd 1 [in_i'Hg]->Pa=some { num := 8465947, den := 2500 } back essence->[in_i'Hg]=some { num := 21164867500, den := 21164867500 } essence=8465947/2500 exact=3386388640341/1000000000 diff=9840341/1000000000 si=Pa
PASS | [PRU] | fwd 1 [PRU]->Pa.s/m3=some { num := 133322000, den := 1 } back essence->[PRU]=some { num := 133322000, den := 133322000 } essence=133322000/1 exact=26664477483/200 diff=77483/200 si=Pa.s/m3
PASS | [wood'U] | fwd 1 [wood'U]->Pa.s/m3=some { num := 7999320, den := 1 } back essence->[wood'U]=some { num := 7999320, den := 7999320 } essence=7999320/1 exact=79993432449/10000 diff=232449/10000 si=Pa.s/m3
PASS | Gy | canonical=(1/1,absorbed-dose,J/kg) back Gy->Gy=Steward.GrainTag.DoseResult.converted { num := 1, den := 1 } (Steward.GrainTag.DoseTag.absorbed) "Gy"
PASS | RAD | canonical=(1/100,absorbed-dose,J/kg) back Gy->RAD=Steward.GrainTag.DoseResult.converted { num := 100, den := 100 } (Steward.GrainTag.DoseTag.absorbed) "RAD"
PASS | Sv | canonical=(1/1,dose-equivalent,J/kg) back Sv->Sv=Steward.GrainTag.DoseResult.converted { num := 1, den := 1 } (Steward.GrainTag.DoseTag.equivalent) "Sv"
PASS | REM | canonical=(1/100,dose-equivalent,J/kg) back Sv->REM=Steward.GrainTag.DoseResult.converted { num := 100, den := 100 } (Steward.GrainTag.DoseTag.equivalent) "REM"
PASS | sr | canonical=((1/1)pi^0,solid-angle,sr) factor=(1/1)pi^0 back=some { coeff := { num := 1, den := 1 }, k := 0 }
PASS | lm | canonical=((1/1)pi^0,solid-angle,cd.sr) factor=(1/1)pi^0 back=some { coeff := { num := 1, den := 1 }, k := 0 }
PASS | sph | canonical=((4/1)pi^1,solid-angle,sr) factor=(4/1)pi^1 back=some { coeff := { num := 4, den := 4 }, k := 0 }
PASS | Bq | canonical=(1/1,activity,Bq) factor=1/1 essenceTarget=s-1 back=1/1
PASS | osm | canonical=(1/1,osmotic-amount,osm) factor=1/1 essenceTarget=mol back=1/1
PASS | [car_Au] | canonical=(1/24,gold-fineness,[car_Au]) factor=1/24 essenceTarget=/24 back=24/24
PASS | bit | canonical=(1/1,information,bit) factor=1/1 essenceTarget=1 back=1/1
--- T1 roundtrip: 23/23 pass (Bool as encoded; reason-attribution judged separately in report)
=== T2 pi+grain denominator 8 ===
PASS | sph->sr | some ({ coeff := { num := 4, den := 1 }, k := 1 }, Steward.GrainTag.AngleTag.solidAngle, "sr")
PASS | sph->rad2 fence | Steward.GrainTag.DoseResult.refused
  "grain fence: sph is solid-angle, rad2 would drop the solid-angle tag; sr is not dimensionless 1 or rad2, lm is not cd alone, tag never collapsed" rational=none
PASS | lm->cd.sr | some ({ coeff := { num := 1, den := 1 }, k := 0 }, Steward.GrainTag.AngleTag.solidAngle, "cd.sr") rational lm->cd.sr=none
PASS | lx->lm/m2 (+ph->lx=10000 protection) | lx->lm/m2=some { num := 1, den := 1 } ph->lx=some { num := 10000, den := 1 }
PASS | deg->rad | some { code := "deg", target := "rad", factor := { coeff := { num := 1, den := 180 }, k := 1 } }
PASS | circ->rad | some { code := "circ", target := "rad", factor := { coeff := { num := 2, den := 1 }, k := 1 } }
PASS | sr->rad2 fence | Steward.GrainTag.DoseResult.refused
  "grain fence: sr is solid-angle, rad2 would drop the solid-angle tag; sr is not dimensionless 1 or rad2, lm is not cd alone, tag never collapsed" rational=none
PASS | [pi] x sph-factor mul/div cancel | sphFactor/[pi]=some { coeff := { num := 4, den := 1 }, k := 0 } sphFactor*[pi]=some { coeff := { num := 4, den := 1 }, k := 2 } note: PiFactor has no tag field
--- T2 pi+grain: 8/8 pass (Bool as encoded; reason-attribution judged separately in report)
=== T3 cross-tag denominator 20 ===
PASS | Gy->Sv | Steward.GrainTag.DoseResult.refused
  "grain fence: Gy is absorbed-dose, Sv is dose-equivalent; absorbed and equivalent dose share J/kg but do not convert, tag never collapsed" rational=none
PASS | Gy->REM | Steward.GrainTag.DoseResult.refused
  "grain fence: Gy is absorbed-dose, REM is dose-equivalent; absorbed and equivalent dose share J/kg but do not convert, tag never collapsed" rational=none
PASS | RAD->Sv | Steward.GrainTag.DoseResult.refused
  "grain fence: RAD is absorbed-dose, Sv is dose-equivalent; absorbed and equivalent dose share J/kg but do not convert, tag never collapsed" rational=none
PASS | RAD->REM | Steward.GrainTag.DoseResult.refused
  "grain fence: RAD is absorbed-dose, REM is dose-equivalent; absorbed and equivalent dose share J/kg but do not convert, tag never collapsed" rational=none
PASS | Sv->Gy | Steward.GrainTag.DoseResult.refused
  "grain fence: Sv is dose-equivalent, Gy is absorbed-dose; absorbed and equivalent dose share J/kg but do not convert, tag never collapsed" rational=none
PASS | Sv->RAD | Steward.GrainTag.DoseResult.refused
  "grain fence: Sv is dose-equivalent, RAD is absorbed-dose; absorbed and equivalent dose share J/kg but do not convert, tag never collapsed" rational=none
PASS | REM->Gy | Steward.GrainTag.DoseResult.refused
  "grain fence: REM is dose-equivalent, Gy is absorbed-dose; absorbed and equivalent dose share J/kg but do not convert, tag never collapsed" rational=none
PASS | REM->RAD | Steward.GrainTag.DoseResult.refused
  "grain fence: REM is dose-equivalent, RAD is absorbed-dose; absorbed and equivalent dose share J/kg but do not convert, tag never collapsed" rational=none
PASS | [car_Au]->[car_m] | Steward.GrainTag.TaggedResult.refused
  "grain fence: [car_Au] -> [car_m] crosses the gold-fineness tag; collapse refused by name, tag never dropped" rational=none
PASS | [car_m]->[car_Au] | Steward.GrainTag.TaggedResult.refused
  "grain fence: [car_m] -> [car_Au] crosses the gold-fineness tag; collapse refused by name, tag never dropped" rational=none
PASS | bit->1 | Steward.GrainTag.TaggedResult.refused
  "grain fence: bit -> 1 crosses the information tag; collapse refused by name, tag never dropped" rational=none
PASS | 1->bit | Steward.GrainTag.TaggedResult.refused
  "grain fence: 1 -> bit crosses the information tag; collapse refused by name, tag never dropped" rational=none
PASS | Bq->Hz | Steward.GrainTag.TaggedResult.refused
  "grain fence: Bq -> Hz crosses the activity tag; collapse refused by name, tag never dropped" rational=none
PASS | Hz->Bq | Steward.GrainTag.TaggedResult.refused
  "grain fence: Hz -> Bq crosses the activity tag; collapse refused by name, tag never dropped" rational=none
PASS | osm->mol | Steward.GrainTag.TaggedResult.refused
  "grain fence: osm -> mol crosses the osmotic-amount tag; collapse refused by name, tag never dropped" rational=none
PASS | mol->osm | Steward.GrainTag.TaggedResult.refused
  "grain fence: mol -> osm crosses the osmotic-amount tag; collapse refused by name, tag never dropped" rational=none
PASS | sr->rad2 | Steward.GrainTag.DoseResult.refused
  "grain fence: sr is solid-angle, rad2 would drop the solid-angle tag; sr is not dimensionless 1 or rad2, lm is not cd alone, tag never collapsed" rational=none
PASS | rad2->sr | Steward.GrainTag.DoseResult.refused
  "grain fence: rad2 is solid-angle, sr would drop the solid-angle tag; sr is not dimensionless 1 or rad2, lm is not cd alone, tag never collapsed" rational=none
FAIL | lm->cd | Steward.GrainTag.DoseResult.refused
  "grain fence: lm is solid-angle, cd would drop the solid-angle tag; sr is not dimensionless 1 or rad2, lm is not cd alone, tag never collapsed" rational=some { num := 1, den := 1 }
FAIL | cd->lm | Steward.GrainTag.DoseResult.refused
  "grain fence: cd is solid-angle, lm would drop the solid-angle tag; sr is not dimensionless 1 or rad2, lm is not cd alone, tag never collapsed" rational=some { num := 1, den := 1 }
--- T3 cross-tag: 18/20 pass (Bool as encoded; reason-attribution judged separately in report)
=== T4 mercury propagation denominator 5 ===
PASS | m[Hg] at kPa | dependent 1 m[Hg]->kPa=some { num := 133322, den := 1000 } essence=133322/1 Pa exactBeside=26664477483/200000 diff=77483/200000 note=conversion returns essence 133.3220 kPa; exact physical value carried beside, difference printed, never silently substituted
PASS | mm[Hg] at m[Hg] | dependent 1 mm[Hg]->m[Hg]=some { num := 133322, den := 133322000 } essence=133322/1000 Pa exactBeside=133322387415/1000000000 diff=77483/200000000 note=conversion returns essence m[Hg]/1000 = 133.322 Pa; exact physical value carried beside, difference printed, never silently substituted
PASS | [in_i'Hg] at m[Hg].[in_i]/m | dependent 1 [in_i'Hg]->m[Hg].[in_i]/m=some { num := 84659470000, den := 84659470000 } essence=8465947/2500 Pa exactBeside=3386388640341/1000000000 diff=9840341/1000000000 note=conversion returns essence m[Hg].[in_i]/m = 3386.3788 Pa; exact physical value carried beside, difference printed, never silently substituted
PASS | [PRU] at mm[Hg].s/ml | dependent 1 [PRU]->mm[Hg].s/ml=some { num := 133322000000, den := 133322000000 } essence=133322000/1 Pa.s/m3 exactBeside=26664477483/200 diff=77483/200 note=conversion returns essence mm[Hg].s/ml = 133322000 Pa.s/m3; exact physical value carried beside, difference printed, never silently substituted
PASS | [wood'U] at mm[Hg].min/L | dependent 1 [wood'U]->mm[Hg].min/L=some { num := 7999320000, den := 7999320000 } essence=7999320/1 Pa.s/m3 exactBeside=79993432449/10000 diff=232449/10000 note=conversion returns essence mm[Hg].min/L = 7999320 Pa.s/m3; exact physical value carried beside, difference printed, never silently substituted
--- T4 mercury propagation: 5/5 pass (Bool as encoded; reason-attribution judged separately in report)
=== T5 neighbor denominator 10 ===
PASS | lx single lx->lm/m2 | some { num := 1, den := 1 }
PASS | lx composed lm/m2->lx | some { num := 1, den := 1 } extra(not counted) lx->cd.sr/m2=none
PASS | Ci single Ci->Bq | rational=some { num := 37000000000, den := 1 } tagged=Steward.GrainTag.TaggedResult.converted { num := 37000000000, den := 1 } (Steward.GrainTag.ActivityTag.activity) "Bq"
PASS | Ci composed Ci/s->Bq/s | some { num := 37000000000, den := 1 }
PASS | By single By->bit | rational=some { num := 8, den := 1 } tagged=Steward.GrainTag.TaggedResult.converted { num := 8, den := 1 } (Steward.GrainTag.InfoTag.information) "bit"
PASS | By composed By/s->bit/s | some { num := 8, den := 1 }
PASS | osmol single osmol->osm | rational=some { num := 1, den := 1 } tagged=Steward.GrainTag.TaggedResult.converted { num := 1, den := 1 } (Steward.GrainTag.OsmoticTag.osmoticAmount) "osm"
PASS | osmol composed osmol/L->osm/L | some { num := 1000, den := 1000 }
PASS | [car_m] single [car_m]->g | some { num := 1000, den := 5000 }
PASS | [car_m] composed with [car_Au] (never-merge fence, mass intact) | [car_m]/[car_Au]->1=none [car_Au]/[car_m]->1=none [car_m]->g=some { num := 1000, den := 5000 }
--- T5 neighbor: 10/10 pass (Bool as encoded; reason-attribution judged separately in report)
=== T6 scorer declaration denominator 4 ===
PASS | [k] scorer stale | steward factor=some { num := 1380649, den := 100000000000000000000000000000 } =1.380649e-23 essence; scorer stale 1.380658e-23
PASS | [G] scorer stale | steward factor=some { num := 66743, den := 1000000000000000 } =6.67430e-11 essence; scorer stale 6.67259e-11
PASS | ph scorer inverted | steward ph->lx=some { num := 10000, den := 1 } =10000 essence; scorer inverted 0.0001
PASS | [LPF] scorer drops 100 | steward [LPF]->1=some { num := 100, den := 1 } factor=some { num := 100, den := 1 } =100 essence; scorer drops 100
--- T6 scorer declaration: 4/4 pass (Bool as encoded; reason-attribution judged separately in report)
TOTAL Bool-encoded: 68/70

```

## Appendix B — scratch measurement code verbatim (/tmp/belt4/measure.lean)

```lean
import Steward.GrainTag
open Steward.Measure Steward.PiFactor Steward.GrainTag

def ce (a b : Exact) : Bool := decide (a.crossEq b)
def optCe (o : Option Exact) (b : Exact) : Bool :=
  match o with | some a => ce a b | none => false
def isNoneE (o : Option Exact) : Bool := o.isNone
def refusedD (r : DoseResult) : Bool := r.tag.isNone
def refusedT {T : Type} (r : TaggedResult T) : Bool := r.tag.isNone

-- T1 pi roundtrip: forward factor f to target; back = f/f; reconstruct = (f/f)*f
def piRow (code : String) : String × Bool × String :=
  match lookupPi code with
  | none => (code, false, "lookupPi = none")
  | some u =>
    let back := PiFactor.div u.factor u.factor
    let recon := back.bind (fun b => PiFactor.mul b u.factor)
    let ok := u.factor.inScope &&
      (match back with | some b => ce b.coeff ⟨1,1⟩ && b.k == 0 | none => false) &&
      (match recon with | some r => ce r.coeff u.factor.coeff && r.k == u.factor.k | none => false)
    (code, ok, s!"target={u.target} factor=({u.factor.coeff.num}/{u.factor.coeff.den})pi^{u.factor.k} back={repr back} recon={repr recon}")

def mercRow (code : String) : String × Bool × String :=
  match mercuryFamilyCarriedExact.find? (fun c => c.code = code) with
  | none => (code, false, "no carried record")
  | some c =>
    let fwd := convertValue ⟨1,1⟩ code c.siUnit
    let back := convertValue c.essenceValue c.siUnit code
    let ok := optCe fwd c.essenceValue && optCe back ⟨1,1⟩ &&
      ce (c.essenceValue.add c.difference) c.exactValue && !(ce c.difference Exact.zero)
    (code, ok, s!"fwd 1 {code}->{c.siUnit}={repr fwd} back essence->{code}={repr back} essence={c.essenceValue.num}/{c.essenceValue.den} exact={c.exactValue.num}/{c.exactValue.den} diff={c.difference.num}/{c.difference.den} si={c.siUnit}")

def doseRow (code canon : String) : String × Bool × String :=
  match toCanonical ⟨1,1⟩ code with
  | none => (code, false, "toCanonical none")
  | some (v, t, unit) =>
    let back := convertDose v canon code
    let ok := unit = "J/kg" && (match back with
      | .converted bv bt _ => ce bv ⟨1,1⟩ && bt == t | .refused _ => false)
    (code, ok, s!"canonical=({v.num}/{v.den},{t.name},{unit}) back {canon}->{code}={repr back}")

def angleRow (code : String) : String × Bool × String :=
  match lookupAngle code, toCanonicalAngle ⟨1,1⟩ code with
  | some u, some (f, t, canon) =>
    let back := PiFactor.div f u.factor
    let ok := t == u.tag && (match back with
      | some b => ce b.coeff ⟨1,1⟩ && b.k == 0 | none => false)
    (code, ok, s!"canonical=(({f.coeff.num}/{f.coeff.den})pi^{f.k},{t.name},{canon}) factor=({u.factor.coeff.num}/{u.factor.coeff.den})pi^{u.factor.k} back={repr back}")
  | _, _ => (code, false, "lookup/toCanonicalAngle none")

def singRow {T : Type} [BEq T] (table : List (TaggedUnit T)) (code : String)
    (tagName : T -> String) : String × Bool × String :=
  match lookupTagged table code, toCanonicalTagged table ⟨1,1⟩ code with
  | some u, some (v, t, canon) =>
    let back := v.div u.factor
    let ok := (t == u.tag) && ce back ⟨1,1⟩
    (code, ok, s!"canonical=({v.num}/{v.den},{tagName t},{canon}) factor={u.factor.num}/{u.factor.den} essenceTarget={u.essenceTarget} back={back.num}/{back.den}")
  | _, _ => (code, false, "lookup/toCanonicalTagged none")

def t1 : List (String × Bool × String) :=
  ["[pi]","deg","Oe","Gb","Lmb","[cml_i]","circ"].map piRow ++
  ["m[Hg]","mm[Hg]","[in_i'Hg]","[PRU]","[wood'U]"].map mercRow ++
  [doseRow "Gy" "Gy", doseRow "RAD" "Gy", doseRow "Sv" "Sv", doseRow "REM" "Sv",
   angleRow "sr", angleRow "lm", angleRow "sph",
   singRow activityTable "Bq" ActivityTag.name,
   singRow osmoticTable "osm" OsmoticTag.name,
   singRow goldTable "[car_Au]" GoldTag.name,
   singRow infoTable "bit" InfoTag.name]

def t2 : List (String × Bool × String) := [
  ("sph->sr", (match toCanonicalAngle ⟨1,1⟩ "sph" with
     | some (f,t,c) => ce f.coeff ⟨4,1⟩ && f.k == 1 && t.name = "solid-angle" && c = "sr" | none => false),
   s!"{repr (toCanonicalAngle ⟨1,1⟩ "sph")}"),
  ("sph->rad2 fence", refusedD (collapseAngle "sph" "rad2") && isNoneE (convertValue ⟨1,1⟩ "sph" "rad2"),
   s!"{repr (collapseAngle "sph" "rad2")} rational={repr (convertValue ⟨1,1⟩ "sph" "rad2")}"),
  ("lm->cd.sr", (match toCanonicalAngle ⟨1,1⟩ "lm" with
     | some (f,t,c) => ce f.coeff ⟨1,1⟩ && f.k == 0 && t.name = "solid-angle" && c = "cd.sr" | none => false),
   s!"{repr (toCanonicalAngle ⟨1,1⟩ "lm")} rational lm->cd.sr={repr (convertValue ⟨1,1⟩ "lm" "cd.sr")}"),
  ("lx->lm/m2 (+ph->lx=10000 protection)", optCe (convertValue ⟨1,1⟩ "lx" "lm/m2") ⟨1,1⟩ &&
     optCe (convertValue ⟨1,1⟩ "ph" "lx") ⟨10000,1⟩,
   s!"lx->lm/m2={repr (convertValue ⟨1,1⟩ "lx" "lm/m2")} ph->lx={repr (convertValue ⟨1,1⟩ "ph" "lx")}"),
  ("deg->rad", (match lookupPi "deg" with
     | some u => u.target = "rad" && ce u.factor.coeff ⟨1,180⟩ && u.factor.k == 1 | none => false),
   s!"{repr (lookupPi "deg")}"),
  ("circ->rad", (match lookupPi "circ" with
     | some u => u.target = "rad" && ce u.factor.coeff ⟨2,1⟩ && u.factor.k == 1 | none => false),
   s!"{repr (lookupPi "circ")}"),
  ("sr->rad2 fence", refusedD (collapseAngle "sr" "rad2") && isNoneE (convertValue ⟨1,1⟩ "sr" "rad2"),
   s!"{repr (collapseAngle "sr" "rad2")} rational={repr (convertValue ⟨1,1⟩ "sr" "rad2")}"),
  ("[pi] x sph-factor mul/div cancel",
   (match PiFactor.div ⟨⟨4,1⟩,1⟩ ⟨⟨1,1⟩,1⟩, PiFactor.mul ⟨⟨4,1⟩,1⟩ ⟨⟨1,1⟩,1⟩ with
    | some d, some m => ce d.coeff ⟨4,1⟩ && d.k == 0 && ce m.coeff ⟨4,1⟩ && m.k == 2 &&
        (match PiFactor.div m ⟨⟨1,1⟩,1⟩ with | some r => ce r.coeff ⟨4,1⟩ && r.k == 1 | none => false) &&
        (match PiFactor.toRational d with | some r => ce r ⟨4,1⟩ | none => false)
    | _, _ => false),
   s!"sphFactor/[pi]={repr (PiFactor.div ⟨⟨4,1⟩,1⟩ ⟨⟨1,1⟩,1⟩)} sphFactor*[pi]={repr (PiFactor.mul ⟨⟨4,1⟩,1⟩ ⟨⟨1,1⟩,1⟩)} note: PiFactor has no tag field")
]

-- T3: Bool = tagged refused AND rational none. Reason-attribution judged in report from verbatim.
def doseCross (a b : String) : String × Bool × String :=
  (s!"{a}->{b}", refusedD (convertDose ⟨1,1⟩ a b) && isNoneE (convertValue ⟨1,1⟩ a b),
   s!"{repr (convertDose ⟨1,1⟩ a b)} rational={repr (convertValue ⟨1,1⟩ a b)}")

def t3 : List (String × Bool × String) :=
  [doseCross "Gy" "Sv", doseCross "Gy" "REM", doseCross "RAD" "Sv", doseCross "RAD" "REM",
   doseCross "Sv" "Gy", doseCross "Sv" "RAD", doseCross "REM" "Gy", doseCross "REM" "RAD",
   ("[car_Au]->[car_m]", refusedT (convertTagged "gold-fineness" goldTable ⟨1,1⟩ "[car_Au]" "[car_m]") &&
      isNoneE (convertValue ⟨1,1⟩ "[car_Au]" "[car_m]"),
    s!"{repr (convertTagged "gold-fineness" goldTable ⟨1,1⟩ "[car_Au]" "[car_m]")} rational={repr (convertValue ⟨1,1⟩ "[car_Au]" "[car_m]")}"),
   ("[car_m]->[car_Au]", refusedT (convertTagged "gold-fineness" goldTable ⟨1,1⟩ "[car_m]" "[car_Au]") &&
      isNoneE (convertValue ⟨1,1⟩ "[car_m]" "[car_Au]"),
    s!"{repr (convertTagged "gold-fineness" goldTable ⟨1,1⟩ "[car_m]" "[car_Au]")} rational={repr (convertValue ⟨1,1⟩ "[car_m]" "[car_Au]")}"),
   ("bit->1", refusedT (convertTagged "information" infoTable ⟨1,1⟩ "bit" "1") &&
      isNoneE (convertValue ⟨1,1⟩ "bit" "1"),
    s!"{repr (convertTagged "information" infoTable ⟨1,1⟩ "bit" "1")} rational={repr (convertValue ⟨1,1⟩ "bit" "1")}"),
   ("1->bit", refusedT (convertTagged "information" infoTable ⟨1,1⟩ "1" "bit") &&
      isNoneE (convertValue ⟨1,1⟩ "1" "bit"),
    s!"{repr (convertTagged "information" infoTable ⟨1,1⟩ "1" "bit")} rational={repr (convertValue ⟨1,1⟩ "1" "bit")}"),
   ("Bq->Hz", refusedT (convertTagged "activity" activityTable ⟨1,1⟩ "Bq" "Hz") &&
      isNoneE (convertValue ⟨1,1⟩ "Bq" "Hz"),
    s!"{repr (convertTagged "activity" activityTable ⟨1,1⟩ "Bq" "Hz")} rational={repr (convertValue ⟨1,1⟩ "Bq" "Hz")}"),
   ("Hz->Bq", refusedT (convertTagged "activity" activityTable ⟨1,1⟩ "Hz" "Bq") &&
      isNoneE (convertValue ⟨1,1⟩ "Hz" "Bq"),
    s!"{repr (convertTagged "activity" activityTable ⟨1,1⟩ "Hz" "Bq")} rational={repr (convertValue ⟨1,1⟩ "Hz" "Bq")}"),
   ("osm->mol", refusedT (convertTagged "osmotic-amount" osmoticTable ⟨1,1⟩ "osm" "mol") &&
      isNoneE (convertValue ⟨1,1⟩ "osm" "mol"),
    s!"{repr (convertTagged "osmotic-amount" osmoticTable ⟨1,1⟩ "osm" "mol")} rational={repr (convertValue ⟨1,1⟩ "osm" "mol")}"),
   ("mol->osm", refusedT (convertTagged "osmotic-amount" osmoticTable ⟨1,1⟩ "mol" "osm") &&
      isNoneE (convertValue ⟨1,1⟩ "mol" "osm"),
    s!"{repr (convertTagged "osmotic-amount" osmoticTable ⟨1,1⟩ "mol" "osm")} rational={repr (convertValue ⟨1,1⟩ "mol" "osm")}"),
   ("sr->rad2", refusedD (collapseAngle "sr" "rad2") && isNoneE (convertValue ⟨1,1⟩ "sr" "rad2"),
    s!"{repr (collapseAngle "sr" "rad2")} rational={repr (convertValue ⟨1,1⟩ "sr" "rad2")}"),
   ("rad2->sr", refusedD (collapseAngle "rad2" "sr") && isNoneE (convertValue ⟨1,1⟩ "rad2" "sr"),
    s!"{repr (collapseAngle "rad2" "sr")} rational={repr (convertValue ⟨1,1⟩ "rad2" "sr")}"),
   ("lm->cd", refusedD (collapseAngle "lm" "cd") && isNoneE (convertValue ⟨1,1⟩ "lm" "cd"),
    s!"{repr (collapseAngle "lm" "cd")} rational={repr (convertValue ⟨1,1⟩ "lm" "cd")}"),
   ("cd->lm", refusedD (collapseAngle "cd" "lm") && isNoneE (convertValue ⟨1,1⟩ "cd" "lm"),
    s!"{repr (collapseAngle "cd" "lm")} rational={repr (convertValue ⟨1,1⟩ "cd" "lm")}")
  ]

def mercDep (code target : String) (expected : Exact) : String × Bool × String :=
  match mercuryFamilyCarriedExact.find? (fun c => c.code = code) with
  | none => (code, false, "no carried record")
  | some c =>
    let dep := convertValue ⟨1,1⟩ code target
    let ok := optCe dep expected && optCe (convertValue ⟨1,1⟩ code c.siUnit) c.essenceValue &&
      ce (c.essenceValue.add c.difference) c.exactValue && !(ce c.difference Exact.zero)
    (s!"{code} at {target}", ok,
     s!"dependent 1 {code}->{target}={repr dep} essence={c.essenceValue.num}/{c.essenceValue.den} {c.siUnit} exactBeside={c.exactValue.num}/{c.exactValue.den} diff={c.difference.num}/{c.difference.den} note={c.note}")

def t4 : List (String × Bool × String) := [
  mercDep "m[Hg]" "kPa" ⟨133322,1000⟩,
  mercDep "mm[Hg]" "m[Hg]" ⟨1,1000⟩,
  mercDep "[in_i'Hg]" "m[Hg].[in_i]/m" ⟨1,1⟩,
  mercDep "[PRU]" "mm[Hg].s/ml" ⟨1,1⟩,
  mercDep "[wood'U]" "mm[Hg].min/L" ⟨1,1⟩
]

def t5 : List (String × Bool × String) := [
  ("lx single lx->lm/m2", optCe (convertValue ⟨1,1⟩ "lx" "lm/m2") ⟨1,1⟩,
   s!"{repr (convertValue ⟨1,1⟩ "lx" "lm/m2")}"),
  ("lx composed lm/m2->lx", optCe (convertValue ⟨1,1⟩ "lm/m2" "lx") ⟨1,1⟩,
   s!"{repr (convertValue ⟨1,1⟩ "lm/m2" "lx")} extra(not counted) lx->cd.sr/m2={repr (convertValue ⟨1,1⟩ "lx" "cd.sr/m2")}"),
  ("Ci single Ci->Bq", optCe (convertValue ⟨1,1⟩ "Ci" "Bq") ⟨37000000000,1⟩,
   s!"rational={repr (convertValue ⟨1,1⟩ "Ci" "Bq")} tagged={repr (convertTagged "activity" activityTable ⟨1,1⟩ "Ci" "Bq")}"),
  ("Ci composed Ci/s->Bq/s", optCe (convertValue ⟨1,1⟩ "Ci/s" "Bq/s") ⟨37000000000,1⟩,
   s!"{repr (convertValue ⟨1,1⟩ "Ci/s" "Bq/s")}"),
  ("By single By->bit", optCe (convertValue ⟨1,1⟩ "By" "bit") ⟨8,1⟩,
   s!"rational={repr (convertValue ⟨1,1⟩ "By" "bit")} tagged={repr (convertTagged "information" infoTable ⟨1,1⟩ "By" "bit")}"),
  ("By composed By/s->bit/s", optCe (convertValue ⟨1,1⟩ "By/s" "bit/s") ⟨8,1⟩,
   s!"{repr (convertValue ⟨1,1⟩ "By/s" "bit/s")}"),
  ("osmol single osmol->osm", optCe (convertValue ⟨1,1⟩ "osmol" "osm") ⟨1,1⟩,
   s!"rational={repr (convertValue ⟨1,1⟩ "osmol" "osm")} tagged={repr (convertTagged "osmotic-amount" osmoticTable ⟨1,1⟩ "osmol" "osm")}"),
  ("osmol composed osmol/L->osm/L", optCe (convertValue ⟨1,1⟩ "osmol/L" "osm/L") ⟨1,1⟩,
   s!"{repr (convertValue ⟨1,1⟩ "osmol/L" "osm/L")}"),
  ("[car_m] single [car_m]->g", optCe (convertValue ⟨1,1⟩ "[car_m]" "g") ⟨1,5⟩,
   s!"{repr (convertValue ⟨1,1⟩ "[car_m]" "g")}"),
  ("[car_m] composed with [car_Au] (never-merge fence, mass intact)",
   isNoneE (convertValue ⟨1,1⟩ "[car_m]/[car_Au]" "1") &&
   isNoneE (convertValue ⟨1,1⟩ "[car_Au]/[car_m]" "1") &&
   optCe (convertValue ⟨1,1⟩ "[car_m]" "g") ⟨1,5⟩,
   s!"[car_m]/[car_Au]->1={repr (convertValue ⟨1,1⟩ "[car_m]/[car_Au]" "1")} [car_Au]/[car_m]->1={repr (convertValue ⟨1,1⟩ "[car_Au]/[car_m]" "1")} [car_m]->g={repr (convertValue ⟨1,1⟩ "[car_m]" "g")}")
]

def t6 : List (String × Bool × String) := [
  ("[k] scorer stale", (match (lookupExact "[k]").map (fun u => u.factor) with
     | some f => ce f ⟨1380649, 100000000000000000000000000000⟩ &&
         !(ce f ⟨1380658, 100000000000000000000000000000⟩) | none => false),
   s!"steward factor={repr ((lookupExact "[k]").map (fun u => u.factor))} =1.380649e-23 essence; scorer stale 1.380658e-23"),
  ("[G] scorer stale", (match (lookupExact "[G]").map (fun u => u.factor) with
     | some f => ce f ⟨66743, 1000000000000000⟩ &&
         !(ce f ⟨667259, 10000000000000000⟩) | none => false),
   s!"steward factor={repr ((lookupExact "[G]").map (fun u => u.factor))} =6.67430e-11 essence; scorer stale 6.67259e-11"),
  ("ph scorer inverted", optCe (convertValue ⟨1,1⟩ "ph" "lx") ⟨10000,1⟩ &&
     !(optCe (convertValue ⟨1,1⟩ "ph" "lx") ⟨1,10000⟩),
   s!"steward ph->lx={repr (convertValue ⟨1,1⟩ "ph" "lx")} =10000 essence; scorer inverted 0.0001"),
  ("[LPF] scorer drops 100", optCe (convertValue ⟨1,1⟩ "[LPF]" "1") ⟨100,1⟩,
   s!"steward [LPF]->1={repr (convertValue ⟨1,1⟩ "[LPF]" "1")} factor={repr ((lookupExact "[LPF]").map (fun u => u.factor))} =100 essence; scorer drops 100")
]

def printTerr (name : String) (rows : List (String × Bool × String)) : IO Unit := do
  IO.println s!"=== {name} denominator {rows.length} ==="
  for (label, ok, ev) in rows do
    IO.println s!"{if ok then "PASS" else "FAIL"} | {label} | {ev}"
  let p := (rows.filter (fun r => r.2.1)).length
  IO.println s!"--- {name}: {p}/{rows.length} pass (Bool as encoded; reason-attribution judged separately in report)"

def main : IO Unit := do
  printTerr "T1 roundtrip" t1
  printTerr "T2 pi+grain" t2
  printTerr "T3 cross-tag" t3
  printTerr "T4 mercury propagation" t4
  printTerr "T5 neighbor" t5
  printTerr "T6 scorer declaration" t6
  let all := t1 ++ t2 ++ t3 ++ t4 ++ t5 ++ t6
  IO.println s!"TOTAL Bool-encoded: {(all.filter (fun r => r.2.1)).length}/{all.length}"

```
