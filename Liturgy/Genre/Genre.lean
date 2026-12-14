/-
Genre census of the Psalter — declaration before counting (2026-12-13, David order).
TRADITION, LABELED: primary genre per psalm below follows the received
Gunkel/Westermann form-critical tradition, declared as a partition (each psalm
exactly one primary genre). Genre assignment is scholarly tradition, NOT proved
by this kernel; contested psalms (e.g. 14/53 wisdom vs lament, 18 royal vs
thanksgiving, 89 royal vs lament, 106/108/139 hymn) take the declared primary
and the contest is printed in RESULTS.md. Theorems are only about where the
declared lists fall against structure already proved in this series: five books
(Liturgy b7eb11de), divine-name census (cc95dd02), Genevan meter signatures
(43a9bca6, phrase-length vector, phrase ends on long note ticks >= 8).
Royal list is the same declared list as Liturgy. Enthronement [47,93,96,97,98,99]
is a secondary tag inside hymn here, not a primary genre.
Prover limit: placement/counts of declared lists over declared extracted data;
no theorem proves genre, date, authorship, or historical use.
No axiom, no sorry. The kernel decides.
-/
def lament : List Nat := [3, 5, 6, 7, 10, 12, 13, 17, 22, 25, 26, 28, 31, 35, 38, 39, 41, 42, 43, 44, 51, 52, 54, 55, 56, 57, 58, 59, 60, 61, 63, 64, 69, 70, 71, 74, 77, 79, 80, 83, 85, 86, 88, 90, 94, 102, 109, 120, 123, 126, 129, 130, 137, 140, 141, 142, 143]
def thanksgiving : List Nat := [9, 30, 32, 34, 40, 66, 75, 92, 107, 116, 118, 124, 138]
def hymn : List Nat := [8, 24, 29, 33, 46, 47, 48, 50, 65, 67, 68, 76, 81, 87, 93, 95, 96, 97, 98, 99, 100, 103, 104, 105, 106, 108, 111, 113, 114, 115, 117, 122, 134, 135, 136, 139, 145, 146, 147, 148, 149, 150]
def wisdom : List Nat := [1, 14, 15, 19, 36, 37, 49, 53, 73, 78, 112, 119, 127, 128, 133]
def royal : List Nat := [2, 18, 20, 21, 45, 72, 89, 101, 110, 132, 144]
def trust : List Nat := [4, 11, 16, 23, 27, 62, 84, 91, 121, 125, 131]
def other : List Nat := [82]
def genres : List (List Nat) := [lament, thanksgiving, hymn, wisdom, royal, trust, other]
/-- Per-genre counts by book I..V, order as `genres`. -/
def byBook : List (List Nat) := [[17, 18, 8, 3, 11], [5, 1, 1, 1, 5], [4, 7, 3, 11, 17], [6, 2, 2, 0, 5], [4, 2, 1, 1, 3], [5, 1, 1, 1, 3], [0, 0, 1, 0, 0]]
/-- Per-genre divine-name totals [YHWH, Elohim, Adonai, El, Yah], order as `genres`
    (DivineNames census cc95dd02, lemma counts). -/
def nameTotals : List (List Nat) := [[190, 158, 35, 32, 5], [114, 22, 3, 3, 7], [209, 116, 7, 21, 29], [68, 27, 4, 11, 1], [57, 18, 4, 7, 1], [49, 17, 2, 2, 0], [0, 4, 0, 1, 0]]
/-- Per-genre distinct Genevan meter signatures, order as `genres` (43a9bca6 definition). -/
def distinctMeters : List Nat := [48, 13, 40, 14, 10, 11, 1]
theorem genre_counts : genres.map List.length = [57, 13, 42, 15, 11, 11, 1] := by decide
theorem partition_total : (genres.map List.length).foldl (·+·) 0 = 150 := by decide
set_option maxRecDepth 10000 in
theorem partition_nodup : (lament ++ thanksgiving ++ hymn ++ wisdom ++ royal ++ trust ++ other).Nodup := by decide
theorem byBook_row_sums : byBook.map (fun r => r.foldl (·+·) 0) = genres.map List.length := by decide
theorem byBook_col_sums : [0,1,2,3,4].map (fun i => (byBook.map (fun r => r.getD i 0)).foldl (·+·) 0) = [41,31,17,17,44] := by decide
theorem yhwh_total : (nameTotals.map (fun r => r.getD 0 0)).foldl (·+·) 0 = 687 := by decide
theorem elohim_total : (nameTotals.map (fun r => r.getD 1 0)).foldl (·+·) 0 = 362 := by decide
theorem distinct_meters_declared : distinctMeters = [48, 13, 40, 14, 10, 11, 1] := by decide
#print axioms partition_nodup
#print axioms yhwh_total
