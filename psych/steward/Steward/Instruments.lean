import Steward.Commands

/-! # The instrument shelf: scoring as definitions, ranges as theorems

Each instrument is pinned to a published scoring source (see `INSTRUMENTS.md` for the files and hashes):
- **PHQ-9, GAD-7**: PHQ and GAD-7 Instructions (Pfizer; phqscreeners.com, `instructions.pdf`).
- **PCL-5**: U.S. Department of Veterans Affairs, National Center for PTSD, "PTSD Checklist for DSM-5 (PCL-5)" page
  (public domain), and the PCL-5 standard form.
- **AUDIT**: Babor et al., *AUDIT: Guidelines for Use in Primary Care*, 2nd ed., WHO/MSD/MSB/01.6a (2001).
- **AIMS**: Guy, *ECDEU Assessment Manual for Psychopharmacology* (1976), form 117, p. 534.

Scores are what the instrument says. Nothing here diagnoses. Where a source attaches a diagnostic rule or a treatment
recommendation to a score (the PCL-5's provisional diagnosis and cut-off; the AUDIT zones' named interventions), it is
left out by design and named in the register. -/
namespace Steward.Instruments

/-! ## PHQ-9: nine items scored 0–3; total 0–27; cutpoints 5, 10, 15, 20 (mild, moderate, moderately severe,
severe). The tenth "difficulty" item is not scored. -/
structure PHQ9 where
  (q1 q2 q3 q4 q5 q6 q7 q8 q9 : Fin 4)

def PHQ9.total (r : PHQ9) : Nat :=
  r.q1.val + r.q2.val + r.q3.val + r.q4.val + r.q5.val + r.q6.val + r.q7.val + r.q8.val + r.q9.val

theorem PHQ9.total_range (r : PHQ9) : r.total ≤ 27 := by
  have := r.q1.isLt; have := r.q2.isLt; have := r.q3.isLt; have := r.q4.isLt; have := r.q5.isLt
  have := r.q6.isLt; have := r.q7.isLt; have := r.q8.isLt; have := r.q9.isLt
  simp only [PHQ9.total]; omega

theorem PHQ9.range_attained : PHQ9.total ⟨0,0,0,0,0,0,0,0,0⟩ = 0 ∧ PHQ9.total ⟨3,3,3,3,3,3,3,3,3⟩ = 27 := by decide

inductive PHQ9Band where
  | belowMild | mild | moderate | moderatelySevere | severe
  deriving DecidableEq, Repr

/-- The manual's cutpoints: 5 mild, 10 moderate, 15 moderately severe, 20 severe. Below 5 the manual gives no label
here, and none is invented. -/
def PHQ9.band (t : Nat) : PHQ9Band :=
  if t ≥ 20 then .severe else if t ≥ 15 then .moderatelySevere else if t ≥ 10 then .moderate
  else if t ≥ 5 then .mild else .belowMild

theorem PHQ9.band_cutpoints :
    PHQ9.band 4 = .belowMild ∧ PHQ9.band 5 = .mild ∧ PHQ9.band 9 = .mild ∧ PHQ9.band 10 = .moderate ∧
    PHQ9.band 14 = .moderate ∧ PHQ9.band 15 = .moderatelySevere ∧ PHQ9.band 19 = .moderatelySevere ∧
    PHQ9.band 20 = .severe ∧ PHQ9.band 27 = .severe := by decide

/-- Bands are monotone in the score. -/
def PHQ9Band.rank : PHQ9Band → Nat
  | .belowMild => 0 | .mild => 1 | .moderate => 2 | .moderatelySevere => 3 | .severe => 4
theorem PHQ9.band_mono (a b : Nat) (h : a ≤ b) : (PHQ9.band a).rank ≤ (PHQ9.band b).rank := by
  unfold PHQ9.band; split <;> split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;>
    (try split) <;> (try split) <;> simp [PHQ9Band.rank] <;> omega

/-! ## GAD-7: seven items scored 0–3; total 0–21; cutpoints 5, 10, 15 (mild, moderate, severe). -/
structure GAD7 where
  (q1 q2 q3 q4 q5 q6 q7 : Fin 4)

def GAD7.total (r : GAD7) : Nat := r.q1.val + r.q2.val + r.q3.val + r.q4.val + r.q5.val + r.q6.val + r.q7.val

theorem GAD7.total_range (r : GAD7) : r.total ≤ 21 := by
  have := r.q1.isLt; have := r.q2.isLt; have := r.q3.isLt; have := r.q4.isLt; have := r.q5.isLt
  have := r.q6.isLt; have := r.q7.isLt
  simp only [GAD7.total]; omega

theorem GAD7.range_attained : GAD7.total ⟨0,0,0,0,0,0,0⟩ = 0 ∧ GAD7.total ⟨3,3,3,3,3,3,3⟩ = 21 := by decide

inductive GAD7Band where
  | belowMild | mild | moderate | severe
  deriving DecidableEq, Repr

def GAD7.band (t : Nat) : GAD7Band :=
  if t ≥ 15 then .severe else if t ≥ 10 then .moderate else if t ≥ 5 then .mild else .belowMild

theorem GAD7.band_cutpoints : GAD7.band 4 = .belowMild ∧ GAD7.band 5 = .mild ∧ GAD7.band 10 = .moderate ∧
    GAD7.band 15 = .severe ∧ GAD7.band 21 = .severe := by decide

/-! ## PCL-5: twenty items scored 0–4; total 0–80; cluster sums B (items 1–5), C (6–7), D (8–14), E (15–20).
The provisional-diagnosis rule and the 31–33 cut-off on the VA page are diagnostic and are left out. -/
structure PCL5 where
  (i1 i2 i3 i4 i5 i6 i7 i8 i9 i10 i11 i12 i13 i14 i15 i16 i17 i18 i19 i20 : Fin 5)

def PCL5.b (r : PCL5) : Nat := r.i1.val + r.i2.val + r.i3.val + r.i4.val + r.i5.val
def PCL5.c (r : PCL5) : Nat := r.i6.val + r.i7.val
def PCL5.d (r : PCL5) : Nat := r.i8.val + r.i9.val + r.i10.val + r.i11.val + r.i12.val + r.i13.val + r.i14.val
def PCL5.e (r : PCL5) : Nat := r.i15.val + r.i16.val + r.i17.val + r.i18.val + r.i19.val + r.i20.val
def PCL5.total (r : PCL5) : Nat :=
  r.i1.val + r.i2.val + r.i3.val + r.i4.val + r.i5.val + r.i6.val + r.i7.val + r.i8.val + r.i9.val + r.i10.val +
  r.i11.val + r.i12.val + r.i13.val + r.i14.val + r.i15.val + r.i16.val + r.i17.val + r.i18.val + r.i19.val + r.i20.val

theorem PCL5.total_range (r : PCL5) : r.total ≤ 80 ∧ r.b ≤ 20 ∧ r.c ≤ 8 ∧ r.d ≤ 28 ∧ r.e ≤ 24 := by
  have := r.i1.isLt; have := r.i2.isLt; have := r.i3.isLt; have := r.i4.isLt; have := r.i5.isLt
  have := r.i6.isLt; have := r.i7.isLt; have := r.i8.isLt; have := r.i9.isLt; have := r.i10.isLt
  have := r.i11.isLt; have := r.i12.isLt; have := r.i13.isLt; have := r.i14.isLt; have := r.i15.isLt
  have := r.i16.isLt; have := r.i17.isLt; have := r.i18.isLt; have := r.i19.isLt; have := r.i20.isLt
  simp only [PCL5.total, PCL5.b, PCL5.c, PCL5.d, PCL5.e]; omega

/-- The four clusters partition the twenty items: their sums add to the total. -/
theorem PCL5.clusters_sum (r : PCL5) : r.b + r.c + r.d + r.e = r.total := by
  simp only [PCL5.total, PCL5.b, PCL5.c, PCL5.d, PCL5.e]; omega

/-! ## AUDIT: questions 1–8 scored 0–4; questions 9–10 scored 0, 2 or 4; total 0–40; zones by total 0–7, 8–15,
16–19, 20–40. The manual names an intervention for each zone; those are left out (no treatment recommendation). -/
inductive Yes3 where
  | no | yesNotLastYear | yesLastYear
  deriving DecidableEq, Repr

def Yes3.score : Yes3 → Nat
  | .no => 0 | .yesNotLastYear => 2 | .yesLastYear => 4

structure AUDIT where
  (q1 q2 q3 q4 q5 q6 q7 q8 : Fin 5)
  (q9 q10 : Yes3)

def AUDIT.total (r : AUDIT) : Nat :=
  r.q1.val + r.q2.val + r.q3.val + r.q4.val + r.q5.val + r.q6.val + r.q7.val + r.q8.val + r.q9.score + r.q10.score

theorem Yes3.score_le (y : Yes3) : y.score ≤ 4 := by cases y <;> decide

theorem AUDIT.total_range (r : AUDIT) : r.total ≤ 40 := by
  have := r.q1.isLt; have := r.q2.isLt; have := r.q3.isLt; have := r.q4.isLt; have := r.q5.isLt
  have := r.q6.isLt; have := r.q7.isLt; have := r.q8.isLt; have := Yes3.score_le r.q9; have := Yes3.score_le r.q10
  simp only [AUDIT.total]; omega

theorem AUDIT.range_attained : AUDIT.total ⟨0,0,0,0,0,0,0,0,.no,.no⟩ = 0 ∧
    AUDIT.total ⟨4,4,4,4,4,4,4,4,.yesLastYear,.yesLastYear⟩ = 40 := by decide

def AUDIT.zone (t : Nat) : Nat := if t ≥ 20 then 4 else if t ≥ 16 then 3 else if t ≥ 8 then 2 else 1

theorem AUDIT.zone_bounds : AUDIT.zone 7 = 1 ∧ AUDIT.zone 8 = 2 ∧ AUDIT.zone 15 = 2 ∧ AUDIT.zone 16 = 3 ∧
    AUDIT.zone 19 = 3 ∧ AUDIT.zone 20 = 4 ∧ AUDIT.zone 40 = 4 := by decide

/-! ## AIMS (ECDEU form 117): items 1–7 (movements) and 8–10 (global judgments) rated 0–4, items 11–12 (dental)
No/Yes. The form states no total score; none is defined here. -/
structure AIMS where
  (facial lips jaw tongue upper lower trunk : Fin 5)
  (severity incapacitation awareness : Fin 5)
  (teethProblems dentures : Bool)

def AIMS.itemCount : Nat := 12
theorem AIMS.groups : 7 + 3 + 2 = AIMS.itemCount := by decide

end Steward.Instruments
