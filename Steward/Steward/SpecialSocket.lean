/-
  Steward.SpecialSocket — caller-declared special-function sockets.

  UCUM §22: affine, logarithmic and special (non-ratio) units take
  part in no product, quotient or power. That refusal is correct
  and stays. What a team may add is not compound algebra over a
  special unit; it is a declared function *out of* one special
  unit, with provenance: who declares it, what source bytes pin
  the definition, what domain it claims, and an exact evaluator
  that refuses (`none`) outside that domain.

  The socket is a visible hypothesis, never an axiom: the kernel
  checks completeness (declared identity, canonical source pin,
  a genuinely special source unit, a parseable target) and the
  receipt carries label Measured — a socket evaluation is data
  under a declaration, not a proved conversion. Contributions
  follow the checklist in papers/UCUM-COMPOUND-PAPER-2026-12-21.md
  §11: no bundled proprietary tables, failures printed, tests for
  domain refusal, and the compound fence untouched (`Cel/s` is
  not socketable; it does not parse).

  House discipline: declaration before counting; failures printed;
  no axiom, no sorry. The kernel decides.
-/
import Steward.Measure
import Steward.ReceiptJson

namespace Steward.SpecialSocket

open Steward.Measure

/-- A declared special function: exact evaluator plus provenance.
    `eval` returns `none` outside the declared domain — refusal
    is printed, never extrapolated. -/
structure Socket where
  id : String
  unitCode : String
  targetCode : String
  declarer : String
  sourcePin : String
  domain : String
  eval : Exact → Option Exact

/-- Special kinds a socket may take as its source unit. Linear,
    arbitrary and equivalent units have their own routes and are
    not socketed here. -/
def isSpecialKind : UnitKind → Bool
  | .affine => true
  | .logarithmic => true
  | .special => true
  | _ => false

/-- Completeness is kernel-decided: identity declared, pin
    canonical, source unit parses and is genuinely special,
    target parses. An incomplete socket evaluates nothing. -/
def complete (s : Socket) : Bool :=
  !s.id.isEmpty && !s.declarer.isEmpty && !s.domain.isEmpty &&
  ReceiptJson.canonicalSourcePin s.sourcePin &&
  (match parseUnit s.unitCode with
   | some u => isSpecialKind u.kind
   | none => false) &&
  (parseUnit s.targetCode).isSome

/-- One socket evaluation, receipted. Label is Measured by
    construction: declared function, empirical input. -/
structure Receipt where
  socketId : String
  unitCode : String
  targetCode : String
  declarer : String
  sourcePin : String
  input : Exact
  output : Exact
  label : ClaimLabel := .measured
deriving DecidableEq, Repr

/-- Apply a complete socket, or refuse: incomplete declaration
    and out-of-domain input both print as `none`. -/
def apply (s : Socket) (value : Exact) : Option Receipt :=
  if complete s then
    (s.eval value).map (fun out =>
      { socketId := s.id, unitCode := s.unitCode,
        targetCode := s.targetCode, declarer := s.declarer,
        sourcePin := s.sourcePin, input := value, output := out })
  else none

theorem apply_incomplete_refused (s : Socket) (value : Exact)
    (h : complete s = false) : apply s value = none := by
  simp [apply, h]

theorem apply_label_measured (s : Socket) (value : Exact)
    (r : Receipt) (h : apply s value = some r) :
    r.label = .measured := by
  unfold apply at h
  split at h
  · cases h' : s.eval value with
    | none => simp [h'] at h
    | some out =>
        simp [h'] at h
        rw [← h]
  · simp at h

/-- Synthetic fixture only (`example.invalid`): identity on [pH]
    values in a declared toy domain. Not a definition of pH, not
    clinical guidance; it exists so the socket route is exercised
    end to end. Real contributions replace every field. -/
def syntheticSocket : Socket where
  id := "example.invalid/ph-identity-fixture"
  unitCode := "[pH]"
  targetCode := "1"
  declarer := "Steward test fixture"
  sourcePin :=
    "sha256:0000000000000000000000000000000000000000000000000000000000000000"
  domain := "synthetic fixture: values 0 to 14 inclusive"
  eval := fun v =>
    if Exact.le Exact.zero v && Exact.le v ⟨14, 1⟩ then some v
    else none

theorem synthetic_socket_complete :
    complete syntheticSocket = true := by decide

theorem synthetic_socket_applies :
    (apply syntheticSocket ⟨7, 1⟩).map Receipt.output =
      some ⟨7, 1⟩ := by decide

theorem synthetic_socket_domain_refusal :
    apply syntheticSocket ⟨15, 1⟩ = none := by decide

/-- A linear unit is not socketed: it already converts exactly. -/
theorem linear_unit_not_socketed :
    complete { syntheticSocket with unitCode := "m" } = false := by
  decide

/-- The compound fence is untouched by sockets: `Cel/s` does not
    parse, so no socket can be declared over it. The remaining
    compound boundary is correct refusal, not a socket gap. -/
theorem special_compound_not_socketed :
    complete { syntheticSocket with unitCode := "Cel/s" } = false := by
  decide

/-- An unpinned socket evaluates nothing, however good the
    function: provenance is part of the declaration. -/
theorem unpinned_socket_refused :
    apply { syntheticSocket with sourcePin := "" } ⟨7, 1⟩ = none := by
  decide

/-! ## Socket audit (2026-12-22, scrutiny item 4)

Completeness decomposition and receipt provenance, proved
generally (not only on the synthetic fixture): a successful
application implies the declaration was complete, the source
unit genuinely special, the target parseable, the pin
canonical, and the receipt fields are exactly the declared
provenance with output exactly `eval` of the input. Printed
limit: `eval` itself is caller-declared; the kernel verifies
provenance and refusal plumbing, never the function's truth.
Domain is declared text plus `eval` returning `none` outside
it; no separate domain predicate is checked. -/

theorem complete_source_special {s : Socket}
    (h : complete s = true) :
    ∃ u, parseUnit s.unitCode = some u ∧
      isSpecialKind u.kind = true := by
  unfold complete at h
  simp only [Bool.and_eq_true] at h
  obtain ⟨⟨⟨⟨⟨-, -⟩, -⟩, -⟩, hsrc⟩, -⟩ := h
  cases hu : parseUnit s.unitCode with
  | none => simp [hu] at hsrc
  | some u => exact ⟨u, rfl, by simpa [hu] using hsrc⟩

theorem complete_target_parses {s : Socket}
    (h : complete s = true) :
    (parseUnit s.targetCode).isSome = true := by
  unfold complete at h
  simp only [Bool.and_eq_true] at h
  exact h.2

theorem complete_pin_canonical {s : Socket}
    (h : complete s = true) :
    ReceiptJson.canonicalSourcePin s.sourcePin = true := by
  unfold complete at h
  simp only [Bool.and_eq_true] at h
  exact h.1.1.2

theorem apply_some_complete {s : Socket} {value : Exact}
    {r : Receipt} (h : apply s value = some r) :
    complete s = true ∧ s.eval value = some r.output ∧
      r.socketId = s.id ∧ r.unitCode = s.unitCode ∧
      r.targetCode = s.targetCode ∧ r.declarer = s.declarer ∧
      r.sourcePin = s.sourcePin ∧ r.input = value := by
  unfold apply at h
  split at h
  · rename_i hc
    cases he : s.eval value with
    | none => simp [he] at h
    | some out =>
        rw [he] at h
        have h2 : r = ⟨s.id, s.unitCode, s.targetCode, s.declarer,
            s.sourcePin, value, out, .measured⟩ :=
          by simpa using h.symm
        subst h2
        exact ⟨hc, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  · simp at h

theorem apply_eval_none_refused {s : Socket} {value : Exact}
    (h : s.eval value = none) : apply s value = none := by
  unfold apply
  split
  · simp [h]
  · rfl

/-- Arbitrary and equivalent sources are refused too: only
    affine/logarithmic/special kinds are socketable. -/
theorem arbitrary_unit_not_socketed :
    complete { syntheticSocket with unitCode := "[IU]" } = false := by
  decide

theorem equivalent_unit_not_socketed :
    complete { syntheticSocket with unitCode := "mEq" } = false := by
  decide

theorem unparseable_target_not_socketed :
    complete { syntheticSocket with targetCode := "Cel/s" } = false := by
  decide


/-! ## Registry + composition (2026-12-27 UCUM next phase)

A registry is a plain list of declared sockets. It is valid
only when every entry is complete and ids are unique; an
invalid registry evaluates nothing (fail closed, like an
incomplete socket). Lookup is by exact id; unknown ids refuse.
Composition chains two complete sockets whose codes meet
(`s.targetCode = t.unitCode`) under a fresh declaration for
the composed socket. This is declared function composition,
never compound algebra: `Cel/s` still does not parse and no
socket can be declared over it. The composed receipt is
Measured, and its provenance is the composition declaration,
not either leg alone. Printed limit: the kernel checks
declaration completeness and code meeting; it never verifies
that a declared `eval` is the true function for its unit. -/

/-- A contributed-socket registry: declaration list only. -/
abbrev Registry := List Socket

/-- Registry gate: every socket complete, every id unique. -/
def registryValid (r : Registry) : Bool :=
  r.all complete &&
  (r.map Socket.id).all
    (fun id => (r.map Socket.id).count id == 1)

def lookup (r : Registry) (id : String) : Option Socket :=
  r.find? (fun s => s.id == id)

/-- Apply by id through a valid registry, or refuse:
    invalid registry, unknown id, incomplete socket and
    out-of-domain input all print as `none`. -/
def applyById (r : Registry) (id : String) (value : Exact) :
    Option Receipt :=
  if registryValid r then
    (lookup r id).bind (fun s => apply s value)
  else none

theorem applyById_invalid_registry_refused {r : Registry}
    {id : String} {value : Exact}
    (h : registryValid r = false) :
    applyById r id value = none := by
  simp [applyById, h]

theorem applyById_unknown_refused {r : Registry}
    {id : String} {value : Exact}
    (h : lookup r id = none) :
    applyById r id value = none := by
  unfold applyById
  split
  · simp [h]
  · rfl

theorem lookup_mem {r : Registry} {id : String} {s : Socket}
    (h : lookup r id = some s) : s ∈ r ∧ s.id = id := by
  unfold lookup at h
  induction r with
  | nil => simp at h
  | cons x xs ih =>
      simp only [List.find?_cons] at h
      split at h
      · rename_i hx
        have hxs : s = x := by simpa using h.symm
        subst hxs
        exact ⟨List.mem_cons_self _ _, by
          simpa using hx⟩
      · obtain ⟨hmem, hid⟩ := ih h
        exact ⟨List.mem_cons_of_mem _ hmem, hid⟩

theorem applyById_some_complete {r : Registry} {id : String}
    {value : Exact} {rc : Receipt}
    (h : applyById r id value = some rc) :
    registryValid r = true ∧ rc.socketId = id ∧
      rc.label = .measured := by
  unfold applyById at h
  split at h
  · rename_i hv
    cases hl : lookup r id with
    | none => simp [hl] at h
    | some s =>
        rw [hl] at h
        have hcomp := (apply_some_complete h).2.2.1
        have hid := (lookup_mem hl).2
        exact ⟨hv, by rw [hcomp, hid],
          apply_label_measured s value rc h⟩
  · simp at h

/-- Fresh declaration carried by a composed socket. -/
structure ComposeDecl where
  id : String
  declarer : String
  sourcePin : String
  domain : String
deriving DecidableEq, Repr

/-- The composed socket value (guarded by `compose`). -/
def composedSocket (d : ComposeDecl) (s t : Socket) : Socket where
  id := d.id
  unitCode := s.unitCode
  targetCode := t.targetCode
  declarer := d.declarer
  sourcePin := d.sourcePin
  domain := d.domain
  eval := fun v => (s.eval v).bind t.eval

/-- Compose two complete sockets whose codes meet, under a
    complete fresh declaration. Any mismatch refuses. -/
def compose (d : ComposeDecl) (s t : Socket) : Option Socket :=
  if complete s && complete t &&
      s.targetCode == t.unitCode &&
      !d.id.isEmpty && !d.declarer.isEmpty &&
      !d.domain.isEmpty &&
      ReceiptJson.canonicalSourcePin d.sourcePin then
    some (composedSocket d s t)
  else none

theorem compose_mismatch_refused {d : ComposeDecl}
    {s t : Socket} (h : s.targetCode ≠ t.unitCode) :
    compose d s t = none := by
  simp [compose, beq_iff_eq, h]

theorem compose_incomplete_refused {d : ComposeDecl}
    {s t : Socket}
    (h : complete s = false ∨ complete t = false) :
    compose d s t = none := by
  cases h with
  | inl hs => simp [compose, hs]
  | inr ht => simp [compose, ht]

theorem compose_some_complete {d : ComposeDecl} {s t c : Socket}
    (h : compose d s t = some c) :
    complete c = true ∧ c = composedSocket d s t ∧
      complete s = true ∧ complete t = true ∧
      s.targetCode = t.unitCode := by
  unfold compose at h
  split at h
  · rename_i hg
    have hc : c = composedSocket d s t := by simpa using h.symm
    simp only [Bool.and_eq_true, beq_iff_eq] at hg
    have hs := hg.1.1.1.1.1.1
    have ht := hg.1.1.1.1.1.2
    have hmeet := hg.1.1.1.1.2
    have hid := hg.1.1.1.2
    have hdec := hg.1.1.2
    have hdom := hg.1.2
    have hpin := hg.2
    refine ⟨?_, hc, hs, ht, hmeet⟩
    subst hc
    unfold complete composedSocket
    simp only []
    -- source specialness is s's, target parse is t's
    have hsrc : (match parseUnit s.unitCode with
        | some u => isSpecialKind u.kind
        | none => false) = true := by
      unfold complete at hs
      simp only [Bool.and_eq_true] at hs
      exact hs.1.2
    have htgt : (parseUnit t.targetCode).isSome = true :=
      complete_target_parses ht
    simp [hid, hdec, hdom, hpin, hsrc, htgt]
  · simp at h

theorem apply_compose {d : ComposeDecl} {s t c : Socket}
    {value mid out : Exact}
    (h : compose d s t = some c)
    (h1 : s.eval value = some mid)
    (h2 : t.eval mid = some out) :
    (apply c value).map Receipt.output = some out := by
  obtain ⟨hcomp, hc, -, -, -⟩ := compose_some_complete h
  subst hc
  unfold apply
  rw [if_pos hcomp]
  simp [composedSocket, h1, h2]

theorem apply_compose_domain_refusal {d : ComposeDecl}
    {s t c : Socket} {value : Exact}
    (h : compose d s t = some c)
    (h1 : s.eval value = none) :
    apply c value = none := by
  obtain ⟨hcomp, hc, -, -, -⟩ := compose_some_complete h
  subst hc
  unfold apply
  rw [if_pos hcomp]
  simp [composedSocket, h1]

/-! ### Demonstrators (synthetic fixtures, `example.invalid`)

Affine chain Cel -> [degF] -> K and logarithmic chain
[pH] -> B -> 1, each leg a declared fixture socket with a
declared domain. These exercise registry + composition end
to end; they are not bundled definitions and no clinical or
physical claim rides on the fixture pins (all-zero). -/

def celToDegFFixture : Socket where
  id := "example.invalid/cel-to-degf-fixture"
  unitCode := "Cel"
  targetCode := "[degF]"
  declarer := "Steward test fixture"
  sourcePin :=
    "sha256:0000000000000000000000000000000000000000000000000000000000000000"
  domain := "synthetic fixture: at or above -5463/20 Cel"
  eval := fun v =>
    if Exact.le ⟨-5463, 20⟩ v then
      some ((v.mul ⟨9, 5⟩).add ⟨32, 1⟩)
    else none

def degFToKFixture : Socket where
  id := "example.invalid/degf-to-k-fixture"
  unitCode := "[degF]"
  targetCode := "K"
  declarer := "Steward test fixture"
  sourcePin :=
    "sha256:0000000000000000000000000000000000000000000000000000000000000000"
  domain := "synthetic fixture: at or above -45967/100 [degF]"
  eval := fun v =>
    if Exact.le ⟨-45967, 100⟩ v then
      some ((v.add ⟨45967, 100⟩).mul ⟨5, 9⟩)
    else none

def phToBelFixture : Socket where
  id := "example.invalid/ph-to-bel-fixture"
  unitCode := "[pH]"
  targetCode := "B"
  declarer := "Steward test fixture"
  sourcePin :=
    "sha256:0000000000000000000000000000000000000000000000000000000000000000"
  domain := "synthetic fixture: values 0 to 14 inclusive"
  eval := fun v =>
    if Exact.le Exact.zero v && Exact.le v ⟨14, 1⟩ then some v
    else none

def belToOneFixture : Socket where
  id := "example.invalid/bel-to-one-fixture"
  unitCode := "B"
  targetCode := "1"
  declarer := "Steward test fixture"
  sourcePin :=
    "sha256:0000000000000000000000000000000000000000000000000000000000000000"
  domain := "synthetic fixture: values 0 to 14 inclusive"
  eval := fun v =>
    if Exact.le Exact.zero v && Exact.le v ⟨14, 1⟩ then some v
    else none

def fixtureComposeDecl : ComposeDecl where
  id := "example.invalid/composed-fixture"
  declarer := "Steward test fixture"
  sourcePin :=
    "sha256:0000000000000000000000000000000000000000000000000000000000000000"
  domain := "synthetic fixture: composition of fixture domains"

/-- The demonstrator registry: five complete fixture sockets,
    unique ids, affine and logarithmic sources. -/
def demonstratorRegistry : Registry :=
  [syntheticSocket, celToDegFFixture, degFToKFixture,
   phToBelFixture, belToOneFixture]

theorem demonstrator_registry_valid :
    registryValid demonstratorRegistry = true := by decide

theorem demonstrator_registry_apply_affine :
    ((applyById demonstratorRegistry
      "example.invalid/cel-to-degf-fixture" ⟨0, 1⟩).map
        Receipt.output).getD Exact.zero |>.crossEq ⟨32, 1⟩ := by
  decide

theorem demonstrator_registry_unknown_refused :
    applyById demonstratorRegistry
      "example.invalid/no-such-socket" ⟨0, 1⟩ = none := by
  decide

theorem registry_duplicate_id_invalid :
    registryValid [syntheticSocket, syntheticSocket] = false := by
  decide

theorem registry_incomplete_entry_invalid :
    registryValid
      [{ syntheticSocket with sourcePin := "" }] = false := by
  decide

/-- Affine composition demonstrator: 0 Cel through the
    composed fixture is 5463/20 K (cross-multiplication
    equality; Exact pairs are not normalized). -/
theorem affine_compose_demonstrator :
    (((compose fixtureComposeDecl celToDegFFixture
        degFToKFixture).bind
      (fun c => apply c ⟨0, 1⟩)).map Receipt.output).getD
        Exact.zero |>.crossEq ⟨5463, 20⟩ := by
  decide

theorem affine_compose_below_domain_refused :
    (compose fixtureComposeDecl celToDegFFixture
      degFToKFixture).bind
        (fun c => apply c ⟨-300, 1⟩) = none := by
  decide

/-- Logarithmic composition demonstrator (synthetic identity
    legs): 7 [pH] through [pH] -> B -> 1 is 7, and 15 refuses
    at the first leg's declared domain. -/
theorem log_compose_demonstrator :
    ((compose fixtureComposeDecl phToBelFixture
        belToOneFixture).bind
      (fun c => apply c ⟨7, 1⟩)).map Receipt.output =
        some ⟨7, 1⟩ := by
  decide

theorem log_compose_domain_refusal :
    (compose fixtureComposeDecl phToBelFixture
      belToOneFixture).bind
        (fun c => apply c ⟨15, 1⟩) = none := by
  decide

theorem compose_codes_must_meet :
    (compose fixtureComposeDecl celToDegFFixture
      belToOneFixture).isNone = true := by
  decide


end Steward.SpecialSocket
