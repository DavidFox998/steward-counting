/-
  UCUMSmoke — clinical lab & vital-sign smoke suite.

  Fifty common FHIR/UCUM expressions, kernel-checked: each
  parses through Steward.FHIRUCUM.parseClinical, carries the
  declared grain, and round-trips through its semantic
  canonical form (Steward.UCUMCanonical.roundtripCheck).
  Run: lake env lean examples/UCUMSmoke.lean

  The failure list at the end is part of the suite: codes
  outside the declared subset must fail printed (`none`),
  never parse by guess. The seven spellings printed as failures
  on 2026-12-21 were inspected and moved, in the open, into
  `expandedCodes` below under declared rules and fences; the
  failure list now holds malformed/outside spellings instead.

  No terminology bundled; codes are unit expressions only.
  Verification, not clinical guidance. No axiom, no sorry.
-/
import Steward

open Steward.FHIRUCUM (parseClinical ClinicalGrain)
open Steward.UCUMCanonical (roundtripCheck canonicalForm)

/-- One smoke entry: code and its declared grain. -/
def smokeCheck (entry : String × ClinicalGrain) : Bool :=
  match parseClinical entry.1 with
  | some u => u.grain = entry.2 && roundtripCheck entry.1
  | none => false

/-- Electrolytes and chemistry concentrations. -/
def chemCodes : List (String × ClinicalGrain) := [
  ("mmol/L", .physical), ("umol/L", .physical),
  ("nmol/L", .physical), ("mg/dL", .physical),
  ("g/dL", .physical), ("g/L", .physical),
  ("mg/L", .physical), ("ug/L", .physical),
  ("ng/mL", .physical), ("mmol/mol", .physical)
]

/-- Blood gas, pressure, and vitals. {beats} is a grain;
    plain /min is not the same unit and never joins it. -/
def vitalsCodes : List (String × ClinicalGrain) := [
  ("mm[Hg]", .physical), ("kPa", .physical),
  ("1{beats}/min", .beats), ("/min", .physical),
  ("Cel", .physical), ("[degF]", .physical),
  ("[pH]", .physical), ("Hz", .physical)
]

/-- Hematology: counted cells carry the cells grain;
    unannotated counts are plain concentrations, distinct. -/
def hemeCodes : List (String × ClinicalGrain) := [
  ("10*3{cells}/uL", .cells), ("10*6{cells}/uL", .cells),
  ("10*9/L", .physical), ("10*12/L", .physical),
  ("L/L", .physical), ("pg", .physical), ("%", .physical)
]

/-- Renal and fluids. Body-surface-area normalisation rides
    as the declared annotation {1.73_m2}; the parenthesised
    spelling is outside the subset (failure list below). -/
def renalCodes : List (String × ClinicalGrain) := [
  ("mL/min", .physical), ("mL/min{1.73_m2}", .counted "1.73_m2"),
  ("L/d", .physical), ("mL/h", .physical),
  ("L/min", .physical), ("mol/kg", .physical),
  ("mg/kg", .physical)
]

/-- Body measures and mass forms. -/
def bodyCodes : List (String × ClinicalGrain) := [
  ("kg", .physical), ("g", .physical), ("mg", .physical),
  ("ug", .physical), ("cm", .physical), ("m", .physical),
  ("kg/m2", .physical), ("m2", .physical),
  ("[in_i]", .physical), ("[lb_av]", .physical)
]

/-- Time and volume bases the rates above stand on. -/
def baseCodes : List (String × ClinicalGrain) := [
  ("s", .physical), ("min", .physical), ("h", .physical),
  ("d", .physical), ("L", .physical), ("mL", .physical),
  ("dL", .physical), ("uL", .physical)
]

def smokeCodes : List (String × ClinicalGrain) :=
  chemCodes ++ vitalsCodes ++ hemeCodes ++ renalCodes
    ++ bodyCodes ++ baseCodes

theorem smoke_count : smokeCodes.length = 50 := by decide

theorem smoke_chem : chemCodes.all smokeCheck = true := by decide
theorem smoke_vitals : vitalsCodes.all smokeCheck = true := by decide
theorem smoke_heme : hemeCodes.all smokeCheck = true := by decide
theorem smoke_renal : renalCodes.all smokeCheck = true := by decide
theorem smoke_body : bodyCodes.all smokeCheck = true := by decide
theorem smoke_base : baseCodes.all smokeCheck = true := by decide

/-! ## Conversion spot-checks (exact, kernel-decided) -/

/-- 5 mmol/L = 5000 umol/L through the grain-checked bridge. -/
theorem smoke_mmol_to_umol :
    (((Steward.DosingMath.typedOf ⟨5, 1⟩ "mmol/L").bind
      (fun t => Steward.DosingMath.convertToCode t "umol/L")).map
      (fun t => t.2.value)).getD Steward.Measure.Exact.zero
      |>.crossEq ⟨5000, 1⟩ := by decide

/-- 120 mm[Hg] in kPa at the essence factor (ruling C
    family), no rounding; exact physical value carried
    beside in Measure. -/
theorem smoke_mmhg_to_kpa :
    (Steward.Measure.convertValue ⟨120, 1⟩ "mm[Hg]" "kPa").getD
        Steward.Measure.Exact.zero
      |>.crossEq ⟨1599864, 100000⟩ := by decide

/-- 37 Cel = 98.6 [degF] exactly (affine, in Measure). -/
theorem smoke_cel_to_degf :
    (Steward.Measure.convertValue ⟨37, 1⟩ "Cel" "[degF]").getD
        Steward.Measure.Exact.zero
      |>.crossEq ⟨493, 5⟩ := by decide

/-! ## Subset expansion (2026-12-21): the seven, inspected

Each spelling that used to print as a failure, now under a
declared rule: U and fL linear; mEq/L and osmol/kg quantity-
kind fenced (convert only within family, never to mol);
ug/(kg.min) parenthesised grouping; [IU]/L compounded
arbitrary (parses, never converts); mL/(min.1.73_m2) through
the bridge's declared BSA annotation repair. -/

def expandedCodes : List (String × ClinicalGrain) := [
  ("U/L", .physical), ("mEq/L", .physical),
  ("osmol/kg", .physical), ("fL", .physical),
  ("ug/(kg.min)", .physical), ("[IU]/L", .physical),
  ("mL/(min.1.73_m2)", .counted "1.73_m2")
]

theorem smoke_expanded_count : expandedCodes.length = 7 := by decide
theorem smoke_expanded : expandedCodes.all smokeCheck = true := by
  decide

/-- The fences travel with the expansion: equivalents do not
    become plain amount, arbitrary compounds do not convert. -/
theorem smoke_expansion_fences :
    Steward.Measure.convertValue ⟨1, 1⟩ "mEq/L" "mmol/L" = none ∧
    Steward.Measure.convertValue ⟨1, 1⟩ "osmol/kg" "mol/kg" = none ∧
    Steward.Measure.convertValue ⟨1, 1⟩ "[IU]/L" "[IU]/mL" = none := by
  refine ⟨by decide, by decide, by decide⟩

/-! ## Printed failures: still outside, still `none`

Malformed grouping, affine/logarithmic compounds, exponent-zero
fence erasure, and unknown codes fail printed — the honest
boundary after the expansion. (Doubled arbitrary units such as
`[IU]/[IU]` compound since the 2026-12-21 compound-gap fix:
receipted, arbitrary-fenced, never converted.) -/

def failureCodes : List String := [
  "furlong",          -- unknown code, not in declared table
  "ug/(kg.min",       -- unbalanced parenthesis
  "ug/()",            -- empty group
  "Cel/min",          -- affine units stand alone only
  "[pH]/L",           -- logarithmic units stand alone only
  "[IU]0"            -- exponent 0 would erase the fence
]

theorem smoke_failures_printed :
    failureCodes.all (fun c => (parseClinical c).isNone) = true := by
  decide

/-- [IU] standing alone parses, and now compounds too — fenced
    either way, receipted, never converted. -/
theorem smoke_iu_stands_alone :
    (parseClinical "[IU]").isSome = true ∧
    (canonicalForm "[IU]") = some "[IU]" ∧
    (parseClinical "[IU]/L").isSome = true := by
  refine ⟨by decide, by decide, by decide⟩

#eval smokeCodes.length
#eval expandedCodes.length
#eval failureCodes.length
#eval canonicalForm "mL/(min.1.73_m2)"
