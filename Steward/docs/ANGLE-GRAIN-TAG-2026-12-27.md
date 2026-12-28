# Angle/light grain-tag layer — 2026-12-27

David lock: named-tag layer, family-by-family, angle/light
only, after dose landed exactly as declared (steward-counting
`b818f997`, audit 619, internal 225/236, external 214/236).

## Declaration as locked

- `sr` solid-angle root — the tag itself, never collapsed
  to dimensionless 1 or `rad2`. Factor 1·pi^0, essence
  1 × rad2.
- `lm` inherits solid-angle via cd·sr. Factor 1·pi^0 × cd,
  essence 1 × cd.sr. Rational factor/dimension byte-identical
  in Measure (`lin "lm" dimJ` factor 1 untouched); tag beside
  it, not inside it — protection for `lx = lm/m2`, sole
  passing dependent, flip risk named in advance.
- `sph` inherits solid-angle with 4·pi^1 exact from the
  symbolic pi layer (k ∈ [-2,2], no rounding, no rational
  collapse), essence 4 × [pi].sr.
- Collapse of sr to 1/rad2 or lm to cd alone fenced, reason
  printed by name. Singletons, scorer faults, dose untouched.
- Expected: internal 225 → 228/236, external 214 unchanged,
  pi-pattern (scorer collapses grain). Remaining internal
  fails 8 = singletons 4 + scorer faults 4.
- Wrong-if frozen: sr collapse; lm collapse to cd; sph pi
  regress; lx flip; any previous 225 regress; singletons or
  scorer touched; new dependent treated without ruling;
  tag dropped. If lx flips, stop and print, no silent repair.

Closure: only `lm -> cd.sr`, `lx -> lm/m2`, `sph -> [pi].sr`
name the family in the 313 essence pairs; lx sole passing
dependent. No new dependent found.

## Built

`Steward/Steward/GrainTag.lean` extended (Measure untouched):
`AngleTag.solidAngle` (name `solid-angle`), `angleTable`
exactly three units with tag, inheritance, canonical,
exact rational × pi^k factor, essence target;
`toCanonicalAngle` carries tag beside exact factor;
`collapseAngle` refuses by name. Theorems: table three;
tags/factors per unit; essence rows tagged (sr 1 sr, lm
1 cd.sr, sph 4pi sr); sph pi exact in-scope no rational
collapse; collapse refused named; lm byte-identical and
lx protected (`lx -> lm/m2` = 1, `ph -> lx` = 10000);
rational layer unchanged (sr/lm/sph and singleton fences
refuse as before); non-angle codes refused.
Audit +9 (619 → 628), zero sorryAx. StewardBench +1 task
`angle-grain-tag-no-collapse` (89 tasks, max 356).
Build clean, pre-existing linter warnings only. No
sorry/axiom/`:= True`/`native_decide` introduced.

## Scores, passes beside fails

Frozen BeltTest3 re-run against this tree: lean output
byte-identical to the dose run — external frozen scorer
**214/236 PASS unchanged**, lx row intact (1,1), no row
moved. Internal exactness **228/236** (225 + sr, lm, sph
exact in tagged layer), 8 fail: singletons Bq, osm,
[car_Au], bit; scorer faults [k], [G], ph, [LPF].
No blending.

Wrong-if verdict: not wrong on any frozen condition.
