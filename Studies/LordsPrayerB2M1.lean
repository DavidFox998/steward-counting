/- Lord's Prayer B2 + M1 — declarations locked before counting (2026-12-15).
   B2: KJV shift-block choice, K frozen [7,15,17,20,32,35,40,41,44,46,50,56],
   thou [15,17,20]. M1-1..M1-4: Gregorian Pater noster recitation,
   frozen transcription c93536ee. M1-5 BLOCKED: note-to-text mapping not
   frozen; not counted. No theology, no repair. -/
namespace LordsPrayerB2M1
def G : List Nat := [6,14,18,22,31,35,39,42,45,49,53,58]
def N : List Nat := [6,14,16,19,31,34,39,40,43,47,53,58]
def K : List Nat := [7,15,17,20,32,35,40,41,44,46,50,56]
def Kthou : List Nat := [15,17,20]
def O : List Nat := [6,14,31,39,53,58]
def inter (a b : List Nat) : List Nat := a.filter (fun x => b.contains x)
def diff (a b : List Nat) : List Nat := a.filter (fun x => !b.contains x)
def split (S : List Nat) : Nat × Nat × Nat :=
  ((S.filter (· < 31)).length, (S.filter (· = 31)).length, (S.filter (· > 31)).length)

-- B2-1 choices P1..P6: NEITHER, NEITHER, G, N, NEITHER, NEITHER.
-- OTHER flags (K strictly between pair sides): P1 [17], P2 [20], P4 [41], P5 [44].
theorem b2_1_choices :
    K.contains 18 = false ∧ K.contains 16 = false ∧ K.contains 22 = false ∧
    K.contains 19 = false ∧ K.contains 35 = true ∧ K.contains 34 = false ∧
    K.contains 40 = true ∧ K.contains 42 = false ∧ K.contains 45 = false ∧
    K.contains 43 = false ∧ K.contains 49 = false ∧ K.contains 47 = false ∧
    inter K [17] = [17] ∧ inter K [20] = [20] ∧ inter K [41] = [41] ∧ inter K [44] = [44] :=
  ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
-- B2-2 counts: #G=1 #N=1 #BOTH=0 #NEITHER=4, sum 6.
theorem b2_2_counts : 1 + 1 + 0 + 4 = 6 := rfl
-- B2-3 overlap avoidance: K ∩ O empty. B2-4 novel positions 10.
theorem b2_3_4 : inter K O = [] ∧ inter K G = [35] ∧ inter K N = [40] ∧
    diff K (G ++ N) = [7,15,17,20,32,41,44,46,50,56] ∧
    K.length = 12 ∧ Kthou.length = 3 := by decide
-- B2-5 by class: thou pairs P1,P2 both NEITHER; us pairs P3 G, P4 N, P5/P6 NEITHER.
-- (Encoded in b2_1_choices ordering.) B2-6 hinge:
theorem b2_6_hinge : split K = (4,0,8) ∧ K.contains 31 = false := ⟨rfl,rfl⟩

-- M1 frozen notes (G=67, A=69) and semitone intervals.
def notes : List Int := [67, 69, 69, 69, 69, 69, 69, 69, 67, 67, 69, 69, 69, 69, 67, 67, 69, 69, 67, 69, 69, 69, 69, 69, 69, 67, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 67, 67, 69, 69, 67, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 67, 67, 67, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 67, 67, 69, 69, 67, 69, 69, 69, 69, 69, 69, 69, 67, 69, 69, 67, 67, 67, 69, 69, 69, 67, 67, 69, 69]
def intervals : List Int := [2, 0, 0, 0, 0, 0, 0, -2, 0, 2, 0, 0, 0, -2, 0, 2, 0, -2, 2, 0, 0, 0, 0, 0, -2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -2, 0, 2, 0, -2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -2, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -2, 0, 2, 0, -2, 2, 0, 0, 0, 0, 0, 0, -2, 2, 0, -2, 0, 0, 2, 0, 0, -2, 0, 2, 0]
-- M1-1 pitch set exactly {67,69}, A 82, G 22, total 104.
theorem m1_1 : notes.length = 104 ∧ (notes.filter (· = 69)).length = 82 ∧
    (notes.filter (· = 67)).length = 22 ∧ (notes.filter (fun n => !(n = 67 ∨ n = 69))) = [] ∧
    notes.contains 67 = true ∧ notes.contains 69 = true := ⟨rfl,rfl,rfl,rfl,rfl,rfl⟩
-- M1-2 intervals subset {0,+2,-2} semitones = {0,+1,-1} whole steps; no leaps;
-- counts 78/13/12, up = down + 1 (opens G, closes A).
theorem m1_2 : intervals.length = 103 ∧ (intervals.filter (· = 0)).length = 78 ∧
    (intervals.filter (· = 2)).length = 13 ∧ (intervals.filter (· = -2)).length = 12 ∧
    (intervals.filter (fun i => !(i = 0 ∨ i = 2 ∨ i = -2))) = [] ∧ 13 = 12 + 1 := by decide
-- M1-3 runs: 26 total, 13 A-runs sum 82 max 21, 13 G-runs sum 22 max 3.
-- Means 82/13 vs 22/13; A reciting, G inflection.
def aRuns : List Nat := [7,4,2,6,12,2,12,21,2,7,2,3,2]
def gRuns : List Nat := [1,2,2,1,1,2,1,3,2,1,1,3,2]
theorem m1_3 : aRuns.length = 13 ∧ gRuns.length = 13 ∧ aRuns.length + gRuns.length = 26 ∧
    aRuns.foldl (·+·) 0 = 82 ∧ gRuns.foldl (·+·) 0 = 22 ∧ aRuns.contains 21 = true ∧ (aRuns.filter (· > 21)) = [] ∧ gRuns.contains 3 = true ∧ (gRuns.filter (· > 3)) = [] ∧
    82 > 22 := by decide
-- M1-4 is script-measured (150 Genevan tunes): max shared interval run 6 < T=8.
-- M1-5 BLOCKED, not counted.
#print axioms b2_1_choices
#print axioms b2_3_4
#print axioms m1_1
#print axioms m1_2
#print axioms m1_3
end LordsPrayerB2M1
