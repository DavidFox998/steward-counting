/-! Law Steward, Layer 2: RCW 9.94A (Sentencing Reform Act of 1981). Core definitions and lemmas.

A section is its RCW number, its caption as the census prints it, and four token lists (caption words, body, history
line, notes). A chapter carries its certification date (every chapter printing carries its own; 9.94A is certified at
one date), its declared apparatus count, its Sections list, its sections, and its superseded printings, kept apart and
never in the governing totals (empty at this pin; the shape stands for later titles, where the last body-bearing
printing governs). Counts are list lengths; totals are sums over sections and chapters. Every lemma here is proved by
structural recursion or rewriting, so nothing downstream depends on an axiom. Hand-written; the data and census
modules are generated. -/

namespace RCW994A

/-- The four kinds of counted words. -/
inductive Kind
  | title | body | hist | note

/-- A section (the unit): its RCW number, its caption, and its token lists in reading order. -/
structure Sec where
  key : String
  caption : String
  title : List String
  body : List String
  hist : List String
  note : List String

/-- A chapter: its number, the certification date its printing carries, the census's declared count of chapter
apparatus (chapter title, Sections list, cross-references; a census figure, not held here as tokens), its Sections list,
its governing sections in printed order, and its superseded printings, kept apart. -/
structure Chapter where
  key : String
  certifiedOn : String
  apparatus : Nat
  listed : List String
  secs : List Sec
  superseded : List Sec

def Sec.get (s : Sec) : Kind → List String
  | .title => s.title
  | .body => s.body
  | .hist => s.hist
  | .note => s.note

def secSum (k : Kind) : List Sec → Nat
  | [] => 0
  | s :: ss => (s.get k).length + secSum k ss

def chSum (k : Kind) : List Chapter → Nat
  | [] => 0
  | c :: cs => secSum k c.secs + chSum k cs

/-- Superseded printings, summed apart from the governing totals. -/
def supSum (k : Kind) : List Chapter → Nat
  | [] => 0
  | c :: cs => secSum k c.superseded + supSum k cs

def secCount : List Chapter → Nat
  | [] => 0
  | c :: cs => c.secs.length + secCount cs

def supCount : List Chapter → Nat
  | [] => 0
  | c :: cs => c.superseded.length + supCount cs

def appSum : List Chapter → Nat
  | [] => 0
  | c :: cs => c.apparatus + appSum cs

/-! Composition lemmas: totals combine one cons at a time from proved parts, with no evaluation of the data. -/

theorem secSum_nil_eq (k : Kind) : secSum k [] = 0 := rfl
theorem secSum_cons_eq {k : Kind} {s : Sec} {ss : List Sec} {a b : Nat}
    (h1 : (s.get k).length = a) (h2 : secSum k ss = b) : secSum k (s :: ss) = a + b := by
  show (s.get k).length + secSum k ss = a + b
  rw [h1, h2]

theorem chSum_nil_eq (k : Kind) : chSum k [] = 0 := rfl
theorem chSum_cons_eq {k : Kind} {c : Chapter} {cs : List Chapter} {a b : Nat}
    (h1 : secSum k c.secs = a) (h2 : chSum k cs = b) : chSum k (c :: cs) = a + b := by
  show secSum k c.secs + chSum k cs = a + b
  rw [h1, h2]

theorem supSum_nil_eq (k : Kind) : supSum k [] = 0 := rfl
theorem supSum_cons_eq {k : Kind} {c : Chapter} {cs : List Chapter} {a b : Nat}
    (h1 : secSum k c.superseded = a) (h2 : supSum k cs = b) : supSum k (c :: cs) = a + b := by
  show secSum k c.superseded + supSum k cs = a + b
  rw [h1, h2]

theorem secCount_nil_eq : secCount [] = 0 := rfl
theorem secCount_cons_eq {c : Chapter} {cs : List Chapter} {a b : Nat}
    (h1 : c.secs.length = a) (h2 : secCount cs = b) : secCount (c :: cs) = a + b := by
  show c.secs.length + secCount cs = a + b
  rw [h1, h2]

theorem supCount_nil_eq : supCount [] = 0 := rfl
theorem supCount_cons_eq {c : Chapter} {cs : List Chapter} {a b : Nat}
    (h1 : c.superseded.length = a) (h2 : supCount cs = b) : supCount (c :: cs) = a + b := by
  show c.superseded.length + supCount cs = a + b
  rw [h1, h2]

theorem appSum_nil_eq : appSum [] = 0 := rfl
theorem appSum_cons_eq {c : Chapter} {cs : List Chapter} {a b : Nat}
    (h1 : c.apparatus = a) (h2 : appSum cs = b) : appSum (c :: cs) = a + b := by
  show c.apparatus + appSum cs = a + b
  rw [h1, h2]

/-- Length of a join, by recursion (the core lemma uses `propext`). Long lists are held as joined pieces. -/
theorem len_app {α : Type} : ∀ (x y : List α), (x ++ y).length = x.length + y.length
  | [], y => (Nat.zero_add y.length).symm
  | _ :: x, y => by
    show (x ++ y).length + 1 = x.length + 1 + y.length
    rw [len_app x y]; exact Nat.add_right_comm _ _ _

/-! The desk tool: quotation by position (1-based, inclusive). Out-of-range or empty spans are refused. -/

def Sec.quote (s : Sec) (k : Kind) (i j : Nat) : Option (List String) :=
  let ws := s.get k
  if i == 0 || Nat.blt j i || Nat.blt ws.length j then none else some ((ws.drop (i - 1)).take (j + 1 - i))

def Sec.verify (s : Sec) (k : Kind) (i j : Nat) (claimed : List String) : Bool :=
  decide (s.quote k i j = some claimed)

end RCW994A
