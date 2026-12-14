/- Superscriptions cross-tab vs contrafactum census (e064f117).
   David order 2026-12-13. DECLARATION (frozen before final count):
   Source WLC 4.20 via OSHB Ps.xml SHA-256 f8ca52eb...ec334 (same freeze
   as Acrostics); WLC text public domain, morphology not used.
   Extraction: consonantal tokens of MT verse 1; attribution lexicon
   scanned in first 10 tokens (לדוד לאסף לבני קרח ידותון/ידיתון להימן
   לאיתן למשה לשלמה), genre lexicon first 5, tune lexicon first 10.
   Primary attribution priority: Korah > Asaph > Jeduthun > Heman >
   Ethan > Moses > Solomon > David; secondary attributions recorded in
   RESULTS (39, 62 Jeduthun+David; 77 Asaph+Jeduthun; 88 Korah+Heman).
   Codes: 1 David 2 Asaph 3 Korah 4 Jeduthun 5 Solomon 6 Moses
   7 Ethan 8 genre-only/no attribution 9 untitled.
   Prover limit: theorems about declared extracted data; attribution
   in a superscription is a textual fact, not proof of authorship.
   Census classes are the 20 interval-identity classes of e064f117.
   No axiom, no sorry. The kernel decides. -/

set_option maxRecDepth 10000

namespace Superscriptions

def primaryAttr : List Nat := [9, 9, 1, 1, 1, 1, 1, 1, 1, 9, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 9, 1, 1, 1, 1, 1, 4, 1, 1, 3, 9, 3, 3, 3, 3, 3, 3, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 1, 1, 1, 8, 8, 1, 1, 1, 9, 5, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 3, 1, 3, 3, 7, 6, 9, 8, 9, 9, 9, 8, 9, 8, 9, 8, 1, 8, 1, 9, 9, 8, 9, 1, 1, 1, 8, 8, 8, 9, 9, 9, 8, 9, 9, 8, 8, 1, 8, 1, 8, 8, 5, 8, 8, 8, 1, 1, 1, 8, 8, 9, 9, 1, 1, 1, 1, 1, 1, 1, 1, 8, 8, 8, 8, 8]

def censusClasses : List (List Nat) := [[5, 64], [14, 53], [17, 63, 70], [18, 144], [24, 62, 95, 111], [28, 109], [30, 76], [31, 71], [33, 67], [36, 68], [46, 82], [51, 69], [60, 108], [65, 72], [74, 116], [77, 86], [78, 90], [98, 118], [100, 131, 142], [117, 127]]

def attrOf (n : Nat) : Nat := primaryAttr.getD (n - 1) 0
def countCode (c : Nat) : Nat := (primaryAttr.filter (· == c)).length
def inClass (n : Nat) : Bool := censusClasses.any (·.contains n)
def countInClass (c : Nat) : Nat :=
  ((List.range 150).filter (fun i => attrOf (i+1) == c && inClass (i+1))).length
def homogeneous (c : List Nat) : Bool :=
  match c with | [] => true | x :: _ => c.all (fun n => attrOf n == attrOf x)

theorem total_150 : primaryAttr.length = 150 := by decide
theorem david_primary_72 : countCode 1 = 72 := by decide
theorem asaph_12 : countCode 2 = 12 := by decide
theorem korah_11 : countCode 3 = 11 := by decide
theorem jeduthun_2 : countCode 4 = 2 := by decide
theorem solomon_2 : countCode 5 = 2 := by decide
theorem genre_only_27 : countCode 8 = 27 := by decide
theorem untitled_22 : countCode 9 = 22 := by decide
theorem david_inclass_24 : countInClass 1 = 24 := by decide
theorem asaph_inclass_5 : countInClass 2 = 5 := by decide
theorem korah_inclass_1 : countInClass 3 = 1 := by decide
theorem solomon_inclass_2 : countInClass 5 = 2 := by decide
theorem homogeneous_classes_8 :
    (censusClasses.filter homogeneous).length = 8 := by decide
theorem class_members_44 :
    (censusClasses.map List.length).foldl (·+·) 0 = 44 := by decide

end Superscriptions
