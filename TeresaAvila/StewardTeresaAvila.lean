/- Steward spot pins: Teresa of Avila, PD editions (see DECLARATION.md).
   a1z26 values; pair (L, T), Lite (L, S mod 1000003), S = sum (position * value).
   Declaration 2026-12-12 23:59 PST. No sorry, no axioms. -/

set_option maxRecDepth 10000

def wsum : List Nat → Nat → Nat
  | [], _ => 0
  | v :: vs, i => i * v + wsum vs (i + 1)

def pinCheck (vals : List Nat) (L T lite : Nat) : Prop :=
  vals.length = L ∧ vals.foldl (· + ·) 0 = T ∧ wsum vals 1 % 1000003 = lite

-- maxims: maxim1 (Maxim 1)
theorem maximsmaxim1 : pinCheck [13, 1, 14, 19, 13, 9, 14, 4, 9, 19, 12, 9, 11, 5, 7, 15, 15, 4, 7, 18, 15, 21, 14, 4, 23, 8, 9, 3, 8, 12, 5, 6, 20, 21, 14, 20, 9, 12, 12, 5, 4, 7, 18, 15, 23, 19, 20, 8, 15, 18, 14, 19, 1, 14, 4, 20, 8, 9, 19, 20, 12, 5, 19] 63 770 25705 := by unfold pinCheck; decide

-- poems: poem14 (Poem 14)
theorem poemspoem14 : pinCheck [20, 8, 5, 18, 5, 6, 18, 1, 9, 14, 15, 6, 1, 19, 15, 14, 7, 6, 15, 18, 1, 3, 12, 15, 20, 8, 9, 14, 7, 17, 21, 9, 5, 14, 15, 19, 20, 18, 1, 10, 15, 1, 3, 1, 4, 15, 14, 3, 5, 12, 12, 1, 13, 1, 9, 4, 5, 14, 23, 8, 15, 23, 1, 19, 9, 20, 2, 18, 15, 21, 7, 8, 20, 25, 15, 21, 8, 5, 18, 5, 6, 18, 15, 13, 15, 21, 20, 20, 8, 5, 22, 1, 12, 5, 15, 6, 13, 9, 19, 5, 18, 25, 7, 15, 4, 1, 14, 4, 13, 25, 8, 1, 16, 16, 25, 4, 5, 19, 20, 9, 14, 25] 122 1432 92055 := by unfold pinCheck; decide

-- maxims-additional: addmaxim1 (Additional maxim 1)
theorem maximsadditionaladdmaxim1 : pinCheck [12, 15, 22, 5, 13, 15, 18, 5, 1, 14, 4, 1, 3, 20, 13, 15, 18, 5, 21, 16, 18, 9, 7, 8, 20, 12, 25, 6, 15, 18, 14, 1, 18, 18, 15, 23, 9, 19, 20, 8, 5, 23, 1, 25] 44 573 13576 := by unfold pinCheck; decide

-- castle-paragraphs: VI.ix.15 (Mansion VI ch. IX para 15)
theorem castleparagraphsVIix15 : pinCheck [20, 8, 9, 18, 4, 12, 25, 23, 8, 5, 14, 16, 5, 15, 16, 12, 5, 19, 20, 18, 15, 14, 7, 12, 25, 4, 5, 19, 9, 18, 5, 1, 20, 8, 9, 14, 7, 20, 8, 5, 9, 13, 1, 7, 9, 14, 1, 20, 9, 15, 14, 13, 1, 11, 5, 19, 20, 8, 5, 13, 6, 1, 14, 3, 25, 20, 8, 5, 25, 19, 5, 5, 15, 18, 8, 5, 1, 18, 9, 20, 10, 21, 19, 20, 1, 19, 23, 8, 5, 14, 1, 13, 1, 14, 19, 13, 9, 14, 4, 9, 19, 19, 5, 20, 21, 16, 15, 14, 1, 19, 21, 2, 10, 5, 3, 20, 1, 12, 12, 4, 1, 25, 8, 5, 4, 18, 5, 1, 13, 19, 15, 6, 9, 20, 1, 20, 14, 9, 7, 8, 20] 141 1638 113779 := by unfold pinCheck; decide

-- poems: poem33 (Poem 33)
theorem poemspoem33 : pinCheck [19, 1, 9, 14, 20, 20, 5, 18, 5, 19, 1, 19, 2, 15, 15, 11, 13, 1, 18, 11, 14, 1, 4, 1, 20, 5, 20, 21, 18, 2, 5, 12, 5, 20, 14, 1, 21, 7, 8, 20, 4, 9, 19, 20, 21, 18, 2, 20, 8, 5, 5, 14, 1, 21, 7, 8, 20, 6, 18, 9, 7, 8, 20, 20, 8, 5, 5, 5, 22, 5, 18, 1, 12, 12, 20, 8, 9, 14, 7, 19, 1, 18, 5, 16, 1, 19, 19, 9, 14, 7, 7, 15, 4, 3, 8, 1, 14, 7, 5, 20, 8, 14, 5, 22, 5, 18, 16, 1, 20, 9, 5, 14, 3, 5, 5, 5, 18, 3, 15, 14, 17, 21, 5, 18, 19, 23, 9, 20, 8, 7, 15, 4, 6, 15, 18, 20, 8, 9, 14, 5, 15, 23, 14, 20, 8, 15, 21, 14, 15, 20, 8, 9, 14, 7, 4, 15, 19, 20, 12, 1, 3, 11, 8, 5, 19, 21, 9, 9, 9, 3, 5, 20, 8, 1, 12, 15, 14, 5] 178 2025 181795 := by unfold pinCheck; decide

#print axioms maximsmaxim1
#print axioms poemspoem14
#print axioms maximsadditionaladdmaxim1
#print axioms castleparagraphsVIix15
#print axioms poemspoem33
