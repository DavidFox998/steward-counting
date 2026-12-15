/- H2 Thou-Subvector + Shift Block, LOCKED (David, 2026-12-15).
   Re-derived from frozen provenance token lists (Greek 37817d21,
   NASB95 without doxology 1a94ff45; Lockman notice in NASB file),
   frozen classification: Greek thou={sou}, us={emon,emin,emas,emeis};
   NASB thou={your}, us={our,us,we}. No re-classifying, no re-pairing.
   H2-1 pre-set equality; H2-2..H2-6 correct reporting.
   No imports, no sorry, no axiom. -/
namespace LordsPrayerH2

def greek : List String := ["ουτως","ουν","προσευχεσθε","υμεις","πατερ","ημων","ο","εν","τοις","ουρανοις","αγιασθητω","το","ονομα","σου","ελθετω","η","βασιλεια","σου","γενηθητω","το","θελημα","σου","ως","εν","ουρανω","και","επι","γης","τον","αρτον","ημων","τον","επιουσιον","δος","ημιν","σημερον","και","αφες","ημιν","τα","οφειληματα","ημων","ως","και","ημεις","αφηκαμεν","τοις","οφειλεταις","ημων","και","μη","εισενεγκης","ημας","εις","πειρασμον","αλλα","ρυσαι","ημας","απο","του","πονηρου"]
def nasb : List String := ["pray","then","in","this","way","our","father","who","is","in","heaven","hallowed","be","your","name","your","kingdom","come","your","will","be","done","on","earth","as","it","is","in","heaven","give","us","this","day","our","daily","bread","and","forgive","us","our","debts","as","we","also","have","forgiven","our","debtors","and","do","not","lead","us","into","temptation","but","deliver","us","from","evil"]

def positionsFrom : Nat -> List String -> List String -> List Nat
  | _, [], _ => []
  | i, w :: rest, marks => (if marks.contains w then [i] else []) ++ positionsFrom (i+1) rest marks
def positions (t : List String) (marks : List String) : List Nat := positionsFrom 1 t marks

def gThou : List Nat := positions greek ["σου"]
def gUs : List Nat := positions greek ["ημων","ημιν","ημας","ημεις"]
def nThou : List Nat := positions nasb ["your"]
def nUs : List Nat := positions nasb ["our","us","we"]
def g : List Nat := positions greek ["σου","ημων","ημιν","ημας","ημεις"]
def n : List Nat := positions nasb ["your","our","us","we"]

theorem classification :
  gThou = [14,18,22] ∧ gUs = [6,31,35,39,42,45,49,53,58] ∧
  nThou = [14,16,19] ∧ nUs = [6,31,34,39,40,43,47,53,58] := by decide
/-- H2-1 Greek thou exactly [14,18,22], step 4. PASS. -/
theorem h2_1 : gThou = [14,18,22] ∧ 18-14 = 4 ∧ 22-18 = 4 := by decide
/-- H2-2 NASB thou [14,16,19] subset of n, size 3, NOT arithmetic
    (gaps 2,3): arithmetic FAIL printed. -/
theorem h2_2 : nThou = [14,16,19] ∧ nThou.length = 3 ∧
  nThou.all (fun p => n.contains p) = true ∧ 16-14 ≠ 19-16 := by decide
/-- H2-3 thou overlap: 14 sole common thou position. -/
theorem h2_3 : gThou.filter (fun p => nThou.contains p) = [14] := by decide
def gOnly : List Nat := g.filter (fun p => !(n.contains p))
def nOnly : List Nat := n.filter (fun p => !(g.contains p))
/-- H2-4 shift differences, sorted-order pairing, no re-pairing. -/
theorem h2_4 : gOnly = [18,22,35,42,45,49] ∧ nOnly = [16,19,34,40,43,47] ∧
  [18-16,22-19,35-34,42-40,45-43,49-47] = [2,3,1,2,2,2] := by decide
/-- H2-5 shift by class: pairs 1-2 thou-thou diffs [2,3];
    pairs 3-6 us-us diffs [1,2,2,2]. Shift lives in BOTH classes;
    class preserved in all six sorted pairs. -/
theorem h2_5 :
  gOnly.filter (fun p => gThou.contains p) = [18,22] ∧
  gOnly.filter (fun p => gUs.contains p) = [35,42,45,49] ∧
  nOnly.filter (fun p => nThou.contains p) = [16,19] ∧
  nOnly.filter (fun p => nUs.contains p) = [34,40,43,47] := by decide
/-- H2-6 overlap gaps [8,17,8,14,5]; 8 repeats, no other repeat. -/
theorem h2_6 : g.filter (fun p => n.contains p) = [6,14,31,39,53,58] ∧
  [14-6,31-14,39-31,53-39,58-53] = [8,17,8,14,5] := by decide
/-- Joint H2: H2-1 PASS + H2-2..H2-6 correctly reported. -/
theorem h2_joint : gThou = [14,18,22] ∧ nThou = [14,16,19] ∧
  gThou.filter (fun p => nThou.contains p) = [14] ∧
  [18-16,22-19,35-34,42-40,45-43,49-47] = [2,3,1,2,2,2] ∧
  [14-6,31-14,39-31,53-39,58-53] = [8,17,8,14,5] := by decide
end LordsPrayerH2
#print axioms LordsPrayerH2.h2_joint
