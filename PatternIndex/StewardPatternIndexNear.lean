/- Steward Pattern Index — subsequence near-matcher Lean spot.
   Nearest pair by longest common contiguous run (sign alphabet):
   partial Q000751 e G (legible remainder, 188 signs, legibility 0.9741)
   vs clean Q000751 e H (120 signs). Longest common run: 53 signs,
   the Kesh refrain tail. Sign tokens encoded as Nat ids (bijection on the
   union alphabet of the two sequences; encoding preserves equality).
   Declaration: NEAR-DECLARATION.md, 2026-12-13. -/

set_option maxRecDepth 8192

def partialEG : List Nat := [1, 2, 3, 4, 5, 6, 7, 8, 9, 2, 3, 10, 11, 12, 1, 13, 14, 4, 15, 16, 17, 12, 18, 16, 1, 19, 20, 21, 22, 23, 24, 25, 26, 20, 21, 27, 4, 28, 29, 16, 19, 29, 30, 25, 31, 20, 21, 32, 33, 8, 34, 25, 31, 20, 21, 35, 5, 36, 15, 16, 1, 37, 20, 21, 38, 5, 39, 40, 41, 41, 42, 43, 44, 21, 9, 5, 6, 45, 25, 42, 46, 20, 21, 42, 43, 44, 20, 47, 16, 48, 42, 47, 49, 50, 51, 52, 53, 13, 15, 16, 20, 54, 18, 4, 18, 53, 13, 1, 15, 16, 55, 29, 56, 4, 57, 20, 6, 58, 24, 4, 59, 60, 61, 13, 57, 20, 62, 63, 4, 36, 64, 12, 5, 65, 4, 3, 66, 8, 48, 67, 68, 26, 54, 7, 69, 47, 43, 20, 70, 54, 71, 41, 3, 66, 8, 72, 67, 68, 26, 73, 74, 75, 20, 54, 75, 74, 16, 3, 66, 8, 16, 25, 8, 25, 67, 69, 76, 68, 77, 1, 78, 78, 78, 78, 78, 78, 79, 24]

def cleanEH : List Nat := [1, 80, 67, 51, 81, 82, 8, 33, 1, 67, 83, 54, 76, 84, 19, 62, 28, 54, 40, 3, 85, 14, 54, 4, 25, 54, 75, 48, 86, 23, 24, 87, 86, 88, 21, 89, 5, 90, 91, 29, 56, 57, 4, 92, 50, 93, 94, 30, 95, 96, 19, 35, 53, 43, 27, 1, 38, 38, 16, 97, 98, 37, 99, 65, 4, 3, 66, 8, 48, 67, 68, 26, 54, 7, 69, 47, 43, 20, 70, 54, 71, 41, 3, 66, 8, 72, 67, 68, 26, 73, 74, 75, 20, 54, 75, 74, 16, 3, 66, 8, 16, 25, 8, 25, 67, 69, 76, 68, 77, 1, 78, 78, 78, 78, 78, 78, 78, 78, 79, 24]

def refrainRun : List Nat := [65, 4, 3, 66, 8, 48, 67, 68, 26, 54, 7, 69, 47, 43, 20, 70, 54, 71, 41, 3, 66, 8, 72, 67, 68, 26, 73, 74, 75, 20, 54, 75, 74, 16, 3, 66, 8, 16, 25, 8, 25, 67, 69, 76, 68, 77, 1, 78, 78, 78, 78, 78, 78]

/-- Contiguous-subsequence checker: run occurs as a window of l. -/
def isContiguousSubseq (run l : List Nat) : Bool :=
  (List.range (l.length + 1)).any fun a => (l.drop a).take run.length == run

-- The 53-sign refrain run is a contiguous subsequence of the partial's
-- legible remainder (witness offset 133) ...
theorem run_in_partial : isContiguousSubseq refrainRun partialEG = true := by decide

-- ... and of the clean division (witness offset 63).
theorem run_in_clean : isContiguousSubseq refrainRun cleanEH = true := by decide

-- Explicit witnesses, checked directly.
theorem run_witness_partial :
    (partialEG.drop 133).take refrainRun.length = refrainRun := by decide

theorem run_witness_clean :
    (cleanEH.drop 63).take refrainRun.length = refrainRun := by decide

-- The whole legible remainder is NOT a contiguous subsequence of the clean
-- division (exact case of the near rule; the <=1-edit scan found min edit
-- 125 for this pair, measured in NEAR-RESULTS.md).
theorem whole_not_subseq : isContiguousSubseq partialEG cleanEH = false := by decide

#print axioms run_in_partial
#print axioms run_in_clean
#print axioms run_witness_partial
#print axioms run_witness_clean
#print axioms whole_not_subseq
