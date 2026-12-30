/- Steward Physics Toy, Belt 1 — frozen declaration 2026-12-29.
   Exact stratum: ideal oscillator m=1, k=4, quarter-period step conserves
   energy numerator N = y*y + v*v (y = 2x, integer milli-units; E = N/2_000_000 J).
   Measured stratum: 5 samples at grain 0.001, residual beside declared bound.
   Bin: damping = 0, spring force only — person-decided, owner David,
   expiry per-model-version. Strata never merge. No axiom, no sorry. -/

namespace PhysicsToy

/-- Energy numerator in milli-units: E = energyNum / 2_000_000 joules. -/
def energyNum (y v : Int) : Int := y * y + v * v

/-- Quarter-period exact step for omega = 2: (y, v) ↦ (v, -y). -/
def quarterStep (s : Int × Int) : Int × Int := (s.2, -s.1)

theorem quarterStep_conserves (y v : Int) :
    energyNum (quarterStep (y, v)).1 (quarterStep (y, v)).2 = energyNum y v := by
  simp [quarterStep, energyNum, Int.neg_mul_neg, Int.add_comm]

def iterateStep : Nat → Int × Int → Int × Int
  | 0, s => s
  | n + 1, s => iterateStep n (quarterStep s)

theorem iterate_conserves (n : Nat) (y v : Int) :
    energyNum (iterateStep n (y, v)).1 (iterateStep n (y, v)).2
      = energyNum y v := by
  induction n generalizing y v with
  | zero => rfl
  | succ n ih =>
    exact (ih (quarterStep (y, v)).1 (quarterStep (y, v)).2).trans
      (quarterStep_conserves y v)

/-- Expansion identity behind the rounding bound. -/
theorem sq_add_expand (a b : Int) :
    (a + b) * (a + b) = a * a + (a * b + a * b) + b * b := by
  rw [Int.add_mul, Int.mul_add, Int.mul_add, Int.mul_comm b a]
  omega

/-- Rounding-bound lemma (integer perturbation grain): the energy-numerator
    change under perturbations dy, dv is bounded by the declared bound shape.
    Pass/fail is against this bound; residuals are never repaired. -/
theorem perturbation_bound (y v dy dv : Int) :
    ((y + dy) * (y + dy) + (v + dv) * (v + dv) - (y * y + v * v)).natAbs
      ≤ (y.natAbs * dy.natAbs + y.natAbs * dy.natAbs + dy.natAbs * dy.natAbs)
        + (v.natAbs * dv.natAbs + v.natAbs * dv.natAbs + dv.natAbs * dv.natAbs) := by
  have hexp : (y + dy) * (y + dy) + (v + dv) * (v + dv) - (y * y + v * v)
      = (y * dy + y * dy + dy * dy) + (v * dv + v * dv + dv * dv) := by
    rw [sq_add_expand, sq_add_expand]; omega
  have h1 := Int.natAbs_add_le (y * dy + y * dy + dy * dy) (v * dv + v * dv + dv * dv)
  have h2 := Int.natAbs_add_le (y * dy + y * dy) (dy * dy)
  have h3 := Int.natAbs_add_le (y * dy) (y * dy)
  have h4 := Int.natAbs_add_le (v * dv + v * dv) (dv * dv)
  have h5 := Int.natAbs_add_le (v * dv) (v * dv)
  rw [Int.natAbs_mul] at h2 h3 h4 h5
  rw [hexp]
  omega

/-- Measured stratum checker: sample (xMilli, vMilli), exact numerator
    1_000_000 (E = 0.5 J). Declared bound, scaled by 4 to stay integral:
    4 * |residualNum| ≤ 4*|vMilli| + 16*|xMilli| + 5. -/
def samplePasses (xMilli vMilli : Int) : Bool :=
  decide (4 * (energyNum (2 * xMilli) vMilli - 1000000).natAbs
    ≤ 4 * vMilli.natAbs + 16 * xMilli.natAbs + 5)

/-- The 5 declared samples from the frozen packet (t = 0, .25, .5, .75, 1). -/
def samples : List (Int × Int) :=
  [(500, 0), (439, -479), (270, -841), (35, -997), (-208, -909)]

theorem samples_pass : samples.all (fun s => samplePasses s.1 s.2) = true := by
  decide

theorem samples_count : samples.length = 5 := rfl

end PhysicsToy

#print axioms PhysicsToy.quarterStep_conserves
#print axioms PhysicsToy.iterate_conserves
#print axioms PhysicsToy.perturbation_bound
#print axioms PhysicsToy.samples_pass
