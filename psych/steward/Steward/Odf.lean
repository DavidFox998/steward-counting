import Steward.Dmrs

/-! # Overall Defensive Functioning (ODF), as a formal object

Table 9 of Di Giuseppe & Perry (2021) states ODF = (L1/100)·1 + (L2/100)·2 + … + (L7/100)·7, where L1–L7 are the
level scores and the level scores of a rated profile sum to 100. That is the level-weighted average of the profile.
Here a profile is any distribution of non-negative mass over the seven levels (counts of rated defenses, or Table 9's
percentages); ODF is the fraction `num / den`, and statements about ODF are stated on the exact integers. -/
namespace Steward.Odf

/-- A distribution of rated mass over the seven levels. -/
structure Lv where
  (a1 a2 a3 a4 a5 a6 a7 : Nat)
  deriving DecidableEq, Repr

/-- Total mass (the denominator of ODF). -/
def den (x : Lv) : Nat := x.a1 + x.a2 + x.a3 + x.a4 + x.a5 + x.a6 + x.a7
/-- Level-weighted mass (the numerator): ODF = num / den. -/
def num (x : Lv) : Nat := 1 * x.a1 + 2 * x.a2 + 3 * x.a3 + 4 * x.a4 + 5 * x.a5 + 6 * x.a6 + 7 * x.a7

/-- **Bounds.** For every distribution, den ≤ num ≤ 7·den; so whenever any mass is rated (den > 0), 1 ≤ ODF ≤ 7. -/
theorem odf_bounds (x : Lv) : den x ≤ num x ∧ num x ≤ 7 * den x := by
  simp only [den, num]; omega

/-- The bound is attained at both ends: all mass at level 1 gives ODF = 1, all at level 7 gives ODF = 7. -/
theorem odf_bounds_tight (m : Nat) :
    num ⟨m, 0, 0, 0, 0, 0, 0⟩ = 1 * den ⟨m, 0, 0, 0, 0, 0, 0⟩ ∧
    num ⟨0, 0, 0, 0, 0, 0, m⟩ = 7 * den ⟨0, 0, 0, 0, 0, 0, m⟩ := by
  simp only [den, num]; omega

/-- Table 9's form: when the level scores are percentages summing to 100, 100·ODF is exactly `num`. -/
theorem odf_table9 (x : Lv) (h : den x = 100) : num x = 100 * num x / den x := by
  rw [h]; omega

def get (x : Lv) : Nat → Nat
  | 1 => x.a1 | 2 => x.a2 | 3 => x.a3 | 4 => x.a4 | 5 => x.a5 | 6 => x.a6 | _ => x.a7

def upd (x : Lv) (k : Nat) (f : Nat → Nat) : Lv :=
  match k with
  | 1 => { x with a1 := f x.a1 } | 2 => { x with a2 := f x.a2 } | 3 => { x with a3 := f x.a3 }
  | 4 => { x with a4 := f x.a4 } | 5 => { x with a5 := f x.a5 } | 6 => { x with a6 := f x.a6 }
  | _ => { x with a7 := f x.a7 }

/-- Move `m` units of rated mass from level `a` to level `b`. -/
def move (x : Lv) (a b m : Nat) : Lv := upd (upd x a (· - m)) b (· + m)

/-- **Monotonicity.** Moving mass from a level to an equal or higher one leaves the total mass unchanged and does not
decrease the weighted mass; so ODF does not decrease. Exactly: the weighted mass rises by m·(b − a). -/
theorem move_mono (x : Lv) (a b m : Nat) (ha : 1 ≤ a ∧ a ≤ 7) (hb : 1 ≤ b ∧ b ≤ 7) (hab : a ≤ b) (hm : m ≤ get x a) (hne : a ≠ b) :
    den (move x a b m) = den x ∧ num (move x a b m) = num x + m * (b - a) := by
  obtain ⟨ha1, ha7⟩ := ha; obtain ⟨hb1, hb7⟩ := hb
  have hA : a = 1 ∨ a = 2 ∨ a = 3 ∨ a = 4 ∨ a = 5 ∨ a = 6 ∨ a = 7 := by omega
  have hB : b = 1 ∨ b = 2 ∨ b = 3 ∨ b = 4 ∨ b = 5 ∨ b = 6 ∨ b = 7 := by omega
  rcases hA with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
  rcases hB with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
  simp only [move, upd, get, den, num] at * <;> omega

/-- The corollary as the order states it: ODF after ≥ ODF before, as a cross-multiplied fraction inequality. -/
theorem move_odf_nondecreasing (x : Lv) (a b m : Nat) (ha : 1 ≤ a ∧ a ≤ 7) (hb : 1 ≤ b ∧ b ≤ 7) (hab : a ≤ b)
    (hm : m ≤ get x a) : num x * den (move x a b m) ≤ num (move x a b m) * den x := by
  by_cases hne : a = b
  · subst hne
    obtain ⟨ha1, ha7⟩ := ha
    have hA : a = 1 ∨ a = 2 ∨ a = 3 ∨ a = 4 ∨ a = 5 ∨ a = 6 ∨ a = 7 := by omega
    rcases hA with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> simp only [move, upd, get, den, num] at * <;>
      exact Nat.le_of_eq (by congr 1 <;> omega)
  · obtain ⟨h1, h2⟩ := move_mono x a b m ha hb hab hm hne
    rw [h1, h2]; exact Nat.mul_le_mul_right _ (Nat.le_add_right _ _)

/-! ### From a rated defense profile to the levels (Table 9's level sums) -/
open Steward.Dmrs

/-- A profile: rated mass on each of the 30 defenses. -/
abbrev Profile := Defense → Nat

def sumOver (f : Profile) (ds : List Defense) : Nat := (ds.map f).foldr (· + ·) 0

/-- Table 9: each level score is the sum of its defenses' scores. -/
def toLv (f : Profile) : Lv := ⟨sumOver f L1, sumOver f L2, sumOver f L3, sumOver f L4, sumOver f L5, sumOver f L6, sumOver f L7⟩

/-- The ODF bounds hold for every rated profile of the 30 defenses. -/
theorem profile_odf_bounds (f : Profile) : den (toLv f) ≤ num (toLv f) ∧ num (toLv f) ≤ 7 * den (toLv f) :=
  odf_bounds (toLv f)

/-- The levels account for all 30 defenses: total level mass is total profile mass. -/
theorem toLv_den (f : Profile) : den (toLv f) = sumOver f all := by
  simp only [den, toLv, sumOver, L1, L2, L3, L4, L5, L6, L7, all, List.map, List.foldr]; omega

end Steward.Odf
