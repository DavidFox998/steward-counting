/-
# B2 — The Mellin dictionary

Celestial amplitudes are Mellin transforms of momentum-space amplitudes.
A null momentum is parametrized by an energy `omega` and a point `z` of the
celestial sphere.  The lectures (Pasterski, *Lectures on Celestial
Holography*, arXiv:2109.00978, lectures on celestial amplitudes and
conformal primary wavefunctions) write the conformal primary wavefunction
as `1 / (-q(z) . X) ^ Delta_lectures`, where `q(z)` is the null direction
vector and the pairing is the Minkowski pairing.  The definition
`conformalPrimary` below is, exactly as prescribed in the Tier-1 brief,
`(-X . q(z)) ^ Delta`; that is the lectures' wavefunction with the
conformal-dimension parameter negated, `Delta = -Delta_lectures`, i.e.
`conformalPrimary Delta X z = (1 / (-X . q(z))) ^ (-Delta)`.  The sign
convention is recorded here and in SCAFFOLD-NOTES.md, not hidden.
Convention: signature `+---` for `minkowskiDot`.

Mathlib v4.15.0 note: the Mellin transform lives in
`Mathlib/Analysis/MellinTransform.lean` (module `Mathlib.Analysis.MellinTransform`,
declaration `mellin`), not under a `Mathlib/Analysis/Mellin/` directory;
that directory layout is a later Mathlib reorganisation.
-/
import Mathlib.Analysis.MellinTransform
import Mathlib.Data.Complex.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.MeasureTheory.Constructions.Pi
import Mathlib.MeasureTheory.Integral.Bochner

open Complex MeasureTheory Set

noncomputable section

/-- A null momentum, parametrized by an energy `ω` and a celestial coordinate `z`. -/
structure Momentum where
  energy : ℝ
  z : ℂ

/-- The null direction vector `q(z) = (1 + |z|², 2 Re z, 2 Im z, 1 - |z|²)`. -/
def nullDirection (z : ℂ) : Fin 4 → ℝ :=
  ![1 + Complex.normSq z, 2 * z.re, 2 * z.im, 1 - Complex.normSq z]

/-- Minkowski pairing, signature `+---`. -/
def minkowskiDot (x y : Fin 4 → ℝ) : ℝ :=
  x 0 * y 0 - x 1 * y 1 - x 2 * y 2 - x 3 * y 3

theorem minkowskiDot_comm (x y : Fin 4 → ℝ) : minkowskiDot x y = minkowskiDot y x := by
  simp only [minkowskiDot]; ring

theorem minkowskiDot_smul_left (t : ℝ) (x y : Fin 4 → ℝ) :
    minkowskiDot (t • x) y = t * minkowskiDot x y := by
  simp only [minkowskiDot, Pi.smul_apply, smul_eq_mul]; ring

theorem nullDirection_zero : nullDirection 0 = ![1, 0, 0, 1] := by
  simp [nullDirection]

theorem minkowskiDot_nullDirection_self (z : ℂ) :
    minkowskiDot (nullDirection z) (nullDirection z) = 0 := by
  simp only [minkowskiDot, nullDirection, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.head_cons, Matrix.cons_val_two, Matrix.tail_cons, Matrix.cons_val_three]
  rw [Complex.normSq_apply]; ring

/-- Conformal primary wavefunction `(-X · q(z)) ^ Δ` (Complex.cpow).
This is `1 / (-X · q(z)) ^ Δ_lectures` from the lectures with
`Δ = -Δ_lectures`; see the file header for the convention. -/
def conformalPrimary (Δ : ℂ) (X : Fin 4 → ℝ) (z : ℂ) : ℂ :=
  ((- minkowskiDot X (nullDirection z) : ℝ) : ℂ) ^ Δ

theorem conformalPrimary_zero_right (Δ : ℂ) (z : ℂ) :
    conformalPrimary Δ 0 z = (0 : ℂ) ^ Δ := by
  simp [conformalPrimary, minkowskiDot]

theorem conformalPrimary_smul (t : ℝ) (Δ : ℂ) (X : Fin 4 → ℝ) (z : ℂ) :
    conformalPrimary Δ (t • X) z =
      (((- (t * minkowskiDot X (nullDirection z)) : ℝ)) : ℂ) ^ Δ := by
  unfold conformalPrimary
  rw [minkowskiDot_smul_left]

/-- Single-particle celestial transform: the Mellin transform in the energy. -/
def celestialTransform (f : ℝ → ℂ) (Δ : ℂ) : ℂ :=
  mellin f Δ

theorem celestialTransform_zero (Δ : ℂ) : celestialTransform 0 Δ = 0 := by
  simp [celestialTransform, mellin]

theorem celestialTransform_eq_mellin (f : ℝ → ℂ) (Δ : ℂ) :
    celestialTransform f Δ = mellin f Δ := rfl

/-- A momentum-space amplitude with `n` external particles. -/
def Amplitude (n : ℕ) : Type :=
  (Fin n → Momentum) → ℂ

/-- The celestial dictionary for `n` particles, as a structure. -/
structure CelestialDictionary (n : ℕ) where
  momentumAmplitude : Amplitude n
  celestialAmplitude : (Fin n → ℂ) → (Fin n → ℂ) → ℂ
  mellin_relation : ∀ (Δs : Fin n → ℂ) (zs : Fin n → ℂ),
    celestialAmplitude Δs zs =
      ∫ ω : Fin n → ℝ in Set.pi Set.univ (fun _ => Set.Ioi (0 : ℝ)),
        (∏ i, ((ω i : ℂ)) ^ (Δs i - 1)) *
          momentumAmplitude (fun i => ⟨ω i, zs i⟩)
        ∂(MeasureTheory.Measure.pi fun _ => (MeasureTheory.volume : MeasureTheory.Measure ℝ))

end
