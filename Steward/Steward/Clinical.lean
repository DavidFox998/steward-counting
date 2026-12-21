/-
  Steward.Clinical — reference-range verification as declared
  sockets.

  No reference range is bundled in this package, and no clinical
  claim is made. A range enters only as a caller-declared socket:
  who declared it, for what population, from what pinned source,
  in what UCUM unit and grain. Assessment is then mechanical —
  convert the typed quantity into the range's unit through the
  grain-checked bridge and compare exactly — and every missing
  piece (no provider, no range, grain mismatch, fenced unit)
  prints as `unknown` with the failure named, never as a verdict.

  This is a verification kernel, not a clinical product: no
  diagnosis, dosing, interaction, or normal/abnormal claim about
  any person is made or implied. Terminology and range data
  carry their own licenses and stay with the caller. No axiom,
  no sorry.
-/
import Steward.FHIRUCUM

namespace Steward.Clinical

open Steward.Measure (Exact)
open Steward.FHIRUCUM (ClinicalGrain TypedQuantity)

/-- One caller-declared reference range. `sourcePin` identifies
    the exact source bytes the range was taken from; a range
    without provenance does not assess. -/
structure DeclaredRange where
  coding : Steward.FHIR.Coding
  low : Exact
  high : Exact
  unitCode : String
  population : String
  sourcePin : String
  declaredBy : String
deriving Repr

def DeclaredRange.complete (r : DeclaredRange) : Bool :=
  !r.population.isEmpty && !r.sourcePin.isEmpty
    && !r.declaredBy.isEmpty && !r.unitCode.isEmpty
    && r.low.le r.high

/-- The provider socket: ranges by coding, over data the caller
    is licensed to use. Receipts name the provider. -/
structure RangeProvider where
  name : String
  rangeFor : Steward.FHIR.Coding → Option DeclaredRange

/-- No ranges at all. Assessment against it is always `unknown`,
    printed — the honest empty socket. -/
def noRanges : RangeProvider :=
  ⟨"no-ranges (socket empty)", fun _ => none⟩

inductive Verdict where
  | below
  | within
  | above
  | unknown
deriving DecidableEq, Repr

structure Assessment where
  verdict : Verdict
  providerName : String
  coding : Steward.FHIR.Coding
  failures : List String
  label : Steward.ClaimLabel
deriving Repr

/-- Assess a typed quantity against the provider's declared
    range for a coding. Conversion goes through the grain-checked
    bridge, so a {beats} rate cannot assess against a plain-rate
    range. Every failure path is `unknown` with the reason
    printed; `within`/`below`/`above` are statements about the
    declared range, not about a patient. -/
def assess (provider : RangeProvider)
    (coding : Steward.FHIR.Coding) (t : TypedQuantity) :
    Assessment :=
  match provider.rangeFor coding with
  | none =>
    ⟨.unknown, provider.name, coding,
     ["range: provider declares no range for "
       ++ coding.system ++ "|" ++ coding.code], .measured⟩
  | some r =>
    if !r.complete then
      ⟨.unknown, provider.name, coding,
       ["range: declared range incomplete (population, source pin, "
         ++ "declarer, unit, and low ≤ high required)"], .measured⟩
    else
      match Steward.FHIRUCUM.convertTyped t r.unitCode with
      | none =>
        ⟨.unknown, provider.name, coding,
         ["range: quantity does not convert to range unit "
           ++ r.unitCode ++ " (grain, dimension, or fence)"],
         .measured⟩
      | some t' =>
        let v := t'.2.value
        ⟨if v.le r.low && !(r.low.le v) then .below
         else if r.high.le v && !(v.le r.high) then .above
         else .within,
         provider.name, coding, [], .measured⟩

theorem assess_no_ranges (coding : Steward.FHIR.Coding)
    (t : TypedQuantity) :
    (assess noRanges coding t).verdict = .unknown := rfl

/-! ## Synthetic fixture

The fixture below is invented test data with an example.invalid
coding. It is not a clinical range and must not be used as one;
it exists so the socket mechanics are kernel-decided. -/

def syntheticRange : DeclaredRange :=
  ⟨⟨"https://example.invalid/analytes", "EXAMPLE-1",
     "Synthetic example analyte"⟩,
   ⟨10, 1⟩, ⟨20, 1⟩, "mg/dL",
   "synthetic test fixture, not clinical guidance",
   "sha256:synthetic-fixture", "Steward test suite"⟩

def syntheticProvider : RangeProvider :=
  ⟨"synthetic-fixture (not clinical)",
   fun c => if c.code = "EXAMPLE-1" then some syntheticRange
            else none⟩

private def typedMgPerDL (v : Exact) : TypedQuantity :=
  match Steward.FHIRUCUM.parseClinical "mg/dL" with
  | some u => ⟨u, ⟨v⟩⟩
  | none =>
    ⟨{ rawCode := "mg/dL", canonical := "dL^-1.mg", annotation := "",
       grain := .physical, dim := { m := -3, g := 1 },
       scale := .linear ⟨1, 100⟩ }, ⟨v⟩⟩

theorem synthetic_within :
    (assess syntheticProvider syntheticRange.coding
      (typedMgPerDL ⟨15, 1⟩)).verdict = .within := by decide

theorem synthetic_below :
    (assess syntheticProvider syntheticRange.coding
      (typedMgPerDL ⟨5, 1⟩)).verdict = .below := by decide

theorem synthetic_above :
    (assess syntheticProvider syntheticRange.coding
      (typedMgPerDL ⟨25, 1⟩)).verdict = .above := by decide

/-- Unit conversion inside assessment: 0.15 g/L is 15 mg/dL,
    within the synthetic range. -/
theorem synthetic_converts_units :
    (assess syntheticProvider syntheticRange.coding
      (match Steward.FHIRUCUM.parseClinical "g/L" with
       | some u => ⟨u, ⟨⟨15, 100⟩⟩⟩
       | none => typedMgPerDL ⟨0, 1⟩)).verdict = .within := by
  decide

/-- Grain mismatch is unknown, printed: a {beats}/min quantity
    does not assess against a plain /min range. -/
def syntheticRateRange : DeclaredRange :=
  { syntheticRange with
    coding := ⟨"https://example.invalid/analytes", "EXAMPLE-RATE",
      "Synthetic rate"⟩,
    low := ⟨60, 1⟩, high := ⟨100, 1⟩, unitCode := "/min" }

def syntheticRateProvider : RangeProvider :=
  ⟨"synthetic-fixture (not clinical)",
   fun c => if c.code = "EXAMPLE-RATE" then some syntheticRateRange
            else none⟩

theorem grain_mismatch_unknown :
    ((Steward.FHIRUCUM.observationTyped
        Steward.FHIRUCUM.heartRateObs).map
      (fun t => (assess syntheticRateProvider
        syntheticRateRange.coding t).verdict)) =
      some Verdict.unknown := by decide

/-- An incomplete range (no source pin) never assesses. -/
theorem incomplete_range_unknown :
    (assess ⟨"incomplete-fixture",
        fun _ => some { syntheticRange with sourcePin := "" }⟩
      syntheticRange.coding (typedMgPerDL ⟨15, 1⟩)).verdict =
      .unknown := by decide

end Steward.Clinical
