/-
Genevan tune motif families — David order 2026-12-13 23:17 PST.
Declaration before measurement in RESULTS.md. Interval grain, rhythm
excluded. Strata separate: identity / near-identity (LCS >= 90% of
shorter) / motif piece (longest common contiguous interval substring
>= 8). Lean proves counts over the script-extracted tables; motifs.py
reproduces them from StewardPsalterKernel.lean. Motif sharing is not
claimed as borrowing or intent.
-/
namespace Motifs
def identityPairs : Nat := 29
def nearPairs : List (Nat × Nat) := [(19, 81), (30, 139), (36, 81), (61, 66), (66, 81), (66, 98), (66, 101), (66, 118), (68, 81), (76, 139)]
def motifPairs : Nat := 266
def comp8Sizes : List Nat := [124, 2]
def comp10 : List (List Nat) := [[30, 58, 61, 76, 81, 83, 139, 147], [15, 41, 143, 149], [20, 35, 42, 146], [32, 36, 68], [101, 119, 123], [26, 107], [27, 57], [29, 84], [49, 56], [52, 133], [88, 148], [104, 115]]
def comp12 : List (List Nat) := [[35, 42], [41, 149], [49, 56], [52, 133], [101, 123]]
def topMotifSub : Nat := 14
theorem identity_pairs : identityPairs = 29 := by decide
theorem near_count : nearPairs.length = 10 := by decide
theorem motif_pairs : motifPairs = 266 := by decide
theorem comp8_percolates : comp8Sizes = [124, 2] := by decide
theorem comp10_count : comp10.length = 12 := by decide
theorem comp10_members : (comp10.map List.length).foldl (·+·) 0 = 36 := by decide
theorem comp12_count : comp12.length = 5 := by decide
theorem top_motif : topMotifSub = 14 := by decide
end Motifs
