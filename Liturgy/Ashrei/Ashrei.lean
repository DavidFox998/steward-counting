/-
Ashrei census of the Psalter — declaration before counting
(2026-12-13, David order). Source WLC 4.20 Ps.xml via OSHB, freeze
SHA-256 f8ca52eb…ec334 (same freeze as the Liturgy series).
Panels distinguished, never merged:
  ashrei  = lemma 835 (אשרי), incl. suffixed 128:2; NOT 834 (relative)
            and NOT 838 ("step"; consonantal homograph, see RESULTS).
  barukh  = lemma 1288 Qal passive participle (morph Vqs*), incl.
            plural 115:15.
Secondary panels in RESULTS/ashrei.json only: mevorakh (VPs*),
all lemma-1288 tokens, berakhah noun (1293).
Crossings: five books (Liturgy b7eb11de); declared genre partition
(Genre 434a4b0d, tradition-labeled there, not proved here).
Locations are (psalm, MT verse) from the freeze; token index in
ashrei.json. Prover limit: Lean proves counts/placement over these
extracted lists, not the extraction; lemma/morph identity is OSHB's.
No axiom, no sorry. The kernel decides.
-/
def ashrei : List (Nat × Nat) := [(1, 1), (2, 12), (32, 1), (32, 2), (33, 12), (34, 9), (40, 5), (41, 2), (65, 5), (84, 5), (84, 6), (84, 13), (89, 16), (94, 12), (106, 3), (112, 1), (119, 1), (119, 2), (127, 5), (128, 1), (128, 2), (137, 8), (137, 9), (144, 15), (144, 15), (146, 5)]
def barukh : List (Nat × Nat) := [(18, 47), (28, 6), (31, 22), (41, 14), (66, 20), (68, 20), (68, 36), (72, 18), (72, 19), (89, 53), (106, 48), (115, 15), (118, 26), (119, 12), (124, 6), (135, 21), (144, 1)]
def ashreiByBook : List Nat := [8, 1, 4, 2, 11]
def barukhByBook : List Nat := [4, 5, 1, 1, 6]
/-- Genre order: lament, thanksgiving, hymn, wisdom, royal, trust, other. -/
def ashreiByGenre : List Nat := [4, 4, 4, 7, 4, 3, 0]
def barukhByGenre : List Nat := [3, 3, 5, 1, 5, 0, 0]
def ashreiPsalms : List Nat := [1, 2, 32, 33, 34, 40, 41, 65, 84, 89, 94, 106, 112, 119, 127, 128, 137, 144, 146]
def barukhPsalms : List Nat := [18, 28, 31, 41, 66, 68, 72, 89, 106, 115, 118, 119, 124, 135, 144]
theorem ashrei_total : ashrei.length = 26 := by decide
theorem barukh_total : barukh.length = 17 := by decide
theorem ashrei_psalm_count : ashreiPsalms.length = 19 := by decide
theorem barukh_psalm_count : barukhPsalms.length = 15 := by decide
theorem ashrei_by_book_sums : ashreiByBook.foldl (·+·) 0 = ashrei.length := by decide
theorem barukh_by_book_sums : barukhByBook.foldl (·+·) 0 = barukh.length := by decide
theorem ashrei_by_genre_sums : ashreiByGenre.foldl (·+·) 0 = ashrei.length := by decide
theorem barukh_by_genre_sums : barukhByGenre.foldl (·+·) 0 = barukh.length := by decide
/-- Locations are not quite nodup: 144:15 carries ashrei twice. -/
theorem ashrei_dup_144_15 : ashrei.count (144, 15) = 2 := by decide
theorem barukh_nodup : barukh.Nodup := by decide
/-- Gateway frame: ashrei opens the book (1:1) and stands in 2:12. -/
theorem gateway : ashrei.head? = some (1, 1) ∧ ashrei.count (2, 12) = 1 := by decide
/-- Book-end doxologies carry barukh: 41:14, 72:18, 89:53, 106:48. -/
theorem doxology_barukh :
    barukh.count (41, 14) = 1 ∧ barukh.count (72, 18) = 1 ∧
    barukh.count (89, 53) = 1 ∧ barukh.count (106, 48) = 1 := by decide
#print axioms ashrei_total
#print axioms doxology_barukh
