/- Lord's Prayer B1 — Boundary theorem, declaration locked before counting
   (2026-12-15). KJV vector frozen from H4 (08b0b8c4) before B1 counting:
   K = [7,15,17,20,32,35,40,41,44,46,50,56], Kthou = [15,17,20].
   Claim: ratio 1:3 generalizes across Greek/NASB/KJV; H1 absolute-position
   geometry is pair-specific to Greek-NASB; Greek-NASB cosine 1/2 is
   us-driven (5/9 > 1/2 > 1/3). No theology, no repair, no re-freezing. -/
namespace LordsPrayerB1

def G : List Nat := [6,14,18,22,31,35,39,42,45,49,53,58]
def N : List Nat := [6,14,16,19,31,34,39,40,43,47,53,58]
def K : List Nat := [7,15,17,20,32,35,40,41,44,46,50,56]
def Gthou : List Nat := [14,18,22]
def Nthou : List Nat := [14,16,19]
def Kthou : List Nat := [15,17,20]
def Gus : List Nat := [6,31,35,39,42,45,49,53,58]
def Nus : List Nat := [6,31,34,39,40,43,47,53,58]
def Kus : List Nat := [7,32,35,40,41,44,46,50,56]

def inter (a b : List Nat) : List Nat := a.filter (fun x => b.contains x)
def split (S : List Nat) : Nat × Nat × Nat :=
  ((S.filter (· < 31)).length, (S.filter (· = 31)).length, (S.filter (· > 31)).length)
-- Squared distance between 0/1 marker vectors = symmetric-difference size.
def distSq (a b : List Nat) : Nat :=
  (a.filter (fun x => !b.contains x)).length +
  (b.filter (fun x => !a.contains x)).length

-- B1-1: ratio generalizes. Each stratum 3 thou / 9 us / 12 total, us = 3*thou.
theorem b1_1_ratio :
    Gthou.length = 3 ∧ Gus.length = 9 ∧ G.length = 12 ∧ Gus.length = 3 * Gthou.length ∧
    Nthou.length = 3 ∧ Nus.length = 9 ∧ N.length = 12 ∧ Nus.length = 3 * Nthou.length ∧
    Kthou.length = 3 ∧ Kus.length = 9 ∧ K.length = 12 ∧ Kus.length = 3 * Kthou.length :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

-- B1-2a: Greek-NASB H1 holds exactly. Norms² 12,12; overlap 6 (cosine
-- 6/(√12·√12) = 6/12 = 1/2 exact); distance² 12; hinge [4,1,7] both.
theorem b1_2a_gn :
    G.length = 12 ∧ N.length = 12 ∧
    inter G N = [6,14,31,39,53,58] ∧ (inter G N).length = 6 ∧
    distSq G N = 12 ∧ split G = (4,1,7) ∧ split N = (4,1,7) :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

-- B1-2b: Greek-KJV H1 FAILS in the stated direction. Sole overlap [35]
-- (interior us position; not hinge 31, not endpoints 6/58); cosine
-- 1/(√12·√12) = 1/12 exact; distance² 22; KJV hinge [4,0,8] ≠ [4,1,7].
theorem b1_2b_gk :
    inter G K = [35] ∧ (inter G K).length = 1 ∧ distSq G K = 22 ∧
    split K = (4,0,8) ∧ split K ≠ (4,1,7) ∧ (35 : Nat) ≠ 31 :=
  ⟨rfl, rfl, rfl, rfl, by decide, by decide⟩

-- B1-2c: NASB-KJV H1 FAILS. Sole overlap [40] (interior us position;
-- not hinge, not endpoints); cosine 1/12 exact; distance² 22.
theorem b1_2c_nk :
    inter N K = [40] ∧ (inter N K).length = 1 ∧ distSq N K = 22 ∧
    split K = (4,0,8) ∧ (40 : Nat) ≠ 31 :=
  ⟨rfl, rfl, rfl, rfl, by decide⟩

-- B1-3: us-driven. Thou overlap 1 (cosine 1/3), us overlap 5 (cosine 5/9),
-- total overlap 6 (cosine 1/2); ordering 5/9 > 1/2 > 1/3 by cross-multiply;
-- additive consistency 1 + 5 = 6.
theorem b1_3_us_driven :
    inter Gthou Nthou = [14] ∧ inter Gus Nus = [6,31,39,53,58] ∧
    (inter Gthou Nthou).length + (inter Gus Nus).length = (inter G N).length ∧
    5 * 2 > 1 * 9 ∧ 1 * 3 > 1 * 2 :=
  ⟨rfl, rfl, rfl, by decide, by decide⟩

#print axioms b1_1_ratio
#print axioms b1_2a_gn
#print axioms b1_2b_gk
#print axioms b1_2c_nk
#print axioms b1_3_us_driven

end LordsPrayerB1
