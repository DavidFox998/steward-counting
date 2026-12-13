-- Steward cuneiform K14 v2: reign-entry x v1 wedge-count table, Lite spot pins.
-- Q000371 Sumerian king list; entry rule and declaration in V2-DECLARATION.md.
-- Each theorem recomputes an entry's Lite pin (L, S mod 1000003) in-kernel.
set_option maxRecDepth 10000

def posSum : Nat → List Nat → Nat
  | _, [] => 0
  | i, v :: rest => i * v + posSum (i + 1) rest

def litePin (vals : List Nat) : Nat × Nat :=
  (vals.length, posSum 1 vals % 1000003)

-- entry 1, lines 1 2 3 4
theorem entry_1_lite : litePin [4, 4, 1, 2, 3, 3, 2, 1, 3, 1, 4, 4, 4, 3, 1, 10, 2, 2, 4, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2] = (30, 967) := by decide

-- entry 14, lines 36 37 38
theorem entry_14_lite : litePin [1, 1, 1, 1, 1, 2, 1, 2, 3, 1, 1, 1, 1, 1, 1, 1, 1, 4, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 2] = (30, 677) := by decide

-- entry 28, lines 112 113 114 115
theorem entry_28_lite : litePin [1, 18, 1, 1, 1, 9, 2, 1, 2, 1, 1, 9, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2] = (23, 519) := by decide

-- entry 55, lines Š D
theorem entry_55_lite : litePin [4, 1, 1, 1, 2, 1, 2, 3, 1, 1, 1, 1, 1, 1, 2] = (15, 166) := by decide

-- entry 79, lines 396 397 414 415
theorem entry_79_lite : litePin [2, 2, 1, 2, 2, 2, 1, 8, 1, 2, 1, 1, 1, 1, 1, 4, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 3, 2] = (32, 848) := by decide

#print axioms entry_1_lite
#print axioms entry_14_lite
#print axioms entry_28_lite
#print axioms entry_55_lite
#print axioms entry_79_lite
