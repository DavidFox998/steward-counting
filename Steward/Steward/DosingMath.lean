/-
  Steward.DosingMath — dimensional cancellation as pure unit
  arithmetic. NON-CLINICAL, by construction and by fence.

  Weight- and time-based rate expressions (ug.kg-1.min-1) are
  where unit-erasure errors bite: the kilogram in the
  denominator must cancel against a pinned mass quantity, in
  the open, with the grain checked — not in someone's head.
  This module is that cancellation primitive and nothing more:

  * `combine` / `divide` multiply and divide grain-indexed
    typed quantities: dimensions add/subtract (DimVec), exact
    factors multiply/divide, same grain required, fenced scale
    kinds (affine/logarithmic/arbitrary) refuse.
  * `cancelMass` is the named case: a per-mass rate quantity
    times a pinned mass quantity, converted grain-checked to a
    declared target code (mg/h). `concentrationRate` is the
    mass-concentration × volume-rate case (mg/mL × mL/h).
  * Every failure is `none`, printed: grain mismatch, fenced
    kind, dimension mismatch against the target, unparseable
    code. Parenthesised UCUM (ug/(kg.min)) groups as UCUM
    requires and cancels identically to the exponent form
    ug.kg-1.min-1 (subset expansion 2026-12-21).

  Fence, stated plainly: this verifies that units cancel. It
  does not recommend, check, or bound any dose; it carries no
  drug, no range, no patient, and no clinical claim. A quantity
  that cancels dimensionally can still be clinically wrong —
  that judgement belongs to clinicians and caller-declared
  sockets (Steward.Clinical), never to this module. No
  terminology bundled. No axiom, no sorry.
-/
import Steward.FHIRUCUM

namespace Steward.DosingMath

open Steward.Measure (Exact)
open Steward.FHIRUCUM (ClinicalGrain TypedQuantity parseClinical
  tryCommensurate)
open Steward.UCUM (UnitExpr Quantity ScaleKind DimVec)

/-! ## Combining typed quantities -/

/-- The unit of a product: dimensions add, factors multiply.
    `none` unless both units are linear and share a grain —
    {beats}/min times plain min does not cancel here; the
    counted grain must be cancelled by a counted quantity or
    not at all. -/
def combineUnit (u v : UnitExpr ClinicalGrain) :
    Option (UnitExpr ClinicalGrain) :=
  match u.scale.factor?, v.scale.factor? with
  | some f₁, some f₂ =>
    if u.grain = v.grain then
      some { rawCode := u.rawCode ++ "." ++ v.rawCode,
             canonical := u.canonical ++ "." ++ v.canonical,
             annotation := u.annotation, grain := u.grain,
             dim := u.dim.mul v.dim,
             scale := if u.scale.isAmount != v.scale.isAmount
               then .linearAmount (f₁.mul f₂)
               else .linear (f₁.mul f₂) }
    else none
  | _, _ => none

/-- The unit of a quotient: dimensions subtract, factors
    divide. Zero divisor factor refuses. -/
def divideUnit (u v : UnitExpr ClinicalGrain) :
    Option (UnitExpr ClinicalGrain) :=
  match u.scale.factor?, v.scale.factor? with
  | some f₁, some f₂ =>
    if u.grain = v.grain && f₂.num ≠ 0 then
      some { rawCode := u.rawCode ++ "/(" ++ v.rawCode ++ ")",
             canonical := u.canonical ++ "." ++ v.canonical,
             annotation := u.annotation, grain := u.grain,
             dim := u.dim.div v.dim,
             scale := if u.scale.isAmount != v.scale.isAmount
               then .linearAmount (f₁.div f₂)
               else .linear (f₁.div f₂) }
    else none
  | _, _ => none

/-- Multiply two typed quantities, grain- and fence-checked. -/
def mulTyped (a b : TypedQuantity) : Option TypedQuantity :=
  (combineUnit a.1 b.1).map
    (fun w => ⟨w, ⟨a.2.value.mul b.2.value⟩⟩)

/-- Divide two typed quantities, grain- and fence-checked. -/
def divTyped (a b : TypedQuantity) : Option TypedQuantity :=
  if b.2.value.num = 0 then none
  else (divideUnit a.1 b.1).map
    (fun w => ⟨w, ⟨a.2.value.div b.2.value⟩⟩)

/-- A typed quantity from a value and a UCUM code (clinical
    parse; leading-slash repair declared in Steward.FHIRUCUM). -/
def typedOf (value : Exact) (code : String) :
    Option TypedQuantity :=
  (parseClinical code).map (fun u => ⟨u, ⟨value⟩⟩)

/-- Convert a typed quantity to a declared target code through
    the grain-checked witness, or `none`. -/
def convertToCode (t : TypedQuantity) (code : String) :
    Option TypedQuantity := do
  let u₂ ← parseClinical code
  let w ← tryCommensurate t.1 u₂
  pure ⟨u₂, Steward.UCUM.convert w t.2⟩

/-! ## The named cancellations -/

/-- Cancel a per-mass rate against a pinned mass quantity and
    convert to the declared target: dimensional verification
    only. `rate` is e.g. ug.kg-1.min-1, `mass` is e.g. 70 kg,
    target e.g. mg/h. Any grain/fence/dimension failure is
    `none`. This is unit arithmetic, not a dosing
    recommendation — see the module fence. -/
def cancelMass (rate mass : TypedQuantity) (target : String) :
    Option TypedQuantity :=
  (mulTyped rate mass).bind (fun t => convertToCode t target)

/-- Mass-concentration times volume rate, converted to the
    declared target: e.g. 2 mg/mL × 10 mL/h → 20 mg/h.
    Dimensional verification only, same fence. -/
def concentrationRate (conc volRate : TypedQuantity)
    (target : String) : Option TypedQuantity :=
  (mulTyped conc volRate).bind (fun t => convertToCode t target)

/-- Value of a cancellation result, for receipts and checks. -/
def resultValue (r : Option TypedQuantity) : Exact :=
  (r.map (fun t => t.2.value)).getD Exact.zero

/-! ## Conformance examples (kernel-decided)

Synthetic numbers, chosen for exact arithmetic. They illustrate
cancellation, not any therapy. -/

/-- 5 ug.kg-1.min-1 against a pinned 70 kg cancels to
    350 ug/min = 21 mg/h exactly. -/
theorem cancel_mass_example :
    (resultValue ((typedOf ⟨5, 1⟩ "ug.kg-1.min-1").bind
      (fun rate => (typedOf ⟨70, 1⟩ "kg").bind
        (fun mass => cancelMass rate mass "mg/h")))).crossEq
      ⟨21, 1⟩ := by decide

/-- The same cancellation to ug/min: 350 exactly. -/
theorem cancel_mass_to_ug_min :
    (resultValue ((typedOf ⟨5, 1⟩ "ug.kg-1.min-1").bind
      (fun rate => (typedOf ⟨70, 1⟩ "kg").bind
        (fun mass => cancelMass rate mass "ug/min")))).crossEq
      ⟨350, 1⟩ := by decide

/-- 2 mg/mL × 10 mL/h = 20 mg/h exactly. -/
theorem concentration_rate_example :
    (resultValue ((typedOf ⟨2, 1⟩ "mg/mL").bind
      (fun conc => (typedOf ⟨10, 1⟩ "mL/h").bind
        (fun vol => concentrationRate conc vol "mg/h")))).crossEq
      ⟨20, 1⟩ := by decide

/-- Dimension mismatch against the target is `none`: a rate
    cancelled to mg/h does not convert to a concentration. -/
theorem cancel_mass_wrong_target :
    ((typedOf ⟨5, 1⟩ "ug.kg-1.min-1").bind
      (fun rate => (typedOf ⟨70, 1⟩ "kg").bind
        (fun mass => cancelMass rate mass "mg/mL"))).isNone =
      true := by decide

/-- Grain mismatch refuses: {beats}/min does not cancel
    against plain min. The counted grain is not erasable by
    multiplication either. -/
theorem beats_do_not_cancel_plain :
    ((typedOf ⟨72, 1⟩ "1{beats}/min").bind
      (fun rate => (typedOf ⟨1, 1⟩ "min").bind
        (fun t => mulTyped rate t))).isNone = true := by decide

/-- Fenced kinds refuse to combine: Cel times anything is
    `none`; affine arithmetic stays in Steward.Measure. -/
theorem affine_does_not_combine :
    ((typedOf ⟨37, 1⟩ "Cel").bind
      (fun t => (typedOf ⟨1, 1⟩ "1").bind
        (fun one => mulTyped t one))).isNone = true := by decide

/-- Logarithmic likewise: [pH] does not combine. -/
theorem logarithmic_does_not_combine :
    ((typedOf ⟨7, 1⟩ "[pH]").bind
      (fun t => (typedOf ⟨1, 1⟩ "1").bind
        (fun one => mulTyped t one))).isNone = true := by decide

/-- Parenthesised rate spelling cancels identically:
    5 ug/(kg.min) against 70 kg is the same 21 mg/h. -/
theorem parenthesised_rate_cancels :
    (resultValue ((typedOf ⟨5, 1⟩ "ug/(kg.min)").bind
      (fun rate => (typedOf ⟨70, 1⟩ "kg").bind
        (fun mass => cancelMass rate mass "mg/h")))).crossEq
      ⟨21, 1⟩ := by decide

/-- Division is the inverse road: 21 mg/h divided by 70 kg
    returns to a per-mass rate, 5 ug.kg-1.min-1 exactly. -/
theorem divide_returns_rate :
    (resultValue (((typedOf ⟨21, 1⟩ "mg/h").bind
      (fun rate => (typedOf ⟨70, 1⟩ "kg").bind
        (fun mass => divTyped rate mass))).bind
      (fun t => convertToCode t "ug.kg-1.min-1"))).crossEq
      ⟨5, 1⟩ := by decide

/-- Division by a zero quantity refuses. -/
theorem divide_by_zero_refuses :
    ((typedOf ⟨21, 1⟩ "mg/h").bind
      (fun rate => (typedOf ⟨0, 1⟩ "kg").bind
        (fun mass => divTyped rate mass))).isNone = true := by
  decide

/-- The combined unit's dimension is the DimVec product:
    ug.kg-1.min-1 (s^-1 in UCUM base, mass cancelling in the
    rate itself) times kg is g·s^-1. -/
theorem combined_dim_is_product :
    (((parseClinical "ug.kg-1.min-1").bind
        (fun u => (parseClinical "kg").bind
          (fun v => combineUnit u v))).map UnitExpr.dim) =
      some { s := -1, g := 1 } := by decide

end Steward.DosingMath
