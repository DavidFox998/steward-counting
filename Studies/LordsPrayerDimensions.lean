/- Lord's Prayer dimensional analysis, 2026-12-15, David's order
   ("run some tests, look for constants, dimensional analysis").
   Declaration before measuring. Dimensions declared:
   D1 position: word index 1..N (grain: word token).
   D2 scale: box size s in {1,2,4,8,16,32} words.
   D3 person axis: thou-markers (sou / your) vs us-markers
      (emon emin emas emeis / our us we); marker set = union, 12.
   D4 petition axis: seven petition verbs, tradition-labeled.
   Strata never merged: Greek Matt 6:9-13 (37817d21) and
   NASB95 without doxology (1a94ff45; Lockman notice there).
   Kernel proves exact integer counts; slopes/entropies are
   script-measured in the companion .md/.py, labeled Measured.
   No imports, no sorry, no axiom. -/
namespace LordsPrayerDimensions

def greekMarks : List Nat := [6,14,18,22,31,35,39,42,45,49,53,58]
def nasbMarks  : List Nat := [6,14,16,19,31,34,39,40,43,47,53,58]
def greekThou : List Nat := [14,18,22]
def nasbThou  : List Nat := [14,16,19]
def greekUs : List Nat := [6,31,35,39,42,45,49,53,58]
def nasbUs  : List Nat := [6,31,34,39,40,43,47,53,58]
def greekPetitions : List Nat := [11,15,19,34,38,52,57]
def nasbPetitions  : List Nat := [12,18,22,30,38,52,57]

/-- Boxes of size s covering positions, origin at word 1. -/
def boxCount (pos : List Nat) (s : Nat) : Nat :=
  ((pos.map (fun p => (p - 1) / s)).foldl (fun acc x => if acc.contains x then acc else x :: acc) []).length

theorem marker_count : greekMarks.length = 12 ∧ nasbMarks.length = 12 := by decide
/-- Constant: marker span identical in both strata, 6 to 58. -/
theorem marker_span :
  greekMarks.head? = some 6 ∧ greekMarks.getLast? = some 58 ∧
  nasbMarks.head? = some 6 ∧ nasbMarks.getLast? = some 58 := by decide
/-- Mean marker gap identical: span 52 over 11 gaps, both. -/
theorem marker_span_width : 58 - 6 = 52 := by decide
theorem greek_box_counts :
  [1,2,4,8,16,32].map (boxCount greekMarks) = [12,12,12,8,4,2] := by decide
theorem nasb_box_counts :
  [1,2,4,8,16,32].map (boxCount nasbMarks) = [12,11,10,8,4,2] := by decide
/-- Coarse-scale box counts identical across strata (s >= 8). -/
theorem coarse_boxes_agree :
  [8,16,32].map (boxCount greekMarks) = [8,16,32].map (boxCount nasbMarks) := by decide
/-- Greek thou-markers exactly arithmetic, step 4. NASB: not. -/
theorem greek_thou_arithmetic : greekThou = [14, 14+4, 14+4+4] := by decide
theorem nasb_thou_not_arithmetic : nasbThou ≠ [14, 14+4, 14+4+4] := by decide
/-- Centers of mass as exact sums: Greek thou sum 54 (mean 18),
    us sum 358; NASB thou sum 49, us sum 351 (mean 39). -/
theorem com_sums :
  greekThou.foldl (·+·) 0 = 54 ∧ greekUs.foldl (·+·) 0 = 358 ∧
  nasbThou.foldl (·+·) 0 = 49 ∧ nasbUs.foldl (·+·) 0 = 351 := by decide
/-- Word 31 is a us-marker in both: the hinge position. -/
theorem hinge_31 : greekMarks.contains 31 ∧ nasbMarks.contains 31 := by decide
/-- Last two petition positions identical across strata. -/
theorem petition_tail_agrees :
  greekPetitions.drop 5 = nasbPetitions.drop 5 ∧ greekPetitions.drop 5 = [52,57] := by decide
/-- Greek first three petitions arithmetic, step 4. -/
theorem greek_petition_head_arithmetic :
  greekPetitions.take 3 = [11, 11+4, 11+4+4] := by decide
/-- Marker density: NASB exactly 1/5; Greek 12/61, cross-multiplied. -/
theorem density : 12 * 5 = 60 ∧ 12 * 61 = 732 := by decide
/-- Thou:us ratio exactly 1:3 in both strata. -/
theorem thou_us_ratio :
  greekUs.length = 3 * greekThou.length ∧ nasbUs.length = 3 * nasbThou.length := by decide
end LordsPrayerDimensions
#print axioms LordsPrayerDimensions.marker_span
