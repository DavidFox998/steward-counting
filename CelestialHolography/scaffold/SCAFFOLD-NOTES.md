# Tier-1 celestial holography scaffold — notes (B1 + B2)

Built 2027-01-01. Workdir: `~/workspace/celestial-holography-2027-01-01/scaffold/`.
Nothing was sent, minted, or published. Nothing outside this workdir was modified.

## Project setup

- `lean-toolchain`: `leanprover/lean4:v4.15.0`
- `lakefile.lean`: Lake DSL package `celestial-holography`, default target
  `lean_lib CelestialHolography`, requiring Mathlib from
  `https://github.com/leanprover-community/mathlib4` at tag `v4.15.0`.
- Pinned Mathlib revision actually resolved (from `lake-manifest.json`):
  `9837ca9d65d9de6fad1ef4381750ca688774e608` (`git describe` on the pinned
  tree: `v4.15.0`).
- Prebuilt oleans were fetched with `lake exe cache get` (Mathlib was **not**
  compiled from source): download reported `5826 file(s) … (100% success)`,
  `Completed successfully!`, exit `0`.
- Imports are deliberately narrow (no `import Mathlib`): each file imports
  only the modules listed at its head.
- Layout:
  - `CelestialHolography.lean` — root, imports both bricks.
  - `CelestialHolography/Sphere.lean` — B1, 187 lines.
  - `CelestialHolography/Dictionary.lean` — B2, 103 lines.
  - `Audit.lean` — not part of the library target; the `#print axioms`
    audit file, run with `lake env lean Audit.lean`.
  - `.lake/` — built artefacts, including the pinned Mathlib checkout.

Reference text for the physics: Pasterski, *Lectures on Celestial
Amplitudes* (arXiv:2108.04801) — her SAGEX lectures on celestial
holography. (The coordinator's brief cited arXiv:2109.00978; that ID is
an unrelated cs.CV paper. Corrected here, 2027-01-01.)
Section/equation pointers below are given
at the level of the lectures' topics (celestial sphere and stereographic
coordinates; `SL(2, ℂ)` action; celestial amplitudes as Mellin transforms;
conformal primary wavefunctions). No specific equation numbers are claimed:
they were not re-verified against the PDF in this pass, and inventing them
would be worse than omitting them.

## B1 — `CelestialHolography/Sphere.lean`

### Definitions

| Name | What it is / encodes |
|---|---|
| `CelestialSphere` | `abbrev … := OnePoint ℂ`. The celestial sphere = Riemann sphere `ℂ ∪ {∞}`. Mathlib v4.15.0 has **no** `RiemannSphere` type (see Gaps), so the brief's fallback is used: the one-point compactification of `ℂ`. |
| `celestialInfinity` | `OnePoint.infty`, the point at infinity (north pole under stereographic projection). |
| `celestialFinite (z : ℂ)` | The coercion `(z : OnePoint ℂ)`, a finite point of the sphere. |
| `southPole` | `![0, 0, -1] : Fin 3 → ℝ`. |
| `northPole` | `![0, 0, 1] : Fin 3 → ℝ`. |
| `OnUnitSphere (p : Fin 3 → ℝ)` | Predicate `p 0 ^ 2 + p 1 ^ 2 + p 2 ^ 2 = 1`. |
| `stereoProj (p : Fin 3 → ℝ) : ℂ` | Stereographic projection `(x, y, z) ↦ ⟨x / (1 - z), y / (1 - z)⟩`, i.e. `(x + i y) / (1 - z)`. Written for all of `ℝ³`; its geometric content is for `OnUnitSphere p` with `p 2 ≠ 1`. |
| `stereoInv (w : ℂ) : Fin 3 → ℝ` | Inverse stereographic projection `![2 Re w / (1 + ‖w‖²), 2 Im w / (1 + ‖w‖²), (‖w‖² - 1) / (1 + ‖w‖²)]`, with `‖w‖² = Complex.normSq w`. |
| `mobiusApply (M : Matrix (Fin 2) (Fin 2) ℂ) (z : CelestialSphere)` | Möbius action by cases via `OnePoint.elim`: at `∞`, `∞` if `M 1 0 = 0` else `↑(M 0 0 / M 1 0)`; at finite `w`, `∞` if `M 1 0 * w + M 1 1 = 0` else `↑((M 0 0 * w + M 0 1) / (M 1 0 * w + M 1 1))`. I.e. `z ↦ (a z + b) / (c z + d)`, pole ↦ `∞`, `∞ ↦ a / c`. Defined for **every** `2 × 2` matrix; invertibility is a hypothesis for the action *laws*, not for the definition. |
| `sl2Apply (M : SL(2, ℂ)) (z)` | `mobiusApply (M : Matrix (Fin 2) (Fin 2) ℂ) z` — the `SL(2, ℂ)` action, the double cover of the Lorentz action on the celestial sphere in the lectures. `SL(2, ℂ)` is Mathlib's `Matrix.SpecialLinearGroup (Fin 2) ℂ`. |
| `MobiusCompositionSocket` | Socket structure (see Sockets). |

### Proved theorems (all axiom-audited, see Gate)

| Theorem | Statement (short) |
|---|---|
| `stereoProj_southPole` | `stereoProj southPole = 0` |
| `stereoInv_zero` | `stereoInv 0 = southPole` |
| `stereoProj_stereoInv` | `∀ w, stereoProj (stereoInv w) = w` — full round trip, no hypotheses |
| `stereoInv_onUnitSphere` | `∀ w, (stereoInv w 0)^2 + (stereoInv w 1)^2 + (stereoInv w 2)^2 = 1` |
| `stereoInv_stereoProj` | `OnUnitSphere p → p 2 ≠ 1 → stereoInv (stereoProj p) = p` — the other round trip, on its natural domain |
| `mobiusApply_infty` | The `∞` case of `mobiusApply`, by `rfl` |
| `mobiusApply_finite` | The finite case of `mobiusApply`, by `rfl` |
| `mobiusApply_one` | `mobiusApply 1 z = z` — identity-matrix law, by cases on `z` (`OnePoint.rec`) |
| `sl2Apply_one` | `sl2Apply 1 z = z` |

## B2 — `CelestialHolography/Dictionary.lean`

### Definitions

| Name | What it is / encodes |
|---|---|
| `Momentum` | Structure with fields `energy : ℝ` (the brief's `ω`) and `z : ℂ` (celestial coordinate). A null momentum is parametrized by these two data in the lectures: direction `q(z)`, magnitude `ω`. |
| `nullDirection (z : ℂ) : Fin 4 → ℝ` | `![1 + Complex.normSq z, 2 * z.re, 2 * z.im, 1 - Complex.normSq z]` — the standard null vector `q(z) = (1 + |z|², z + z̄, -i (z - z̄), 1 - |z|²)` in real components, exactly as prescribed in the brief (`z + z̄ = 2 Re z`, `-i (z - z̄) = 2 Im z`). |
| `minkowskiDot (x y : Fin 4 → ℝ) : ℝ` | `x 0 * y 0 - x 1 * y 1 - x 2 * y 2 - x 3 * y 3`. **Convention: signature `+---`.** |
| `conformalPrimary (Δ : ℂ) (X : Fin 4 → ℝ) (z : ℂ) : ℂ` | `((- minkowskiDot X (nullDirection z) : ℝ) : ℂ) ^ Δ`, with `^` the complex power (`Complex.cpow`). **Convention, stated plainly:** the lectures write the conformal primary wavefunction as `1 / (-q·X) ^ Δ_lectures`. The brief prescribed the formula `((- minkowskiDot …) : ℂ) ^ Δ` verbatim, and that is what is formalised; it equals the lectures' wavefunction with the dimension parameter negated, `Δ = -Δ_lectures`, i.e. `conformalPrimary Δ X z = (1 / (-X · q(z))) ^ (-Δ)`. This is recorded in the file header and the definition's docstring, not hidden. |
| `celestialTransform (f : ℝ → ℂ) (Δ : ℂ) : ℂ` | `mellin f Δ` — a genuine definition directly from Mathlib's `mellin` (`Mathlib.Analysis.MellinTransform`): the single-particle celestial transform, Mellin in the energy. |
| `Amplitude (n : ℕ)` | `(Fin n → Momentum) → ℂ` — a momentum-space amplitude with `n` external particles. |
| `CelestialDictionary (n : ℕ)` | Structure (see Sockets) with fields `momentumAmplitude : Amplitude n`, `celestialAmplitude : (Fin n → ℂ) → (Fin n → ℂ) → ℂ` (arguments: the conformal dimensions `Δs`, then the celestial coordinates `zs`), and `mellin_relation` (below). |

The `mellin_relation` field states, for all `Δs zs`,

```
celestialAmplitude Δs zs =
  ∫ ω : Fin n → ℝ in Set.pi Set.univ (fun _ => Set.Ioi (0 : ℝ)),
    (∏ i, ((ω i : ℂ)) ^ (Δs i - 1)) *
      momentumAmplitude (fun i => ⟨ω i, zs i⟩)
    ∂(MeasureTheory.Measure.pi fun _ => volume)
```

i.e. the celestial amplitude is the product Mellin transform over the
positive orthant, with the product measure `MeasureTheory.Measure.pi` of
Lebesgue measure on `Fin n → ℝ`, restricted to `Ioi 0` in every factor
(`Set.pi univ (fun _ => Ioi 0)`), kernel `∏ i, ωᵢ ^ (Δᵢ - 1)`. This is the
brief's permitted structure route: the multi-particle integral is *stated*
inside the structure (and elaborates as a real Bochner integral term), but
no theorem asserts that a given concrete pair of amplitudes satisfies it.

### Proved theorems (all axiom-audited, see Gate)

| Theorem | Statement (short) |
|---|---|
| `minkowskiDot_comm` | `minkowskiDot x y = minkowskiDot y x` |
| `minkowskiDot_smul_left` | `minkowskiDot (t • x) y = t * minkowskiDot x y` |
| `nullDirection_zero` | `nullDirection 0 = ![1, 0, 0, 1]` |
| `minkowskiDot_nullDirection_self` | `minkowskiDot (nullDirection z) (nullDirection z) = 0` — `q(z)` is null, the key sanity check on the parametrization |
| `conformalPrimary_zero_right` | `conformalPrimary Δ 0 z = (0 : ℂ) ^ Δ` |
| `conformalPrimary_smul` | `conformalPrimary Δ (t • X) z = ((- (t * minkowskiDot X (nullDirection z)) : ℝ) : ℂ) ^ Δ` — the pairing's homogeneity in `X`, transported through the definition (this is the provable core of homogeneity for `conformalPrimary`; extracting a factor `(t : ℂ) ^ Δ` would need a `cpow` multiplicativity side condition on the sign of `-X · q(z)`, so it is **not** claimed) |
| `celestialTransform_zero` | `celestialTransform 0 Δ = 0` |
| `celestialTransform_eq_mellin` | `celestialTransform f Δ = mellin f Δ`, by `rfl` |

Theorem count, verified two ways: `grep -c "^theorem"` gives
Sphere 9 + Dictionary 8 = 17; the audit file prints exactly 17 lines.

## Sockets (named, unproved — no `sorry` anywhere)

1. **`MobiusCompositionSocket.composition_law`** (Sphere.lean) —
   `∀ M N z, mobiusApply (M * N) z = mobiusApply M (mobiusApply N z)`.
   What it stands for: the Möbius action is a group action (composition
   corresponds to matrix multiplication). Why unproved in this pass: the
   proof is a finite but long case analysis on the vanishing of the two
   successive denominators `c₁ w + d₁`, `c₂ ((a₁ w + b₁)/(c₁ w + d₁)) + d₂`
   and the point at `∞`, with determinant-nonvanishing needed to rule out
   the degenerate sub-cases; it resisted a short discharge and, per the
   rules, was socketed rather than `sorry`-ed. An inhabitant of the
   structure *is* a proof of the law; downstream work must supply one as
   an explicit hypothesis.
2. **`CelestialDictionary.mellin_relation`** (Dictionary.lean) — the field
   described above. What it stands for: the *defining relation* of the
   celestial dictionary (celestial amplitude = product Mellin transform
   of the momentum amplitude). Why a field, not a theorem: for an abstract
   amplitude there is nothing to prove — the relation is the definition
   of what "celestial amplitude of this momentum amplitude" means, and
   (as the brief permitted) the genuine multi-particle integral over the
   product measure is carried as the stated field rather than as a
   separate definition with a proved unfolding. Convergence questions
   (`MellinConvergent` for the product integrand, Fubini/Tonelli for the
   product measure) are not addressed in Tier 1 and are not claimed.

No other unproved statements exist in the delivered files. Physics
assumptions enter only through these two named fields.

## Mathlib gaps hit (v4.15.0, pinned tree, verified by grep)

- **No `RiemannSphere`**: `grep -rn "RiemannSphere" .lake/packages/mathlib/Mathlib`
  returns **0** hits; there is no file of that name. (A `RiemannSphere`
  alias for `OnePoint ℂ` appears only in later Mathlib.) Fallback used, as
  the brief instructed: `CelestialSphere := OnePoint ℂ`.
- **Mellin location differs from the brief**: there is no
  `Mathlib/Analysis/Mellin/` directory and no `Mathlib/Analysis/Mellin/Transform.lean`
  in v4.15.0. The transform is `Mathlib/Analysis/MellinTransform.lean`,
  module `Mathlib.Analysis.MellinTransform`, declaration
  `mellin (f : ℝ → E) (s : ℂ) : E := ∫ t in Ioi 0, (t : ℂ) ^ (s - 1) • f t`.
  The `Mellin/` directory layout is a later reorganisation.
- **No Möbius / fractional-linear action on `OnePoint ℂ`** in the pinned
  Mathlib: `grep -rln "Möbius|Mobius"` hits only the Schwarz lemma,
  Möbius *inversion* (combinatorics / number theory), and modular-form
  slash actions on the upper half-plane — none is an action on the
  one-point compactification. Hence `mobiusApply` is defined from scratch
  on `OnePoint.elim`.
- `OnePoint` API is the `Option` API in disguise (`infty = none`,
  coercion = `some`); the usable eliminators are `OnePoint.rec` /
  `OnePoint.elim`, with `@[simp]` lemmas `elim_infty`, `elim_some`,
  `coe_ne_infty`, `infty_ne_coe`.
- No Lorentz group was needed: the brief's `SL(2, ℂ)` route
  (`Matrix.SpecialLinearGroup`) is present and sufficient at Tier 1.

## Gate — exact commands and outputs

All commands run in the workdir with
`export PATH="$HOME/.elan/bin:$PATH"` in the shell.

### 1. Cache

```
$ lake exe cache get
… Downloaded: 5826 file(s) [attempted 5826/5826 = 100%] (100% success)
… Decompressing 5826 file(s)
… Unpacked in 1416 ms
… Completed successfully!
EXIT:0
```

### 2. Build (final run, after the last edit)

```
$ lake build ; echo BUILD_FINAL_EXIT:$?
✔ [2200/2202] Built CelestialHolography.Dictionary
✔ [2201/2202] Built CelestialHolography
Build completed successfully.
BUILD_FINAL_EXIT:0
```

(A clean re-run also printed only `Build completed successfully.`, exit 0.)

### 3. Sorry / admit census (two methods, both 0)

```
$ grep -rnw -e sorry -e admit CelestialHolography CelestialHolography.lean Audit.lean
grep_exit:1            # no lines matched

$ grep -rc -w -e sorry -e admit CelestialHolography/*.lean CelestialHolography.lean Audit.lean
CelestialHolography/Dictionary.lean:0
CelestialHolography/Sphere.lean:0
CelestialHolography.lean:0
Audit.lean:0
```

Axiom declarations and `native_decide`, same method:

```
$ grep -rn "^axiom\|^ *axiom " CelestialHolography CelestialHolography.lean   # no matches, exit 1
$ grep -rn "native_decide" CelestialHolography CelestialHolography.lean Audit.lean  # no matches, exit 1
```

(The word `axioms` occurs only in `Audit.lean`'s `#print axioms` commands,
which are the audit itself, and in this notes file.)

### 4. Axiom audit

```
$ lake env lean Audit.lean ; echo AUDIT_FINAL_EXIT:$?
'stereoProj_southPole' depends on axioms: [propext, Classical.choice, Quot.sound]
'stereoInv_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'stereoProj_stereoInv' depends on axioms: [propext, Classical.choice, Quot.sound]
'stereoInv_onUnitSphere' depends on axioms: [propext, Classical.choice, Quot.sound]
'stereoInv_stereoProj' depends on axioms: [propext, Classical.choice, Quot.sound]
'mobiusApply_infty' depends on axioms: [propext, Classical.choice, Quot.sound]
'mobiusApply_finite' depends on axioms: [propext, Classical.choice, Quot.sound]
'mobiusApply_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'sl2Apply_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'minkowskiDot_comm' depends on axioms: [propext, Classical.choice, Quot.sound]
'minkowskiDot_smul_left' depends on axioms: [propext, Classical.choice, Quot.sound]
'nullDirection_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'minkowskiDot_nullDirection_self' depends on axioms: [propext, Classical.choice, Quot.sound]
'conformalPrimary_zero_right' depends on axioms: [propext, Classical.choice, Quot.sound]
'conformalPrimary_smul' depends on axioms: [propext, Classical.choice, Quot.sound]
'celestialTransform_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'celestialTransform_eq_mellin' depends on axioms: [propext, Classical.choice, Quot.sound]
AUDIT_FINAL_EXIT:0
```

Every proved theorem (17/17) depends on exactly the classical trio
`propext, Classical.choice, Quot.sound` — trio-only, no more, no less.
No theorem depends on any project axiom (there are none).

## Deviations from the brief, on the face

1. `RiemannSphere` does not exist in v4.15.0 → `OnePoint ℂ` used (brief's
   own fallback).
2. Mellin module path is `Mathlib.Analysis.MellinTransform`, not
   `Mathlib/Analysis/Mellin/Transform.lean` (that layout is later).
3. `conformalPrimary` uses the brief's prescribed `((-dot) : ℂ) ^ Δ`
   formula; relative to the lectures' `1 / (-q·X) ^ Δ` this negates the
   dimension parameter — documented in the file and above.
4. The multi-particle celestial amplitude is the brief's permitted
   structure route (`CelestialDictionary` with `mellin_relation` as a
   named field), not a standalone definition with a proved unfolding.
   The single-particle transform `celestialTransform` *is* a genuine
   definition (`mellin f Δ`), as required.
5. Möbius composition law is socketed (`MobiusCompositionSocket`), as
   the brief allowed; the identity law is proved, and both stereographic
   round trips are proved (the brief asked for at least the easy anchors).
