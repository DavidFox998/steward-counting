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


end Steward.SpecialSocket
