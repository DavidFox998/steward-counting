/-! Steward counting: Santa Biblia — Reina Valera 1909. Core definitions and lemmas.

A verse is its printed number and its words. A chapter is its number and its verses. A book is its witness key, its
printed title words and its chapters. Counts are list lengths; totals are sums over verses, chapters and books. Every
lemma here is proved by structural recursion or rewriting, so nothing downstream depends on an axiom. Hand-written;
the data and census modules are generated (generator/build_rv1909.py). -/

namespace RV1909

/-- A verse: its number as printed, and its words exactly as printed (rules R2–R4). -/
structure Verse where
  n : Nat
  w : List String

/-- A chapter: its number and its printed verses, in order. -/
structure Chapter where
  n : Nat
  verses : List Verse

/-- A book: the witness's key (a file identifier, never counted), its printed title words, and its chapters. -/
structure Book where
  key : String
  title : List String
  chapters : List Chapter

def vSum : List Verse → Nat
  | [] => 0
  | v :: vs => v.w.length + vSum vs

def cSum : List Chapter → Nat
  | [] => 0
  | c :: cs => vSum c.verses + cSum cs

def bSum : List Book → Nat
  | [] => 0
  | b :: bs => cSum b.chapters + bSum bs

def tSum : List Book → Nat
  | [] => 0
  | b :: bs => b.title.length + tSum bs

def cVerses : List Chapter → Nat
  | [] => 0
  | c :: cs => c.verses.length + cVerses cs

def bVerses : List Book → Nat
  | [] => 0
  | b :: bs => cVerses b.chapters + bVerses bs

def bChapters : List Book → Nat
  | [] => 0
  | b :: bs => b.chapters.length + bChapters bs

/-- Verse numbers 1, 2, …, n: the numbering runs without a gap. -/
def runs : Nat → List Verse → Bool
  | _, [] => true
  | k, v :: vs => v.n == k && runs (k + 1) vs

/-! Composition lemmas: totals combine one cons at a time from proved parts, with no evaluation of the data. -/

theorem vSum_nil_eq : vSum [] = 0 := rfl
theorem vSum_cons_eq {v : Verse} {vs : List Verse} {a b : Nat}
    (h1 : v.w.length = a) (h2 : vSum vs = b) : vSum (v :: vs) = a + b := by
  show v.w.length + vSum vs = a + b
  rw [h1, h2]

theorem cSum_nil_eq : cSum [] = 0 := rfl
theorem cSum_cons_eq {c : Chapter} {cs : List Chapter} {a b : Nat}
    (h1 : vSum c.verses = a) (h2 : cSum cs = b) : cSum (c :: cs) = a + b := by
  show vSum c.verses + cSum cs = a + b
  rw [h1, h2]

theorem bSum_nil_eq : bSum [] = 0 := rfl
theorem bSum_cons_eq {b : Book} {bs : List Book} {x y : Nat}
    (h1 : cSum b.chapters = x) (h2 : bSum bs = y) : bSum (b :: bs) = x + y := by
  show cSum b.chapters + bSum bs = x + y
  rw [h1, h2]

theorem tSum_nil_eq : tSum [] = 0 := rfl
theorem tSum_cons_eq {b : Book} {bs : List Book} {x y : Nat}
    (h1 : b.title.length = x) (h2 : tSum bs = y) : tSum (b :: bs) = x + y := by
  show b.title.length + tSum bs = x + y
  rw [h1, h2]

theorem cVerses_nil_eq : cVerses [] = 0 := rfl
theorem cVerses_cons_eq {c : Chapter} {cs : List Chapter} {a b : Nat}
    (h1 : c.verses.length = a) (h2 : cVerses cs = b) : cVerses (c :: cs) = a + b := by
  show c.verses.length + cVerses cs = a + b
  rw [h1, h2]

theorem bVerses_nil_eq : bVerses [] = 0 := rfl
theorem bVerses_cons_eq {b : Book} {bs : List Book} {x y : Nat}
    (h1 : cVerses b.chapters = x) (h2 : bVerses bs = y) : bVerses (b :: bs) = x + y := by
  show cVerses b.chapters + bVerses bs = x + y
  rw [h1, h2]

theorem bChapters_nil_eq : bChapters [] = 0 := rfl
theorem bChapters_cons_eq {b : Book} {bs : List Book} {x y : Nat}
    (h1 : b.chapters.length = x) (h2 : bChapters bs = y) : bChapters (b :: bs) = x + y := by
  show b.chapters.length + bChapters bs = x + y
  rw [h1, h2]

/-! The desk tool: quotation by position within a verse (1-based, inclusive). Out-of-range or empty spans are
refused. -/

def Verse.quote (v : Verse) (i j : Nat) : Option (List String) :=
  if i == 0 || Nat.blt j i || Nat.blt v.w.length j then none else some ((v.w.drop (i - 1)).take (j + 1 - i))

def Verse.verify (v : Verse) (i j : Nat) (claimed : List String) : Bool :=
  decide (v.quote i j = some claimed)

end RV1909
