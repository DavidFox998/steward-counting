-- Steward cuneiform first count: Lean spots.
-- Q000371 The Sumerian King List (epsd2/literary, CC0), wedge-value table
-- derived from Noto Sans Cuneiform glyph ink-components (declared in README).
-- Each theorem recomputes a line's Lite pin (L, S mod 1000003) in-kernel.

def posSum : Nat → List Nat → Nat
  | _, [] => 0
  | i, v :: rest => i * v + posSum (i + 1) rest

def litePin (vals : List Nat) : Nat × Nat :=
  (vals.length, posSum 1 vals % 1000003)

-- line 1: NAM LUGAL AN TA |LAGAR@g.DU| NE A BA
theorem spot_1 : litePin [4, 4, 1, 2, 3, 3, 2, 1] = (8, 78) := by decide

-- line 2: NUN KI NAM LUGAL LA
theorem spot_2 : litePin [3, 1, 4, 4, 4] = (5, 53) := by decide

-- line 3: NUN KI A₂ LU IGI LUGAL
theorem spot_3 : litePin [3, 1, 10, 2, 2, 4] = (6, 77) := by decide

-- line 4: MU ŠAR₂ ŠAR₂ ŠAR₂ ŠAR₂ ŠAR₂ ŠAR₂ ŠAR₂ ŠAR₂ NI AK
theorem spot_4 : litePin [3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2] = (11, 79) := by decide

-- line 5: A₂ |TA×HI| GAR MU 1(ŠARU) NI AK
theorem spot_5 : litePin [10, 4, 1, 3, 2, 1, 2] = (7, 63) := by decide

#print axioms spot_1
#print axioms spot_5
