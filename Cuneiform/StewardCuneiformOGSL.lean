-- Steward cuneiform K14 v2: reign-entry x OGSL-order table, Lite spot pins.
-- Q000371 Sumerian king list; declaration in OGSL-DECLARATION.md.
-- Table measures catalogue-order richness, not physicality.
-- Each theorem recomputes an entry's Lite pin (L, S mod 1000003) in-kernel.
set_option maxRecDepth 10000

def posSum : Nat → List Nat → Nat
  | _, [] => 0
  | i, v :: rest => i * v + posSum (i + 1) rest

def litePin (vals : List Nat) : Nat × Nat :=
  (vals.length, posSum 1 vals % 1000003)

-- entry 1, lines 1 2 3 4
theorem entry_1_ogsl_lite : litePin [134, 266, 10, 248, 1069, 313, 839, 14, 143, 737, 134, 266, 89, 143, 737, 560, 812, 724, 266, 98, 632, 632, 632, 632, 632, 632, 632, 632, 380, 127] = (30, 223945) := by decide

-- entry 14, lines 36 37 38
theorem entry_14_ogsl_lite : litePin [748, 748, 748, 748, 748, 71, 737, 753, 711, 748, 748, 748, 748, 748, 748, 748, 748, 266, 98, 358, 632, 632, 632, 632, 632, 632, 632, 632, 354, 127] = (30, 261770) := by decide

-- entry 32, lines 124 125
theorem entry_32_ogsl_lite : litePin [164, 143, 166, 10, 110, 98, 748, 748, 748, 748, 748, 748, 748, 748, 380, 127] = (16, 72690) := by decide

-- entry 53, lines 291 None None None None 296 297 None 299 None 301
theorem entry_53_ogsl_lite : litePin [567, 178, 938, 255, 350, 350, 484, 98, 661, 748, 748, 748, 748, 748, 380, 127, 661, 748, 748, 748, 748, 748, 748, 748, 748, 661, 748, 266, 661, 748, 748, 748, 748, 748, 748, 748, 748, 748, 748, 748, 98, 358, 3, 3, 3, 748, 354, 127, 3, 3, 3, 661, 748, 748, 748, 748, 748, 748, 748, 3, 3, 661, 661, 661, 661, 748, 3, 3, 661, 661, 661, 661, 661, 748, 748, 748, 748, 748, 748, 748, 839, 491, 313, 737, 469, 808, 14, 10, 464, 839, 491, 313, 737, 5, 358, 14, 92, 134, 266, 358, 232, 737, 420, 14, 350, 232, 737, 491, 828, 707, 266, 849, 98, 748, 748, 748, 748, 748, 748, 748, 380, 127, 748, 748, 748, 661, 748, 748, 748, 748, 748, 661, 661, 661, 828, 469, 760, 255, 828, 707, 484, 98, 748, 748, 748, 748, 748, 748, 380, 127, 748, 748, 748, 748, 748, 748, 748, 661, 748, 748, 748, 748, 748, 748, 748, 748, 748, 748, 748, 748, 9, 561, 98, 748, 748, 748, 748, 748, 748, 380, 127] = (181, 657775) := by decide

-- entry 79, lines 396 397 414 415
theorem entry_79_ogsl_lite : litePin [839, 350, 748, 744, 599, 856, 552, 140, 737, 839, 567, 755, 661, 748, 748, 266, 98, 358, 3, 3, 3, 661, 748, 748, 748, 748, 748, 748, 748, 98, 354, 127] = (32, 261681) := by decide

#print axioms entry_1_ogsl_lite
#print axioms entry_14_ogsl_lite
#print axioms entry_32_ogsl_lite
#print axioms entry_53_ogsl_lite
#print axioms entry_79_ogsl_lite
