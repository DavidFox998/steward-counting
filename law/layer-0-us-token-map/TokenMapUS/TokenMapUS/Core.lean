namespace TokenMapUS

/-! Generic layer: definitions and lemmas, proved by structural recursion, no axioms. -/

/-- Word at position `p` (1-based) of unit `u`; `none` for position 0, an unknown unit, or past the end. -/
def posAt (units : List (List String)) (u : Nat) : Nat → Option String
  | 0 => none
  | p + 1 => (units.get? u).bind (fun ws => ws.get? p)

/-- Membership of a (unit, position) pair, by Nat equality tests. -/
def memb : List (Nat × Nat) → Nat → Nat → Bool
  | [], _, _ => false
  | x :: xs, u, p => (Nat.beq x.1 u && Nat.beq x.2 p) || memb xs u p

theorem and_left {a b : Bool} (h : (a && b) = true) : a = true := by
  cases a with
  | false => exact Bool.noConfusion h
  | true => rfl

theorem and_right {a b : Bool} (h : (a && b) = true) : b = true := by
  cases a with
  | false => exact Bool.noConfusion h
  | true => exact h

theorem memb_mem : ∀ (l : List (Nat × Nat)) (u p : Nat), memb l u p = true → (u, p) ∈ l
  | [], _, _, h => Bool.noConfusion h
  | (a, b) :: xs, u, p, h => by
    cases hx : (Nat.beq a u && Nat.beq b p) with
    | true =>
      have h1 : a = u := Nat.eq_of_beq_eq_true (and_left hx)
      have h2 : b = p := Nat.eq_of_beq_eq_true (and_right hx)
      subst h1; subst h2; exact List.Mem.head _
    | false =>
      have h' : memb xs u p = true := by
        have : memb ((a, b) :: xs) u p = (false || memb xs u p) := by
          show ((Nat.beq a u && Nat.beq b p) || memb xs u p) = (false || memb xs u p)
          rw [hx]
        rw [this] at h; exact h
      exact List.Mem.tail _ (memb_mem xs u p h')

theorem all_mem {α} (f : α → Bool) : ∀ (l : List α), l.all f = true → ∀ x ∈ l, f x = true
  | [], _, _, hx => nomatch hx
  | a :: l, h, x, hx => by
    have h' : (f a && l.all f) = true := h
    cases hx with
    | head => exact and_left h'
    | tail _ hm => exact all_mem f l (and_right h') x hm

theorem mem_app_left {α} : ∀ (a b : List α) (x : α), x ∈ a → x ∈ a ++ b
  | [], _, _, h => nomatch h
  | _ :: a, b, x, h => by
    cases h with
    | head => exact List.Mem.head _
    | tail _ hm => exact List.Mem.tail _ (mem_app_left a b x hm)

theorem mem_app_right {α} : ∀ (a b : List α) (x : α), x ∈ b → x ∈ a ++ b
  | [], _, _, h => h
  | _ :: a, b, x, h => List.Mem.tail _ (mem_app_right a b x h)

theorem mem_app_cases {α} : ∀ (a b : List α) (x : α), x ∈ a ++ b → x ∈ a ∨ x ∈ b
  | [], _, _, h => Or.inr h
  | _ :: a, b, x, h => by
    cases h with
    | head => exact Or.inl (List.Mem.head _)
    | tail _ hm =>
      cases mem_app_cases a b x hm with
      | inl h1 => exact Or.inl (List.Mem.tail _ h1)
      | inr h2 => exact Or.inr h2

theorem mem_join {α} : ∀ (ls : List (List α)) (l : List α) (x : α), l ∈ ls → x ∈ l → x ∈ ls.join
  | [], _, _, h, _ => nomatch h
  | l0 :: ls, l, x, hl, hx => by
    show x ∈ l0 ++ ls.join
    cases hl with
    | head => exact mem_app_left _ _ _ hx
    | tail _ hm => exact mem_app_right _ _ _ (mem_join ls l x hm hx)

theorem join_mem {α} : ∀ (ls : List (List α)) (x : α), x ∈ ls.join → ∃ l, l ∈ ls ∧ x ∈ l
  | [], _, h => nomatch h
  | l0 :: ls, x, h => by
    have h' : x ∈ l0 ++ ls.join := h
    cases mem_app_cases _ _ _ h' with
    | inl h0 => exact ⟨l0, List.Mem.head _, h0⟩
    | inr h1 =>
      have ⟨l, hl, hx⟩ := join_mem ls x h1
      exact ⟨l, List.Mem.tail _ hl, hx⟩

theorem get?_mem {α} : ∀ (l : List α) (n : Nat) (x : α), l.get? n = some x → x ∈ l
  | [], _, _, h => Option.noConfusion h
  | a :: l, 0, x, h => by
    have : a = x := Option.some.inj h
    subst this; exact List.Mem.head _
  | _ :: l, n + 1, x, h => List.Mem.tail _ (get?_mem l n x h)

end TokenMapUS

namespace TokenMapUS

/-! The checks and the bridge from a `true` check to the soundness and completeness statements. -/

/-- Chunk size of the map as stored: the token index is held as consecutive chunks of this many entries. -/
def chunkSize : Nat := 40

/-- The entry with global token number `k` (0-based, in map order). -/
def entry (chunks : List (List (String × List (Nat × Nat)))) (k : Nat) : Option (String × List (Nat × Nat)) :=
  (chunks.get? (k / chunkSize)).bind (fun c => c.get? (k % chunkSize))

theorem entry_mem (chunks : List (List (String × List (Nat × Nat)))) (k : Nat) (e : String × List (Nat × Nat))
    (h : entry chunks k = some e) : e ∈ chunks.join := by
  unfold entry at h
  cases hc : chunks.get? (k / chunkSize) with
  | none => rw [hc] at h; exact Option.noConfusion h
  | some c =>
    rw [hc] at h
    exact mem_join chunks c e (get?_mem chunks _ c hc) (get?_mem c _ e h)

/-- Soundness check for one chunk: every listed (unit, position) holds the entry's token. -/
def soundChunk (units : List (List String)) (c : List (String × List (Nat × Nat))) : Bool :=
  c.all (fun e => e.2.all (fun x => decide (posAt units x.1 x.2 = some e.1)))

theorem sound_of_check (units : List (List String)) (chunks : List (List (String × List (Nat × Nat))))
    (h : chunks.all (soundChunk units) = true) :
    ∀ e ∈ chunks.join, ∀ x ∈ e.2, posAt units x.1 x.2 = some e.1 := by
  intro e he x hx
  have ⟨c, hc, hec⟩ := join_mem chunks e he
  have h1 : soundChunk units c = true := all_mem _ chunks h c hc
  have h2 := all_mem _ c h1 e hec
  exact of_decide_eq_true (all_mem _ e.2 h2 x hx)

/-- Completeness check for one unit: walking the unit's words with the certificate (the entry number of each
position's token), each position must be listed under an entry carrying exactly that word. -/
def compCheck (chunks : List (List (String × List (Nat × Nat)))) (u : Nat) :
    List String → List Nat → Nat → Bool
  | [], [], _ => true
  | t :: ts, k :: ks, p =>
    (match entry chunks k with
     | some e => decide (e.1 = t) && memb e.2 u p
     | none => false) && compCheck chunks u ts ks (p + 1)
  | _, _, _ => false

theorem comp_spec (chunks : List (List (String × List (Nat × Nat)))) (u : Nat) :
    ∀ (ws : List String) (ks : List Nat) (p0 : Nat), compCheck chunks u ws ks p0 = true →
    ∀ (i : Nat) (t : String), ws.get? i = some t →
    ∃ e, e ∈ chunks.join ∧ e.1 = t ∧ (u, p0 + i) ∈ e.2
  | [], _, _, _, _, _, hg => Option.noConfusion hg
  | _ :: _, [], _, h, _, _, _ => Bool.noConfusion h
  | w :: ws, k :: ks, p0, h, i, t, hg => by
    have hM := and_left h
    have hR : compCheck chunks u ws ks (p0 + 1) = true := and_right h
    cases i with
    | zero =>
      have hw : w = t := Option.some.inj hg
      cases he : entry chunks k with
      | none => rw [he] at hM; exact Bool.noConfusion hM
      | some e =>
        rw [he] at hM
        have hM' : (decide (e.1 = w) && memb e.2 u p0) = true := hM
        refine ⟨e, entry_mem chunks k e he, ?_, ?_⟩
        · rw [← hw]; exact of_decide_eq_true (and_left hM')
        · exact memb_mem e.2 u p0 (and_right hM')
    | succ j =>
      have ⟨e, he, het, hp⟩ := comp_spec chunks u ws ks (p0 + 1) hR j t hg
      refine ⟨e, he, het, ?_⟩
      have : p0 + 1 + j = p0 + (j + 1) := by rw [Nat.add_assoc, Nat.add_comm 1 j]
      rw [← this]; exact hp

/-- Completeness check over all units, in order, each with its certificate. -/
def compAll (chunks : List (List (String × List (Nat × Nat)))) : Nat → List (List String) → List (List Nat) → Bool
  | _, [], [] => true
  | n, w :: ws, c :: cs => compCheck chunks n w c 1 && compAll chunks (n + 1) ws cs
  | _, _, _ => false

theorem compAll_spec (chunks : List (List (String × List (Nat × Nat)))) :
    ∀ (n : Nat) (us : List (List String)) (cs : List (List Nat)), compAll chunks n us cs = true →
    ∀ (j : Nat) (w : List String), us.get? j = some w → ∃ c, compCheck chunks (n + j) w c 1 = true
  | _, [], _, _, _, _, hg => Option.noConfusion hg
  | _, _ :: _, [], h, _, _, _ => Bool.noConfusion h
  | n, w0 :: us, c0 :: cs, h, j, w, hg => by
    cases j with
    | zero =>
      have : w0 = w := Option.some.inj hg
      subst this; exact ⟨c0, and_left h⟩
    | succ j =>
      have ⟨c, hc⟩ := compAll_spec chunks (n + 1) us cs (and_right h) j w hg
      have : n + 1 + j = n + (j + 1) := by rw [Nat.add_assoc, Nat.add_comm 1 j]
      rw [this] at hc; exact ⟨c, hc⟩

theorem complete_of_check (units : List (List String)) (chunks : List (List (String × List (Nat × Nat))))
    (certs : List (List Nat)) (h : compAll chunks 0 units certs = true) :
    ∀ (u p : Nat) (t : String), posAt units u p = some t → ∃ occs, (t, occs) ∈ chunks.join ∧ (u, p) ∈ occs := by
  intro u p t hp
  cases p with
  | zero => exact Option.noConfusion hp
  | succ q =>
    cases hu : units.get? u with
    | none => unfold posAt at hp; rw [hu] at hp; exact Option.noConfusion hp
    | some w =>
      unfold posAt at hp; rw [hu] at hp
      have hq : w.get? q = some t := hp
      have ⟨c, hc⟩ := compAll_spec chunks 0 units certs h u w hu
      rw [Nat.zero_add] at hc
      have ⟨e, he, het, hm⟩ := comp_spec chunks u w c 1 hc q t hq
      rw [Nat.add_comm 1 q] at hm
      refine ⟨e.2, ?_, hm⟩
      rw [← het]; exact he

end TokenMapUS

namespace TokenMapUS

/-- Composition steps: the checks combine one cons at a time, with no evaluation of the data. -/
theorem all_cons_true {α} (f : α → Bool) (x : α) (xs : List α) (h1 : f x = true) (h2 : xs.all f = true) :
    (x :: xs).all f = true := by
  show (f x && xs.all f) = true
  rw [h1, h2]; rfl

theorem all_nil_true {α} (f : α → Bool) : ([] : List α).all f = true := rfl

theorem compAll_cons (chunks : List (List (String × List (Nat × Nat)))) (n : Nat) (w : List String)
    (ws : List (List String)) (c : List Nat) (cs : List (List Nat))
    (h1 : compCheck chunks n w c 1 = true) (h2 : compAll chunks (n + 1) ws cs = true) :
    compAll chunks n (w :: ws) (c :: cs) = true := by
  show (compCheck chunks n w c 1 && compAll chunks (n + 1) ws cs) = true
  rw [h1, h2]; rfl

theorem compAll_nil (chunks : List (List (String × List (Nat × Nat)))) (n : Nat) :
    compAll chunks n [] [] = true := rfl

end TokenMapUS
