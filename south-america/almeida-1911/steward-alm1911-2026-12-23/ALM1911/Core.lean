/-! Steward counting: A Biblia Sagrada (Almeida), Edição Revista e Corrigida, Lisboa 1911. Core definitions and lemmas.

A verse is its number and its printed words. A unit is a piece of the printing's apparatus set among the verses (a
heading, a chronology line, a psalm's superscription, a parallel-passage line, or an acrostic letter), with its kind and
words. A chapter is its number, its verses, its units, and its cross-reference notes. A book is its key (an identifier,
never counted), its printed title, and its chapters. Counts are list lengths; totals are sums. Every lemma here is
proved by structural recursion or rewriting, so nothing downstream depends on an axiom. Hand-written; the data and
census modules are generated (generator/build_alm1911.py). -/

namespace ALM1911

/-- The kinds of apparatus unit set among the verses (rules R4–R5). -/
inductive Kind
  | heading | chronology | superscription | parallels | acrostic

def Kind.idx : Kind → Nat
  | .heading => 0
  | .chronology => 1
  | .superscription => 2
  | .parallels => 3
  | .acrostic => 4

structure Verse where
  n : Nat
  w : List String

structure Unit where
  kind : Kind
  w : List String

structure Chapter where
  n : Nat
  verses : List Verse
  units : List Unit
  xrefs : List (List String)

structure Book where
  key : String
  title : List String
  chapters : List Chapter

def vSum : List Verse → Nat
  | [] => 0
  | v :: vs => v.w.length + vSum vs

/-- Words of the units of one kind. -/
def uSum (k : Kind) : List Unit → Nat
  | [] => 0
  | u :: us => (if Nat.beq u.kind.idx k.idx then u.w.length else 0) + uSum k us

/-- Units of one kind. -/
def uCount (k : Kind) : List Unit → Nat
  | [] => 0
  | u :: us => (if Nat.beq u.kind.idx k.idx then 1 else 0) + uCount k us

def nSum : List (List String) → Nat
  | [] => 0
  | x :: xs => x.length + nSum xs

/-- Per-chapter measures, gathered over chapters by one recursion. -/
inductive Measure
  | body | verses | xref | xrefNotes | unitWords (k : Kind) | units (k : Kind)

def Chapter.get (c : Chapter) : Measure → Nat
  | .body => vSum c.verses
  | .verses => c.verses.length
  | .xref => nSum c.xrefs
  | .xrefNotes => c.xrefs.length
  | .unitWords k => uSum k c.units
  | .units k => uCount k c.units

def cSum (m : Measure) : List Chapter → Nat
  | [] => 0
  | c :: cs => c.get m + cSum m cs

def bSum (m : Measure) : List Book → Nat
  | [] => 0
  | b :: bs => cSum m b.chapters + bSum m bs

def tSum : List Book → Nat
  | [] => 0
  | b :: bs => b.title.length + tSum bs

def bChapters : List Book → Nat
  | [] => 0
  | b :: bs => b.chapters.length + bChapters bs

/-- Verse numbers 1, 2, …, n without a gap. -/
def runs : Nat → List Verse → Bool
  | _, [] => true
  | k, v :: vs => v.n == k && runs (k + 1) vs

theorem vSum_nil_eq : vSum [] = 0 := rfl
theorem vSum_cons_eq {v : Verse} {vs : List Verse} {a b : Nat}
    (h1 : v.w.length = a) (h2 : vSum vs = b) : vSum (v :: vs) = a + b := by
  show v.w.length + vSum vs = a + b
  rw [h1, h2]

theorem nSum_nil_eq : nSum [] = 0 := rfl
theorem nSum_cons_eq {x : List String} {xs : List (List String)} {a b : Nat}
    (h1 : x.length = a) (h2 : nSum xs = b) : nSum (x :: xs) = a + b := by
  show x.length + nSum xs = a + b
  rw [h1, h2]

theorem cSum_nil_eq (m : Measure) : cSum m [] = 0 := rfl
theorem cSum_cons_eq {m : Measure} {c : Chapter} {cs : List Chapter} {a b : Nat}
    (h1 : c.get m = a) (h2 : cSum m cs = b) : cSum m (c :: cs) = a + b := by
  show c.get m + cSum m cs = a + b
  rw [h1, h2]

theorem bSum_nil_eq (m : Measure) : bSum m [] = 0 := rfl
theorem bSum_cons_eq {m : Measure} {b : Book} {bs : List Book} {x y : Nat}
    (h1 : cSum m b.chapters = x) (h2 : bSum m bs = y) : bSum m (b :: bs) = x + y := by
  show cSum m b.chapters + bSum m bs = x + y
  rw [h1, h2]

theorem tSum_nil_eq : tSum [] = 0 := rfl
theorem tSum_cons_eq {b : Book} {bs : List Book} {x y : Nat}
    (h1 : b.title.length = x) (h2 : tSum bs = y) : tSum (b :: bs) = x + y := by
  show b.title.length + tSum bs = x + y
  rw [h1, h2]

theorem bChapters_nil_eq : bChapters [] = 0 := rfl
theorem bChapters_cons_eq {b : Book} {bs : List Book} {x y : Nat}
    (h1 : b.chapters.length = x) (h2 : bChapters bs = y) : bChapters (b :: bs) = x + y := by
  show b.chapters.length + bChapters bs = x + y
  rw [h1, h2]

/-- Length of a join, by recursion (the core lemma uses `propext`). Long lists are held as joined pieces. -/
theorem len_app {α : Type} : ∀ (x y : List α), (x ++ y).length = x.length + y.length
  | [], y => (Nat.zero_add y.length).symm
  | _ :: x, y => by
    show (x ++ y).length + 1 = x.length + 1 + y.length
    rw [len_app x y]; exact Nat.add_right_comm _ _ _

/-! The desk tool: quotation by position within a verse (1-based, inclusive); out-of-range or empty spans are
refused. -/

def Verse.quote (v : Verse) (i j : Nat) : Option (List String) :=
  if i == 0 || Nat.blt j i || Nat.blt v.w.length j then none else some ((v.w.drop (i - 1)).take (j + 1 - i))

def Verse.verify (v : Verse) (i j : Nat) (claimed : List String) : Bool :=
  decide (v.quote i j = some claimed)

end ALM1911
