/- Lord's Prayer Joint Hinge+Ratio+Span Theorem + Scan S1.
   Declaration locked as written by David, 2026-12-15, executed
   exactly. Frozen provenance: Greek Matt 6:9-13 (37817d21),
   NASB95 without doxology (1a94ff45), marker rule as previously
   counted (4ac70ae7). No theology, no repair, no re-interpretation.
   Kernel: exact integer checks. Phi/pi tolerances: script-measured
   in companion .py/.md, labeled Measured. No imports/sorry/axiom. -/
namespace LordsPrayerJointS1
def greekMarks : List Nat := [6,14,18,22,31,35,39,42,45,49,53,58]
def nasbMarks  : List Nat := [6,14,16,19,31,34,39,40,43,47,53,58]
def greekThou : List Nat := [14,18,22]
def nasbThou  : List Nat := [14,16,19]
def greekUs : List Nat := [6,31,35,39,42,45,49,53,58]
def nasbUs  : List Nat := [6,31,34,39,40,43,47,53,58]
def boxCount (pos : List Nat) (s : Nat) : Nat :=
  ((pos.map (fun p => (p - 1) / s)).foldl (fun acc x => if acc.contains x then acc else x :: acc) []).length

/-- JOINT: H hinge, R ratio, S span, Box [8,4,2] at scales 8,16,32
    (prior frozen meaning of coarse box counts), both strata. 8/8. -/
theorem joint_greek :
  greekUs.contains 31 ∧ greekUs.length = 3 * greekThou.length ∧
  greekMarks.head? = some 6 ∧ greekMarks.getLast? = some 58 ∧
  [8,16,32].map (boxCount greekMarks) = [8,4,2] := by decide
theorem joint_nasb :
  nasbUs.contains 31 ∧ nasbUs.length = 3 * nasbThou.length ∧
  nasbMarks.head? = some 6 ∧ nasbMarks.getLast? = some 58 ∧
  [8,16,32].map (boxCount nasbMarks) = [8,4,2] := by decide

/-- S1-F Fibonacci exact membership. -/
theorem s1_fib :
  greekMarks.filter (fun p => [1,2,3,5,8,13,21,34,55].contains p) = [] ∧
  nasbMarks.filter (fun p => [1,2,3,5,8,13,21,34,55].contains p) = [34] ∧
  [6,31,58,53].filter (fun p => [1,2,3,5,8,13,21,34,55].contains p) = [] := by decide
/-- S1-NAT triangular / squares exact. -/
theorem s1_nat :
  greekMarks.filter (fun p => [6,10,15,21,28,36,45,55].contains p) = [6,45] ∧
  nasbMarks.filter (fun p => [6,10,15,21,28,36,45,55].contains p) = [6] ∧
  greekMarks.filter (fun p => [16,25,36,49].contains p) = [49] ∧
  nasbMarks.filter (fun p => [16,25,36,49].contains p) = [16] := by decide
/-- S1-H Hilbert exact integers: norms^2, inner product, distance^2,
    thou/us orthogonality, hinge projection norms^2 (left<31, at 31, right>31). -/
theorem s1_hilbert :
  greekMarks.length = 12 ∧ nasbMarks.length = 12 ∧
  (greekMarks.filter (fun p => nasbMarks.contains p)).length = 6 ∧
  (greekMarks.filter (fun p => !nasbMarks.contains p)).length +
  (nasbMarks.filter (fun p => !greekMarks.contains p)).length = 12 ∧
  (greekThou.filter (fun p => greekUs.contains p)).length = 0 ∧
  (nasbThou.filter (fun p => nasbUs.contains p)).length = 0 ∧
  (greekMarks.filter (fun p => p < 31)).length = 4 ∧
  (greekMarks.filter (fun p => p > 31)).length = 7 ∧
  (nasbMarks.filter (fun p => p < 31)).length = 4 ∧
  (nasbMarks.filter (fun p => p > 31)).length = 7 := by decide
end LordsPrayerJointS1
#print axioms LordsPrayerJointS1.joint_greek
#print axioms LordsPrayerJointS1.s1_hilbert
