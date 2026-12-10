/- Steward Ge'ez kernel (K5), Option 1 table ruled by David
   2026-12-09: consonant-order values, declared invented. -/
set_option maxRecDepth 8192
namespace StewardGeez
def pairPin (vs : List Nat) : Nat × Nat := (vs.length, vs.foldl (· + ·) 0)
theorem genesis_1_1_geez : pairPin [40,9,4000,4,7000,40,6,300,7000,1000,300,40,3,6,7,4,3000,800,4,4000,6] = (21, 27569) := by decide
end StewardGeez
#print axioms StewardGeez.genesis_1_1_geez
