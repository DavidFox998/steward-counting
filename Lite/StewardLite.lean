/- Steward Lite kernel (K2), built by Beacon 2026-12-09 on David's
   order; independent gate by Talitha. Lean 4.12.0, no imports,
   no sorry, no axioms beyond the standard trio (none expected:
   all proofs by rfl / decide).

   Lite count: S = sum over letters of position * letter-value
   (position from 1, frozen VALUE-TABLES v1 streams).
   Pin = (letter count, S mod 1000003), packed = S_mod * 1024 + L.
   Index: LITE-INDEX-2026-12-09.tsv, 37,376 verses,
   SHA-256 26cce872f5efc576f6256bc454beda65d1b4a224185ff80b22fd9bfe70271f57 -/

namespace StewardLite

/-- Positional sum from a starting position. -/
def aux : Nat -> List Nat -> Nat
  | _, [] => 0
  | i, v :: vs => i * v + aux (i + 1) vs

/-- Lite pin: (letter count, positional sum mod 1000003). -/
def litePin (vs : List Nat) : Nat × Nat :=
  (vs.length, aux 1 vs % 1000003)

def packed (vs : List Nat) : Nat :=
  (litePin vs).2 * 1024 + (litePin vs).1

-- Spot theorems: recomputed in-kernel from frozen streams.

theorem genesis_1_1 :
    litePin [2,200,1,300,10,400,2,200,1,1,30,5,10,40,1,400,5,300,40,10,40,6,1,400,5,1,200,90]
      = (28, 38294) := by decide

theorem quran_1_1_bismillah :
    litePin [2,60,40,1,30,30,5,1,30,200,8,40,50,1,30,200,8,10,40]
      = (19, 8847) := by decide

theorem quran_37_94 :
    litePin [80,1,100,2,30,6,1,1,30,10,5,10,7,80,6,50]
      = (16, 3237) := by decide

theorem luke_6_37 :
    litePin [20,1,10,40,8,20,100,10,50,5,300,5,20,1,10,70,400,40,8,20,100,10,9,8,300,5,20,1,10,40,8,20,1,300,1,4,10,20,1,7,5,300,5,20,1,10,70,400,40,8,20,1,300,1,4,10,20,1,200,9,8,300,5,1,80,70,30,400,5,300,5,20,1,10,1,80,70,30,400,9,8,200,5,200,9,5]
      = (86, 274496) := by decide

/-- Order sensitivity: transposition changes the pin (the pair
    count cannot see this). -/
theorem transposition_visible :
    litePin [1, 2, 3] ≠ litePin [2, 1, 3] := by decide

end StewardLite

#print axioms StewardLite.genesis_1_1
#print axioms StewardLite.luke_6_37
#print axioms StewardLite.transposition_visible
