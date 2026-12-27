import Steward.FhirCodes
import Steward.Ucum
import Steward.Commands

/-! # The medication ledger: FHIR shapes, the UCUM fence, doctor-origin orders, append-only adherence

Structures only. Nothing here chooses, recommends or changes a medication. An order enters the ledger only as a
clinician's order; the platform has no constructor for an order of its own. A dose enters only with a unit that passes
the UCUM fence. Adherence is recorded as dated events on a ledger that only grows. -/
namespace Steward.Ledger
open Steward.Fhir Steward.Ucum

/-- A dose quantity: a decimal value `mantissa × 10^(-scale)` and a UCUM unit, which must pass the fence. The fence is a
field of the structure: a `Dose` with a unit the fence rejects cannot be formed. -/
structure Dose where
  mantissa : Nat
  scale : Nat
  unit : String
  fence : valid unit = true

/-- **The fence, as a theorem about the constructor.** No dose, and so no ledger entry carrying a dose, has a unit
that fails UCUM parsing. -/
theorem fence (s : String) (h : valid s = false) : ∀ d : Dose, d.unit ≠ s := by
  intro d hd; have := d.fence; rw [hd, h] at this; exact Bool.false_ne_true this

/-- The checked entry point: a dose string that fails the fence returns `none`. -/
def mkDose (m k : Nat) (u : String) : Option Dose :=
  if h : valid u = true then some ⟨m, k, u, h⟩ else none

theorem mkDose_none_iff (m k : Nat) (u : String) : mkDose m k u = none ↔ valid u = false := by
  unfold mkDose; split <;> simp_all

-- Examples, checked by the kernel: `mg` and `mL` enter; the FHIR census's invalid `{delivered dose}` does not.
kernel_decide examples : (mkDose 5 0 "mg").isSome = true ∧ (mkDose 25 1 "mL").isSome = true ∧
    (mkDose 1 0 "{delivered dose}").isNone = true

/-- A clinician, identified as the clinic identifies them. -/
structure Clinician where
  id : String
  deriving DecidableEq, Repr

/-- Who an order comes from. There is a clinician constructor and no other: the platform cannot originate an order. -/
inductive Origin where
  | clinician (c : Clinician)
  deriving DecidableEq, Repr

/-- A dated day, as days since an epoch the deployment fixes. -/
abbrev Day := Nat

/-- A MedicationRequest in the ledger: FHIR R4's required elements (status, intent, medication, subject) plus the
order's origin, its date, and its dose (behind the fence). -/
structure Order where
  status : MRStatus
  intent : MRIntent
  medication : String
  subject : String
  origin : Origin
  authoredOn : Day
  dose : Dose

/-- Every order in the ledger is a clinician's order. -/
theorem order_is_clinicians (o : Order) : ∃ c, o.origin = .clinician c := by
  cases o.origin with | clinician c => exact ⟨c, rfl⟩

/-- The four adherence events, each dated. A correction is a new event that names the event it corrects. -/
inductive Kind where
  | prescribed | taken | refused | changed
  deriving DecidableEq, Repr

inductive Event where
  | record (id : Nat) (kind : Kind) (day : Day) (order : Nat)
  | correction (id : Nat) (target : Nat) (kind : Kind) (day : Day)
  deriving DecidableEq, Repr

/-- The ledger: events in the order recorded. -/
abbrev Book := List Event

/-- The only operation: append one event at the end. -/
def append (b : Book) (e : Event) : Book := b ++ [e]

/-- Applying any sequence of appends. -/
def run (b : Book) (es : List Event) : Book := es.foldl append b

/-- **Append-only.** Whatever is appended, the old ledger is an unchanged prefix of the new one. -/
theorem append_prefix (b : Book) (e : Event) : b <+: append b e := ⟨[e], rfl⟩

theorem run_prefix (b : Book) (es : List Event) : b <+: run b es := by
  induction es generalizing b with
  | nil => exact List.prefix_refl b
  | cons e es ih => exact List.IsPrefix.trans (append_prefix b e) (ih (append b e))

/-- No event is ever rewritten: every position of the old ledger holds the same event afterwards. -/
theorem no_rewrite (b : Book) (es : List Event) (i : Nat) (h : i < b.length) :
    (run b es).get? i = b.get? i := by
  obtain ⟨t, ht⟩ := run_prefix b es
  rw [← ht]; simp only [List.get?_eq_getElem?]; exact List.getElem?_append_left h

/-- A correction leaves its target in place: if the target was recorded, it is still recorded, unchanged. -/
theorem correction_keeps_target (b : Book) (cid tgt : Nat) (k : Kind) (d : Day) (e : Event) (he : e ∈ b) :
    e ∈ append b (.correction cid tgt k d) := List.mem_append_left _ he

/-- Refusal is recorded like any other event: appending a refusal grows the ledger by exactly that event. -/
theorem refusal_recorded (b : Book) (id d o : Nat) :
    append b (.record id .refused d o) = b ++ [.record id .refused d o] ∧
    (append b (.record id .refused d o)).length = b.length + 1 := by
  simp [append]

end Steward.Ledger
