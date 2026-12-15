/- Lord's Prayer H3 — Symmetry. Locked declaration, run 2026-12-15.
   Frozen vectors from H1 (f397b223), classification from H2 (99be8000).
   No theology, no repair. Asymmetry is a result. -/
namespace LordsPrayerH3

def G : List Nat := [6,14,18,22,31,35,39,42,45,49,53,58]
def N : List Nat := [6,14,16,19,31,34,39,40,43,47,53,58]
def Gthou : List Nat := [14,18,22]
def Nthou : List Nat := [14,16,19]
def Gus : List Nat := [6,31,35,39,42,45,49,53,58]
def Nus : List Nat := [6,31,34,39,40,43,47,53,58]

/-- Mirror count: |{x in S : c - x in S}|, c = 2*center. -/
def mirrorCount (c : Nat) (S : List Nat) : Nat :=
  (S.filter (fun x => S.contains (c - x))).length
def mirrorHits (c : Nat) (S : List Nat) : List Nat :=
  S.filter (fun x => S.contains (c - x))

-- H3-1 Mirror around midpoint 32 (c=64): G=4 (pairs 6-58, 22-42), N=2 (6-58). Full would be 12.
theorem h31_G : mirrorCount 64 G = 4 ∧ mirrorHits 64 G = [6,22,42,58] := ⟨rfl, rfl⟩
theorem h31_N : mirrorCount 64 N = 2 ∧ mirrorHits 64 N = [6,58] := ⟨rfl, rfl⟩

-- H3-2 Mirror around hinge 31 (c=62), 31 self-mirror counted: G=1, N=3 (19-43, 31).
theorem h32_G : mirrorCount 62 G = 1 ∧ mirrorHits 62 G = [31] := ⟨rfl, rfl⟩
theorem h32_N : mirrorCount 62 N = 3 ∧ mirrorHits 62 N = [19,31,43] := ⟨rfl, rfl⟩

-- H3-3 Left-right split [4,1,7] both; 4 ≠ 7 asymmetry.
def split (S : List Nat) : Nat × Nat × Nat :=
  ((S.filter (· < 31)).length, (S.filter (· = 31)).length, (S.filter (· > 31)).length)
theorem h33 : split G = (4,1,7) ∧ split N = (4,1,7) ∧ ¬ (4 : Nat) = 7 := ⟨rfl, rfl, by decide⟩

-- H3-4 Thou mirror into us.
theorem h34_G32 : Gthou.map (64 - ·) = [50,46,42] ∧
    (Gthou.map (64 - ·)).filter (fun x => Gus.contains x) = [42] := ⟨rfl, rfl⟩
theorem h34_G31 : Gthou.map (62 - ·) = [48,44,40] ∧
    (Gthou.map (62 - ·)).filter (fun x => Gus.contains x) = [] := ⟨rfl, rfl⟩
theorem h34_N32 : Nthou.map (64 - ·) = [50,48,45] ∧
    (Nthou.map (64 - ·)).filter (fun x => Nus.contains x) = [] := ⟨rfl, rfl⟩
theorem h34_N31 : Nthou.map (62 - ·) = [48,46,43] ∧
    (Nthou.map (62 - ·)).filter (fun x => Nus.contains x) = [43] := ⟨rfl, rfl⟩

-- H3-5 Complement over span 6..58 (53 positions): norms² 41,41; inner 35;
-- cosine = 35/41 exactly (norms equal, sqrt(41*41)=41); distance² 12.
def span : List Nat := List.range' 6 53
def comp (S : List Nat) : List Nat := span.filter (fun x => !S.contains x)
theorem h35 : (comp G).length = 41 ∧ (comp N).length = 41 ∧
    ((comp G).filter (fun x => (comp N).contains x)).length = 35 ∧
    ((comp G).filter (fun x => !(comp N).contains x)).length +
    ((comp N).filter (fun x => !(comp G).contains x)).length = 12 ∧
    41 + 41 - 2 * 35 = 12 := ⟨rfl, rfl, rfl, rfl, rfl⟩

-- H3-6 Gap sequences, neither palindromic; first mismatch index 0 (8 vs 5) both.
def gaps : List Nat → List Nat
  | a :: b :: rest => (b - a) :: gaps (b :: rest)
  | _ => []
theorem h36_G : gaps G = [8,4,4,9,4,4,3,3,4,4,5] ∧ gaps G ≠ (gaps G).reverse := ⟨rfl, by decide⟩
theorem h36_N : gaps N = [8,2,3,12,3,5,1,3,4,6,5] ∧ gaps N ≠ (gaps N).reverse := ⟨rfl, by decide⟩

#print axioms h31_G
#print axioms h31_N
#print axioms h32_G
#print axioms h32_N
#print axioms h33
#print axioms h34_G32
#print axioms h34_G31
#print axioms h34_N32
#print axioms h34_N31
#print axioms h35
#print axioms h36_G
#print axioms h36_N

end LordsPrayerH3
