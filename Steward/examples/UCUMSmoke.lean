/-
  UCUMSmoke — clinical lab & vital-sign smoke suite.

  Fifty common FHIR/UCUM expressions, kernel-checked: each
  parses through Steward.FHIRUCUM.parseClinical, carries the
  declared grain, and round-trips through its semantic
  canonical form (Steward.UCUMCanonical.roundtripCheck).
  Run: lake env lean examples/UCUMSmoke.lean

  The failure list at the end is part of the suite: codes
  outside the declared subset must fail printed (`none`),
  never parse by guess. Adding a code to the subset means
  moving it from the failure list to the fifty, in the open.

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
  ("mL/min", .physical), ("mL/min{1.73_m2}", .physical),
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

/-- 120 mm[Hg] in kPa, exact conventional factor, no rounding. -/
theorem smoke_mmhg_to_kpa :
    (Steward.Measure.convertValue ⟨120, 1⟩ "mm[Hg]" "kPa").getD
        Steward.Measure.Exact.zero
      |>.crossEq ⟨159986864898, 10000000000⟩ := by decide

/-- 37 Cel = 98.6 [degF] exactly (affine, in Measure). -/
theorem smoke_cel_to_degf :
    (Steward.Measure.convertValue ⟨37, 1⟩ "Cel" "[degF]").getD
        Steward.Measure.Exact.zero
      |>.crossEq ⟨493, 5⟩ := by decide

/-! ## Printed failures: outside the declared subset

Each of these is a real clinical spelling the subset does not
yet carry. They fail as `none` — the honest state — until a
declared table/prefix/grammar extension moves them, in the
open, into the fifty. -/

def failureCodes : List String := [
  "U/L",              -- enzyme unit U not in declared table
  "mEq/L",            -- Eq not in declared table
  "osmol/kg",         -- osm not in declared table
  "fL",               -- femto prefix f not in declared prefixes
  "mL/(min.1.73_m2)", -- parenthesised term outside grammar
  "ug/(kg.min)",      -- parenthesised term; use ug.kg-1.min-1
  "[IU]/L"            -- arbitrary unit fenced: stands alone only
]

theorem smoke_failures_printed :
    failureCodes.all (fun c => (parseClinical c).isNone) = true := by
  decide

/-- [IU] standing alone does parse — fenced, receipted, never
    converted. The fence is on combination, not existence. -/
theorem smoke_iu_stands_alone :
    (parseClinical "[IU]").isSome = true ∧
    (canonicalForm "[IU]") = some "[IU]" := by
  constructor <;> decide

#eval smokeCodes.length
#eval failureCodes.length
#eval canonicalForm "mL/min{1.73_m2}"
