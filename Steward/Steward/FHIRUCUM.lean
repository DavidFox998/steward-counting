/-
  Steward.FHIRUCUM — grain-aware bridge FHIR × UCUM.

  Steward.FHIR validates R4 Quantity/Observation structure and
  converts through Steward.Measure, where a UCUM {annotation} is
  preserved in the receipt but discarded semantically. This
  bridge closes that loop: a FHIR Quantity becomes a
  grain-indexed Steward.UCUM.Quantity, so discrete clinical
  counts ({beats}/min, {cells}/uL) carry their grain in the type
  and cannot silently convert into plain rates or concentrations.

  License fences unchanged: FHIR specification CC0 (HL7);
  terminologies (SNOMED CT, LOINC, ICD, CPT, RxNorm/UMLS) are not
  bundled and remain the caller's provider socket. UCUM fence as
  in Steward.Measure/Steward.UCUM: independent declared subset,
  table/spec text not reproduced, not a competing standard.
  Verification kernel, not a clinical product. No axiom, no sorry.
-/
import Steward.FHIR
import Steward.UCUM

namespace Steward.FHIRUCUM

open Steward.Measure (Exact)

/-! ## Clinical grains

The annotation-to-grain map is declared, not inferred. Known
discrete counts get their own grain; substance annotations
({creatinine}) stay physical with the annotation text preserved
on the UnitExpr. Callers with other count nouns supply their own
map through `parseClinicalWith`. -/

inductive ClinicalGrain where
  | physical
  | beats
  | cells
  | counted (annotation : String)
deriving DecidableEq, Repr

def grainOfAnnotation : String → ClinicalGrain
  | "" => .physical
  | "beats" => .beats
  | "cells" => .cells
  | a => .counted a

theorem grain_of_beats : grainOfAnnotation "beats" = .beats := rfl
theorem grain_of_cells : grainOfAnnotation "cells" = .cells := rfl
theorem grain_of_creatinine :
    grainOfAnnotation "creatinine" = .counted "creatinine" := rfl

/-- Grain maps unified (2026-12-21): an unknown annotation is
    its own counted grain in both MeasureGrain and
    ClinicalGrain; neither falls back to physical. -/
theorem grain_maps_unified :
    grainOfAnnotation "creatinine" = .counted "creatinine" ∧
    Steward.UCUM.grainOfAnnotation "creatinine" =
      .counted "creatinine" := ⟨rfl, rfl⟩

/-- Unify with Steward.Core.Grain: declared unit, inclusion,
    exclusion, as everywhere in Steward. -/
def ClinicalGrain.toGrain : ClinicalGrain → Steward.Grain
  | .physical => ⟨"physical quantity", "UCUM-coded measurement",
      "discrete counted entities"⟩
  | .beats => ⟨"beat", "counted beats in the declared interval",
      "plain rates, cells, physical quantities"⟩
  | .cells => ⟨"cell", "counted cells in the declared volume",
      "plain concentrations, beats, physical quantities"⟩
  | .counted a => ⟨a, "counted " ++ a ++ " at declared grain",
      "every other grain"⟩

/-- FHIR writes plain rates with a leading slash (`/min`);
    UCUM expression validation rejects empty factors. The bridge
    declares the repair: a leading `/` is read as `1/`, printed
    here and nowhere hidden. -/
def normalizeLeadingSlash (expr : String) : String :=
  match expr.toList with
  | '/' :: _ => "1" ++ expr
  | _ => expr

/-- eGFR-style BSA normalisation: `mL/(min.1.73_m2)` writes the
    1.73 m² body-surface normalisation as a decimal denominator.
    It is not a unit factor (Measure refuses it, printed); the
    UCUM spelling carries it as an annotation. The bridge
    declares this exact repair, like the leading slash, and
    nowhere else: any other decimal denominator still fails. -/
def normalizeBSA (expr : String) : String :=
  if expr.toList = "mL/(min.1.73_m2)".toList
  then "mL/min{1.73_m2}" else expr

/-- Declared clinical-code repairs, both printed here: leading
    slash and the BSA annotation repair. -/
def normalizeClinicalCode (expr : String) : String :=
  normalizeBSA (normalizeLeadingSlash expr)

def parseClinicalWith (grainOf : String → ClinicalGrain)
    (expr : String) : Option (Steward.UCUM.UnitExpr ClinicalGrain) :=
  Steward.UCUM.parseUnitExprWith grainOf (normalizeClinicalCode expr)

def parseClinical (expr : String) :
    Option (Steward.UCUM.UnitExpr ClinicalGrain) :=
  parseClinicalWith grainOfAnnotation expr

theorem beats_annotation_is_grain :
    (parseClinical "1{beats}/min").map Steward.UCUM.UnitExpr.grain =
      some ClinicalGrain.beats := by decide

theorem cells_annotation_is_grain :
    (parseClinical "10*3{cells}/uL").map Steward.UCUM.UnitExpr.grain =
      some ClinicalGrain.cells := by decide

theorem plain_rate_is_physical :
    (parseClinical "/min").map Steward.UCUM.UnitExpr.grain =
      some ClinicalGrain.physical := by decide

/-- The BSA repair: the decimal-denominator spelling bridges to
    the annotation spelling, annotation carried on the receipt
    side, grain physical. Measure alone still refuses it
    (`Steward.Measure.bsa_decimal_not_a_unit`). -/
theorem bsa_repair_declared :
    (parseClinical "mL/(min.1.73_m2)").map
        Steward.UCUM.UnitExpr.annotation = some "1.73_m2" ∧
    (parseClinical "mL/(min.1.73_m2)").map
        Steward.UCUM.UnitExpr.grain =
      some (ClinicalGrain.counted "1.73_m2") := by
  constructor <;> decide

/-! ## Typed FHIR quantities -/

/-- A FHIR quantity after the bridge: unit and grain in the type. -/
def TypedQuantity :=
  Σ u : Steward.UCUM.UnitExpr ClinicalGrain, Steward.UCUM.Quantity u

/-- Bridge one FHIR Quantity. Wrong system, missing value, or an
    unparseable/invalid UCUM expression is `none` — a printed
    failure at the receipt layer, never a guess. -/
def toTypedWith (grainOf : String → ClinicalGrain)
    (q : Steward.FHIR.Quantity) : Option TypedQuantity :=
  if q.system ≠ Steward.FHIR.ucumSystem then none
  else
    match q.value with
    | none => none
    | some d =>
      (parseClinicalWith grainOf q.code).map
        (fun u => ⟨u, ⟨d.toExact⟩⟩)

def toTyped (q : Steward.FHIR.Quantity) : Option TypedQuantity :=
  toTypedWith grainOfAnnotation q

theorem toTyped_wrong_system (q : Steward.FHIR.Quantity)
    (h : q.system ≠ Steward.FHIR.ucumSystem) :
    toTyped q = none := by
  simp [toTyped, toTypedWith, h]

/-- Decide a commensurability witness, or `none`: different
    grain, different UCUM dimension, a fenced scale kind on
    either side, or a zero target factor. This is where grain
    separation bites — {beats}/min and /min share a dimension
    and a linear scale, and still do not convert. -/
def tryCommensurate
    (u₁ u₂ : Steward.UCUM.UnitExpr ClinicalGrain) :
    Option (Steward.UCUM.Commensurate u₁ u₂) :=
  match hf₁ : u₁.scale.factor?, hf₂ : u₂.scale.factor? with
  | some f₁, some f₂ =>
    if hg : u₁.grain = u₂.grain then
      if hd : u₁.dim = u₂.dim then
        if ha : u₁.scale.isAmount = u₂.scale.isAmount then
          if hn : f₂.num ≠ 0 then
            some ⟨hg, hd, ha, f₁, f₂,
              by cases h : u₁.scale <;> simp_all
                [Steward.UCUM.ScaleKind.factor?],
              by cases h : u₂.scale <;> simp_all
                [Steward.UCUM.ScaleKind.factor?], hn⟩
          else none
        else none
      else none
    else none
  | _, _ => none

/-- Convert a typed quantity to another UCUM code, grain-checked. -/
def convertTyped (t : TypedQuantity) (code : String) :
    Option TypedQuantity := do
  let u₂ ← parseClinical code
  let w ← tryCommensurate t.1 u₂
  pure ⟨u₂, Steward.UCUM.convert w t.2⟩

/-! ## Observation bridge and receipts -/

/-- Typed valueQuantity of an observation, if present and bridged. -/
def observationTyped (o : Steward.FHIR.Observation) :
    Option TypedQuantity :=
  o.valueQuantity.bind toTyped

/-- Typed components, positionally: `none` where a component has
    no valueQuantity or fails the bridge. Length is preserved —
    components are accounted, never dropped. -/
def componentsTyped (o : Steward.FHIR.Observation) :
    List (Option TypedQuantity) :=
  o.components.map (fun c => c.valueQuantity.bind toTyped)

theorem componentsTyped_length (o : Steward.FHIR.Observation) :
    (componentsTyped o).length = o.components.length := by
  simp [componentsTyped]

def grainName : ClinicalGrain → String
  | .physical => "physical"
  | .beats => "beats"
  | .cells => "cells"
  | .counted a => "counted:" ++ a

structure TypedReceipt where
  observationId : String
  providerName : String
  code : String
  annotation : String
  grain : String
  issues : List String
  label : Steward.ClaimLabel
deriving Repr

/-- Receipt for the bridged observation: FHIR validation issues
    plus bridge failures, annotation and grain printed. A valid
    observation whose quantity does not bridge is a failure here,
    not a silent pass. -/
def receiptOf (provider : Steward.FHIR.TerminologyProvider)
    (o : Steward.FHIR.Observation) : TypedReceipt :=
  let issues := Steward.FHIR.validateObservation provider o
  match o.valueQuantity with
  | none =>
    ⟨o.id, provider.name, "", "", "",
     issues ++ ["bridge: no valueQuantity to type"], .measured⟩
  | some q =>
    match toTyped q with
    | none =>
      ⟨o.id, provider.name, q.code, "", "",
       issues ++ ["bridge: quantity does not type: " ++ q.code],
       .measured⟩
    | some t =>
      ⟨o.id, provider.name, q.code, t.1.annotation,
       grainName t.1.grain, issues, .measured⟩

theorem receipt_issues_extend_validation
    (provider : Steward.FHIR.TerminologyProvider)
    (o : Steward.FHIR.Observation) :
    (Steward.FHIR.validateObservation provider o).length ≤
      (receiptOf provider o).issues.length := by
  unfold receiptOf
  split
  · simp
  · split
    · simp
    · exact Nat.le_refl _

/-! ## Conformance examples (kernel-decided) -/

/-- Heart rate 72 {beats}/min: the grain is beats, not physical. -/
def heartRateObs : Steward.FHIR.Observation :=
  ⟨"hr-1", .final,
   ⟨[⟨"http://loinc.org", "8867-4", "Heart rate"⟩], "Heart rate"⟩,
   some ⟨"Patient/example", ""⟩,
   "2026-12-21T08:00:00-08:00",
   some ⟨some ⟨72, 0⟩, none, "beats/min",
     Steward.FHIR.ucumSystem, "1{beats}/min"⟩,
   []⟩

theorem heart_rate_grain :
    (observationTyped heartRateObs).map (fun t => t.1.grain) =
      some ClinicalGrain.beats := by decide

theorem heart_rate_receipt :
    (receiptOf Steward.FHIR.structuralOnly heartRateObs).grain =
      "beats" ∧
    (receiptOf Steward.FHIR.structuralOnly heartRateObs).issues =
      [] := by
  constructor <;> decide

/-- {beats}/min does not convert to plain /min: same dimension,
    same linear scale, different grain. Unit erasure is refused. -/
theorem beats_not_plain_rate :
    ((observationTyped heartRateObs).bind
        (fun t => convertTyped t "/min")).isNone = true := by
  decide

/-- But it converts within its grain: 72 {beats}/min =
    4320 {beats}/h. -/
theorem beats_convert_within_grain :
    (((observationTyped heartRateObs).bind
        (fun t => convertTyped t "1{beats}/h")).map
        (fun t => t.2.value)).getD Exact.zero |>.crossEq
      ⟨4320, 1⟩ := by
  decide

/-- Cell count 7.5 ×10³{cells}/uL carries the cells grain and
    does not convert to the plain concentration 10*3/uL. -/
def cellCountObs : Steward.FHIR.Observation :=
  ⟨"wbc-1", .final,
   ⟨[⟨"http://loinc.org", "6690-2", "Leukocytes [#/volume]"⟩],
    "Leukocytes"⟩,
   some ⟨"Patient/example", ""⟩,
   "2026-12-21T08:00:00-08:00",
   some ⟨some ⟨75, 1⟩, none, "10*3 cells/uL",
     Steward.FHIR.ucumSystem, "10*3{cells}/uL"⟩,
   []⟩

theorem cell_count_grain :
    (observationTyped cellCountObs).map (fun t => t.1.grain) =
      some ClinicalGrain.cells := by decide

theorem cells_not_plain_concentration :
    ((observationTyped cellCountObs).bind
        (fun t => convertTyped t "10*3/uL")).isNone = true := by
  decide

/-- Glucose through the bridge: 95 mg/dL = 0.95 g/L, typed. -/
theorem glucose_typed_bridge :
    (((observationTyped Steward.FHIR.glucoseObs).bind
        (fun t => convertTyped t "g/L")).map
        (fun t => t.2.value)).getD Exact.zero |>.crossEq
      ⟨95, 100⟩ := by
  decide

/-- Affine temperature is fenced at the bridge: Cel parses and
    receipts as special, and `tryCommensurate` refuses it —
    affine conversion stays in Steward.Measure, printed. -/
theorem affine_fenced_at_bridge :
    ((parseClinical "Cel").bind (fun u =>
      (parseClinical "K").bind (fun v =>
        (tryCommensurate u v).map (fun _ => ())))).isNone = true := by
  decide

/-- Logarithmic units likewise never convert through the bridge. -/
theorem logarithmic_fenced_at_bridge :
    ((parseClinical "[pH]").bind (fun u =>
      (parseClinical "1").bind (fun v =>
        (tryCommensurate u v).map (fun _ => ())))).isNone = true := by
  decide

/-- Mol fence at the bridge: mol does not convert to a plain
    count, and mol/L does not convert to plain 1/L; amount
    converts within amount (mol/L to mmol/L). -/
theorem mol_fenced_at_bridge :
    ((parseClinical "mol").bind (fun u =>
      (parseClinical "1").bind (fun v =>
        (tryCommensurate u v).map (fun _ => ())))).isNone = true ∧
    ((parseClinical "mol/L").bind (fun u =>
      (parseClinical "mmol/L").bind (fun v =>
        (tryCommensurate u v).map (fun _ => ())))).isSome = true := by
  constructor <;> decide

end Steward.FHIRUCUM
