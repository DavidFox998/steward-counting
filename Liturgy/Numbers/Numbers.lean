/-
Numbers in the Psalms (David order 2026-12-13 23:00 PST).
Declaration in extract.py: WLC 4.20 Ps.xml freeze f8ca52eb...ec334 via OSHB;
declared numeral lexicon (cardinals, tens, hundred, thousand, myriad,
sevenfold, ordinals), lemma-segment grain, superscription included,
note words excluded. Morph Ac/Ao panel and dor/pa'am/yachid secondary
panels never merged. Prover limit: theorems over extracted tables,
not extraction. Sense not adjudicated. No axiom, no sorry.
-/
set_option maxRecDepth 16384

/-- Present numeral lemmas: (base Strong number, count). -/
def present : List (Nat × Nat) := [(259, 9), (8147, 2), (7651, 1), (6240, 1), (705, 1), (7657, 1), (8084, 1), (505, 8), (7233, 2), (7239, 1), (7659, 2), (7223, 2), (8067, 2)]

/-- Declared lexicon lemmas with zero occurrences. -/
def absent : List Nat := [7969, 702, 2568, 8337, 8083, 8672, 6235, 6242, 7970, 2572, 8346, 8673, 3967, 8145, 7992, 7243, 2549, 8345, 7637, 8066, 8671, 6224]

/-- Psalms carrying a primary numeral: (psalm, count). -/
def perPsalm : List (Nat × Nat) := [(3, 1), (6, 1), (12, 2), (14, 1), (27, 1), (34, 1), (50, 1), (53, 1), (60, 3), (62, 2), (68, 2), (79, 2), (82, 1), (84, 1), (89, 2), (90, 3), (91, 2), (95, 1), (105, 1), (106, 1), (119, 2), (139, 1)]

/-- Primary numerals per book I..V. -/
def perBook : List Nat := [7, 9, 6, 8, 3]

/-- Secondary panels per book: dor, pa'am, yachid. -/
def dorPerBook : List Nat := [8, 11, 15, 13, 12]
def paamPerBook : List Nat := [1, 2, 2, 1, 2]
def yachidPerBook : List Nat := [3, 1, 0, 0, 0]

theorem primary_total : (present.map Prod.snd).foldr (· + ·) 0 = 33 := by decide
theorem present_lemmas : present.length = 13 := by decide
theorem absent_lemmas : absent.length = 22 := by decide
theorem lexicon_size : present.length + absent.length = 35 := by decide
theorem psalms_with_numeral : perPsalm.length = 22 := by decide
theorem per_psalm_sum : (perPsalm.map Prod.snd).foldr (· + ·) 0 = 33 := by decide
theorem per_book_sum : perBook.foldr (· + ·) 0 = 33 := by decide
theorem per_book_exact : perBook = [7, 9, 6, 8, 3] := by decide
theorem max_per_psalm : ∀ p ∈ perPsalm, p.2 ≤ 3 := by decide
theorem dor_total : dorPerBook.foldr (· + ·) 0 = 59 := by decide
theorem paam_total : paamPerBook.foldr (· + ·) 0 = 8 := by decide
theorem yachid_total : yachidPerBook.foldr (· + ·) 0 = 4 := by decide
/-- Morph Ac/Ao panel (28) + noun/adjective forms (5) = primary (33):
    revavah x2, rishon x2, sevenfold noun-form x1. -/
theorem morph_reconciles : 28 + 5 = 33 := by decide
theorem one_is_commonest : ∀ p ∈ present, p.2 ≤ 9 := by decide
theorem thousand_second : (505, 8) ∈ present ∧ (259, 9) ∈ present := by decide

#print axioms primary_total
#print axioms per_book_exact
