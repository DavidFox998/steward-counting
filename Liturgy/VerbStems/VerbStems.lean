/-
Verb stems in the Psalter (David order 2026-12-13 23:17 PST).
Declaration in extract.py: WLC 4.20 Ps.xml freeze f8ca52eb...ec334 via
OSHB; main-text words, note words excluded, superscription included;
verb morph segment grain (HV<stem> first position, V<stem> later --
counting HV only misses prefixed verbs, caught in build). Primary
panel seven major stems; rare stems and conjugation forms secondary,
never merged. Sense not adjudicated: stem is the morphology's tag.
Prover limit: theorems over extracted tables, not extraction.
No axiom, no sorry.
-/
set_option maxRecDepth 16384

/-- Per-psalm primary stem counts, psalms 1..150 in order.
    Columns: Qal, Niphal, Piel, Pual, Hiphil, Hophal, Hithpael. -/
def perPsalm : List (List Nat) :=
  [[13, 0, 0, 0, 1, 0, 0], [19, 2, 6, 0, 2, 0, 1], [13, 0, 1, 0, 4, 0, 0], [20, 0, 2, 0, 4, 0, 0], [18, 1, 6, 0, 7, 0, 2], [16, 3, 3, 0, 5, 0, 0], [35, 1, 4, 0, 8, 0, 0], [9, 0, 4, 0, 2, 0, 1], [41, 6, 6, 0, 2, 0, 0], [40, 2, 4, 0, 7, 0, 0], [13, 1, 1, 0, 1, 0, 0], [10, 0, 4, 1, 4, 0, 1], [14, 1, 1, 0, 3, 0, 0], [16, 1, 1, 0, 5, 0, 0], [11, 4, 1, 0, 2, 0, 0], [16, 1, 3, 0, 2, 0, 0], [29, 1, 4, 0, 10, 0, 0], [71, 5, 22, 1, 24, 0, 6], [14, 6, 6, 0, 5, 0, 0], [13, 0, 6, 0, 3, 0, 0], [21, 1, 7, 0, 0, 0, 0], [44, 4, 15, 1, 13, 2, 1], [7, 0, 4, 0, 2, 0, 0], [12, 2, 1, 0, 0, 0, 0], [30, 0, 5, 0, 10, 0, 0], [18, 2, 3, 0, 2, 0, 1], [34, 0, 7, 0, 7, 0, 0], [19, 2, 3, 0, 3, 0, 0], [10, 0, 2, 0, 4, 0, 0], [14, 2, 8, 0, 7, 0, 1], [50, 4, 6, 1, 14, 0, 0], [17, 1, 2, 0, 8, 0, 1], [20, 3, 9, 0, 8, 0, 0], [35, 2, 8, 0, 7, 0, 1], [61, 4, 6, 0, 9, 0, 1], [15, 0, 1, 1, 6, 0, 1], [67, 12, 9, 2, 11, 1, 6], [31, 8, 6, 0, 6, 0, 0], [20, 4, 4, 0, 8, 0, 1], [43, 3, 12, 0, 5, 0, 0], [30, 0, 6, 0, 6, 0, 1], [22, 1, 3, 0, 4, 0, 1], [8, 0, 1, 0, 5, 0, 1], [31, 2, 16, 0, 11, 0, 1], [17, 2, 4, 0, 4, 4, 1], [18, 2, 4, 0, 3, 0, 0], [6, 3, 6, 0, 2, 0, 0], [14, 4, 5, 1, 1, 0, 0], [32, 4, 4, 0, 5, 0, 1], [35, 1, 10, 0, 10, 0, 0], [28, 4, 10, 0, 11, 0, 0], [18, 0, 4, 1, 2, 0, 1], [19, 1, 2, 0, 5, 0, 0], [12, 0, 2, 0, 5, 0, 1], [35, 1, 8, 1, 12, 0, 1], [23, 0, 8, 0, 3, 0, 1], [21, 2, 4, 0, 5, 0, 0], [20, 1, 4, 1, 1, 0, 2], [32, 1, 8, 0, 10, 0, 0], [16, 1, 6, 0, 8, 0, 0], [12, 0, 4, 0, 3, 0, 0], [13, 2, 6, 0, 1, 0, 0], [16, 2, 6, 0, 1, 0, 1], [18, 0, 3, 1, 7, 0, 1], [17, 2, 7, 1, 6, 0, 0], [30, 2, 9, 0, 9, 0, 0], [5, 0, 6, 0, 6, 0, 0], [55, 5, 12, 0, 9, 0, 2], [73, 7, 12, 0, 12, 1, 0], [11, 2, 5, 0, 2, 0, 0], [34, 4, 14, 0, 14, 0, 0], [24, 2, 5, 1, 7, 0, 2], [33, 1, 7, 1, 8, 0, 1], [33, 2, 10, 0, 8, 0, 0], [10, 2, 6, 0, 10, 0, 0], [10, 5, 3, 0, 4, 0, 0], [31, 4, 6, 0, 5, 0, 2], [90, 10, 25, 1, 48, 0, 3], [18, 1, 6, 0, 5, 0, 0], [23, 3, 9, 1, 13, 0, 0], [20, 0, 7, 0, 10, 0, 0], [13, 2, 1, 0, 2, 0, 1], [23, 5, 5, 0, 2, 0, 1], [15, 2, 3, 0, 3, 0, 0], [18, 2, 6, 0, 3, 0, 0], [23, 1, 7, 0, 8, 0, 0], [6, 2, 0, 4, 1, 0, 0], [25, 3, 6, 3, 7, 0, 0], [51, 11, 22, 0, 15, 0, 1], [21, 3, 5, 1, 4, 0, 0], [22, 0, 5, 1, 5, 0, 0], [18, 1, 3, 0, 8, 0, 1], [6, 5, 0, 0, 0, 0, 1], [27, 2, 7, 0, 12, 0, 2], [15, 1, 3, 0, 3, 0, 0], [21, 4, 4, 1, 0, 0, 0], [17, 2, 1, 0, 4, 0, 1], [11, 1, 5, 0, 4, 0, 0], [16, 1, 1, 0, 1, 0, 0], [5, 0, 1, 0, 2, 0, 0], [15, 2, 2, 0, 4, 0, 1], [42, 7, 8, 0, 7, 1, 0], [23, 0, 10, 0, 6, 0, 1], [53, 5, 19, 0, 7, 0, 0], [59, 3, 9, 0, 18, 0, 3], [56, 10, 17, 0, 27, 0, 5], [44, 5, 11, 0, 21, 0, 3], [11, 2, 6, 0, 5, 0, 0], [54, 8, 7, 0, 8, 0, 0], [11, 2, 0, 0, 1, 0, 0], [11, 3, 2, 0, 2, 0, 0], [19, 3, 2, 1, 1, 0, 0], [4, 0, 4, 2, 6, 0, 0], [12, 0, 0, 0, 0, 0, 0], [19, 0, 9, 0, 3, 0, 0], [19, 0, 8, 0, 4, 0, 1], [1, 0, 3, 0, 0, 0, 0], [43, 1, 4, 1, 11, 0, 0], [218, 10, 60, 1, 43, 0, 2], [8, 0, 1, 0, 2, 0, 0], [16, 0, 0, 0, 1, 0, 0], [12, 0, 2, 1, 1, 0, 0], [7, 0, 0, 0, 0, 0, 0], [13, 3, 0, 0, 0, 0, 0], [5, 1, 0, 0, 3, 0, 0], [17, 1, 0, 0, 2, 0, 0], [12, 0, 3, 0, 1, 0, 0], [6, 0, 1, 1, 0, 0, 0], [14, 1, 4, 0, 1, 0, 0], [8, 1, 3, 0, 2, 0, 0], [4, 1, 3, 0, 0, 0, 0], [19, 2, 8, 1, 6, 0, 0], [4, 0, 1, 0, 0, 0, 0], [3, 0, 3, 0, 0, 0, 0], [16, 0, 11, 0, 5, 0, 1], [11, 1, 1, 0, 9, 0, 0], [17, 0, 4, 0, 1, 0, 0], [11, 0, 2, 0, 7, 0, 0], [42, 6, 3, 3, 7, 0, 0], [20, 1, 3, 0, 6, 0, 0], [19, 3, 1, 0, 4, 0, 0], [14, 0, 1, 0, 8, 0, 2], [19, 1, 6, 0, 10, 0, 1], [19, 0, 6, 4, 6, 0, 0], [15, 2, 11, 1, 7, 0, 0], [16, 0, 6, 0, 1, 0, 0], [21, 1, 13, 0, 8, 0, 0], [4, 2, 13, 0, 2, 0, 0], [10, 1, 6, 0, 0, 0, 0], [0, 0, 13, 0, 0, 0, 0]]

/-- Per-book primary stem counts, books I..V, same columns. -/
def perBook : List (List Nat) :=
  [[1029, 89, 209, 7, 237, 3, 26], [715, 58, 198, 7, 184, 5, 17], [442, 56, 129, 10, 152, 0, 9], [427, 47, 100, 3, 112, 1, 15], [868, 62, 245, 16, 205, 0, 10]]

/-- Whole-Psalter primary stem totals, same columns. -/
def totals : List Nat := [3481, 312, 881, 43, 890, 9, 77]

/-- Rare stems per book (secondary, never merged):
    Polel, Polal, Hithpolel, Poel, Poal, Qal-passive, Pilpel,
    Pealal, Hithpalpel, Hishtaphel, Hithpoel. -/
def rarePerBook : List (List Nat) :=
  [[17, 6, 2, 6, 13], [1, 1, 1, 0, 0], [4, 10, 3, 1, 10], [4, 3, 2, 3, 0], [0, 0, 0, 1, 0], [0, 1, 1, 0, 0], [0, 1, 1, 1, 2], [1, 1, 0, 0, 0], [0, 0, 0, 0, 3], [4, 3, 2, 5, 2], [0, 0, 1, 0, 0]]

/-- Conjugation forms, all verb segments (secondary panel):
    perfect, sequential perfect, imperfect, sequential imperfect,
    imperative, participle, passive participle, infinitive absolute,
    infinitive construct, cohortative, jussive. -/
def forms : List Nat := [1405, 46, 1767, 333, 700, 858, 90, 17, 289, 154, 151]

def colSum (rows : List (List Nat)) (i : Nat) : Nat :=
  (rows.map fun r => r.getD i 0).foldr (· + ·) 0

theorem psalm_rows : perPsalm.length = 150 := by decide
theorem primary_total : totals.foldr (· + ·) 0 = 5693 := by decide
theorem totals_exact : totals = [3481, 312, 881, 43, 890, 9, 77] := by decide
theorem per_book_exact : perBook =
    [[1029, 89, 209, 7, 237, 3, 26], [715, 58, 198, 7, 184, 5, 17],
     [442, 56, 129, 10, 152, 0, 9], [427, 47, 100, 3, 112, 1, 15],
     [868, 62, 245, 16, 205, 0, 10]] := by decide
theorem book_totals : perBook.map (fun r => r.foldr (· + ·) 0) =
    [1600, 1184, 798, 705, 1406] := by decide
/-- Per-psalm columns sum to the whole-Psalter totals, stem by stem. -/
theorem columns_close : ∀ i ∈ [0, 1, 2, 3, 4, 5, 6],
    colSum perPsalm i = totals.getD i 0 := by decide
/-- Per-book columns sum to the same totals. -/
theorem books_close : ∀ i ∈ [0, 1, 2, 3, 4, 5, 6],
    colSum perBook i = totals.getD i 0 := by decide
theorem rare_total : (rarePerBook.map fun r => r.foldr (· + ·) 0).foldr (· + ·) 0
    = 117 := by decide
theorem verb_segments : 5693 + 117 = 5810 := by decide
theorem forms_close : forms.foldr (· + ·) 0 = 5810 := by decide
/-- Qal is the majority stem: more than all other primary stems together. -/
theorem qal_majority : 3481 > 5693 - 3481 := by decide
/-- Hophal is the rarest major stem, absent from books III and V. -/
theorem hophal_rare : ∀ n ∈ totals, 9 ≤ n := by decide
theorem hophal_absent_iii_v : (perBook.getD 2 []).getD 5 0 = 0 ∧
    (perBook.getD 4 []).getD 5 0 = 0 := by decide
/-- Every psalm carries at least one primary verb. -/
theorem every_psalm_verbs : ∀ r ∈ perPsalm, 0 < r.foldr (· + ·) 0 := by decide
/-- Psalm 119 carries the most primary verbs (334); no psalm exceeds it. -/
theorem ps119_most : ∀ r ∈ perPsalm, r.foldr (· + ·) 0 ≤ 334 := by decide

#print axioms primary_total
#print axioms columns_close
#print axioms per_book_exact
