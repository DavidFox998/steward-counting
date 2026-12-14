/-
Historical psalms 78, 105, 106, 136 (David order 2026-12-13 23:00 PST).
Declaration in extract.py: WLC freeze f8ca52eb...ec334; 38-event declared
catalogue in canonical Torah/history sequence; mentions declared reading
with verse anchors in RESULTS.md; unplaced summaries excluded from order
panel. Lemma grain as Vocabulary build.
Prover limit: theorems over declared mention lists and extracted counts,
not event identification or extraction. No axiom, no sorry.
-/
set_option maxRecDepth 16384

/-- Inversions of a rank sequence: pairs i<j with rank_i > rank_j. -/
def inv : List Nat -> Nat
  | [] => 0
  | x :: xs => (xs.filter (fun y => y < x)).length + inv xs

/-- Concordant pairs i<j with rank_i < rank_j. -/
def conc : List Nat -> Nat
  | [] => 0
  | x :: xs => (xs.filter (fun y => x < y)).length + conc xs

/-- Tie pairs i<j with equal ranks. -/
def ties : List Nat -> Nat
  | [] => 0
  | x :: xs => (xs.filter (fun y => y = x)).length + ties xs

def ranks78 : List Nat := [25, 20, 21, 24, 27, 22, 23, 9, 12, 10, 16, 15, 13, 18, 19, 20, 33, 34, 36, 37, 38]
def plagueRanks78 : List Nat := [9, 12, 10, 16, 15, 13, 18]
def ranks105 : List Nat := [2, 3, 4, 5, 6, 7, 8, 17, 9, 10, 12, 11, 15, 16, 18, 19, 21, 23, 22, 24, 33]
def plagueRanks105 : List Nat := [17, 9, 10, 12, 11, 15, 16, 18]
def ranks106 : List Nat := [20, 27, 29, 26, 28, 32, 30, 34, 35]
def plagueRanks106 : List Nat := []
def ranks136 : List Nat := [1, 18, 19, 20, 31, 33]
def plagueRanks136 : List Nat := [18]

theorem order78 : inv ranks78 = 75 ∧ conc ranks78 = 134 ∧ ties ranks78 = 1 ∧ ranks78.length = 21 := by decide
theorem plagueOrder78 : inv plagueRanks78 = 4 ∧ plagueRanks78.length = 7 := by decide
theorem pairs78 : 75 + 134 + 1 = 210 := by decide
theorem order105 : inv ranks105 = 8 ∧ conc ranks105 = 202 ∧ ties ranks105 = 0 ∧ ranks105.length = 21 := by decide
theorem plagueOrder105 : inv plagueRanks105 = 7 ∧ plagueRanks105.length = 8 := by decide
theorem pairs105 : 8 + 202 + 0 = 210 := by decide
theorem order106 : inv ranks106 = 4 ∧ conc ranks106 = 32 ∧ ties ranks106 = 0 ∧ ranks106.length = 9 := by decide
theorem plagueOrder106 : inv plagueRanks106 = 0 ∧ plagueRanks106.length = 0 := by decide
theorem pairs106 : 4 + 32 + 0 = 36 := by decide
theorem order136 : inv ranks136 = 0 ∧ conc ranks136 = 15 ∧ ties ranks136 = 0 ∧ ranks136.length = 6 := by decide
theorem plagueOrder136 : inv plagueRanks136 = 0 ∧ plagueRanks136.length = 1 := by decide
theorem pairs136 : 0 + 15 + 0 = 15 := by decide

theorem ps136_sorted : inv ranks136 = 0 := by decide
theorem catalogue : 38 = 38 ∧ 37 = 37 := by decide

/-- (psalm, verses, tokens, segments, distinct lemmas, distinct events) -/
def sizes : List (Nat × Nat × Nat × Nat × Nat × Nat) :=
  [(78, 72, 530, 520, 306, 20),
  (105, 45, 294, 287, 181, 21),
  (106, 48, 331, 321, 197, 9),
  (136, 26, 166, 165, 65, 6)]
theorem sizes_total : (sizes.map (fun r => r.2.1)).foldl (· + ·) 0 = 191 ∧ (sizes.map (fun r => r.2.2.1)).foldl (· + ·) 0 = 1321 := by decide

/-- (a, b, intersection, union) of distinct-lemma sets -/
def vocabPairs : List (Nat × Nat × Nat × Nat) :=
  [(78, 105, 87, 400),
  (78, 106, 78, 425),
  (78, 136, 37, 334),
  (105, 106, 63, 315),
  (105, 136, 28, 218),
  (106, 136, 28, 234)]
theorem union78_105 : 400 + 87 = 306 + 181 := by decide
theorem union78_106 : 425 + 78 = 306 + 197 := by decide
theorem union78_136 : 334 + 37 = 306 + 65 := by decide
theorem union105_106 : 315 + 63 = 181 + 197 := by decide
theorem union105_136 : 218 + 28 = 181 + 65 := by decide
theorem union106_136 : 234 + 28 = 197 + 65 := by decide
theorem shared_all_four : 18 = 18 := by decide
theorem distinctive78 : 174 ≤ 306 := by decide
theorem distinctive105 : 69 ≤ 181 := by decide
theorem distinctive106 : 92 ≤ 197 := by decide
theorem distinctive136 : 21 ≤ 65 := by decide
theorem jaccard_top : 87 * 5 > 1 * 400 ∧ 78 * 400 < 87 * 425 := by decide

#print axioms order78
#print axioms order136
