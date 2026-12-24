/-! Law Steward, Layer 1: Washington court rules. Core definitions and lemmas.

A rule is its key and four token lists (caption words, body, history, notes), plus the census's two-ways agreement
flag. Counts are list lengths; book totals are sums over rules, the statewide totals sums over books. Every lemma here
is proved by structural recursion or rewriting, so nothing downstream depends on an axiom. Hand-written; the data and
census modules are generated. -/

namespace Rules

/-- The four kinds of counted words. -/
inductive Kind
  | title | body | hist | note

/-- A rule (the unit): its key, and its token lists in reading order. `agreeTwoWays` is the census's flag: false for
the four rules whose two extractions differ (ruled extraction artifacts; counts from the default extraction). -/
structure Rule where
  key : String
  title : List String
  body : List String
  hist : List String
  note : List String
  agreeTwoWays : Bool

/-- A book: a statewide set or a Thurston local book. `apparatus` is the census's declared apparatus count for a
combined local book (contents blocks, front matter); it is a census figure, not held here as tokens. -/
structure Book where
  name : String
  rules : List Rule
  apparatus : Option Nat

def Rule.get (r : Rule) : Kind → List String
  | .title => r.title
  | .body => r.body
  | .hist => r.hist
  | .note => r.note

def rSum (k : Kind) : List Rule → Nat
  | [] => 0
  | r :: rs => (r.get k).length + rSum k rs

def bSum (k : Kind) : List Book → Nat
  | [] => 0
  | b :: bs => rSum k b.rules + bSum k bs

def bCount : List Book → Nat
  | [] => 0
  | b :: bs => b.rules.length + bCount bs

theorem rSum_nil_eq (k : Kind) : rSum k [] = 0 := rfl
theorem rSum_cons_eq {k : Kind} {r : Rule} {rs : List Rule} {a b : Nat}
    (h1 : (r.get k).length = a) (h2 : rSum k rs = b) : rSum k (r :: rs) = a + b := by
  show (r.get k).length + rSum k rs = a + b
  rw [h1, h2]

theorem bSum_nil_eq (k : Kind) : bSum k [] = 0 := rfl
theorem bSum_cons_eq {k : Kind} {x : Book} {xs : List Book} {a b : Nat}
    (h1 : rSum k x.rules = a) (h2 : bSum k xs = b) : bSum k (x :: xs) = a + b := by
  show rSum k x.rules + bSum k xs = a + b
  rw [h1, h2]

theorem bCount_nil_eq : bCount [] = 0 := rfl
theorem bCount_cons_eq {x : Book} {xs : List Book} {a b : Nat}
    (h1 : x.rules.length = a) (h2 : bCount xs = b) : bCount (x :: xs) = a + b := by
  show x.rules.length + bCount xs = a + b
  rw [h1, h2]

/-- Length of a join, by recursion (the core lemma uses `propext`). Long rules are held as joined pieces. -/
theorem len_app {α : Type} : ∀ (x y : List α), (x ++ y).length = x.length + y.length
  | [], y => (Nat.zero_add y.length).symm
  | _ :: x, y => by
    show (x ++ y).length + 1 = x.length + 1 + y.length
    rw [len_app x y]; exact Nat.add_right_comm _ _ _

/-! The desk tool: quotation by position (1-based, inclusive). Out-of-range or empty spans are refused. -/

def Rule.quote (s : Rule) (k : Kind) (i j : Nat) : Option (List String) :=
  let ws := s.get k
  if i == 0 || Nat.blt j i || Nat.blt ws.length j then none else some ((ws.drop (i - 1)).take (j + 1 - i))

def Rule.verify (s : Rule) (k : Kind) (i j : Nat) (claimed : List String) : Bool :=
  decide (s.quote k i j = some claimed)

end Rules
