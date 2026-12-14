/- Refrain families: near-duplicate verse stratum (David order 2026-12-13 23:17).
   Declaration in DECLARATION.md, filed before measurement: Dice 2*LCS/(lenA+lenB) >= 0.70,
   LCS >= 4, exact-identical excluded (exact stratum separate, never merged).
   WLC freeze f8ca52eb, consonantal maqqef-split tokens, MT numbering, verses >=4 tokens.
   Prover limit: LCS/components script-computed; Lean checks encoded counts/arithmetic. -/
namespace RefrainFamilies

def eligibleVerses : Nat := 2511
def nearEdges : Nat := 66
def nearEdgesCross : Nat := 50
def nearEdgesWithin : Nat := 16
def exactPairsAll : Nat := 23
def exactPairsCross : Nat := 12
def exactPairsWithin : Nat := 11
def familySizes : List Nat := [11, 5, 3, 3, 3, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2]
def crossFamilySizes : List Nat := [11, 5, 3, 3, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2]
def withinFamilySizes : List Nat := [3, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2]

theorem edges_split : nearEdgesCross + nearEdgesWithin = nearEdges := by decide
theorem exact_split : exactPairsCross + exactPairsWithin = exactPairsAll := by decide
theorem family_count : familySizes.length = 42 := by decide
theorem cross_count : crossFamilySizes.length = 28 := by decide
theorem within_count : withinFamilySizes.length = 14 := by decide
theorem verses_in_families : familySizes.foldl (·+·) 0 = 99 := by decide
theorem largest_family : familySizes.head? = some 11 := by decide
theorem size_spectrum : (familySizes.filter (fun x => x = 2)).length = 37 := by decide
theorem triples : (familySizes.filter (fun x => x = 3)).length = 3 := by decide

end RefrainFamilies
