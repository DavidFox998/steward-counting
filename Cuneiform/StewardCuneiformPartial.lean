-- Steward cuneiform K14 pooled hymns, secondary partial stratum: Lite spot pins.
-- Declaration in PARTIAL-DECLARATION.md. Each theorem recomputes a partial
-- division's Lite pin (L_legible, S mod 1000003) over legible units only,
-- positions counted over the legible sequence (compressed where units missing).
set_option maxRecDepth 10000

def posSum : Nat → List Nat → Nat
  | _, [] => 0
  | i, v :: rest => i * v + posSum (i + 1) rest

def litePin (vals : List Nat) : Nat × Nat :=
  (vals.length, posSum 1 vals % 1000003)

-- Q000426 cagbatuku A, 2 lines, legibility 0.778 (7/9 units), bad {'ellipsis': 2}
theorem q000426_cagbatuku_A_partial_lite : litePin [2, 2, 1, 1, 2, 1, 1] = (7, 36) := by decide

-- Q000500 unknown C, 5 lines, legibility 0.516 (16/31 units), bad {'ellipsis': 9, 'unknown-sign': 6}
theorem q000500_unknown_C_partial_lite : litePin [1, 4, 1, 1, 8, 1, 1, 2, 1, 1, 1, 4, 15, 2, 4, 2] = (16, 478) := by decide

-- Q000425 barsud C, 6 lines, legibility 0.569 (29/51 units), bad {'ellipsis': 10, 'unknown-sign': 12}
theorem q000425_barsud_C_partial_lite : litePin [10, 1, 4, 4, 1, 2, 1, 1, 1, 1, 1, 9, 2, 9, 2, 1, 2, 2, 2, 1, 1, 1, 1, 4, 1, 1, 2, 1, 3] = (29, 918) := by decide

-- Q000449 barsud A, 5 lines, legibility 0.727 (40/55 units), bad {'ellipsis': 4, 'unknown-sign': 11}
theorem q000449_barsud_A_partial_lite : litePin [1, 1, 6, 1, 4, 1, 1, 2, 8, 1, 3, 8, 1, 2, 2, 6, 1, 1, 2, 2, 1, 5, 1, 1, 2, 3, 4, 1, 4, 9, 4, 1, 10, 3, 4, 2, 4, 1, 4, 3] = (40, 2655) := by decide

-- Q000751 e D, 18 lines, legibility 0.976 (207/212 units), bad {'ellipsis': 4, 'unknown-sign': 1}
theorem q000751_e_D_partial_lite : litePin [3, 2, 2, 2, 1, 1, 1, 3, 1, 8, 3, 3, 2, 1, 1, 9, 8, 4, 1, 1, 2, 1, 1, 3, 10, 3, 4, 1, 2, 3, 9, 3, 8, 2, 4, 3, 3, 1, 1, 2, 3, 1, 1, 2, 2, 3, 3, 1, 1, 1, 2, 1, 6, 1, 1, 6, 2, 2, 1, 1, 2, 3, 20, 1, 1, 1, 5, 1, 1, 2, 1, 3, 3, 8, 4, 5, 1, 1, 1, 1, 8, 3, 1, 2, 6, 1, 1, 8, 20, 1, 1, 1, 6, 1, 3, 6, 1, 2, 1, 3, 2, 2, 1, 1, 4, 1, 1, 1, 1, 3, 2, 3, 2, 1, 5, 1, 1, 1, 1, 1, 3, 1, 20, 2, 1, 2, 2, 3, 8, 1, 3, 11, 2, 1, 3, 4, 1, 1, 3, 4, 3, 11, 4, 20, 1, 1, 1, 3, 15, 15, 1, 1, 4, 1, 1, 2, 3, 4, 1, 1, 2, 1, 4, 2, 4, 8, 1, 2, 3, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 2, 2, 4, 8, 2, 1, 3, 11, 2, 1, 1, 2, 11, 1, 2, 1, 1, 2, 1, 2, 2, 3, 1, 4, 4, 2, 1, 3] = (207, 65178) := by decide

#print axioms q000426_cagbatuku_A_partial_lite
#print axioms q000500_unknown_C_partial_lite
#print axioms q000425_barsud_C_partial_lite
#print axioms q000449_barsud_A_partial_lite
#print axioms q000751_e_D_partial_lite
