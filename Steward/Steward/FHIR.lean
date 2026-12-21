/-
  Steward.FHIR — FHIR R4 Quantity/Observation validation kernel.

  Operation No Quarter foundation layer, on top of Steward.Measure:
  FHIR `Quantity` with UCUM-coded units converted exactly, an
  `Observation` subset with cardinality/required-field validation,
  Bundle traversal, terminology as an explicit provider socket,
  and validation receipts with failures printed.

  License fences: FHIR is published by HL7; the FHIR specification
  is available under CC0, but terminologies referenced by FHIR
  resources (SNOMED CT, LOINC, ICD, CPT, RxNorm/UMLS) carry their
  own licenses and are NOT bundled here. This kernel validates
  structure and UCUM quantities; terminology membership is supplied
  by the caller's provider socket with data the caller is licensed
  to use. This is a verification kernel, not a clinical product:
  no diagnosis, dosing, or interaction claim is made or implied.
  Code here is Apache-2.0 (see root LICENSE / NOTICE /
  LICENSE-MATRIX.md).

  House discipline: declaration before counting; failures printed;
  no axiom, no sorry. The kernel decides.
-/
import Steward.Measure

namespace Steward.FHIR

open Steward.Measure

/-- The UCUM system URI FHIR requires for coded quantities. -/
def ucumSystem : String := "http://unitsofmeasure.org"

/-! ## Datatypes (declared R4 subset) -/

structure Coding where
  system : String
  code : String
  display : String
deriving DecidableEq, Repr

structure CodeableConcept where
  codings : List Coding
  text : String
deriving Repr

structure Reference where
  reference : String
  display : String
deriving Repr

/-- FHIR decimal, kept exact: mantissa × 10^(-scale). -/
structure Decimal where
  mantissa : Int
  scale : Nat
deriving DecidableEq, Repr

def Decimal.toExact (d : Decimal) : Exact :=
  ⟨d.mantissa, 10 ^ d.scale⟩

inductive Comparator where
  | lt | le | gt | ge
deriving DecidableEq, Repr

/-- FHIR Quantity: value, comparator, unit display, system, code.
    For UCUM quantities `system` is `ucumSystem` and `code` is a
    UCUM expression parsed by Steward.Measure. -/
structure Quantity where
  value : Option Decimal
  comparator : Option Comparator
  unit : String
  system : String
  code : String
deriving Repr

/-- A UCUM-coded FHIR quantity as a measured quantity, or `none`:
    wrong system, missing value, or unparseable UCUM code are
    printed failures, never guesses. -/
def Quantity.toMeasure (q : Quantity) : Option Measure.Quantity :=
  if q.system ≠ ucumSystem then none
  else
    match q.value with
    | none => none
    | some d => Measure.quantity d.toExact q.code

/-- Convert a FHIR quantity to another UCUM code, exactly. -/
def Quantity.convertTo (q : Quantity) (code : String) :
    Option Measure.Quantity :=
  q.toMeasure.bind (fun m => Measure.convertTo m code)

theorem quantity_wrong_system (q : Quantity)
    (h : q.system ≠ ucumSystem) : q.toMeasure = none := by
  simp [Quantity.toMeasure, h]

/-! ## Observation -/

inductive ObservationStatus where
  | registered | preliminary | final | amended | corrected
  | cancelled | enteredInError | unknown
deriving DecidableEq, Repr

structure Component where
  code : CodeableConcept
  valueQuantity : Option Quantity
deriving Repr

/-- Observation subset: status, code, subject, effective time
    (ISO-8601 string, carried not parsed), value, components. -/
structure Observation where
  id : String
  status : ObservationStatus
  code : CodeableConcept
  subject : Option Reference
  effective : String
  valueQuantity : Option Quantity
  components : List Component
deriving Repr

/-! ## Terminology socket

Terminology membership is not bundled (license fence above). A
caller supplies a provider; validation receipts name it. -/

structure TerminologyProvider where
  name : String
  /-- Membership test for a coding, over caller-licensed data. -/
  member : Coding → Bool

/-- Accept-all provider for structural validation only. Receipts
    using it must say terminology was not checked. -/
def structuralOnly : TerminologyProvider :=
  ⟨"structural-only (terminology not checked)", fun _ => true⟩

/-! ## Validation

Issues are strings, printed beside the verdict. An observation is
valid exactly when its issue list is empty. -/

private def quantityIssues (where_ : String) (q : Quantity) :
    List String :=
  (if q.system = ucumSystem then
     match q.toMeasure with
     | some _ => []
     | none => [where_ ++ ": UCUM code does not parse: " ++ q.code]
   else if q.system.isEmpty && q.code.isEmpty then
     []  -- uncoded quantity: allowed by FHIR, receipted as such
   else
     [where_ ++ ": non-UCUM system not converted: " ++ q.system])
  ++ (match q.value with
      | none => [where_ ++ ": quantity without value"]
      | some _ => [])

def validateObservation (provider : TerminologyProvider)
    (o : Observation) : List String :=
  (if o.code.codings.isEmpty && o.code.text.isEmpty then
     ["code: CodeableConcept empty (R4 requires code)"]
   else [])
  ++ (o.code.codings.filter (fun c => !provider.member c)).map
       (fun c => "code: not in terminology " ++ provider.name
         ++ ": " ++ c.system ++ "|" ++ c.code)
  ++ (if o.effective.isEmpty then
        ["effective: missing (declared subset requires it)"]
      else [])
  ++ (match o.valueQuantity with
      | none =>
        if o.components.isEmpty then
          ["value: no valueQuantity and no components"]
        else []
      | some q => quantityIssues "valueQuantity" q)
  ++ o.components.bind (fun c =>
       (if c.code.codings.isEmpty && c.code.text.isEmpty then
          ["component.code: empty"]
        else [])
       ++ (match c.valueQuantity with
           | none => ["component: without valueQuantity"]
           | some q => quantityIssues "component.valueQuantity" q))

def Observation.valid (provider : TerminologyProvider)
    (o : Observation) : Bool :=
  (validateObservation provider o).isEmpty

/-- Bundle traversal: count valid observations. -/
def countValid (provider : TerminologyProvider)
    (obs : List Observation) : Nat :=
  (obs.filter (Observation.valid provider)).length

theorem countValid_append (provider : TerminologyProvider)
    (a b : List Observation) :
    countValid provider (a ++ b) =
      countValid provider a + countValid provider b := by
  simp [countValid, List.filter_append, List.length_append]

/-! ## Receipts -/

structure ValidationReceipt where
  observationId : String
  providerName : String
  issues : List String
  label : ClaimLabel
deriving Repr

def receiptOf (provider : TerminologyProvider) (o : Observation) :
    ValidationReceipt :=
  ⟨o.id, provider.name, validateObservation provider o, .measured⟩

theorem receipt_issues_are_validation (provider : TerminologyProvider)
    (o : Observation) :
    (receiptOf provider o).issues = validateObservation provider o :=
  rfl

/-! ## Conformance examples (kernel-decided) -/

/-- Glucose 95 mg/dL, UCUM-coded, LOINC-style coding carried as
    data (terminology membership is the provider's socket). -/
def glucoseObs : Observation :=
  ⟨"glucose-1", .final,
   ⟨[⟨"http://loinc.org", "2345-7", "Glucose [Mass/volume] in Serum"⟩],
    "Glucose"⟩,
   some ⟨"Patient/example", ""⟩,
   "2026-12-21T08:00:00-08:00",
   some ⟨some ⟨95, 0⟩, none, "mg/dL", ucumSystem, "mg/dL"⟩,
   []⟩

theorem glucose_valid :
    glucoseObs.valid structuralOnly = true := by
  decide

/-- The same quantity converts exactly: 95 mg/dL = 0.95 g/L. -/
theorem glucose_converts :
    ((glucoseObs.valueQuantity.bind
        (fun q => q.convertTo "g/L"))).map
        Measure.Quantity.value |>.getD Exact.zero
      |>.crossEq ⟨95, 100⟩ := by
  decide

/-- A quantity with an unparseable UCUM code fails validation,
    with the failure printed. -/
def badUnitObs : Observation :=
  { glucoseObs with
    id := "bad-1",
    valueQuantity :=
      some ⟨some ⟨95, 0⟩, none, "furlongs", ucumSystem, "furlong"⟩ }

theorem bad_unit_invalid :
    badUnitObs.valid structuralOnly = false ∧
    (validateObservation structuralOnly badUnitObs).length = 1 := by
  constructor <;> decide

/-- Missing code and missing value are both printed. -/
def emptyObs : Observation :=
  ⟨"empty-1", .final, ⟨[], ""⟩, none, "", none, []⟩

theorem empty_obs_issues :
    (validateObservation structuralOnly emptyObs).length = 3 := by
  decide

/-- A provider that rejects the coding makes the receipt say so. -/
def rejectAll : TerminologyProvider :=
  ⟨"reject-all (test)", fun _ => false⟩

theorem provider_socket_bites :
    glucoseObs.valid rejectAll = false := by
  decide

theorem bundle_count :
    countValid structuralOnly [glucoseObs, badUnitObs, emptyObs] = 1 := by
  decide

end Steward.FHIR
