/-! Law Steward, Layer 4: the Thurston County Code (Supplement 79). Core definitions and lemmas.

A section is a unit key and four token lists (title words, body, history note, note paragraphs), plus a flag for
sections that are listed in their chapter's Sections list but printed nowhere else. Counts are list lengths; roll-ups
are sums over chapters and titles. Every lemma here is proved by structural recursion or by rewriting, so that nothing
downstream depends on an axiom. Hand-written; the data and census modules are generated. -/

namespace County

/-- The four kinds of counted words. -/
inductive Kind
  | title | body | hist | note

/-- A section (the unit): its key as printed, and its token lists, each in reading order. -/
structure Sec where
  key : String
  title : List String
  body : List String
  hist : List String
  note : List String
  listedOnly : Bool

/-- A chapter: its key and its sections in printed order. `reserved` marks a chapter printed with no sections. -/
structure Chapter where
  key : String
  secs : List Sec
  reserved : Bool

/-- A title: its number and its chapters. `reserved` marks a title printed with no chapters. -/
structure Title where
  num : String
  reserved : Bool
  chapters : List Chapter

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

def tSum (k : Kind) : List Title → Nat
  | [] => 0
  | t :: ts => chSum k t.chapters + tSum k ts

def secCount : List Chapter → Nat
  | [] => 0
  | c :: cs => c.secs.length + secCount cs

def tSecCount : List Title → Nat
  | [] => 0
  | t :: ts => secCount t.chapters + tSecCount ts

def tChCount : List Title → Nat
  | [] => 0
  | t :: ts => t.chapters.length + tChCount ts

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

theorem tSum_nil_eq (k : Kind) : tSum k [] = 0 := rfl
theorem tSum_cons_eq {k : Kind} {t : Title} {ts : List Title} {a b : Nat}
    (h1 : chSum k t.chapters = a) (h2 : tSum k ts = b) : tSum k (t :: ts) = a + b := by
  show chSum k t.chapters + tSum k ts = a + b
  rw [h1, h2]

theorem secCount_nil_eq : secCount [] = 0 := rfl
theorem secCount_cons_eq {c : Chapter} {cs : List Chapter} {a b : Nat}
    (h1 : c.secs.length = a) (h2 : secCount cs = b) : secCount (c :: cs) = a + b := by
  show c.secs.length + secCount cs = a + b
  rw [h1, h2]

theorem tSecCount_nil_eq : tSecCount [] = 0 := rfl
theorem tSecCount_cons_eq {t : Title} {ts : List Title} {a b : Nat}
    (h1 : secCount t.chapters = a) (h2 : tSecCount ts = b) : tSecCount (t :: ts) = a + b := by
  show secCount t.chapters + tSecCount ts = a + b
  rw [h1, h2]

theorem tChCount_nil_eq : tChCount [] = 0 := rfl
theorem tChCount_cons_eq {t : Title} {ts : List Title} {a b : Nat}
    (h1 : t.chapters.length = a) (h2 : tChCount ts = b) : tChCount (t :: ts) = a + b := by
  show t.chapters.length + tChCount ts = a + b
  rw [h1, h2]

/-- Length of a join, by recursion (the core lemma uses `propext`). Long sections are held as joined pieces. -/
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

end County
