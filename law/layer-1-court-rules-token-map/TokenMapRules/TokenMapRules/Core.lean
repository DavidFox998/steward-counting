import TokenMapRules.Commands

/-! # TokenMapRules core: definitions, checks, and the lemmas that lift the checks to the two statements

The corpus is a list of units (793 rules, numbered from 0 in census order). A unit's stream is its words in census
order (title words, body, history, notes), positions counted from 1. For checking, a unit is held as segments of at
most 1,024 words, each held as blocks of at most 64 words; `stream` joins them back. The token map (`index`) is a list
of entries (token, occurrences); for checking, the entries are held in three levels of chunks, and an entry's
occurrences as groups of blocks of (unit, position) pairs; `index` joins them back.

The theorems are stated on the joined, plain lists. The checks are small decisions on the held form, checked by the
kernel; the lemmas here carry them to the plain statements. Every lemma is proved by structural recursion or
rewriting with lemmas proved here, so nothing depends on an axiom (core list and subtraction lemmas that use
`propext` are avoided). Hand-written; the data and check modules are generated. -/

namespace TokenMapRules

/-! ## Definitions -/

/-- An entry as held: a token and its occurrences as groups of blocks of (unit, position). -/
abbrev Entry := String × List (List (List (Nat × Nat)))

/-- A unit as held: segments of blocks of words. -/
abbrev Unit' := List (List (List String))

/-- A unit's stream: its segments and blocks joined, in order. -/
def stream (U : Unit') : List String := (U.map List.join).join

/-- All units' streams. -/
def streams (UB : List Unit') : List (List String) := UB.map stream

/-- The token map: every entry with its occurrences joined, in order. -/
def index (EC : List (List (List Entry))) : List (String × List (Nat × Nat)) :=
  ((EC.join).join).map (fun en => (en.1, (en.2.join).join))

/-- The word at a position of a unit (positions from 1). -/
def posAt (units : List (List String)) (u : Nat) : Nat → Option String
  | 0 => none
  | p + 1 => (units.get? u).bind (fun ws => ws.get? p)

/-- Total number of occurrences listed in a map. -/
def occTotal : List (String × List (Nat × Nat)) → Nat
  | [] => 0
  | e :: es => e.2.length + occTotal es

/-! ## Kernel-side helpers (bare recursors, so the kernel reduces them directly) -/

noncomputable def nth {α : Type} (l : List α) : Nat → Option α :=
  List.rec (motive := fun _ => Nat → Option α) (fun _ => none)
    (fun x _ ih n => Nat.rec (motive := fun _ => Option α) (some x) (fun m _ => ih m) n) l

noncomputable def isNilR {α : Type} (l : List α) : Bool :=
  List.rec (motive := fun _ => Bool) true (fun _ _ _ => false) l

/-- Every block except the last has length `W`. -/
noncomputable def notLastFull {α : Type} (W : Nat) (B : List (List α)) : Bool :=
  List.rec (motive := fun _ => Bool) true (fun x xs ih => (isNilR xs || Nat.beq x.length W) && ih) B

noncomputable def allR {α : Type} (f : α → Bool) (l : List α) : Bool :=
  List.rec (motive := fun _ => Bool) true (fun x _ ih => f x && ih) l

/-- A unit is well held: every segment but the last has 1,024 words, every block but a segment's last has 64. -/
noncomputable def unitOK (U : Unit') : Bool :=
  notLastFull 1024 (U.map List.join) && allR (fun S => notLastFull 64 S) U

noncomputable def lookE (EC : List (List (List Entry))) (s c e : Nat) : Option Entry :=
  (nth EC s).bind (fun S => (nth S c).bind (fun C => nth C e))

noncomputable def lookO (gs : List (List (List (Nat × Nat)))) (g b i : Nat) : Option (Nat × Nat) :=
  (nth gs g).bind (fun G => (nth G b).bind (fun B => nth B i))

noncomputable def lookW (UB : List Unit') (u s b i : Nat) : Option String :=
  (nth UB u).bind (fun U => (nth U s).bind (fun S => (nth S b).bind (fun B => nth B i)))

/-! ## The checks -/

/-- Completeness at one position: the certificate names an entry whose token is the word, and an occurrence slot of
that entry holding this (unit, position). Certificate layout: ((((s·32 + c)·32 + e)·1024 + g)·32 + b)·64 + i. -/
noncomputable def compOne (EC : List (List (List Entry))) (u : Nat) (w : String) (code p : Nat) : Bool :=
  decide (((lookE EC (code / 2147483648) (code / 67108864 % 32) (code / 2097152 % 32)).bind
      (fun en => cond (decide (en.1 = w)) (lookO en.2 (code / 2048 % 1024) (code / 64 % 32) (code % 64)) none)) =
    some (u, p))

/-- Completeness along a run of words, positions from `p`. -/
noncomputable def compRun (EC : List (List (List Entry))) (u : Nat) (ws : List String) : List Nat → Nat → Bool :=
  List.rec (motive := fun _ => List Nat → Nat → Bool) (fun cs _ => isNilR cs)
    (fun w _ ih cs p => List.rec (motive := fun _ => Bool) false
      (fun c cs' _ => compOne EC u w c p && ih cs' (p + 1)) cs) ws

/-- Completeness over a unit's segments, segment `k` starting at position `p + 1024·k`. -/
noncomputable def compSegs (EC : List (List (List Entry))) (u : Nat) (U : Unit') : List (List Nat) → Nat → Bool :=
  List.rec (motive := fun _ => List (List Nat) → Nat → Bool) (fun cs _ => isNilR cs)
    (fun S _ ih cs p => List.rec (motive := fun _ => Bool) false
      (fun c cs' _ => compRun EC u S.join c p && ih cs' (p + 1024)) cs) U

/-- Completeness and good holding for every unit, units numbered from `u`. -/
noncomputable def compUnits (EC : List (List (List Entry))) (UB : List Unit') : List (List (List Nat)) → Nat → Bool :=
  List.rec (motive := fun _ => List (List (List Nat)) → Nat → Bool) (fun cs _ => isNilR cs)
    (fun U _ ih cs u => List.rec (motive := fun _ => Bool) false
      (fun C cs' _ => (compSegs EC u U C 1 && unitOK U) && ih cs' (u + 1)) cs) UB

/-- Soundness at one occurrence: `code` names segment `s`, block `b`, word `i` of the unit as (s·16 + b)·64 + i; the
check requires the position to be `1024·s + 64·b + i + 1` and the word there to be the token. -/
noncomputable def soundOne (UB : List Unit') (t : String) (x : Nat × Nat) (code : Nat) : Bool :=
  Nat.beq x.2 (1024 * (code / 1024) + 64 * (code / 64 % 16) + code % 64 + 1) &&
    decide (lookW UB x.1 (code / 1024) (code / 64 % 16) (code % 64) = some t)

/-- Soundness along a run of occurrences: each is checked at the coordinates its own position gives
(position − 1 = 1024·segment + 64·block + word). -/
noncomputable def soundRun (UB : List Unit') (t : String) (xs : List (Nat × Nat)) : Bool :=
  List.rec (motive := fun _ => Bool) true (fun x _ ih => soundOne UB t x (x.2 - 1) && ih) xs

noncomputable def soundGroups (UB : List Unit') (t : String) (gs : List (List (List (Nat × Nat)))) : Bool :=
  List.rec (motive := fun _ => Bool) true (fun g _ ih => soundRun UB t g.join && ih) gs

noncomputable def soundC (UB : List Unit') (C : List Entry) : Bool :=
  List.rec (motive := fun _ => Bool) true (fun en _ ih => soundGroups UB en.1 en.2 && ih) C

noncomputable def soundS (UB : List Unit') (S : List (List Entry)) : Bool :=
  List.rec (motive := fun _ => Bool) true (fun C _ ih => soundC UB C && ih) S

noncomputable def soundAll (UB : List Unit') (EC : List (List (List Entry))) : Bool :=
  List.rec (motive := fun _ => Bool) true (fun S _ ih => soundS UB S && ih) EC

/-- Occurrence counts, by chunk level, for the corollary. -/
noncomputable def occC (C : List Entry) : Nat :=
  List.rec (motive := fun _ => Nat) 0 (fun en _ ih => ((en.2.join).join).length + ih) C
noncomputable def occS (S : List (List Entry)) : Nat :=
  List.rec (motive := fun _ => Nat) 0 (fun C _ ih => occC C + ih) S
noncomputable def occAll (EC : List (List (List Entry))) : Nat :=
  List.rec (motive := fun _ => Nat) 0 (fun S _ ih => occS S + ih) EC

/-! ## Small lemmas -/

theorem andT {a b : Bool} (h1 : a = true) (h2 : b = true) : (a && b) = true := by rw [h1, h2]; rfl
theorem and_left {a b : Bool} (h : (a && b) = true) : a = true := by
  cases a
  · exact Bool.noConfusion h
  · rfl
theorem and_right {a b : Bool} (h : (a && b) = true) : b = true := by
  cases a
  · exact Bool.noConfusion h
  · exact h
theorem addEq {a b m n : Nat} (h1 : a = m) (h2 : b = n) : a + b = m + n := by rw [h1, h2]

theorem occS_cons (C : List Entry) (S : List (List Entry)) : occS (C :: S) = occC C + occS S := rfl
theorem occS_nil : occS [] = 0 := rfl
theorem occAll_cons (S : List (List Entry)) (EC : List (List (List Entry))) : occAll (S :: EC) = occS S + occAll EC := rfl
theorem occAll_nil : occAll [] = 0 := rfl

theorem nth_mem {α : Type} : ∀ (l : List α) (n : Nat) (x : α), nth l n = some x → x ∈ l
  | [], _, _, h => Option.noConfusion h
  | y :: l, 0, x, h => by
    have : y = x := Option.some.inj h
    subst this; exact List.Mem.head _
  | y :: l, n + 1, x, h => List.Mem.tail _ (nth_mem l n x h)

theorem nth_get? {α : Type} : ∀ (l : List α) (n : Nat), nth l n = l.get? n
  | [], _ => rfl
  | _ :: _, 0 => rfl
  | _ :: l, n + 1 => nth_get? l n

theorem nth_map {α β : Type} (f : α → β) : ∀ (l : List α) (n : Nat) (x : α), nth l n = some x →
    nth (l.map f) n = some (f x)
  | [], _, _, h => Option.noConfusion h
  | y :: l, 0, x, h => by
    have : y = x := Option.some.inj h
    subst this; rfl
  | _ :: l, n + 1, x, h => nth_map f l n x h

theorem isNilR_eq {α : Type} : ∀ (l : List α), isNilR l = true → l = []
  | [], _ => rfl
  | _ :: _, h => Bool.noConfusion h

theorem mem_app_left {α : Type} : ∀ (a b : List α) (x : α), x ∈ a → x ∈ a ++ b
  | [], _, _, h => nomatch h
  | y :: a, b, x, h => by
    cases h with
    | head => exact List.Mem.head _
    | tail _ h' => exact List.Mem.tail _ (mem_app_left a b x h')

theorem mem_app_right {α : Type} : ∀ (a b : List α) (x : α), x ∈ b → x ∈ a ++ b
  | [], _, _, h => h
  | _ :: a, b, x, h => List.Mem.tail _ (mem_app_right a b x h)

theorem mem_join {α : Type} : ∀ (ls : List (List α)) (l : List α) (x : α), l ∈ ls → x ∈ l → x ∈ ls.join
  | [], _, _, h, _ => nomatch h
  | y :: ys, l, x, h, hx => by
    cases h with
    | head => exact mem_app_left _ ys.join x hx
    | tail _ h' => exact mem_app_right y ys.join x (mem_join ys l x h' hx)

theorem mem_app_cases {α : Type} : ∀ (a b : List α) (x : α), x ∈ a ++ b → x ∈ a ∨ x ∈ b
  | [], _, _, h => Or.inr h
  | y :: a, b, x, h => by
    cases h with
    | head => exact Or.inl (List.Mem.head _)
    | tail _ h' =>
      cases mem_app_cases a b x h' with
      | inl h1 => exact Or.inl (List.Mem.tail _ h1)
      | inr h2 => exact Or.inr h2

theorem join_mem {α : Type} : ∀ (ls : List (List α)) (x : α), x ∈ ls.join → ∃ l, l ∈ ls ∧ x ∈ l
  | [], _, h => nomatch h
  | y :: ys, x, h => by
    cases mem_app_cases y ys.join x h with
    | inl h1 => exact ⟨y, List.Mem.head _, h1⟩
    | inr h2 =>
      have ⟨l, hl, hx⟩ := join_mem ys x h2
      exact ⟨l, List.Mem.tail _ hl, hx⟩

theorem mem_map_of {α β : Type} (f : α → β) : ∀ (l : List α) (x : α), x ∈ l → f x ∈ l.map f
  | [], _, h => nomatch h
  | _ :: l, x, h => by
    cases h with
    | head => exact List.Mem.head _
    | tail _ h' => exact List.Mem.tail _ (mem_map_of f l x h')

theorem mem_map_inv {α β : Type} (f : α → β) : ∀ (l : List α) (y : β), y ∈ l.map f → ∃ x, x ∈ l ∧ y = f x
  | [], _, h => nomatch h
  | x :: l, y, h => by
    cases h with
    | head => exact ⟨x, List.Mem.head _, rfl⟩
    | tail _ h' =>
      have ⟨z, hz, e⟩ := mem_map_inv f l y h'
      exact ⟨z, List.Mem.tail _ hz, e⟩

theorem allR_mem {α : Type} (f : α → Bool) : ∀ (l : List α) (x : α), allR f l = true → x ∈ l → f x = true
  | [], _, _, h => nomatch h
  | y :: l, x, h, hx => by
    have h1 : f y = true := and_left h
    have h2 : allR f l = true := and_right h
    cases hx with
    | head => exact h1
    | tail _ h' => exact allR_mem f l x h2 h'

/-! ## Positions in joined lists -/

theorem get?_append_left {α : Type} : ∀ (l r : List α) (n : Nat) (x : α), l.get? n = some x → (l ++ r).get? n = some x
  | [], _, _, _, h => Option.noConfusion h
  | _ :: _, _, 0, _, h => h
  | _ :: l, r, n + 1, x, h => get?_append_left l r n x h

theorem get?_append_right {α : Type} : ∀ (l r : List α) (m : Nat), (l ++ r).get? (l.length + m) = r.get? m
  | [], r, m => by
    show r.get? (0 + m) = r.get? m
    rw [Nat.zero_add]
  | a :: l, r, m => by
    have e : (a :: l).length + m = (l.length + m) + 1 := by
      show l.length + 1 + m = _
      rw [Nat.succ_add]
    rw [e]
    exact get?_append_right l r m

/-- `B` has its first `b` blocks of length `W`. -/
def prefixFull {α : Type} (W : Nat) : List (List α) → Nat → Prop
  | _, 0 => True
  | [], _ + 1 => True
  | x :: B, b + 1 => x.length = W ∧ prefixFull W B b

theorem notLastFull_prefix {α : Type} (W : Nat) : ∀ (B : List (List α)) (b : Nat) (blk : List α),
    notLastFull W B = true → nth B b = some blk → prefixFull W B b
  | [], 0, _, _, _ => trivial
  | _ :: _, 0, _, _, _ => trivial
  | [], _ + 1, _, _, h => Option.noConfusion h
  | [_], _ + 1, _, _, h => Option.noConfusion h
  | x :: y :: r, b + 1, blk, hf, hn => by
    have hf1 : (isNilR (y :: r) || Nat.beq x.length W) = true := and_left hf
    have hf2 : notLastFull W (y :: r) = true := and_right hf
    have hx : Nat.beq x.length W = true := hf1
    exact ⟨Nat.eq_of_beq_eq_true hx, notLastFull_prefix W (y :: r) b blk hf2 hn⟩

theorem get?_join_full {α : Type} (W : Nat) : ∀ (B : List (List α)) (b : Nat) (blk : List α) (i : Nat) (x : α),
    prefixFull W B b → nth B b = some blk → blk.get? i = some x → B.join.get? (W * b + i) = some x
  | [], _, _, _, _, _, hn, _ => Option.noConfusion hn
  | y :: B, 0, blk, i, x, _, hn, hg => by
    have : y = blk := Option.some.inj hn
    subst this
    show (y ++ B.join).get? (W * 0 + i) = some x
    rw [Nat.mul_zero, Nat.zero_add]
    exact get?_append_left y B.join i x hg
  | y :: B, b + 1, blk, i, x, hp, hn, hg => by
    have ⟨hl, hp'⟩ := hp
    have ih := get?_join_full W B b blk i x hp' hn hg
    show (y ++ B.join).get? (W * (b + 1) + i) = some x
    rw [Nat.mul_succ, Nat.add_right_comm, Nat.add_comm _ W]
    have e := get?_append_right y B.join (W * b + i)
    rw [hl] at e
    rw [e]
    exact ih

/-- The word found by `lookW` is the word at the matching position of the plain stream. -/
theorem lookW_posAt (UB : List Unit') (u s b i : Nat) (t : String) (U : Unit')
    (hU : nth UB u = some U) (hok : unitOK U = true) (h : lookW UB u s b i = some t) :
    posAt (streams UB) u (1024 * s + 64 * b + i + 1) = some t := by
  unfold lookW at h
  rw [hU] at h
  change (nth U s).bind (fun S => (nth S b).bind (fun B => nth B i)) = some t at h
  cases hS : nth U s with
  | none => rw [hS] at h; exact Option.noConfusion h
  | some S =>
    rw [hS] at h
    change (nth S b).bind (fun B => nth B i) = some t at h
    cases hB : nth S b with
    | none => rw [hB] at h; exact Option.noConfusion h
    | some Bk =>
      rw [hB] at h
      change nth Bk i = some t at h
      have hw : Bk.get? i = some t := by rw [← nth_get?]; exact h
      have hok1 : notLastFull 1024 (U.map List.join) = true := and_left hok
      have hok2 : allR (fun S => notLastFull 64 S) U = true := and_right hok
      have hS64 : notLastFull 64 S = true := allR_mem _ U S hok2 (nth_mem U s S hS)
      have h1 : S.join.get? (64 * b + i) = some t :=
        get?_join_full 64 S b Bk i t (notLastFull_prefix 64 S b Bk hS64 hB) hB hw
      have hSm : nth (U.map List.join) s = some S.join := nth_map List.join U s S hS
      have h2 : (U.map List.join).join.get? (1024 * s + (64 * b + i)) = some t :=
        get?_join_full 1024 (U.map List.join) s S.join (64 * b + i) t
          (notLastFull_prefix 1024 (U.map List.join) s S.join hok1 hSm) hSm h1
      have hst : (streams UB).get? u = some (stream U) := by
        unfold streams; rw [List.get?_map, ← nth_get?, hU]; rfl
      show ((streams UB).get? u).bind (fun ws => ws.get? (1024 * s + 64 * b + i)) = some t
      rw [hst, Nat.add_assoc]
      exact h2

/-! ## Soundness, lifted -/

theorem soundOne_spec (UB : List Unit') (t : String) (x : Nat × Nat) (code : Nat)
    (hall : ∀ u U, nth UB u = some U → unitOK U = true) (h : soundOne UB t x code = true) :
    posAt (streams UB) x.1 x.2 = some t := by
  have h1 := Nat.eq_of_beq_eq_true (and_left h)
  have h2 : lookW UB x.1 (code / 1024) (code / 64 % 16) (code % 64) = some t := of_decide_eq_true (and_right h)
  rw [h1]
  cases hU : nth UB x.1 with
  | none => unfold lookW at h2; rw [hU] at h2; exact Option.noConfusion h2
  | some U => exact lookW_posAt UB x.1 _ _ _ t U hU (hall x.1 U hU) h2

theorem soundRun_spec (UB : List Unit') (t : String) (hall : ∀ u U, nth UB u = some U → unitOK U = true) :
    ∀ (xs : List (Nat × Nat)), soundRun UB t xs = true → ∀ x, x ∈ xs → posAt (streams UB) x.1 x.2 = some t
  | [], _, _, hx => nomatch hx
  | y :: xs, h, x, hx => by
    have h1 : soundOne UB t y (y.2 - 1) = true := and_left h
    have h2 : soundRun UB t xs = true := and_right h
    cases hx with
    | head => exact soundOne_spec UB t y _ hall h1
    | tail _ h' => exact soundRun_spec UB t hall xs h2 x h'

theorem soundGroups_spec (UB : List Unit') (t : String) (hall : ∀ u U, nth UB u = some U → unitOK U = true) :
    ∀ (gs : List (List (List (Nat × Nat)))), soundGroups UB t gs = true →
    ∀ x, x ∈ (gs.join).join → posAt (streams UB) x.1 x.2 = some t
  | [], _, _, hx => nomatch hx
  | g :: gs, h, x, hx => by
    have h1 : soundRun UB t g.join = true := and_left h
    have h2 : soundGroups UB t gs = true := and_right h
    have ⟨blk, hblk, hxb⟩ := join_mem _ x hx
    cases mem_app_cases g gs.join blk hblk with
    | inl hg => exact soundRun_spec UB t hall g.join h1 x (mem_join g blk x hg hxb)
    | inr hr => exact soundGroups_spec UB t hall gs h2 x (mem_join gs.join blk x hr hxb)

theorem soundC_spec (UB : List Unit') (hall : ∀ u U, nth UB u = some U → unitOK U = true) :
    ∀ (C : List Entry), soundC UB C = true →
    ∀ en, en ∈ C → ∀ x, x ∈ (en.2.join).join → posAt (streams UB) x.1 x.2 = some en.1
  | [], _, _, he => nomatch he
  | e :: C, h, en, he => by
    have h1 : soundGroups UB e.1 e.2 = true := and_left h
    have h2 : soundC UB C = true := and_right h
    cases he with
    | head => exact soundGroups_spec UB e.1 hall e.2 h1
    | tail _ h' => exact soundC_spec UB hall C h2 en h'

theorem soundS_spec (UB : List Unit') (hall : ∀ u U, nth UB u = some U → unitOK U = true) :
    ∀ (S : List (List Entry)), soundS UB S = true →
    ∀ en, en ∈ S.join → ∀ x, x ∈ (en.2.join).join → posAt (streams UB) x.1 x.2 = some en.1
  | [], _, _, he => nomatch he
  | C :: S, h, en, he => by
    have h1 : soundC UB C = true := and_left h
    have h2 : soundS UB S = true := and_right h
    cases mem_app_cases C S.join en he with
    | inl hc => exact soundC_spec UB hall C h1 en hc
    | inr hs => exact soundS_spec UB hall S h2 en hs

theorem soundAll_spec (UB : List Unit') (hall : ∀ u U, nth UB u = some U → unitOK U = true) :
    ∀ (EC : List (List (List Entry))), soundAll UB EC = true →
    ∀ en, en ∈ (EC.join).join → ∀ x, x ∈ (en.2.join).join → posAt (streams UB) x.1 x.2 = some en.1
  | [], _, _, he => nomatch he
  | S :: EC, h, en, he => by
    have h1 : soundS UB S = true := and_left h
    have h2 : soundAll UB EC = true := and_right h
    have ⟨C, hC, hen⟩ := join_mem _ en he
    cases mem_app_cases S EC.join C hC with
    | inl hs => exact soundS_spec UB hall S h1 en (mem_join S C en hs hen)
    | inr he' => exact soundAll_spec UB hall EC h2 en (mem_join EC.join C en he' hen)

/-! ## Completeness, lifted -/

theorem compOne_spec (EC : List (List (List Entry))) (u : Nat) (w : String) (code p : Nat)
    (h : compOne EC u w code p = true) :
    ∃ en, en ∈ (EC.join).join ∧ en.1 = w ∧ (u, p) ∈ (en.2.join).join := by
  have h' := of_decide_eq_true h
  generalize code / 2147483648 = s at h'
  generalize code / 67108864 % 32 = c at h'
  generalize code / 2097152 % 32 = e at h'
  generalize code / 2048 % 1024 = g at h'
  generalize code / 64 % 32 = b at h'
  generalize code % 64 = i at h'
  cases hE : lookE EC s c e with
  | none => rw [hE] at h'; exact Option.noConfusion h'
  | some en =>
    rw [hE] at h'
    change cond (decide (en.1 = w)) (lookO en.2 g b i) none = some (u, p) at h'
    have hmem : en ∈ (EC.join).join := by
      unfold lookE at hE
      cases hS : nth EC s with
      | none => rw [hS] at hE; exact Option.noConfusion hE
      | some S =>
        rw [hS] at hE
        change (nth S c).bind (fun C => nth C e) = some en at hE
        cases hC : nth S c with
        | none => rw [hC] at hE; exact Option.noConfusion hE
        | some C =>
          rw [hC] at hE
          change nth C e = some en at hE
          exact mem_join _ C en (mem_join EC S C (nth_mem EC s S hS) (nth_mem S c C hC)) (nth_mem C e en hE)
    cases ht : decide (en.1 = w) with
    | false => rw [ht] at h'; exact Option.noConfusion h'
    | true =>
      rw [ht] at h'
      change lookO en.2 g b i = some (u, p) at h'
      refine ⟨en, hmem, of_decide_eq_true ht, ?_⟩
      unfold lookO at h'
      cases hG : nth en.2 g with
      | none => rw [hG] at h'; exact Option.noConfusion h'
      | some G =>
        rw [hG] at h'
        change (nth G b).bind (fun B => nth B i) = some (u, p) at h'
        cases hB : nth G b with
        | none => rw [hB] at h'; exact Option.noConfusion h'
        | some Bk =>
          rw [hB] at h'
          change nth Bk i = some (u, p) at h'
          exact mem_join _ Bk (u, p) (mem_join en.2 G Bk (nth_mem en.2 g G hG) (nth_mem G b Bk hB))
            (nth_mem Bk i (u, p) h')

theorem comp_spec (EC : List (List (List Entry))) (u : Nat) :
    ∀ (ws : List String) (cs : List Nat) (p0 : Nat), compRun EC u ws cs p0 = true →
    ∀ (i : Nat) (t : String), ws.get? i = some t →
    ∃ en, en ∈ (EC.join).join ∧ en.1 = t ∧ (u, p0 + i) ∈ (en.2.join).join
  | [], _, _, _, _, _, hg => Option.noConfusion hg
  | _ :: _, [], _, h, _, _, _ => Bool.noConfusion h
  | w :: ws, c :: cs, p0, h, i, t, hg => by
    have h1 : compOne EC u w c p0 = true := and_left h
    have h2 : compRun EC u ws cs (p0 + 1) = true := and_right h
    cases i with
    | zero =>
      have : w = t := Option.some.inj hg
      subst this
      exact compOne_spec EC u w c p0 h1
    | succ j =>
      have ⟨en, hen, het, hp⟩ := comp_spec EC u ws cs (p0 + 1) h2 j t hg
      refine ⟨en, hen, het, ?_⟩
      rw [Nat.add_succ, ← Nat.succ_add]
      exact hp

theorem compRun_append (EC : List (List (List Entry))) (u : Nat) :
    ∀ (x y : List String) (cx cy : List Nat) (p : Nat), compRun EC u x cx p = true →
    compRun EC u y cy (p + x.length) = true → compRun EC u (x ++ y) (cx ++ cy) p = true
  | [], _, cx, cy, p, h1, h2 => by
    have : cx = [] := isNilR_eq cx h1
    subst this
    exact h2
  | _ :: _, _, [], _, _, h1, _ => Bool.noConfusion h1
  | w :: x, y, c :: cx, cy, p, h1, h2 => by
    have ha : compOne EC u w c p = true := and_left h1
    have hb : compRun EC u x cx (p + 1) = true := and_right h1
    have h2' : compRun EC u y cy (p + 1 + x.length) = true := by
      rw [Nat.add_right_comm]; exact h2
    exact andT ha (compRun_append EC u x y cx cy (p + 1) hb h2')

theorem compRun_nil_right (EC : List (List (List Entry))) (u : Nat) :
    ∀ (x : List String) (cx : List Nat) (p : Nat), compRun EC u x cx p = true →
    compRun EC u (x ++ []) (cx ++ []) p = true
  | [], cx, p, h => by
    have : cx = [] := isNilR_eq cx h
    subst this; rfl
  | _ :: _, [], _, h => Bool.noConfusion h
  | w :: x, c :: cx, p, h => andT (and_left h) (compRun_nil_right EC u x cx (p + 1) (and_right h))

theorem compSegs_spec (EC : List (List (List Entry))) (u : Nat) :
    ∀ (U : Unit') (cs : List (List Nat)) (p : Nat), compSegs EC u U cs p = true →
    notLastFull 1024 (U.map List.join) = true → compRun EC u (stream U) cs.join p = true
  | [], cs, _, h, _ => by
    have : cs = [] := isNilR_eq cs h
    subst this; rfl
  | _ :: _, [], _, h, _ => Bool.noConfusion h
  | S :: U, c :: cs, p, h, hf => by
    have h1 : compRun EC u S.join c p = true := and_left h
    have h2 : compSegs EC u U cs (p + 1024) = true := and_right h
    have hf2 : notLastFull 1024 (U.map List.join) = true := and_right hf
    have ih := compSegs_spec EC u U cs (p + 1024) h2 hf2
    show compRun EC u (S.join ++ stream U) (c ++ cs.join) p = true
    cases U with
    | nil =>
      have : cs = [] := isNilR_eq cs h2
      subst this
      exact compRun_nil_right EC u S.join c p h1
    | cons S' U' =>
      have hf1 : (isNilR ((S' :: U').map List.join) || Nat.beq S.join.length 1024) = true := and_left hf
      have hl : S.join.length = 1024 := Nat.eq_of_beq_eq_true hf1
      apply compRun_append EC u S.join (stream (S' :: U')) c cs.join p h1
      rw [hl]; exact ih

theorem compUnits_spec (EC : List (List (List Entry))) :
    ∀ (UB : List Unit') (cs : List (List (List Nat))) (u0 : Nat), compUnits EC UB cs u0 = true →
    ∀ (n : Nat) (U : Unit'), nth UB n = some U →
    unitOK U = true ∧ ∃ C : List (List Nat), compRun EC (u0 + n) (stream U) C.join 1 = true
  | [], _, _, _, _, _, hn => Option.noConfusion hn
  | _ :: _, [], _, h, _, _, _ => Bool.noConfusion h
  | V :: UB, C :: cs, u0, h, n, U, hn => by
    have h1 : (compSegs EC u0 V C 1 && unitOK V) = true := and_left h
    have h2 : compUnits EC UB cs (u0 + 1) = true := and_right h
    cases n with
    | zero =>
      have : V = U := Option.some.inj hn
      subst this
      have hok : unitOK V = true := and_right h1
      exact ⟨hok, C, compSegs_spec EC u0 V C 1 (and_left h1) (and_left hok)⟩
    | succ m =>
      have ⟨hok, C', hc⟩ := compUnits_spec EC UB cs (u0 + 1) h2 m U hn
      refine ⟨hok, C', ?_⟩
      rw [Nat.add_succ, ← Nat.succ_add]
      exact hc

/-! ## The three statements, from the checks -/

theorem soundness_of (UB : List Unit') (EC : List (List (List Entry))) (CB : List (List (List Nat)))
    (hc : compUnits EC UB CB 0 = true) (hs : soundAll UB EC = true) :
    ∀ e, e ∈ index EC → ∀ x, x ∈ e.2 → posAt (streams UB) x.1 x.2 = some e.1 := by
  intro e he x hx
  have hall : ∀ u U, nth UB u = some U → unitOK U = true := fun u U hU => (compUnits_spec EC UB CB 0 hc u U hU).1
  have ⟨en, hen, hee⟩ := mem_map_inv _ _ e he
  subst hee
  exact soundAll_spec UB hall EC hs en hen x hx

theorem completeness_of (UB : List Unit') (EC : List (List (List Entry))) (CB : List (List (List Nat)))
    (hc : compUnits EC UB CB 0 = true) :
    ∀ (u p : Nat) (t : String), posAt (streams UB) u p = some t →
    ∃ occs, (t, occs) ∈ index EC ∧ (u, p) ∈ occs := by
  intro u p t h
  cases p with
  | zero => exact Option.noConfusion h
  | succ q =>
    cases hU : UB.get? u with
    | none =>
      have : (streams UB).get? u = none := by unfold streams; rw [List.get?_map, hU]; rfl
      change ((streams UB).get? u).bind (fun ws => ws.get? q) = some t at h
      rw [this] at h; exact Option.noConfusion h
    | some U =>
      have hst : (streams UB).get? u = some (stream U) := by unfold streams; rw [List.get?_map, hU]; rfl
      have hq : (stream U).get? q = some t := by
        change ((streams UB).get? u).bind (fun ws => ws.get? q) = some t at h
        rw [hst] at h; exact h
      have hn : nth UB u = some U := by rw [nth_get?]; exact hU
      have ⟨_, C, hrun⟩ := compUnits_spec EC UB CB 0 hc u U hn
      rw [Nat.zero_add] at hrun
      have ⟨en, hen, het, hp⟩ := comp_spec EC u (stream U) C.join 1 hrun q t hq
      refine ⟨(en.2.join).join, ?_, ?_⟩
      · rw [← het]; exact mem_map_of (fun en : Entry => (en.1, (en.2.join).join)) _ en hen
      · rw [Nat.add_comm] at hp; exact hp

theorem occTotal_append : ∀ (a b : List (String × List (Nat × Nat))), occTotal (a ++ b) = occTotal a + occTotal b
  | [], b => (Nat.zero_add _).symm
  | e :: a, b => by
    show e.2.length + occTotal (a ++ b) = e.2.length + occTotal a + occTotal b
    rw [occTotal_append a b, Nat.add_assoc]

theorem map_append' {α β : Type} (f : α → β) : ∀ (a b : List α), (a ++ b).map f = a.map f ++ b.map f
  | [], _ => rfl
  | x :: a, b => by
    show f x :: (a ++ b).map f = f x :: (a.map f ++ b.map f)
    rw [map_append' f a b]

theorem occ_index_C (C : List Entry) :
    occTotal (C.map (fun en : Entry => (en.1, (en.2.join).join))) = occC C := by
  induction C with
  | nil => rfl
  | cons en C ih =>
    show ((en.2.join).join).length + occTotal (C.map _) = ((en.2.join).join).length + occC C
    rw [ih]

theorem occ_index_S (S : List (List Entry)) :
    occTotal (S.join.map (fun en : Entry => (en.1, (en.2.join).join))) = occS S := by
  induction S with
  | nil => rfl
  | cons C S ih =>
    show occTotal ((C ++ S.join).map _) = occC C + occS S
    rw [map_append', occTotal_append, occ_index_C, ih]

theorem append_assoc' {α : Type} : ∀ (a b c : List α), (a ++ b) ++ c = a ++ (b ++ c)
  | [], _, _ => rfl
  | x :: a, b, c => by
    show x :: ((a ++ b) ++ c) = x :: (a ++ (b ++ c))
    rw [append_assoc' a b c]

theorem join_append' {α : Type} : ∀ (a b : List (List α)), (a ++ b).join = a.join ++ b.join
  | [], _ => rfl
  | x :: a, b => by
    show x ++ (a ++ b).join = (x ++ a.join) ++ b.join
    rw [join_append' a b, append_assoc']

theorem occTotal_index (EC : List (List (List Entry))) : occTotal (index EC) = occAll EC := by
  unfold index
  induction EC with
  | nil => rfl
  | cons S EC ih =>
    have e : ((S :: EC).join).join = S.join ++ EC.join.join := join_append' S EC.join
    rw [e, map_append', occTotal_append, occ_index_S, ih]
    rfl

end TokenMapRules
