/-
Acrostics beyond Psalms — generalized rule (b5c5aef7) applied outside Psalter.
David order 2026-12-13. Declaration before counting: unit=verse, stride=1,
initial = first consonant of first word, niqqud/cantillation stripped, finals
normalised, alef..tav = 0..21. Parameters: Prov 31:10-31 block 1 (vv1-9
separated); Lam 1,2,4 vv1-22 block 1; Lam 3 vv1-66 block 3; Lam 5 control;
Nah 1:2-8 primary (v1 superscription separated), 1:2-14 secondary, block 1.
Nahum colon grain UNTESTED: no declared lineation in the freeze; not fitted.
Source: WLC via OSHB morphhb, frozen files SHA-256 Prov 964f99c0...161,
Lam be68fc6a...8c4, Nah 5993b28b...b62c (Ps.xml of same freeze f8ca52eb...334).
WLC text public domain. Extraction: extract.py. Prover limit: theorems about
declared extracted data under declared parameters. No axiom, no sorry.
-/
def alphabet : List Nat := List.range 22
/-- Variant alphabet order with pe (16) before ayin (15), as in Lam 2,3,4. -/
def alphabetPeAyin : List Nat :=
  [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,16,15,17,18,19,20,21]
def perfectSeq (alpha : List Nat) (block : Nat) : List Nat :=
  (alpha.map (fun i => List.replicate block i)).join
def isPerfect (alpha : List Nat) (block : Nat) (s : List Nat) : Bool :=
  s == perfectSeq alpha block
def missingOf (s : List Nat) : List Nat := alphabet.filter (fun i => !(s.contains i))
def descentsOf : List Nat -> Nat
  | a :: b :: rest => (if a > b then 1 else 0) + descentsOf (b :: rest)
  | _ => 0
def seqProv31 : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21]
def seqLam1 : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21]
def seqLam2 : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 16, 15, 17, 18, 19, 20, 21]
def seqLam3 : List Nat := [0, 0, 0, 1, 1, 1, 2, 2, 2, 3, 3, 3, 4, 4, 4, 5, 5, 5, 6, 6, 6, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10, 10, 10, 11, 11, 11, 12, 12, 12, 13, 13, 13, 14, 14, 14, 16, 16, 16, 15, 15, 15, 17, 17, 17, 18, 18, 18, 19, 19, 19, 20, 20, 20, 21, 21, 21]
def seqLam4 : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 16, 15, 17, 18, 19, 20, 21]
def seqLam5 : List Nat := [6, 13, 9, 12, 15, 12, 0, 15, 1, 15, 13, 20, 1, 6, 20, 13, 15, 15, 0, 11, 4, 10]
def seqNah : List Nat := [0, 9, 2, 4, 11, 8, 5]
def seqNahFull : List Nat := [0, 9, 2, 4, 11, 8, 5, 12, 10, 12, 10, 5, 5]
-- Perfect at declared grain, standard order.
theorem prov31_perfect : isPerfect alphabet 1 seqProv31 = true := by decide
theorem lam1_perfect : isPerfect alphabet 1 seqLam1 = true := by decide
-- Lam 2,4: complete alphabet, exactly one descent, perfect under pe-ayin order.
theorem lam2_pe_ayin : isPerfect alphabet 1 seqLam2 = false
    ∧ isPerfect alphabetPeAyin 1 seqLam2 = true
    ∧ missingOf seqLam2 = [] ∧ descentsOf seqLam2 = 1 := by decide
theorem lam4_pe_ayin : isPerfect alphabet 1 seqLam4 = false
    ∧ isPerfect alphabetPeAyin 1 seqLam4 = true
    ∧ missingOf seqLam4 = [] ∧ descentsOf seqLam4 = 1 := by decide
theorem lam2_eq_lam4 : seqLam2 = seqLam4 := by decide
-- Lam 3: block 3, 66 = 22x3, pe-ayin order, one descent at the block seam.
theorem lam3_block3_pe_ayin : seqLam3.length = 66
    ∧ isPerfect alphabet 3 seqLam3 = false
    ∧ isPerfect alphabetPeAyin 3 seqLam3 = true
    ∧ missingOf seqLam3 = [] ∧ descentsOf seqLam3 = 1 := by decide
-- Lam 5 control: 22 verses, not an acrostic (9 descents, 11 letters missing).
theorem lam5_control_not_acrostic : seqLam5.length = 22
    ∧ isPerfect alphabet 1 seqLam5 = false
    ∧ missingOf seqLam5 = [2,3,5,7,8,14,16,17,18,19,21]
    ∧ descentsOf seqLam5 = 9 := by decide
-- Nahum 1:2-8 verse grain: partial and disordered; colon grain untested.
theorem nahum_verse_partial : seqNah = [0,9,2,4,11,8,5]
    ∧ descentsOf seqNah = 3
    ∧ missingOf seqNah = [1,3,6,7,10,12,13,14,15,16,17,18,19,20,21] := by decide
theorem nahum_full_chapter : seqNahFull.length = 13
    ∧ descentsOf seqNahFull = 6 := by decide
-- Census: of the six primary puzzles, 2 perfect standard, 3 perfect pe-ayin,
-- 1 partial (Nahum). Lam 5 control excluded from the six.
theorem census_counts : [isPerfect alphabet 1 seqProv31, isPerfect alphabet 1 seqLam1].count true = 2
    ∧ [isPerfect alphabetPeAyin 1 seqLam2, isPerfect alphabetPeAyin 3 seqLam3,
       isPerfect alphabetPeAyin 1 seqLam4].count true = 3 := by decide
