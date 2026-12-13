-- Steward Psalms music: joint-pin / interval-invariance spots by decide.
-- Declaration 2026-12-13 01:25 PST. No sorry, no axioms.

set_option maxRecDepth 10000
def liteAux : List Int -> Int -> Int
  | [], _ => 0
  | v :: vs, i => i * v + liteAux vs (i + 1)
def liteS (vals : List Int) : Int := liteAux vals 1 % 1000003

def ps23Interval : List Int := [0, 1, 0, -5, 0, 2, 2, 1, -1, -2, 0, 7, -2, -2, -1, -4, 2, 2, 1, -1, -2, 0, 7, 3, 0, -8, 3, 2, -2, -2, -1, -2, -5, 7, 0, -2, -2, 0, 2, -2, 2, 2, 1, -1, 5, -2, -2, -1, -4, 2, 2, 1, -1, -2, -5, 12, -2, -2, -1, -2, -2, 4, 3, -2, -1, -2]
def ps23TransposedInterval : List Int := [0, 1, 0, -5, 0, 2, 2, 1, -1, -2, 0, 7, -2, -2, -1, -4, 2, 2, 1, -1, -2, 0, 7, 3, 0, -8, 3, 2, -2, -2, -1, -2, -5, 7, 0, -2, -2, 0, 2, -2, 2, 2, 1, -1, 5, -2, -2, -1, -4, 2, 2, 1, -1, -2, -5, 12, -2, -2, -1, -2, -2, 4, 3, -2, -1, -2]
def ps36Interval : List Int := [0, 0, 2, 2, -4, 4, 1, 2, 0, -2, -1, -2, -2, 4, 1, 2, 2, -2, -2, -1, -4, 2, -2, 0, 0, 2, 2, -4, 4, 1, 2, 0, -2, -1, -2, -2, 4, 1, 2, 2, -2, -2, -1, -4, 2, -2, 12, 0, 0, -1, -4, 2, 0, -2, 5, 0, 0, -1, -4, 2, 0, -2, -3, 1, 4, -2, -3, 1, -1, -2, 2, 1, 2, -2, -1, 0, -2, 5, 2, 2, 1, -1, -2, 0, -2, -7, 2, 2, 1, -1, -2, -2]
def ps68Interval : List Int := [0, 0, 2, 2, -4, 4, 1, 2, 0, -2, -1, -2, -2, 4, 1, 2, 2, -2, -2, -1, -4, 2, -2, 0, 0, 2, 2, -4, 4, 1, 2, 0, -2, -1, -2, -2, 4, 1, 2, 2, -2, -2, -1, -4, 2, -2, 12, 0, 0, -1, -4, 2, 0, -2, 5, 0, 0, -1, -4, 2, 0, -2, -3, 1, 4, -2, -3, 1, -1, -2, 2, 1, 2, -2, -1, 0, -2, 5, 2, 2, 1, -1, -2, 0, -2, -7, 2, 2, 1, -1, -2, -2]
def ps23TextA : List Int := [42, 39, 18, 65, 76, 20, 107, 67, 3, 44, 42, 55, 9, 46, 15, 14, 66, 65, 19, 48, 30, 63, 90, 36, 65, 65, 73, 18, 39, 18, 46, 46, 62, 81, 76, 14, 36, 19, 99, 133, 25, 70, 48, 42, 35, 88, 109, 18, 46]
def ps23TextB : List Int := [28, 120, 43, 57, 22, 35, 117, 4, 59, 9, 66, 46, 9, 26, 19, 112, 22, 31, 53, 41, 24, 1, 74, 57, 65, 21, 106, 25, 94, 13, 88, 41, 101, 9, 95, 117, 14, 40, 46, 87, 9, 95, 37, 121]

theorem interval_transposition_invariant :
    liteS ps23Interval = liteS ps23TransposedInterval := by decide
theorem contrafactum_36_68_interval_identical :
    liteS ps36Interval = liteS ps68Interval := by decide
theorem ps23_stanzas_text_separate :
    liteS ps23TextA ≠ liteS ps23TextB := by decide
theorem ps23_interval_lite_spot : liteS ps23Interval = 999873 := by decide
theorem ps36_interval_lite_spot : liteS ps36Interval = 999516 := by decide

#print axioms interval_transposition_invariant
#print axioms contrafactum_36_68_interval_identical
#print axioms ps23_stanzas_text_separate
#print axioms ps23_interval_lite_spot
#print axioms ps36_interval_lite_spot
