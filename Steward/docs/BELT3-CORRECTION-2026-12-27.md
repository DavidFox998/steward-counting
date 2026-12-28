# Belt3 correction — 2026-12-27

Belt test 3 failed frozen: **197/236 = 83.5% < 90%**
(preregistration frozen 2026-12-27 17:11 PST, SHA-256
`2e8de736b136694c81cb4303d5412528b4a734ce6181040556d1758ad224f29e`;
ledger `INTERIM-BELT-S14-2026-12-27.md`, steward-counting
`29653842`). This correction classifies all 39 disagreements,
fixes only the genuine incomplete placeholders, keeps every
grain fence that is design, and re-runs the frozen test
exactly (same pairs, same ucum-lhc answers, same 1e-6 grain,
same ≥90% bar). No threshold move, no exclusion, no re-fit.

## Classification of all 39 disagreements

### A. Genuine incomplete placeholder — fixed (18 of 36 refused)

Direct: equiv fences with placeholder factor 1 (or a correct
factor behind a fence with no quantity-kind reason) made
linear with exact decimal factors (essence/CODATA values as
`Exact` rationals, no floats):

- `pc` = 3.085678e16 m (essence value; pc is not irrational
  at the declared grain — the essence itself states a decimal)
- `[c]` = 299792458 m/s, `[h]` = 6.62607015e-34 J.s,
  `[k]` = 1.380649e-23 J/K, `[eps_0]` = 8.8541878188e-12 F/m,
  `[mu_0]` = 1.25663706127e-6 N/A2, `[e]` = 1.602176634e-19 C,
  `[m_e]` = 9.1093837139e-31 kg, `[m_p]` = 1.67262192595e-27 kg,
  `[G]` = 6.67430e-11 m3.kg-1.s-2, `[g]` = 9.80665 m/s2
- `u` linear, factor unchanged; `R` linear, factor unchanged
  (2.58e-4 C/kg); `[Ch]` linear, factor unchanged (1/3000 m,
  a plain length)
- `ly` added as a declared alias of `[ly]`, same factor
  9460730472580800 m. (Essence code is `[ly]`; the belt pair
  is `[ly] -> [c].a_j`. The alias is an addition, declared.)

Indirect, no code change of their own — refused only because
their definition target contained a placeholder fence, now
linear: `eV -> [e].V`, `[ly] -> [c].a_j`, `gf -> g.[g]`,
`[lbf_av] -> [lb_av].[g]`.

14 direct + 4 indirect = 18.

### B. Grain fence by design — kept, not unfenced (18 of 36 refused)

- `[pi]` family, pi irrational in exact rationals: `[pi]`,
  `deg`, `circ`, `sph`, `Oe`, `Gb`, `Lmb`, `[cml_i]`
  (circular mil is pi/4 mil2). `deg`/`circ` keep the angle
  family fence (deg/gon exact within family; no pi socket).
- Derived-SI quantity kinds whose dimension alone erases the
  kind: `sr`, `lm` (lm itself is linear; `lm -> cd.sr` is
  refused through `sr`), `Bq`, `Gy`, `Sv`.
- Count/kind fences: `osm` (osmotic particles, never silently
  mol), `bit` (information), `[car_Au]` (gold fineness /24).
- `RAD`, `REM`: see ruling below.

8 + 5 + 3 + 2 = 18. A + B = 36 refused, all named.

### C. FACTOR rows — scorer/rounding, not Steward errors (3)

- `ph -> lx`: Steward 10000 matches essence `1e4 lx`;
  ucum-lhc inverts. Counted against Steward, as frozen.
- `[LPF] -> 1`: Steward 100 matches essence; ucum-lhc 1.
  Counted against Steward, as frozen.
- `m[Hg] -> kPa`: Steward exact 133.322387415 vs essence/
  ucum-lhc rounded 133.322; relative 2.9e-6, outside the
  frozen ppm grain. Counted against Steward, as frozen.

## RAD ruling (kept fenced)

`RAD` stays a Gy-family equivalent (factor 1/100), `REM`
stays Sv-family. Absorbed dose is a grain kind like Gy/Sv,
not a plain energy/mass. Linearising RAD would only add
`RAD -> erg/g` / `J/kg` conversions: `RAD -> Gy` would stay
blocked (Gy is fenced), `REM -> RAD` would stay blocked
(REM is Sv-family), and `RAD -> Sv` stays blocked either
way. The gain would be one belt pair bought by erasing the
dose grain — not justified. Reprice condition: a declared
dose-grain design that admits RAD/REM inside the Gy/Sv
families on stated terms, ruled separately, never silently.

## mEq fence — separate ruling, not changed here

The `eq`/`Eq` family fence (mEq/L converts to eq/L, never
silently to mmol/L — species charge is not in the unit) was
not a belt3 disagreement (`eq -> mol` was refused by
ucum-lhc itself, unscored) and is **not changed** by this
correction. Belt 1 named ucum-lhc's mEq laxness; whether
Steward's fence stands is a separate ruling for David/
Talitha, not a belt3 repair. `osm` likewise stands (B above).

## Re-run, frozen test exactly

Same `pairs.json` (SHA-256 `93720fd8…`) and same frozen
`lhc.json` (SHA-256 `3241e366…`) as the failed run;
`BeltTest3.lean` regenerated from pairs and byte-identical
to the frozen file; `convertValue ⟨1,1⟩ A B` re-run against
the corrected tree, scored by the same script at the same
1e-6 grain and ≥90% bar:

**213/236 = 90.25% ≥ 0.90 → PASS** (was 197/236 = 83.5%
FAIL). Gain +16 agree: all 18 genuine refusals in A now
answer; 16 agree within grain, and 2 answer with current
CODATA values that differ from the scorer's older essence
constants beyond the frozen 1e-6 grain, counted against
Steward as FACTOR, named:

- `[k] -> J/K`: Steward 1.380649e-23 (exact SI) vs
  ucum-lhc 1.380658e-23; relative 6.5e-6.
- `[G] -> m3.kg-1.s-2`: Steward 6.67430e-11 vs ucum-lhc
  6.67259e-11; relative 2.6e-4.

Remaining disagreements 23, all named: REFUSED 18 (exactly
the B grain fences: `[pi] sr lm Bq Gy Sv deg Oe Gb Lmb RAD
REM [cml_i] osm circ sph [car_Au] bit`), FACTOR 5 (`[k]`,
`[G]` above, plus the original `ph`, `[LPF]`, `m[Hg]` in C).
Secondary splits: isMetric 58/74, non-metric 155/162;
ucum-lhc-refused still 77, unscored. The pass is close
(213 vs the 212.4 the bar requires) and is printed that
way: it rests on not unfencing B and on carrying current
constants where the scorer carries older ones.

## What changed in code

- `Steward/Steward/Measure.lean`: the 14 direct atoms above
  equiv -> lin with exact factors; `ly` alias added
  (unitTable 330 -> 331 entries); tranche-3 comment updated
  (pc/constants no longer "irrational or kind-bound");
  RAD ruling comment at the entry. No grain fence removed.
- `Steward/examples/UCUMCompound.lean`: atom-count comments
  330 -> 331.
- No theorem statement changed; audit count and StewardBench
  unchanged (`lake build` clean 43/43 (pre-existing linter warnings only), `lake env lean Audit.lean` 583 lines, zero `sorryAx`, no sorry/axiom/native_decide introduced; StewardBench 85/340 unchanged). Dated docs that describe the
  old fences (e.g. `UCUM-MEASUREMENT-2026-12-21.md`) are
  history and are not rewritten; this ledger supersedes them
  on these atoms.

## Limits, printed

- The re-run is the same frozen denominator (313 essence
  definition pairs, 236 scorer-admitted); it is a
  transcription/fence audit against ucum-lhc, not wild
  traffic, not prefixes/compounds beyond definition targets,
  affine still unscored (scorer refuses every special).
- CODATA/essence decimal factors are exact rationals of the
  stated decimals; where the scorer's older essence constant
  differs from the current value beyond 1e-6, Steward pays
  under the frozen grain (named in the re-run above).
- A pass here does not un-fence B: those 18 refusals are the
  declared grain design, and they remain refusals.
