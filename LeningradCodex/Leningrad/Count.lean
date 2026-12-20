/-!
# Leningrad Codex — the counting rules (declared before any count)

Every theorem in this project is stated over the pinned text
`pin/WLC-morphhb-db6c5c9b.tsv` (morphhb commit db6c5c9b46b8f39346f10915ddb1a70dcd429901),
carried verse by verse as string literals in `Leningrad/Books/*.lean`, and is checked by the
kernel (`decide +kernel`; the native-code evaluator is never used).

* A **letter** is a codepoint U+05D0..U+05EA (the 22 letters and 5 final forms).
  Points, accents, the encoding's `/` morpheme divider and all marks are not letters.
* A **word** is one maximal run of non-space characters in a layer (= one morphhb `<w>`).
* The **ketiv layer** is counted as written. The **qere layer** is a parallel layer with its
  own totals and is never substituted into the ketiv count.
-/
namespace Leningrad

def isLetter (c : Char) : Bool := 0x5D0 ≤ c.toNat && c.toNat ≤ 0x5EA

def nLetters (s : String) : Nat :=
  s.data.foldl (fun n c => if isLetter c then n + 1 else n) 0

def nWords (s : String) : Nat :=
  (s.data.foldl (fun (p : Nat × Bool) c =>
    if c = ' ' then (p.1, false) else if p.2 then p else (p.1 + 1, true)) (0, false)).1

/-- One pinned verse: reference, ketiv layer, qere layer (exactly the three pin fields). -/
structure Verse where
  ref : String
  k : String
  q : String

/-- Codepoint checksum of a layer: the sum over its characters of (1-based position × codepoint).
A mechanical fingerprint of the encoding, **not a letter value**: it carries no meaning and exists
only so that a one-for-one change of any character (which leaves every count unchanged) still
fails the kernel check. -/
def cks (s : String) : Nat :=
  (s.data.foldl (fun (p : Nat × Nat) c => (p.1 + 1, p.2 + (p.1 + 1) * c.toNat)) (0, 0)).2

/-- Per-verse row: letters, words (ketiv), qere letters, qere words,
ketiv checksum, qere checksum. -/
structure Row where
  L : Nat
  W : Nat
  QL : Nat
  QW : Nat
  KC : Nat
  QC : Nat
deriving DecidableEq, Repr

def Verse.row (v : Verse) : Row :=
  ⟨nLetters v.k, nWords v.k, nLetters v.q, nWords v.q, cks v.k, cks v.q⟩

/-- Totals: letters, words, verses, qere letters, qere words. -/
structure Tot where
  L : Nat
  W : Nat
  V : Nat
  QL : Nat
  QW : Nat
deriving DecidableEq, Repr

def Tot.zero : Tot := ⟨0, 0, 0, 0, 0⟩
def Tot.add (a b : Tot) : Tot := ⟨a.L + b.L, a.W + b.W, a.V + b.V, a.QL + b.QL, a.QW + b.QW⟩
def Row.tot (r : Row) : Tot := ⟨r.L, r.W, 1, r.QL, r.QW⟩

def total : List Row → Tot
  | [] => Tot.zero
  | r :: rs => r.tot.add (total rs)

theorem Tot.add_assoc (a b c : Tot) : (a.add b).add c = a.add (b.add c) := by
  cases a; cases b; cases c; simp [Tot.add, Nat.add_assoc]

theorem Tot.zero_add (a : Tot) : Tot.zero.add a = a := by
  cases a; simp [Tot.add, Tot.zero]

/-- Totals over concatenated verse lists are sums of totals: every combined row
(codex units, Torah, whole codex) is *proved* from the per-book theorems, never recounted. -/
theorem total_append (a b : List Row) : total (a ++ b) = (total a).add (total b) := by
  induction a with
  | nil => simp [total, Tot.zero_add]
  | cons r rs ih => simp [total, ih, Tot.add_assoc]

/-! ## Second witness layer (one text field per verse) -/

/-- A verse of a second witness: reference and its text as written. -/
structure WVerse where
  ref : String
  t : String

/-- Witness row: letters and codepoint checksum. -/
structure WRow where
  L : Nat
  C : Nat
deriving DecidableEq, Repr

def WVerse.row (v : WVerse) : WRow := ⟨nLetters v.t, cks v.t⟩

def wletters : List WRow → Nat
  | [] => 0
  | r :: rs => r.L + wletters rs

theorem wletters_append (a b : List WRow) : wletters (a ++ b) = wletters a + wletters b := by
  induction a with
  | nil => simp [wletters]
  | cons r rs ih => simp [wletters, ih, Nat.add_assoc]

/-- Verse-by-verse location of letter-count differences between two witnesses:
(reference, letters in the first, letters in the second) for every verse where they differ. -/
def locate : List String → List Nat → List Nat → List (String × Nat × Nat)
  | r :: rs, a :: as, b :: bs => if a = b then locate rs as bs else (r, a, b) :: locate rs as bs
  | _, _, _ => []

end Leningrad
