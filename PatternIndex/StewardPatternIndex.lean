/- Steward Pattern Index v1 — matcher proofs.
   Declaration: DECLARATION.md (2026-12-13). Core-only, no axioms.
   Pitch = Nat MIDI (A4 = 69). Signed interval represented as
   (up, down) Nat pair, which determines the signed semitone diff.
   Honest limit: interval PIN equality alone does not imply
   transposition (pins can collide; the pair pin collides broadly
   on the frozen 41). Theorems are at sequence level; the pin is
   the index key, not the proof. -/

/-- Signed difference as (up, down) pair. -/
def diffPair (a b : Nat) : Nat × Nat := (b - a, a - b)

/-- Successive interval pairs of a pitch sequence. -/
def diffs : List Nat -> List (Nat × Nat)
  | a :: b :: rest => diffPair a b :: diffs (b :: rest)
  | _ => []

/-- House interval values: first note (0,0), then signed semitones. -/
def intervalValues (l : List Nat) : List (Nat × Nat) := (0, 0) :: diffs l

/-- Transposition up by k semitones. -/
def transpose (k : Nat) (l : List Nat) : List Nat := l.map (· + k)

theorem nat_sub_add_cancel (a b : Nat) : ∀ k : Nat,
    (b + k) - (a + k) = b - a
  | 0 => rfl
  | k + 1 => by
      rw [Nat.add_succ, Nat.add_succ, Nat.succ_sub_succ]
      exact nat_sub_add_cancel a b k

theorem diffPair_transpose (k a b : Nat) :
    diffPair (a + k) (b + k) = diffPair a b := by
  unfold diffPair
  rw [nat_sub_add_cancel a b k, nat_sub_add_cancel b a k]

/-- Transposition preserves successive interval pairs. -/
theorem diffs_transpose (k : Nat) : ∀ l : List Nat,
    diffs (transpose k l) = diffs l
  | [] => rfl
  | [_] => rfl
  | a :: b :: rest => by
      show diffPair (a + k) (b + k) :: diffs (transpose k (b :: rest))
          = diffPair a b :: diffs (b :: rest)
      rw [diffPair_transpose, diffs_transpose k (b :: rest)]

/-- Transposition => identical interval values, hence identical
    interval pair and Lite pins (pins are functions of the values). -/
theorem intervalValues_transpose (k : Nat) (l : List Nat) :
    intervalValues (transpose k l) = intervalValues l := by
  unfold intervalValues
  rw [diffs_transpose]

/-- Anchor lemma: interval pair from a known note determines the
    next note. -/
theorem eq_of_diffPair_eq : ∀ (x a b : Nat),
    (a - x, x - a) = (b - x, x - b) -> a = b
  | 0, a, b, h => congrArg Prod.fst h
  | _ + 1, 0, 0, _ => rfl
  | x + 1, 0, b + 1, h => by
      have h2 := congrArg Prod.snd h
      dsimp only at h2
      rw [Nat.sub_zero, Nat.succ_sub_succ] at h2
      have hle : x - b ≤ x := Nat.sub_le x b
      rw [← h2] at hle
      exact absurd hle (Nat.not_succ_le_self x)
  | x + 1, a + 1, 0, h => by
      have h2 := congrArg Prod.snd h
      dsimp only at h2
      rw [Nat.succ_sub_succ, Nat.sub_zero] at h2
      have hle : x - a ≤ x := Nat.sub_le x a
      rw [h2] at hle
      exact absurd hle (Nat.not_succ_le_self x)
  | x + 1, a + 1, b + 1, h => by
      rw [Nat.succ_sub_succ, Nat.succ_sub_succ,
          Nat.succ_sub_succ, Nat.succ_sub_succ] at h
      have := eq_of_diffPair_eq x a b h
      rw [this]

/-- Identical interval sequence + identical anchor note =>
    identical pitch sequence. (Sequence level; pin equality alone
    is weaker — see header.) -/
theorem eq_of_diffs_eq_of_head_eq : ∀ (a b : List Nat) (x : Nat),
    diffs (x :: a) = diffs (x :: b) -> x :: a = x :: b
  | [], [], _, _ => rfl
  | [], _ :: _, x, h => by
      have : diffs (x :: ([] : List Nat)) = [] := rfl
      rw [this] at h
      cases h
  | _ :: _, [], x, h => by
      have : diffs (x :: ([] : List Nat)) = [] := rfl
      rw [this] at h
      cases h
  | a :: as, b :: bs, x, h => by
      have h1 : diffPair x a = diffPair x b := congrArg List.head! h
      have hab : a = b := eq_of_diffPair_eq x a b h1
      subst hab
      have h2 : diffs (a :: as) = diffs (a :: bs) := congrArg List.tail h
      have := eq_of_diffs_eq_of_head_eq as bs a h2
      rw [this]

/-- Partial consistency checker: partial (none = illegible) agrees
    with clean on every legible position. -/
def consistent : List (Option Nat) -> List Nat -> Bool
  | [], [] => true
  | some v :: ps, c :: cs => (v == c) && consistent ps cs
  | none :: ps, _ :: cs => consistent ps cs
  | _, _ => false

theorem partial_spot :
    consistent [some 3, none, some 1, none, some 2] [3, 7, 1, 9, 2]
      = true := by decide

theorem partial_spot_neg :
    consistent [some 3, none, some 5] [3, 7, 1] = false := by decide

/- Frozen-41 spots (goudimel.json tenor, SHA in DECLARATION.md). -/
def ps36 : List Nat := [53, 53, 55, 57, 53, 57, 58, 60, 60, 58, 57, 55, 53, 57, 58, 60, 62, 60, 58, 57, 53, 55, 53, 53, 53, 55, 57, 53, 57, 58, 60, 60, 58, 57, 55, 53, 57, 58, 60, 62, 60, 58, 57, 53, 55, 53, 65, 65, 65, 64, 60, 62, 62, 60, 65, 65, 65, 64, 60, 62, 62, 60, 57, 58, 62, 60, 57, 58, 57, 55, 57, 58, 60, 58, 57, 57, 55, 60, 62, 64, 65, 64, 62, 62, 60, 53, 55, 57, 58, 57, 55, 53]
def ps68 : List Nat := [53, 53, 55, 57, 53, 57, 58, 60, 60, 58, 57, 55, 53, 57, 58, 60, 62, 60, 58, 57, 53, 55, 53, 53, 53, 55, 57, 53, 57, 58, 60, 60, 58, 57, 55, 53, 57, 58, 60, 62, 60, 58, 57, 53, 55, 53, 65, 65, 65, 64, 60, 62, 62, 60, 65, 65, 65, 64, 60, 62, 62, 60, 57, 58, 62, 60, 57, 58, 57, 55, 57, 58, 60, 58, 57, 57, 55, 60, 62, 64, 65, 64, 62, 62, 60, 53, 55, 57, 58, 57, 55, 53]
def ps60 : List Nat := [60, 65, 65, 64, 62, 60, 59, 60, 60, 60, 65, 64, 62, 64, 65, 67, 64, 67, 67, 65, 64, 62, 60, 59, 55, 57, 59, 60, 62, 60, 59, 60, 64, 64, 62, 60, 65, 64, 62, 64, 64, 64, 62, 60, 65, 64, 62, 64, 64, 67, 65, 64, 62, 60, 59, 57, 55, 60, 62, 64, 60, 65, 64, 64, 62, 60]
def ps108 : List Nat := [55, 60, 60, 59, 57, 55, 54, 55, 55, 55, 60, 59, 57, 59, 60, 62, 59, 62, 62, 60, 59, 57, 55, 54, 50, 52, 54, 55, 57, 55, 54, 55, 59, 59, 57, 55, 60, 59, 57, 59, 59, 59, 57, 55, 60, 59, 57, 59, 59, 62, 60, 59, 57, 55, 54, 52, 50, 55, 57, 59, 55, 60, 59, 59, 57, 55]

/-- Contrafactum 36/68: identical interval values. -/
theorem ps36_ps68_interval : intervalValues ps36 = intervalValues ps68 := by
  decide

/-- Discovered contrafactum 60/108: Psalm 60 is Psalm 108
    transposed up 5 semitones, hence identical interval values. -/
theorem ps60_transpose : ps60 = transpose 5 ps108 := by
  decide

theorem ps60_ps108_interval :
    intervalValues ps60 = intervalValues ps108 := by
  rw [ps60_transpose, intervalValues_transpose]

#print axioms diffs_transpose
#print axioms intervalValues_transpose
#print axioms eq_of_diffs_eq_of_head_eq
#print axioms partial_spot
#print axioms ps36_ps68_interval
#print axioms ps60_ps108_interval
