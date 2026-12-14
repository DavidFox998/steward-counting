/-!
# Parallelism — colon length symmetry (David order 2026-12-13 23:00 PST)

Declaration (fixed before counting; full text in `extract.py`):
WLC 4.20 Ps.xml freeze SHA-256
`f8ca52eb40aff5bbcc69f5d9a4e6a668d93a5756d616e233986fa6602abec334`.
Token = main-text `<w>` (note words excluded; maqqef grain declared).
Primary panel = body only, superscription separated at the
`<note>KJV:Ps.n.1</note>` marker (as Inclusio). A body verse is
bisected iff exactly one token bears etnahta (U+0591) and it is not
final; colon lengths (a, b) in tokens. Tricolon proxy (secondary):
ole (U+05AB) before the etnahta splits colon 1.

HONEST LIMIT: semantic parallelism (synonymous / antithetic /
synthetic) is NOT proved or classified. Length symmetry of
accent-divided cola is a measurable proxy only; token count is not
stress or syllable count; Masoretic accents are a received reading
tradition, not direct evidence of the poets' meter. Lean proves
arithmetic over the extracted tables, not the extraction.
No axiom, no sorry.
-/

def sumList : List Nat → Nat
  | [] => 0
  | x :: xs => x + sumList xs

/-- Verse categories, primary (body) panel:
    bisected, no-etnahta, empty (wholly superscription). -/
def categories : List Nat := [2300, 160, 67]

theorem verses_total : sumList categories = 2527 := rfl

/-- |a - b| distribution over the 2,300 bisected body verses,
    for differences 0,1,2,3,4,5,6,7,8,9,10,11,12,14 (13 absent). -/
def diffCounts : List Nat := [756, 836, 255, 146, 110, 68, 65, 35, 15, 9, 1, 2, 1, 1]

theorem diff_closes : sumList diffCounts = 2300 := rfl

theorem equal_count : diffCounts[0]! = 756 := rfl

/-- Within 1 = equal + difference-1. -/
theorem within1_count : 756 + 836 = 1592 := rfl

/-- Within 2. -/
theorem within2_count : 1592 + 255 = 1847 := rfl

/-- Direction: equal + first-longer + second-longer closes. -/
theorem direction_closes : 756 + 1173 + 371 = 2300 := rfl

/-- First colon longer in a majority of bisected verses,
    and more than three times as often as second-longer. -/
theorem first_longer_majority : 2 * 1173 > 2300 := by decide
theorem first_longer_ratio : 1173 > 3 * 371 := by decide

/-- Colon token sums: mean a = 10234/2300 ≈ 4.45, mean b = 7704/2300 ≈ 3.35.
    Exact comparisons, no floats. -/
def sumA : Nat := 10234
def sumB : Nat := 7704

theorem mean_a_gt_b : sumA > sumB := by decide
theorem mean_a_bounds : 4 * 2300 < sumA ∧ sumA < 5 * 2300 := by decide
theorem mean_b_bounds : 3 * 2300 < sumB ∧ sumB < 4 * 2300 := by decide

/-- Equal cola are just under a third; within-1 just over two thirds. -/
theorem equal_under_third : 3 * 756 < 2300 := by decide
theorem within1_over_two_thirds : 3 * 1592 > 2 * 2300 := by decide

/-- Per-book table: (bisected, equal, within1, firstLonger, secondLonger). -/
def bookTable : List (Nat × Nat × Nat × Nat × Nat) :=
  [ (580, 171, 358, 321, 88)
  , (427, 126, 269, 231, 70)
  , (345, 127, 265, 157, 61)
  , (307, 121, 235, 134, 52)
  , (641, 211, 465, 330, 100) ]

theorem book_bisected_sum :
    sumList (bookTable.map (·.1)) = 2300 := rfl
theorem book_equal_sum :
    sumList (bookTable.map (·.2.1)) = 756 := rfl
theorem book_within1_sum :
    sumList (bookTable.map (·.2.2.1)) = 1592 := rfl
theorem book_first_longer_sum :
    sumList (bookTable.map (·.2.2.2.1)) = 1173 := rfl
theorem book_second_longer_sum :
    sumList (bookTable.map (·.2.2.2.2)) = 371 := rfl

/-- Every book: equal + first-longer + second-longer = bisected. -/
theorem book_rows_close :
    bookTable.all (fun r => r.2.1 + r.2.2.2.1 + r.2.2.2.2 == r.1) = true := rfl

/-- Named pairs: 3+3 commonest, then 4+3, 4+4, 3+4;
    qinah-shaped 3+2 against reverse 2+3. -/
theorem pair_3_3 : (479 : Nat) > 308 := by decide
theorem qinah_vs_reverse : (124 : Nat) > 3 * 36 := by decide
theorem balanced_pairs : 479 + 231 = 710 := rfl

/-- Ole position: in every bisected body verse bearing ole,
    the ole stands in colon 1 (260 of 260; 2,040 bear no ole). -/
theorem ole_closes : 260 + 2040 = 2300 := rfl

/-- Tricolon proxy: 260 verses, part sums 1228 / 874 / 788,
    all-equal 13, spread ≤ 1 in 84. -/
theorem tricolon_sums : 1228 + 874 + 788 = 2890 := rfl
theorem tricolon_spread_minority : 3 * 84 < 260 := by decide

/-- Secondary panel (all tokens, title included; never merged):
    2,330 bisected of 2,527, equal 753, within-1 1,592. -/
theorem secondary_closes : 2330 + 197 = 2527 := rfl
theorem secondary_within1 : 753 + 839 = 1592 := rfl
