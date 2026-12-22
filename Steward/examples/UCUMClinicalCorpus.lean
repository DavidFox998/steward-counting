/-
  UCUMClinicalCorpus — clinical real-world corpus denominator
  measurement (2026-12-22).

  Declared grain, stated before counting: the denominator is
  N = 187 distinct expression strings in the lists below,
  compiled from clinical UCUM expressions as seen in
  FHIR/LOINC-style laboratory, vitals, renal, dosing, and
  blood-gas usage. One corpus member = one distinct string;
  duplicates are excluded by construction and the distinct
  count is kernel-decided (`corpus_distinct`). The corpus is
  a superset of the UCUMSmoke suite (50 + 7): 130 of the 187
  strings are new beyond that suite.

  Groups (denominators are the list lengths):
    chemistryCodes      36  chemistry/electrolytes/enzymes
    hematologyCodes     24  hematology/coagulation
    vitalsCodes         27  vitals/anthropometrics/time
    renalCodes          25  renal/fluids/urine
    dosingCodes         28  dosing/infusion
    bloodGasCodes       15  blood gas/respiratory/cardiac
    microOtherCodes     18  microbiology/other clinical
    hardSpellingCodes   14  hard feed spellings (declared)
  The first seven groups (173 strings) are the clinical
  corpus proper; the hard-spelling group is declared inside
  the denominator and reported separately, never silently
  dropped to raise the rate, and never silently merged to
  lower it.

  Per expression, measured (Measured, not Proved — a counted
  run of the parser over this declared corpus):
    parse        Steward.Measure.parseUnit succeeds
    pure         Steward.UCUMCanonical.canonicalFormPure
                 succeeds (pure UCUM: validExpr + parseUnit +
                 canonicalOfParsed, no FHIR spelling repairs)
    pureIdem     canonicalFormPure of the canonical form is
                 the canonical form itself
    convertSelf  Steward.Measure.convert of 1·u to u itself
                 succeeds (fenced kinds refuse by design;
                 that refusal is counted and named, not hidden)
    fenced       parsed kind is not linear, classified by
                 kind: affine / logarithmic / arbitrary /
                 equivalent / special
  Failure names are accumulated in the same single pass, so
  each group theorem below kernel-decides its counts and its
  failure lists together. Whole-corpus and clinical-subtotal
  counts are derived from the group theorems by rewriting —
  the corpus is measured once, in the kernel, per group.

  Limits, printed: this is a declared corpus, not a frequency
  sample — expressions are counted once each, not weighted
  by how often any laboratory reports them, so no rate here
  is a rate over clinical traffic. No terminology is bundled:
  expressions only, no LOINC table, no analyte names, no
  reference ranges. Parse success is not clinical
  correctness (see K/uL in the hard group). Verification
  kernel, not clinical guidance. No axiom, no sorry.

  Run: lake env lean examples/UCUMClinicalCorpus.lean
  (from Steward/; the per-group `decide` theorems are the
  cost — canonicalFormPure in the kernel — about five
  minutes.)
  Study: docs/UCUM-CLINICAL-CORPUS-2026-12-22.md
-/
import Steward.Measure
import Steward.UCUMCanonical

open Steward.Measure (Exact parseUnit convert)
open Steward.UCUMCanonical (canonicalFormPure)

namespace UCUMClinicalCorpus

/-! ## The declared corpus -/

/-- Chemistry, electrolytes, enzymes, immunoassay (36).
    Concentrations as reported for electrolytes, metabolites,
    enzymes (U/L, kU/L), and immunoassays ([IU]/L family,
    [arb'U] arbitrary units). mEq/L and osmol/kg are
    quantity-kind fenced (equivalent), never plain amount. -/
def chemistryCodes : List String := [
  "mmol/L", "umol/L", "nmol/L", "pmol/L", "mol/L", "mmol/kg", "mg/dL",
  "g/dL", "g/L", "mg/L", "ug/L", "ng/mL", "ng/L", "pg/mL", "ug/dL",
  "ng/dL", "mg/mL", "ug/mL", "mmol/mol", "umol/mol", "mEq/L", "Eq/L",
  "osmol/kg", "mosm/kg", "mosm/L", "U/L", "kU/L", "U/mL", "[IU]/L",
  "[IU]/mL", "m[IU]/L", "u[IU]/mL", "k[IU]/L", "[arb'U]/mL", "[arb'U]/L",
  "%"
]

/-- Hematology and coagulation (24).
    Cell counts in both spellings (10*3/uL plain concentration
    and 10*3{cells}/uL counted grain), indices (fL, pg),
    ESR (mm/h), PT (s), INR as annotation and as plain 1,
    D-dimer FEU/DDU annotations, urinalysis fields (/[HPF]). -/
def hematologyCodes : List String := [
  "10*3/uL", "10*6/uL", "10*9/L", "10*12/L", "10*3{cells}/uL",
  "10*6{cells}/uL", "10*9{cells}/L", "{cells}/uL", "fL", "pg", "L/L",
  "mm/h", "s", "{INR}", "1", "mg/L{FEU}", "ug/mL{FEU}", "ng/mL{DDU}",
  "/uL", "10*6/mL", "{RBC}/uL", "{WBC}/uL", "/[HPF]", "{cells}/[HPF]"
]

/-- Vitals, anthropometrics, and time bases (27).
    mm[Hg] and kPa pressures, {beats}/min and {breaths}/min
    counted rates beside plain /min (distinct grains, never
    merged), affine Cel/[degF] beside linear K, customary
    [in_i]/[ft_i]/[lb_av]/[oz_av], kg/m2, cm[H2O]/mm[H2O]. -/
def vitalsCodes : List String := [
  "mm[Hg]", "kPa", "Pa", "{beats}/min", "1{beats}/min", "/min",
  "{breaths}/min", "Cel", "[degF]", "K", "kg", "g", "cm", "m", "mm",
  "[in_i]", "[ft_i]", "[lb_av]", "[oz_av]", "kg/m2", "m2", "cm[H2O]",
  "mm[H2O]", "{score}", "min", "h", "d"
]

/-- Renal, fluids, and urine (25).
    eGFR spellings side by side: mL/min{1.73_m2} and
    mL/min/{1.73_m2} (annotation) against the decimal-
    denominator mL/(min.1.73_m2), which the pure parser
    refuses and only the declared FHIR bridge repair
    (Steward.FHIRUCUM.normalizeBSA) admits — kept in the
    corpus, printed as a failure below, not repaired here.
    Albumin/creatinine ratios, timed urine mg/(24.h),
    urine output mL/kg/h. -/
def renalCodes : List String := [
  "mL/min", "mL/min{1.73_m2}", "mL/min/{1.73_m2}", "mL/(min.1.73_m2)",
  "L/d", "mL/h", "L/h", "mL/d", "L", "mL", "dL", "uL", "mg/g{creatinine}",
  "mg/mmol", "ug/mg", "ug/min", "mg/d", "g/d", "mmol/d", "mEq/d",
  "mL/kg/h", "mL/kg/d", "mg/(24.h)", "mmol/(24.h)", "mol/kg"
]

/-- Dosing and infusion (28).
    Weight- and surface-area-normalised dosing (mg/kg/d,
    ug/kg/min, mg/m2/d), infusion rates ([IU]/h insulin,
    mEq/h potassium), parenthesised denominators
    (ug/(kg.min), mg/(kg.d)), counted dose forms ({tablet},
    mg/{dose}), heparin [USP'U]/mL arbitrary-fenced. -/
def dosingCodes : List String := [
  "mg/kg/d", "mg/kg", "ug/kg/min", "ug/kg/h", "mg/kg/h", "mg/h",
  "mg/{dose}", "mg/min", "ug/h", "mEq/h", "[IU]/h", "[IU]/d", "[IU]/kg",
  "mg/(kg.d)", "ug/(kg.min)", "ng/kg/min", "mmol/kg/h", "mEq/kg/d",
  "mg/m2", "mg/m2/d", "g/m2", "mg/kg/min", "ug/kg", "ng/kg", "{tablet}",
  "[USP'U]/mL", "mg", "ug"
]

/-- Blood gas, respiratory, and cardiac (15).
    [pH] logarithmic-fenced, O2 content mL/dL, flows and
    indices (L/min, L/m2/min, mL/{beat}), vascular resistance
    in three spellings (dyn.s/cm5, [wood'U], mm[Hg].min/L),
    airway resistance/compliance compounds. -/
def bloodGasCodes : List String := [
  "[pH]", "mL/dL", "L/min", "L/s", "mL/{beat}", "mL/m2", "L/m2/min",
  "mL/kg/min", "mL/(kg.min)", "L/(min.m2)", "dyn.s/cm5", "[wood'U]",
  "mm[Hg].min/L", "cm[H2O]/(L/s)", "mL/cm[H2O]"
]

/-- Microbiology and other clinical (18).
    Viral load {copies}/mL, colony counts as annotation
    {CFU}/mL beside arbitrary [CFU]/mL, antiphospholipid
    [GPL'U]/mL, radiation dose/activity equivalents
    (Gy/Sv/Bq families), [diop], ECG mV/ms/Hz, audiology dB
    logarithmic-fenced, breath [ppm]. -/
def microOtherCodes : List String := [
  "{copies}/mL", "{CFU}/mL", "[CFU]/mL", "{cells}/mL", "/mL", "[GPL'U]/mL",
  "mGy", "Gy", "mSv", "Sv", "MBq", "mCi", "[diop]", "mV", "ms", "Hz", "dB",
  "[ppm]"
]

/-- Hard feed spellings (declared, in denominator) (14).
    Spellings as they arrive in real feeds that are not
    strict UCUM: mmHg, IU/L, mIU/L, mcg/kg/min, cells/uL,
    units/L, bpm, mOsm/kg, and the non-ASCII µg/L. They are
    declared members of the denominator, measured by the
    same rules, and reported as their own group so the
    clinical-group rate stays readable. Five of the fourteen
    parse anyway (mg/dl, mmol/l via the l alias; 10^3/uL via
    the 10^ atom; mg/24h as a coefficient; K/uL as kelvin
    per microlitre — a parse success that does not mean
    thousand cells, printed as a warning, not a pass to
    celebrate). -/
def hardSpellingCodes : List String := [
  "mmHg", "IU/L", "mIU/L", "mcg/kg/min", "mg/dl", "mmol/l", "cells/uL",
  "10^3/uL", "K/uL", "units/L", "bpm", "mOsm/kg", "µg/L", "mg/24h"
]

/-- The clinical corpus proper: the first seven groups. -/
def clinicalCorpus : List String :=
  chemistryCodes ++ hematologyCodes ++ vitalsCodes ++ renalCodes
    ++ dosingCodes ++ bloodGasCodes ++ microOtherCodes

/-- The full declared denominator, hard spellings included. -/
def corpus : List String := clinicalCorpus ++ hardSpellingCodes

/-! ## Measurement

One pass per expression. `canonicalFormPure` is measured as
the public pure entry point (its own validExpr + parseUnit),
not shortcut through the `parseUnit` result beside it; the
two parses are the measurement, not an inefficiency to
optimise away. -/

/-- Counts and failure names for one group, accumulated in a
    single fold so a group theorem decides both together. -/
structure Counts where
  total : Nat := 0
  parsed : Nat := 0
  pure : Nat := 0
  pureIdem : Nat := 0
  convertSelf : Nat := 0
  linear : Nat := 0
  affine : Nat := 0
  logarithmic : Nat := 0
  arbitrary : Nat := 0
  equivalent : Nat := 0
  special : Nat := 0
  /-- Parsed with a non-linear kind: the fenced total. -/
  fenced : Nat := 0
  parseFailures : List String := []
  pureFailures : List String := []
  pureIdemFailures : List String := []
  convertSelfFailures : List String := []
deriving Repr, DecidableEq

def bump (b : Bool) (n : Nat) : Nat := if b then n + 1 else n

def measureOne (c : Counts) (e : String) : Counts :=
  let c := { c with total := c.total + 1 }
  let c := match canonicalFormPure e with
    | some canon =>
      if canonicalFormPure canon == some canon then
        { c with pure := c.pure + 1, pureIdem := c.pureIdem + 1 }
      else
        { c with pure := c.pure + 1,
                 pureIdemFailures := c.pureIdemFailures ++ [e] }
    | none => { c with pureFailures := c.pureFailures ++ [e] }
  match parseUnit e with
  | none => { c with parseFailures := c.parseFailures ++ [e] }
  | some u =>
    let selfOk := (convert ⟨Exact.one, u⟩ u).isSome
    { c with parsed := c.parsed + 1,
             convertSelf := bump selfOk c.convertSelf,
             convertSelfFailures :=
               if selfOk then c.convertSelfFailures
               else c.convertSelfFailures ++ [e],
             linear := bump (u.kind == .linear) c.linear,
             affine := bump (u.kind == .affine) c.affine,
             logarithmic :=
               bump (u.kind == .logarithmic) c.logarithmic,
             arbitrary := bump (u.kind == .arbitrary) c.arbitrary,
             equivalent :=
               bump (u.kind == .equivalent) c.equivalent,
             special := bump (u.kind == .special) c.special,
             fenced := bump (u.kind != .linear) c.fenced }

def measureCorpus (xs : List String) : Counts :=
  xs.foldl measureOne {}

def addCounts (a b : Counts) : Counts :=
  { total := a.total + b.total,
    parsed := a.parsed + b.parsed,
    pure := a.pure + b.pure,
    pureIdem := a.pureIdem + b.pureIdem,
    convertSelf := a.convertSelf + b.convertSelf,
    linear := a.linear + b.linear,
    affine := a.affine + b.affine,
    logarithmic := a.logarithmic + b.logarithmic,
    arbitrary := a.arbitrary + b.arbitrary,
    equivalent := a.equivalent + b.equivalent,
    special := a.special + b.special,
    fenced := a.fenced + b.fenced,
    parseFailures := a.parseFailures ++ b.parseFailures,
    pureFailures := a.pureFailures ++ b.pureFailures,
    pureIdemFailures :=
      a.pureIdemFailures ++ b.pureIdemFailures,
    convertSelfFailures :=
      a.convertSelfFailures ++ b.convertSelfFailures }

/-! ## Denominator, kernel-decided -/

set_option maxRecDepth 10000 in
theorem corpus_count : corpus.length = 187 := by decide

set_option maxRecDepth 10000 in
theorem clinical_count : clinicalCorpus.length = 173 := by decide

set_option maxRecDepth 10000 in
/-- The denominator is distinct strings: deduplication by
    string equality keeps all 187. -/
theorem corpus_distinct :
    (corpus.foldl (fun acc e =>
      if acc.contains e then acc else e :: acc) []).length
      = 187 := by decide

/-! ## Group counts, kernel-decided

Each theorem is one kernel pass over its group: counts and
failure names together. `maxRecDepth` is raised as elsewhere
in the house for `decide` over the unit table; no
`native_decide`. -/

set_option maxRecDepth 10000 in
theorem chemistry_counts :
    measureCorpus chemistryCodes = {
      total := 36, parsed := 36, pure := 36, pureIdem := 36,
      convertSelf := 29, linear := 24, affine := 0, logarithmic := 0,
      arbitrary := 7, equivalent := 5, special := 0, fenced := 12,
      parseFailures := [],
      pureFailures := [],
      pureIdemFailures := [],
      convertSelfFailures :=
        ["[IU]/L", "[IU]/mL", "m[IU]/L", "u[IU]/mL", "k[IU]/L",
          "[arb'U]/mL", "[arb'U]/L"]
    } := by decide

set_option maxRecDepth 10000 in
theorem hematology_counts :
    measureCorpus hematologyCodes = {
      total := 24, parsed := 24, pure := 24, pureIdem := 24,
      convertSelf := 24, linear := 24, affine := 0, logarithmic := 0,
      arbitrary := 0, equivalent := 0, special := 0, fenced := 0,
      parseFailures := [],
      pureFailures := [],
      pureIdemFailures := [],
      convertSelfFailures := []
    } := by decide

set_option maxRecDepth 10000 in
theorem vitals_counts :
    measureCorpus vitalsCodes = {
      total := 27, parsed := 27, pure := 27, pureIdem := 27,
      convertSelf := 27, linear := 25, affine := 2, logarithmic := 0,
      arbitrary := 0, equivalent := 0, special := 0, fenced := 2,
      parseFailures := [],
      pureFailures := [],
      pureIdemFailures := [],
      convertSelfFailures := []
    } := by decide

set_option maxRecDepth 10000 in
theorem renal_counts :
    measureCorpus renalCodes = {
      total := 25, parsed := 24, pure := 24, pureIdem := 24,
      convertSelf := 24, linear := 23, affine := 0, logarithmic := 0,
      arbitrary := 0, equivalent := 1, special := 0, fenced := 1,
      parseFailures :=
        ["mL/(min.1.73_m2)"],
      pureFailures :=
        ["mL/(min.1.73_m2)"],
      pureIdemFailures := [],
      convertSelfFailures := []
    } := by decide

set_option maxRecDepth 10000 in
theorem dosing_counts :
    measureCorpus dosingCodes = {
      total := 28, parsed := 28, pure := 28, pureIdem := 28,
      convertSelf := 24, linear := 22, affine := 0, logarithmic := 0,
      arbitrary := 4, equivalent := 2, special := 0, fenced := 6,
      parseFailures := [],
      pureFailures := [],
      pureIdemFailures := [],
      convertSelfFailures :=
        ["[IU]/h", "[IU]/d", "[IU]/kg", "[USP'U]/mL"]
    } := by decide

set_option maxRecDepth 10000 in
theorem bloodGas_counts :
    measureCorpus bloodGasCodes = {
      total := 15, parsed := 15, pure := 15, pureIdem := 15,
      convertSelf := 14, linear := 14, affine := 0, logarithmic := 1,
      arbitrary := 0, equivalent := 0, special := 0, fenced := 1,
      parseFailures := [],
      pureFailures := [],
      pureIdemFailures := [],
      convertSelfFailures :=
        ["[pH]"]
    } := by decide

set_option maxRecDepth 10000 in
theorem microOther_counts :
    measureCorpus microOtherCodes = {
      total := 18, parsed := 18, pure := 18, pureIdem := 18,
      convertSelf := 15, linear := 9, affine := 0, logarithmic := 1,
      arbitrary := 2, equivalent := 6, special := 0, fenced := 9,
      parseFailures := [],
      pureFailures := [],
      pureIdemFailures := [],
      convertSelfFailures :=
        ["[CFU]/mL", "[GPL'U]/mL", "dB"]
    } := by decide

set_option maxRecDepth 10000 in
theorem hardSpelling_counts :
    measureCorpus hardSpellingCodes = {
      total := 14, parsed := 5, pure := 5, pureIdem := 5, convertSelf := 5,
      linear := 5, affine := 0, logarithmic := 0, arbitrary := 0,
      equivalent := 0, special := 0, fenced := 0,
      parseFailures :=
        ["mmHg", "IU/L", "mIU/L", "mcg/kg/min", "cells/uL", "units/L",
          "bpm", "mOsm/kg", "µg/L"],
      pureFailures :=
        ["mmHg", "IU/L", "mIU/L", "mcg/kg/min", "cells/uL", "units/L",
          "bpm", "mOsm/kg", "µg/L"],
      pureIdemFailures := [],
      convertSelfFailures := []
    } := by decide

/-! ## Subtotal and whole corpus, derived by rewriting

No second kernel pass: the subtotal/whole definitions unfold
to folds over the group measurements, the group theorems
rewrite each measurement to its decided literal, and `decide`
closes over concrete counts only. -/

def clinicalCounts : Counts :=
  [measureCorpus chemistryCodes, measureCorpus hematologyCodes,
   measureCorpus vitalsCodes, measureCorpus renalCodes,
   measureCorpus dosingCodes, measureCorpus bloodGasCodes,
   measureCorpus microOtherCodes].foldl addCounts {}

def corpusCounts : Counts :=
  [measureCorpus chemistryCodes, measureCorpus hematologyCodes,
   measureCorpus vitalsCodes, measureCorpus renalCodes,
   measureCorpus dosingCodes, measureCorpus bloodGasCodes,
   measureCorpus microOtherCodes,
   measureCorpus hardSpellingCodes].foldl addCounts {}

theorem clinical_counts : clinicalCounts = {
      total := 173, parsed := 172, pure := 172, pureIdem := 172,
      convertSelf := 157, linear := 141, affine := 2, logarithmic := 2,
      arbitrary := 13, equivalent := 14, special := 0, fenced := 31,
      parseFailures :=
        ["mL/(min.1.73_m2)"],
      pureFailures :=
        ["mL/(min.1.73_m2)"],
      pureIdemFailures := [],
      convertSelfFailures :=
        ["[IU]/L", "[IU]/mL", "m[IU]/L", "u[IU]/mL", "k[IU]/L",
          "[arb'U]/mL", "[arb'U]/L", "[IU]/h", "[IU]/d", "[IU]/kg",
          "[USP'U]/mL", "[pH]", "[CFU]/mL", "[GPL'U]/mL", "dB"]
    } := by
  unfold clinicalCounts
  rw [chemistry_counts, hematology_counts, vitals_counts,
    renal_counts, dosing_counts, bloodGas_counts,
    microOther_counts]
  decide

theorem corpus_counts : corpusCounts = {
      total := 187, parsed := 177, pure := 177, pureIdem := 177,
      convertSelf := 162, linear := 146, affine := 2, logarithmic := 2,
      arbitrary := 13, equivalent := 14, special := 0, fenced := 31,
      parseFailures :=
        ["mL/(min.1.73_m2)", "mmHg", "IU/L", "mIU/L", "mcg/kg/min",
          "cells/uL", "units/L", "bpm", "mOsm/kg", "µg/L"],
      pureFailures :=
        ["mL/(min.1.73_m2)", "mmHg", "IU/L", "mIU/L", "mcg/kg/min",
          "cells/uL", "units/L", "bpm", "mOsm/kg", "µg/L"],
      pureIdemFailures := [],
      convertSelfFailures :=
        ["[IU]/L", "[IU]/mL", "m[IU]/L", "u[IU]/mL", "k[IU]/L",
          "[arb'U]/mL", "[arb'U]/L", "[IU]/h", "[IU]/d", "[IU]/kg",
          "[USP'U]/mL", "[pH]", "[CFU]/mL", "[GPL'U]/mL", "dB"]
    } := by
  unfold corpusCounts
  rw [chemistry_counts, hematology_counts, vitals_counts,
    renal_counts, dosing_counts, bloodGas_counts,
    microOther_counts, hardSpelling_counts]
  decide

/-! ## Headline readings, derived from the decided counts -/

/-- Clinical corpus proper: 172 of 173 parse and canonicalize
    purely, every canonical form idempotent; the one failure
    is the BSA decimal-denominator spelling, named. -/
theorem clinical_headline :
    clinicalCounts.parsed = 172 ∧ clinicalCounts.pure = 172 ∧
    clinicalCounts.pureIdem = 172 ∧
    clinicalCounts.parseFailures = ["mL/(min.1.73_m2)"] ∧
    clinicalCounts.pureIdemFailures = [] := by
  rw [clinical_counts]; decide

/-- Whole denominator, hard spellings included: 177 of 187
    parse and canonicalize purely, idempotence 177 of 177
    canonical forms, convert-to-self 162 (the 15 refusals are
    the arbitrary/logarithmic fences, named below), fenced
    classification 31 of 177 parsed. -/
theorem corpus_headline :
    corpusCounts.parsed = 177 ∧ corpusCounts.pure = 177 ∧
    corpusCounts.pureIdem = 177 ∧
    corpusCounts.convertSelf = 162 ∧
    corpusCounts.fenced = 31 ∧
    corpusCounts.pureIdemFailures = [] := by
  rw [corpus_counts]; decide

/-- Convert-to-self refusals are exactly the arbitrary and
    logarithmic members: 13 + 2 = 15, every one named in
    `corpus_counts`. Affine and equivalent members convert
    to themselves (2 + 14); they fence against other kinds,
    not against themselves. -/
theorem convert_refusals_are_the_fences :
    corpusCounts.convertSelfFailures.length =
      corpusCounts.arbitrary + corpusCounts.logarithmic ∧
    corpusCounts.parsed - corpusCounts.convertSelf =
      corpusCounts.arbitrary + corpusCounts.logarithmic := by
  rw [corpus_counts]; decide

/-! ## Printed counts

Compiled evaluation of the same `measureCorpus`; the kernel
receipts are the theorems above. -/

def line (name : String) (c : Counts) : String :=
  s!"{name}: total={c.total} parse={c.parsed} pure={c.pure} "
  ++ s!"pureIdem={c.pureIdem} convertSelf={c.convertSelf} "
  ++ s!"linear={c.linear} affine={c.affine} "
  ++ s!"logarithmic={c.logarithmic} arbitrary={c.arbitrary} "
  ++ s!"equivalent={c.equivalent} special={c.special} "
  ++ s!"fenced={c.fenced}"

def report : String :=
  String.intercalate "\n" [
    line "chemistry" (measureCorpus chemistryCodes),
    line "hematology" (measureCorpus hematologyCodes),
    line "vitals" (measureCorpus vitalsCodes),
    line "renal" (measureCorpus renalCodes),
    line "dosing" (measureCorpus dosingCodes),
    line "bloodGas" (measureCorpus bloodGasCodes),
    line "microOther" (measureCorpus microOtherCodes),
    line "hardSpellings" (measureCorpus hardSpellingCodes),
    line "CLINICAL" clinicalCounts,
    line "TOTAL" corpusCounts,
    s!"parseFailures={corpusCounts.parseFailures}",
    s!"pureFailures={corpusCounts.pureFailures}",
    s!"pureIdemFailures={corpusCounts.pureIdemFailures}",
    s!"convertSelfFailures={corpusCounts.convertSelfFailures}"
  ]

end UCUMClinicalCorpus

#eval UCUMClinicalCorpus.report
