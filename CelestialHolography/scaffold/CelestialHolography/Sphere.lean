/-
# B1 — The celestial sphere

The celestial sphere of 4d asymptotically flat scattering, identified with the
Riemann sphere `ℂ ∪ {∞}`.  In Mathlib v4.15.0 there is no `RiemannSphere`
type (checked: no such declaration, and no file of that name, in the pinned
Mathlib tree), so the sphere is `OnePoint ℂ`, the one-point compactification
of `ℂ` — which *is* the Riemann sphere as a topological space.

Contents: stereographic projection `ℝ³ ⊃ S² \ {north pole} → ℂ` and its
inverse, with both round trips proved, and the Möbius action of `2 × 2`
complex matrices (hence of `SL(2, ℂ)`) by fractional linear transformations,
with the identity law proved.  The composition law is not proved here; it is
recorded as the named socket `MobiusCompositionSocket`.

Reference: Pasterski, *Lectures on Celestial Holography* (arXiv:2109.00978),
the discussion of the celestial sphere, stereographic coordinates and the
`SL(2, ℂ)` / Lorentz action in the opening lectures on celestial amplitudes.
-/
import Mathlib.Topology.Compactification.OnePoint
import Mathlib.Data.Complex.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup

open Complex Matrix

noncomputable section

/-- The celestial sphere: the Riemann sphere `ℂ ∪ {∞}`, formalised as the
one-point compactification `OnePoint ℂ` (Mathlib v4.15.0 has no dedicated
`RiemannSphere` type). -/
abbrev CelestialSphere : Type :=
  OnePoint ℂ

/-- The point at infinity on the celestial sphere (the north pole under
stereographic projection). -/
def celestialInfinity : CelestialSphere :=
  OnePoint.infty

/-- A finite point of the celestial sphere, i.e. the image of `z : ℂ`. -/
def celestialFinite (z : ℂ) : CelestialSphere :=
  (z : OnePoint ℂ)

/-- The south pole `![0, 0, -1]` of the unit sphere in `ℝ³`. -/
def southPole : Fin 3 → ℝ := ![0, 0, -1]

/-- The north pole `![0, 0, 1]` of the unit sphere in `ℝ³`. -/
def northPole : Fin 3 → ℝ := ![0, 0, 1]

/-- The predicate of lying on the unit sphere in `ℝ³`. -/
def OnUnitSphere (p : Fin 3 → ℝ) : Prop :=
  p 0 ^ 2 + p 1 ^ 2 + p 2 ^ 2 = 1

/-- Stereographic projection, `(x, y, z) ↦ (x + i y) / (1 - z)`, as a complex
number with real part `x / (1 - z)` and imaginary part `y / (1 - z)`.  It is
written for an arbitrary point of `ℝ³`; its geometric content is for points
of the unit sphere with `z ≠ 1` (see `stereoInv_stereoProj`). -/
def stereoProj (p : Fin 3 → ℝ) : ℂ :=
  ⟨p 0 / (1 - p 2), p 1 / (1 - p 2)⟩

/-- Inverse stereographic projection,
`w ↦ (2 Re w, 2 Im w, |w|² - 1) / (1 + |w|²)`, where `|w|² = Complex.normSq w`. -/
def stereoInv (w : ℂ) : Fin 3 → ℝ :=
  ![2 * w.re / (1 + Complex.normSq w), 2 * w.im / (1 + Complex.normSq w),
    (Complex.normSq w - 1) / (1 + Complex.normSq w)]

/-- The south pole maps to `0` under stereographic projection. -/
theorem stereoProj_southPole : stereoProj southPole = 0 := by
  apply Complex.ext <;> simp [stereoProj, southPole]

/-- The inverse projection sends `0` to the south pole. -/
theorem stereoInv_zero : stereoInv 0 = southPole := by
  simp [stereoInv, southPole]

/-- Round trip: `stereoProj ∘ stereoInv = id` on all of `ℂ`. -/
theorem stereoProj_stereoInv (w : ℂ) : stereoProj (stereoInv w) = w := by
  have hnn : 0 ≤ Complex.normSq w := Complex.normSq_nonneg w
  have hd : (1 : ℝ) + Complex.normSq w ≠ 0 := by linarith
  apply Complex.ext
  · simp only [stereoProj, stereoInv]
    simp [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons]
    field_simp
    ring
  · simp only [stereoProj, stereoInv]
    simp [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons]
    field_simp
    ring

/-- The inverse projection lands on the unit sphere:
the sum of the squares of its coordinates is `1`. -/
theorem stereoInv_onUnitSphere (w : ℂ) :
    (stereoInv w 0) ^ 2 + (stereoInv w 1) ^ 2 + (stereoInv w 2) ^ 2 = 1 := by
  have hnn : 0 ≤ Complex.normSq w := Complex.normSq_nonneg w
  have hd : (1 : ℝ) + Complex.normSq w ≠ 0 := by linarith
  have hd' : (1 : ℝ) + (w.re * w.re + w.im * w.im) ≠ 0 := by
    rw [← Complex.normSq_apply]; exact hd
  simp only [stereoInv, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons,
    Matrix.cons_val_two]
  rw [Complex.normSq_apply]
  field_simp
  ring

/-- Round trip on the sphere: for `p` on the unit sphere with `p 2 ≠ 1`
(i.e. `p` is not the north pole), `stereoInv (stereoProj p) = p`. -/
theorem stereoInv_stereoProj {p : Fin 3 → ℝ} (hp : OnUnitSphere p) (hz : p 2 ≠ 1) :
    stereoInv (stereoProj p) = p := by
  have h1 : (1 : ℝ) - p 2 ≠ 0 := sub_ne_zero.mpr (Ne.symm hz)
  have hsq : p 0 ^ 2 + p 1 ^ 2 = (1 - p 2) * (1 + p 2) := by
    have h := hp; unfold OnUnitSphere at h; nlinarith [h]
  have hsq' : p 0 * p 0 + p 1 * p 1 = (1 - p 2) * (1 + p 2) := by
    have h := hsq; ring_nf at h ⊢; linarith [h]
  have hns : Complex.normSq (stereoProj p) = (1 + p 2) / (1 - p 2) := by
    have hp' : p 0 ^ 2 + p 1 ^ 2 + p 2 ^ 2 = 1 := hp
    rw [stereoProj, Complex.normSq_mk]
    field_simp
    linear_combination (1 - p 2) * hp'
  have hD : 1 + Complex.normSq (stereoProj p) = 2 / (1 - p 2) := by
    rw [hns]; field_simp; ring
  funext i
  fin_cases i
  · simp only [stereoInv, Matrix.cons_val_zero]
    rw [hD]
    show 2 * (p 0 / (1 - p 2)) / (2 / (1 - p 2)) = p 0
    field_simp
  · simp only [stereoInv, Matrix.cons_val_one, Matrix.head_cons]
    rw [hD]
    show 2 * (p 1 / (1 - p 2)) / (2 / (1 - p 2)) = p 1
    field_simp
  · simp only [stereoInv, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
    rw [hD, hns]
    show ((1 + p 2) / (1 - p 2) - 1) / (2 / (1 - p 2)) = p 2
    field_simp

/-- Möbius action of a `2 × 2` complex matrix on the celestial sphere:
`z ↦ (a z + b) / (c z + d)` for finite `z` whose denominator does not vanish,
the pole is sent to `∞`, and `∞ ↦ a / c` if `c ≠ 0`, `∞ ↦ ∞` if `c = 0`.
No hypothesis on `M` is needed for the *definition*; the group-action laws
are statements about invertible (e.g. determinant `≠ 0`) matrices. -/
def mobiusApply (M : Matrix (Fin 2) (Fin 2) ℂ) (z : CelestialSphere) : CelestialSphere :=
  z.elim
    (if M 1 0 = 0 then OnePoint.infty else (M 0 0 / M 1 0 : ℂ))
    (fun w => if M 1 0 * w + M 1 1 = 0 then OnePoint.infty
      else ((M 0 0 * w + M 0 1) / (M 1 0 * w + M 1 1) : ℂ))

/-- The value of the Möbius action at `∞`, by definition. -/
theorem mobiusApply_infty (M : Matrix (Fin 2) (Fin 2) ℂ) :
    mobiusApply M OnePoint.infty =
      if M 1 0 = 0 then OnePoint.infty else (M 0 0 / M 1 0 : ℂ) := rfl

/-- The value of the Möbius action at a finite point, by definition. -/
theorem mobiusApply_finite (M : Matrix (Fin 2) (Fin 2) ℂ) (w : ℂ) :
    mobiusApply M (w : CelestialSphere) =
      if M 1 0 * w + M 1 1 = 0 then OnePoint.infty
      else ((M 0 0 * w + M 0 1) / (M 1 0 * w + M 1 1) : ℂ) := rfl

/-- Identity law: the identity matrix acts trivially on the celestial sphere. -/
theorem mobiusApply_one (z : CelestialSphere) :
    mobiusApply (1 : Matrix (Fin 2) (Fin 2) ℂ) z = z := by
  cases z using OnePoint.rec with
  | infty => simp [mobiusApply]
  | coe w => simp [mobiusApply]

/-- The Möbius action of `SL(2, ℂ)`, via the underlying matrix.  This is the
double cover of the (proper, orthochronous) Lorentz action on the celestial
sphere used throughout the celestial holography lectures. -/
def sl2Apply (M : Matrix.SpecialLinearGroup (Fin 2) ℂ) (z : CelestialSphere) :
    CelestialSphere :=
  mobiusApply (M : Matrix (Fin 2) (Fin 2) ℂ) z

/-- Identity law for the `SL(2, ℂ)` action. -/
theorem sl2Apply_one (z : CelestialSphere) :
    sl2Apply (1 : Matrix.SpecialLinearGroup (Fin 2) ℂ) z = z := by
  simp [sl2Apply, mobiusApply_one]

/-- **Socket** — the composition law for the Möbius action,
`mobiusApply (M * N) = mobiusApply M ∘ mobiusApply N`, is *not* proved in
this scaffold.  It is recorded here as a named hypothesis: an inhabitant of
this structure is exactly a proof of the law, and downstream work must take
such an inhabitant as an explicit hypothesis.  The proof is a finite but
long case analysis on which of the two successive denominators vanish
(together with the point at `∞`); it was not discharged in this Tier-1 pass. -/
structure MobiusCompositionSocket : Prop where
  /-- The composition law itself, as a named field. -/
  composition_law : ∀ M N : Matrix (Fin 2) (Fin 2) ℂ, ∀ z : CelestialSphere,
    mobiusApply (M * N) z = mobiusApply M (mobiusApply N z)

end
