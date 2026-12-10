/- Steward General Writing kernel (K3), built by Beacon
   2026-12-09 on David's order; independent gate by Talitha.
   Lean 4.12.0, no imports, no sorry, no axioms expected.
   Declared table: a1z26 after NFKD fold (accents stripped,
   non a-z dropped). Pair pin (letters,total) and Lite pin
   (letters, positional sum mod 1000003) per frozen index TSVs
   in this folder; hashes in MANIFEST.json. Constitution slot
   open: legal corpus takes a third text without re-versioning. -/
set_option maxRecDepth 8192
namespace StewardGeneral
def aux : Nat -> List Nat -> Nat
  | _, [] => 0
  | i, v :: vs => i * v + aux (i + 1) vs
def pairPin (vs : List Nat) : Nat × Nat := (vs.length, vs.foldl (· + ·) 0)
def litePin (vs : List Nat) : Nat × Nat := (vs.length, aux 1 vs % 1000003)
theorem udhr_art3_en_pair :
    pairPin [5,22,5,18,25,15,14,5,8,1,19,20,8,5,18,9,7,8,20,20,15,12,9,6,5,12,9,2,5,18,20,25,1,14,4,19,5,3,21,18,9,20,25,15,6,16,5,18,19,15,14]
      = (51, 637) := by decide
theorem udhr_art3_en_lite :
    litePin [5,22,5,18,25,15,14,5,8,1,19,20,8,5,18,9,7,8,20,20,15,12,9,6,5,12,9,2,5,18,20,25,1,14,4,19,5,3,21,18,9,20,25,15,6,16,5,18,19,15,14]
      = (51, 17037) := by decide
theorem udhr_art1_es_pair :
    pairPin [20,15,4,15,19,12,15,19,19,5,18,5,19,8,21,13,1,14,15,19,14,1,3,5,14,12,9,2,18,5,19,5,9,7,21,1,12,5,19,5,14,4,9,7,14,9,4,1,4,25,4,5,18,5,3,8,15,19,25,4,15,20,1,4,15,19,3,15,13,15,5,19,20,1,14,4,5,18,1,26,15,14,25,3,15,14,3,9,5,14,3,9,1,4,5,2,5,14,3,15,13,16,15,18,20,1,18,19,5,6,18,1,20,5,18,14,1,12,13,5,14,20,5,12,15,19,21,14,15,19,3,15,14,12,15,19,15,20,18,15,19]
      = (141, 1627) := by decide
theorem udhr_art1_es_lite :
    litePin [20,15,4,15,19,12,15,19,19,5,18,5,19,8,21,13,1,14,15,19,14,1,3,5,14,12,9,2,18,5,19,5,9,7,21,1,12,5,19,5,14,4,9,7,14,9,4,1,4,25,4,5,18,5,3,8,15,19,25,4,15,20,1,4,15,19,3,15,13,15,5,19,20,1,14,4,5,18,1,26,15,14,25,3,15,14,3,9,5,14,3,9,1,4,5,2,5,14,3,15,13,16,15,18,20,1,18,19,5,6,18,1,20,5,18,14,1,12,13,5,14,20,5,12,15,19,21,14,15,19,3,15,14,12,15,19,15,20,18,15,19]
      = (141, 118976) := by decide
end StewardGeneral
#print axioms StewardGeneral.udhr_art3_en_lite
#print axioms StewardGeneral.udhr_art1_es_pair
