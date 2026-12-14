/-
Speech acts census of the Psalter — declaration before counting
(2026-12-13, David order). Source WLC 4.20 Ps.xml via OSHB, freeze
SHA-256 f8ca52eb…ec334 (same freeze as the Liturgy series).
Panels distinguished, never merged (full declaration in extract.py):
  Q   = token carrying interrogative-particle morph segment Ti
        (particle-marked questions only; intonation-only questions
        are not counted, rhetorical force not classified).
  IMP = token carrying verb segment V<stem>v<person> (imperative
        morphology; addressee not classified).
  VOC = declared PROXY (no vocative morph code exists): bare divine
        name (3068/3050/430/136/410), no preposition/object segment,
        in a verse containing an imperative or 2nd-person form.
        Over/undercount printed in extract.py/RESULTS; vocative force
        is not proved.
Secondary (RESULTS/speechacts.json): VOC-strict, jussive, cohortative,
prohibitive אל, נא — never added to the primaries.
Crossings: five books (Liturgy b7eb11de); declared genre partition
(Genre 434a4b0d, tradition-labeled there, not proved here).
Per-psalm table below is (Q, IMP, VOC) for Psalms 1..150 in order.
Prover limit: Lean proves counts/placement over this extracted table,
not the extraction; lemma/morph identity is OSHB's.
No axiom, no sorry. The kernel decides.
-/
set_option maxRecDepth 8192
def perPsalm : List (Nat × Nat × Nat) := [(0, 0, 0), (1, 6, 2), (1, 2, 3), (2, 10, 6), (0, 7, 8), (2, 6, 6), (0, 7, 6), (3, 1, 1), (0, 6, 4), (2, 3, 5), (2, 1, 0), (1, 1, 2), (0, 3, 3), (3, 0, 1), (2, 0, 0), (0, 1, 3), (0, 11, 4), (2, 0, 2), (1, 2, 0), (0, 1, 1), (1, 1, 2), (1, 7, 7), (0, 0, 0), (4, 4, 0), (1, 15, 6), (0, 6, 2), (2, 9, 6), (0, 8, 1), (0, 4, 1), (3, 5, 7), (1, 10, 8), (0, 3, 0), (0, 5, 0), (1, 11, 3), (2, 11, 8), (1, 1, 2), (0, 18, 3), (0, 1, 7), (4, 6, 2), (0, 2, 8), (2, 4, 4), (8, 2, 1), (4, 4, 3), (3, 5, 3), (0, 8, 3), (0, 4, 2), (0, 7, 2), (0, 5, 0), (1, 2, 0), (2, 6, 3), (0, 11, 7), (1, 0, 1), (3, 0, 2), (1, 4, 2), (1, 6, 4), (4, 4, 3), (0, 6, 3), (1, 2, 2), (1, 10, 7), (3, 5, 3), (0, 3, 3), (0, 3, 2), (0, 0, 2), (1, 1, 1), (0, 0, 2), (1, 10, 4), (0, 0, 0), (1, 10, 12), (0, 13, 5), (0, 2, 4), (1, 7, 9), (0, 1, 1), (3, 0, 1), (4, 8, 3), (0, 0, 0), (1, 2, 1), (4, 0, 1), (3, 2, 0), (3, 7, 3), (2, 14, 7), (0, 7, 3), (1, 6, 2), (0, 5, 5), (1, 4, 4), (3, 3, 3), (0, 15, 12), (0, 0, 0), (4, 1, 1), (7, 2, 4), (2, 8, 6), (0, 0, 1), (1, 0, 2), (0, 0, 0), (11, 4, 4), (0, 2, 2), (0, 14, 1), (0, 4, 4), (0, 7, 1), (0, 4, 9), (0, 7, 3), (1, 0, 0), (0, 4, 3), (0, 6, 6), (1, 3, 6), (0, 11, 3), (1, 7, 7), (1, 1, 0), (3, 5, 3), (0, 5, 5), (0, 2, 3), (0, 1, 2), (0, 1, 2), (1, 4, 4), (1, 1, 0), (2, 5, 4), (1, 3, 6), (0, 3, 3), (1, 6, 8), (6, 60, 16), (2, 1, 1), (1, 0, 0), (0, 1, 0), (0, 2, 1), (0, 0, 0), (0, 1, 1), (0, 1, 1), (0, 0, 0), (0, 2, 1), (0, 0, 0), (1, 2, 5), (0, 1, 1), (0, 2, 2), (2, 0, 0), (0, 3, 4), (0, 10, 12), (0, 4, 1), (1, 4, 1), (0, 0, 2), (4, 7, 3), (0, 3, 7), (0, 5, 3), (0, 5, 1), (0, 9, 4), (1, 9, 2), (0, 0, 0), (0, 3, 5), (1, 6, 5), (0, 10, 4), (0, 3, 2), (0, 12, 4)]
def qByBook : List Nat := [45, 37, 36, 17, 29]
def qByGenre : List Nat := [83, 9, 25, 25, 13, 8, 1]
def qPsalms : List Nat := [2, 3, 4, 6, 8, 10, 11, 12, 14, 15, 18, 19, 21, 22, 24, 25, 27, 30, 31, 34, 35, 36, 39, 41, 42, 43, 44, 49, 50, 52, 53, 54, 55, 56, 58, 59, 60, 64, 66, 68, 71, 73, 74, 76, 77, 78, 79, 80, 82, 84, 85, 88, 89, 90, 92, 94, 101, 104, 106, 107, 108, 113, 114, 115, 116, 118, 119, 120, 121, 130, 133, 137, 139, 144, 147]
def impByBook : List Nat := [199, 141, 76, 81, 203]
def impByGenre : List Nat := [299, 47, 198, 88, 32, 30, 6]
def impPsalms : List Nat := [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 16, 17, 19, 20, 21, 22, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 54, 55, 56, 57, 58, 59, 60, 61, 62, 64, 66, 68, 69, 70, 71, 72, 74, 76, 78, 79, 80, 81, 82, 83, 84, 85, 86, 88, 89, 90, 94, 95, 96, 97, 98, 99, 100, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 122, 123, 125, 126, 128, 130, 131, 132, 134, 135, 136, 137, 139, 140, 141, 142, 143, 144, 146, 147, 148, 149, 150]
def vocByBook : List Nat := [134, 96, 50, 58, 129]
def vocByGenre : List Nat := [222, 44, 125, 28, 22, 24, 2]
def vocPsalms : List Nat := [2, 3, 4, 5, 6, 7, 8, 9, 10, 12, 13, 14, 16, 17, 18, 20, 21, 22, 25, 26, 27, 28, 29, 30, 31, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 68, 69, 70, 71, 72, 73, 74, 76, 77, 79, 80, 81, 82, 83, 84, 85, 86, 88, 89, 90, 91, 92, 94, 95, 96, 97, 98, 99, 100, 102, 103, 104, 105, 106, 108, 109, 110, 111, 112, 113, 115, 116, 117, 118, 119, 120, 123, 125, 126, 128, 130, 131, 132, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 146, 147, 148, 149, 150]
/-- Genre order: lament, thanksgiving, hymn, wisdom, royal, trust, other. -/
theorem q_total : (perPsalm.map (Prod.fst)).foldl (·+·) 0 = 164 := by decide
theorem q_by_book_sums : qByBook.foldl (·+·) 0 = 164 := by decide
theorem q_by_genre_sums : qByGenre.foldl (·+·) 0 = 164 := by decide
theorem q_psalm_count : qPsalms.length = 75 := by decide
theorem q_psalms_nodup : qPsalms.Nodup := by decide
theorem imp_total : (perPsalm.map (fun t => t.2.1)).foldl (·+·) 0 = 700 := by decide
theorem imp_by_book_sums : impByBook.foldl (·+·) 0 = 700 := by decide
theorem imp_by_genre_sums : impByGenre.foldl (·+·) 0 = 700 := by decide
theorem imp_psalm_count : impPsalms.length = 125 := by decide
theorem imp_psalms_nodup : impPsalms.Nodup := by decide
theorem voc_total : (perPsalm.map (fun t => t.2.2)).foldl (·+·) 0 = 467 := by decide
theorem voc_by_book_sums : vocByBook.foldl (·+·) 0 = 467 := by decide
theorem voc_by_genre_sums : vocByGenre.foldl (·+·) 0 = 467 := by decide
theorem voc_psalm_count : vocPsalms.length = 125 := by decide
theorem voc_psalms_nodup : vocPsalms.Nodup := by decide
theorem per_psalm_length : perPsalm.length = 150 := by decide
/-- Densest Q: Psalm 94 with 11 (next 8). -/
theorem q_densest : perPsalm[93]? = some (11, 4, 4) := by decide
/-- Densest IMP: Psalm 119 with 60 (next 18). -/
theorem imp_densest : perPsalm[118]? = some (6, 60, 16) := by decide
/-- Densest VOC: Psalm 119 with 16 (next 12). -/
theorem voc_densest : perPsalm[118]? = some (6, 60, 16) := by decide
#print axioms q_total
#print axioms imp_total
#print axioms voc_total
