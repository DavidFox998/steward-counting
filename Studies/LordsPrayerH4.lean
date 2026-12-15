/- Lord's Prayer H4 — three tests, declaration locked before counting (2026-12-15).
   1. Permutation rarity (Measured, script; analytic check in script).
   2. Thou/us subvector cosines (kernel exact).
   3. Third stratum KJV (public domain), same marker rule, primary stratum
      without doxology parallel to Greek/NASB-A. No theology, no repair. -/
namespace LordsPrayerH4

def G : List Nat := [6,14,18,22,31,35,39,42,45,49,53,58]
def N : List Nat := [6,14,16,19,31,34,39,40,43,47,53,58]
def Gthou : List Nat := [14,18,22]
def Nthou : List Nat := [14,16,19]
def Gus : List Nat := [6,31,35,39,42,45,49,53,58]
def Nus : List Nat := [6,31,34,39,40,43,47,53,58]

def inter (a b : List Nat) : List Nat := a.filter (fun x => b.contains x)
def split (S : List Nat) : Nat × Nat × Nat :=
  ((S.filter (· < 31)).length, (S.filter (· = 31)).length, (S.filter (· > 31)).length)

-- Test 2: thou cosine = 1/3 (overlap 1, norms² 3,3); us cosine = 5/9
-- (overlap 5, norms² 9,9). Exact fractions, no floats: overlap/norms.
theorem thou_cos : inter Gthou Nthou = [14] ∧ Gthou.length = 3 ∧ Nthou.length = 3 :=
  ⟨rfl, rfl, rfl⟩
theorem us_cos : inter Gus Nus = [6,31,39,53,58] ∧ Gus.length = 9 ∧ Nus.length = 9 :=
  ⟨rfl, rfl, rfl⟩
-- Decomposition: total overlap 6 = thou 1 + us 5.
theorem overlap_decomp : (inter G N).length =
    (inter Gthou Nthou).length + (inter Gus Nus).length := rfl

-- Test 3: KJV Matthew 6:9-13, public domain, word tokens lowercased,
-- punctuation stripped, primary stratum without doxology (ends "evil").
def kjv : List String :=
  ["after","this","manner","therefore","pray","ye","our","father","which","art",
   "in","heaven","hallowed","be","thy","name","thy","kingdom","come","thy",
   "will","be","done","in","earth","as","it","is","in","heaven",
   "give","us","this","day","our","daily","bread","and","forgive","us",
   "our","debts","as","we","forgive","our","debtors","and","lead","us",
   "not","into","temptation","but","deliver","us","from","evil"]

def isThou (w : String) : Bool := ["thy","thine","thou","thee","your","yours"].contains w
def isUs (w : String) : Bool := ["our","us","we","ours"].contains w
def positionsFrom : Nat → List String → (String → Bool) → List Nat
  | _, [], _ => []
  | i, w :: rest, p => (if p w then [i] else []) ++ positionsFrom (i + 1) rest p
def positions (p : String → Bool) : List Nat := positionsFrom 1 kjv p

def Kthou : List Nat := positions isThou
def Kus : List Nat := positions isUs
def K : List Nat := positions (fun w => isThou w || isUs w)

theorem kjv_words : kjv.length = 58 := rfl
theorem kjv_thou : Kthou = [15,17,20] := rfl
theorem kjv_us : Kus = [7,32,35,40,41,44,46,50,56] := rfl
theorem kjv_markers : K = [7,15,17,20,32,35,40,41,44,46,50,56] ∧ K.length = 12 := ⟨rfl, rfl⟩
-- Ratio PASS: us = 3 * thou (9 = 3*3), same 1:3 as Greek/NASB.
theorem kjv_ratio : Kus.length = 3 * Kthou.length := rfl
-- Hinge FAIL printed: split [4,0,8], not [4,1,7]; position 31 is "give".
theorem kjv_hinge_fail : split K = (4,0,8) ∧ split K ≠ (4,1,7) := ⟨rfl, by decide⟩
-- Span FAIL printed: 7..56, not 6..58.
theorem kjv_span_fail : K.head? = some 7 ∧ K.getLast? = some 56 := ⟨rfl, rfl⟩
-- Cosine FAIL printed: overlap 1 with each stratum, cosine 1/12, not 1/2.
theorem kjv_cos_G : inter K G = [35] := rfl
theorem kjv_cos_N : inter K N = [40] := rfl
-- KJV thou gaps 2,3: not arithmetic (same FAIL shape as NASB).
theorem kjv_thou_gaps : (17 - 15 : Nat) = 2 ∧ (20 - 17 : Nat) = 3 ∧ (2 : Nat) ≠ 3 :=
  ⟨rfl, rfl, by decide⟩

#print axioms thou_cos
#print axioms us_cos
#print axioms overlap_decomp
#print axioms kjv_words
#print axioms kjv_thou
#print axioms kjv_us
#print axioms kjv_markers
#print axioms kjv_ratio
#print axioms kjv_hinge_fail
#print axioms kjv_span_fail
#print axioms kjv_cos_G
#print axioms kjv_cos_N
#print axioms kjv_thou_gaps

end LordsPrayerH4
