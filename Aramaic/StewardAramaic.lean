/- Steward Aramaic kernel (K4), built by Beacon 2026-12-09 on
   David's order; independent gate by Talitha. Lean 4.12.0,
   no imports, no sorry, no axioms expected.
   Table: Syriac alaph=1 beth=2 gamal=3 dalath=4 he=5 waw=6
   zain=7 heth=8 teth=9 yudh=10 kaph=20 lamadh=30 mim=40 nun=50
   semkath=60 e=70 pe=80 sadhe=90 qaph=100 rish=200 shin=300
   taw=400. Consonants only, vocalization stripped. -/
set_option maxRecDepth 8192
namespace StewardAramaic
def aux : Nat -> List Nat -> Nat
  | _, [] => 0
  | i, v :: vs => i * v + aux (i + 1) vs
def pairPin (vs : List Nat) : Nat × Nat := (vs.length, vs.foldl (· + ·) 0)
def litePin (vs : List Nat) : Nat × Nat := (vs.length, aux 1 vs % 1000003)
theorem genesis_1_1_peshitta :
    pairPin [2,200,300,10,400,2,200,1,1,30,5,1,10,400,300,40,10,1,6,10,400,1,200,70,1]
      = (25, 2601) := by decide
theorem genesis_1_1_peshitta_lite :
    litePin [2,200,300,10,400,2,200,1,1,30,5,1,10,400,300,40,10,1,6,10,400,1,200,70,1]
      = (25, 31237) := by decide
theorem deuteronomy_6_4_peshitta :
    pairPin [300,40,70,1,10,60,200,10,30,40,200,10,1,1,30,5,50,40,200,10,1,8,4,5,6]
      = (25, 1332) := by decide
theorem john_1_1_peshitta :
    pairPin [2,200,300,10,400,1,10,400,6,5,10,5,6,1,40,30,400,1,6,5,6,40,30,400,1,1,10,400,6,5,10,5,6,1,30,6,400,1,30,5,1,6,1,30,5,1,1,10,400,6,5,10,5,6,1,5,6,40,30,400,1]
      = (61, 4201) := by decide

theorem onkelos_genesis_1_1 : pairPin [2,100,4,40,10,50,2,200,1,10,10,10,400,300,40,10,1,6,10,400,1,200,70,1] = (24, 1878) := by decide
theorem onkelos_deuteronomy_6_4 : pairPin [300,40,70,10,300,200,1,30,10,10,1,30,5,50,1,10,10,8,4] = (19, 1090) := by decide
theorem biblical_daniel_2_4 : pairPin [6,10,4,2,200,6,5,20,300,4,10,40,30,40,30,20,1,200,40,10,400,40,30,20,1,30,70,30,40,10,50,8,10,10,1,40,200,8,30,40,1,30,70,2,4,10,20,6,80,300,200,1,50,8,6,1] = (56, 2835) := by decide
theorem biblical_jeremiah_10_11 : pairPin [20,4,50,5,400,1,40,200,6,50,30,5,6,40,1,30,5,10,1,4,10,300,40,10,1,6,1,200,100,1,30,1,70,2,4,6,10,1,2,4,6,40,1,200,70,1,6,40,50,400,8,6,400,300,40,10,1,1,30,5] = (60, 3322) := by decide
end StewardAramaic
#print axioms StewardAramaic.onkelos_genesis_1_1
#print axioms StewardAramaic.onkelos_deuteronomy_6_4
#print axioms StewardAramaic.biblical_daniel_2_4
#print axioms StewardAramaic.biblical_jeremiah_10_11
