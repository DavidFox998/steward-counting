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

end Steward.SpecialSocket
