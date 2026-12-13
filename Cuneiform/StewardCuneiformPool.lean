-- Steward cuneiform K14 pooled hymns: division x v1 wedge-count table, Lite spot pins.
-- Pool and declaration in POOL-DECLARATION.md. Each theorem recomputes a
-- division's Lite pin (L, S mod 1000003) in-kernel.
set_option maxRecDepth 10000

def posSum : Nat → List Nat → Nat
  | _, [] => 0
  | i, v :: rest => i * v + posSum (i + 1) rest

def litePin (vals : List Nat) : Nat × Nat :=
  (vals.length, posSum 1 vals % 1000003)

-- Q000751 e J, 7 lines
theorem q000751_e_J_lite : litePin [2, 6, 2, 6, 4, 1, 2, 4, 1, 3, 4, 1, 2, 6, 4, 1, 2, 4, 1, 1, 1, 1, 1, 1, 1, 1, 6, 4, 1, 2, 4, 1, 2, 1, 1, 2, 11, 6, 4, 1, 2, 4, 1, 4, 1, 1, 2, 1, 1, 1, 1, 5, 2, 4, 1, 2, 5, 8, 1, 2, 11, 1, 5, 2, 3, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1] = (75, 6919) := by decide

-- Q000444 uru I, 5 lines
theorem q000444_uru_I_lite : litePin [1, 2, 2, 2, 6, 4, 4, 6, 4, 4, 1, 1, 15, 1, 1, 1, 4, 6, 1, 4, 6, 4, 4, 1, 1, 1, 1, 1, 1, 8, 4, 1, 4, 4, 1, 4, 1, 1, 3, 6, 13, 1, 2, 6, 5, 3, 1, 1, 4, 4, 2, 1, 1, 2, 2, 2, 1, 1, 15, 5, 3] = (61, 6302) := by decide

-- Q000483 barsud A, 3 lines
theorem q000483_barsud_A_lite : litePin [1, 1, 5, 2, 2, 1, 2, 1, 1, 3, 8, 1, 1, 2, 3, 1, 4, 3] = (18, 427) := by decide

-- Q000484 uru H, 6 lines
theorem q000484_uru_H_lite : litePin [1, 2, 1, 1, 1, 3, 4, 1, 1, 1, 1, 2, 1, 1, 2, 1, 1, 1, 3, 4, 1, 1, 1, 3, 1, 8, 1, 10, 1, 11, 1, 1, 1, 3, 2, 1, 1, 1, 2, 2, 1, 1, 2, 1, 1, 3, 3, 2, 1, 1, 2, 2, 2, 1, 1, 2, 1, 5, 2] = (59, 3674) := by decide

-- Q000494 uru E, 5 lines
theorem q000494_uru_E_lite : litePin [1, 1, 1, 3, 2, 2, 2, 4, 1, 2, 1, 1, 4, 1, 1, 1, 3, 2, 2, 2, 4, 1, 2, 1, 1, 1, 1, 2, 1, 5, 2, 3, 2, 3, 2, 6, 4, 1, 1, 1, 2, 1, 1, 2, 2, 2, 1, 1, 4, 2] = (50, 2594) := by decide

#print axioms q000751_e_J_lite
#print axioms q000444_uru_I_lite
#print axioms q000483_barsud_A_lite
#print axioms q000484_uru_H_lite
#print axioms q000494_uru_E_lite
