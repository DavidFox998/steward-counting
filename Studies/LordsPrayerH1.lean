/- H1 Hilbert Geometry Theorem, LOCKED as written (David, 2026-12-15).
   Re-derived from frozen provenance token lists (Greek 37817d21,
   NASB95 without doxology 1a94ff45; Lockman notice in NASB file),
   NOT from S1 printed values. Marker rule frozen: Greek thou={sou},
   us={emon,emin,emas,emeis}; NASB thou={your}, us={our,us,we}.
   Vectors over span positions 6..58 (R^53), 1-indexed word positions.
   All five components must hold or H1 FAILS. Cosine exact 1/2,
   no tolerance. No imports, no sorry, no axiom. -/
namespace LordsPrayerH1

def greek : List String := ["ουτως","ουν","προσευχεσθε","υμεις","πατερ","ημων","ο","εν","τοις","ουρανοις","αγιασθητω","το","ονομα","σου","ελθετω","η","βασιλεια","σου","γενηθητω","το","θελημα","σου","ως","εν","ουρανω","και","επι","γης","τον","αρτον","ημων","τον","επιουσιον","δος","ημιν","σημερον","και","αφες","ημιν","τα","οφειληματα","ημων","ως","και","ημεις","αφηκαμεν","τοις","οφειλεταις","ημων","και","μη","εισενεγκης","ημας","εις","πειρασμον","αλλα","ρυσαι","ημας","απο","του","πονηρου"]
def nasb : List String := ["pray","then","in","this","way","our","father","who","is","in","heaven","hallowed","be","your","name","your","kingdom","come","your","will","be","done","on","earth","as","it","is","in","heaven","give","us","this","day","our","daily","bread","and","forgive","us","our","debts","as","we","also","have","forgiven","our","debtors","and","do","not","lead","us","into","temptation","but","deliver","us","from","evil"]

/-- 1-indexed positions of marker words, derived from tokens. -/
def positionsFrom : Nat → List String → List String → List Nat
  | _, [], _ => []
  | i, w :: rest, marks => (if marks.contains w then [i] else []) ++ positionsFrom (i+1) rest marks
def positions (t : List String) (marks : List String) : List Nat :=
  positionsFrom 1 t marks

def g : List Nat := positions greek ["σου","ημων","ημιν","ημας","ημεις"]
def n : List Nat := positions nasb ["your","our","us","we"]

theorem g_positions : g = [6,14,18,22,31,35,39,42,45,49,53,58] := by decide
theorem n_positions : n = [6,14,16,19,31,34,39,40,43,47,53,58] := by decide

/-- H1-1 norms squared (0/1 vectors: norm^2 = marker count). -/
theorem h1_norms : g.length = 12 ∧ n.length = 12 := by decide
/-- H1-2 inner product = overlap positions. -/
theorem h1_inner : g.filter (fun p => n.contains p) = [6,14,31,39,53,58] := by decide
/-- H1-3 cosine exactly 1/2: 2*<g,n> = ||g||*||n|| squared form,
    (2*6)^2 = 12*12, with inner and norms as derived above. -/
theorem h1_cosine_half : (2 * (g.filter (fun p => n.contains p)).length) ^ 2 = g.length * n.length ∧ (g.filter (fun p => n.contains p)).length = 6 := by decide
/-- H1-4 squared distance = symmetric difference size. -/
theorem h1_distance :
  (g.filter (fun p => !(n.contains p))).length + (n.filter (fun p => !(g.contains p))).length = 12 := by decide
/-- H1-5 hinge projection [left, at 31, right] = [4,1,7] both. -/
theorem h1_hinge :
  [(g.filter (· < 31)).length, (g.filter (· = 31)).length, (g.filter (· > 31)).length] = [4,1,7] ∧
  [(n.filter (· < 31)).length, (n.filter (· = 31)).length, (n.filter (· > 31)).length] = [4,1,7] := by decide

/-- Joint H1: all five, all-or-fail. -/
theorem h1_joint :
  g.length = 12 ∧ n.length = 12 ∧
  (g.filter (fun p => n.contains p)).length = 6 ∧
  (2 * (g.filter (fun p => n.contains p)).length) ^ 2 = g.length * n.length ∧
  (g.filter (fun p => !(n.contains p))).length + (n.filter (fun p => !(g.contains p))).length = 12 ∧
  [(g.filter (· < 31)).length, (g.filter (· = 31)).length, (g.filter (· > 31)).length] = [4,1,7] ∧
  [(n.filter (· < 31)).length, (n.filter (· = 31)).length, (n.filter (· > 31)).length] = [4,1,7] := by decide

/-- One-flip stability categories over span 6..58 (53 coordinates,
    toggle one coordinate of g): overlap 6, Greek-only 6,
    NASB-only 6, neither 35. Cosine per category in companion md. -/
theorem flip_categories :
  (g.filter (fun p => n.contains p)).length = 6 ∧
  (g.filter (fun p => !(n.contains p))).length = 6 ∧
  (n.filter (fun p => !(g.contains p))).length = 6 ∧
  53 - 6 - 6 - 6 = 35 := by decide
end LordsPrayerH1
#print axioms LordsPrayerH1.h1_joint
