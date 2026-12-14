/-
Generalized acrostic framework — declaration before counting.
Source: WLC via OSHB morphhb wlc/Ps.xml (WLC 4.20), frozen 2026-12-13,
SHA-256 f8ca52eb40aff5bbcc69f5d9a4e6a668d93a5756d616e233986fa6602abec334.
WLC text public domain; OSHB morphology CC BY 4.0 not used.
Extraction: extract_generalized.py. Initial = first consonant, niqqud and
cantillation stripped, final forms normalised; letters encoded 0..21 in
alphabet order alef..tav.
Prover limit: theorems are about this declared extracted data under the
declared puzzle parameters. A verdict at the wrong grain measures the
grain, not the psalm (corrects prior verse-unit framing).
No axiom, no sorry.
-/

/-- The puzzle parameters: what varies between acrostic constructions. -/
structure Puzzle where
  unit : String        -- "verse" | "colon" (declared lineation)
  stride : Nat         -- take every stride-th unit
  offset : Nat         -- starting unit index
  titleWords : Nat     -- superscription words separated before counting
  block : Nat          -- units per letter (119: 8; others: 1)
deriving Repr

/-- Verdict classes, computed, never assigned by hand. -/
inductive Verdict where
  | perfect
  | missing (letters : List Nat)
  | doubled (letters : List Nat)
  | extraFinal (letter : Nat)
  | disordered (descents : Nat)
deriving Repr, DecidableEq

def alphabet : List Nat := List.range 22

def missingOf (s : List Nat) : List Nat := alphabet.filter (fun i => !(s.contains i))
def doubledOf (s : List Nat) : List Nat :=
  alphabet.filter (fun i => (s.filter (· == i)).length > 1)
def descentsOf : List Nat -> Nat
  | a :: b :: rest => (if a > b then 1 else 0) + descentsOf (b :: rest)
  | _ => 0

/-- The rule: a sequence is a perfect acrostic at block size b iff it is
    each alphabet letter repeated b times, in order. -/
def perfectSeq (block : Nat) : List Nat :=
  (alphabet.map (fun i => List.replicate block i)).join

def isPerfect (block : Nat) (s : List Nat) : Bool := s == perfectSeq block

/-- Stride/offset selection over units. -/
def select (stride offset : Nat) : List Nat -> List Nat
  | [] => []
  | x :: xs => if offset == 0 then x :: select stride (stride - 1) xs
               else select stride (offset - 1) xs

-- Declared puzzles, one per construction type.
def puzzle119 : Puzzle := ⟨"verse", 1, 0, 0, 8⟩
def puzzleColon : Puzzle := ⟨"colon", 1, 0, 2, 1⟩   -- 111/112, declared lineation
def puzzleVerseTitle : Puzzle := ⟨"verse", 1, 0, 1, 1⟩ -- superscription separated

def seq119 : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 8, 8, 8, 9, 9, 9, 9, 9, 9, 9, 9, 10, 10, 10, 10, 10, 10, 10, 10, 11, 11, 11, 11, 11, 11, 11, 11, 12, 12, 12, 12, 12, 12, 12, 12, 13, 13, 13, 13, 13, 13, 13, 13, 14, 14, 14, 14, 14, 14, 14, 14, 15, 15, 15, 15, 15, 15, 15, 15, 16, 16, 16, 16, 16, 16, 16, 16, 17, 17, 17, 17, 17, 17, 17, 17, 18, 18, 18, 18, 18, 18, 18, 18, 19, 19, 19, 19, 19, 19, 19, 19, 20, 20, 20, 20, 20, 20, 20, 20, 21, 21, 21, 21, 21, 21, 21, 21]
def seq111 : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21]
def seq112 : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21]
def seq145 : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 14, 15, 16, 17, 18, 19, 20, 21]
def seq25 : List Nat := [0, 0, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 19, 19, 20, 21, 16]
def seq34 : List Nat := [0, 1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 16]
def seq37 : List Nat := [0, 10, 1, 5, 2, 5, 3, 4, 10, 5, 5, 6, 0, 7, 7, 8, 10, 9, 11, 10, 11, 10, 12, 10, 13, 10, 14, 10, 17, 16, 21, 17, 9, 18, 19, 5, 20, 5, 5, 5]
def seq9 : List Nat := [0, 0, 1, 10, 2, 4, 5, 5, 5, 5, 6, 10, 7, 11, 8, 13, 9, 10, 18, 20]
def seq10 : List Nat := [11, 1, 10, 19, 9, 0, 0, 9, 9, 5, 0, 18, 15, 19, 20, 9, 21, 11]
def seq9_10 : List Nat := [0, 0, 1, 10, 2, 4, 5, 5, 5, 5, 6, 10, 7, 11, 8, 13, 9, 10, 18, 20, 11, 1, 10, 19, 9, 0, 0, 9, 9, 5, 0, 18, 15, 19, 20, 9, 21, 11]

-- 119: perfect at verse grain, block 8.
theorem ps119_perfect_generalized : isPerfect puzzle119.block seq119 = true := by decide
-- 111/112: perfect at colon grain (declared half-verse lineation).
theorem ps111_perfect_colon : isPerfect puzzleColon.block seq111 = true := by decide
theorem ps112_perfect_colon : isPerfect puzzleColon.block seq112 = true := by decide
theorem ps111_eq_ps112 : seq111 = seq112 := by decide
-- 145: verse, superscription separated: exactly nun missing, no disorder.
theorem ps145_missing_nun : missingOf seq145 = [13] ∧ descentsOf seq145 = 0 := by decide
-- 25: bet, vav, qof missing; alef, pe, resh doubled; extra final pe.
theorem ps25_verdict : missingOf seq25 = [1, 5, 18] ∧ doubledOf seq25 = [0, 16, 19]
    ∧ seq25.getLast? = some 16 := by decide
-- 34: vav missing; extra final pe; otherwise ordered.
theorem ps34_verdict : missingOf seq34 = [5] ∧ seq34.getLast? = some 16
    ∧ descentsOf seq34 = 1 := by decide
-- 37: verse grain, title separated: ayin missing; acrostic letters are a
-- subsequence in order except tav/ayyin region -- disorder counted, not smoothed.
theorem ps37_verdict : missingOf seq37 = [15] ∧ descentsOf seq37 = 16 := by decide
-- 9/10 joint: dalet, mem, samekh, pe, tsadi missing at verse grain.
theorem ps9_10_verdict : missingOf seq9_10 = [3, 12, 14, 16, 17]
    ∧ descentsOf seq9_10 = 13 := by decide
-- Stride parameter sanity: stride-2 selection length on 37.
theorem select_stride2_37 : (select 2 0 seq37).length = 20 := by decide
