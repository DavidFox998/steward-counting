/-
  UCUMConformance — real-world conformance corpus + seeded fuzz.

  Phase 1 denominator declared BEFORE counting (2026-12-22):
  one case = one authored expression with declared expected
  outcome (parse/refuse, kind, annotation grain, canonical
  form where declared, conversion exact value or refusal).
  Strata: lab, vitals, dosing, env, grain, fence, grammar,
  prefix, coeff. Provenance: independently authored
  synthetic-realistic clinical/FHIR-Quantity-shaped, vital,
  dosing, environmental expressions plus adversarial
  malformed/fenced cases. No UCUM essence table, no
  SNOMED/LOINC table, no copied spec example set is bundled;
  expressions are test strings authored for this corpus.
  Counts are Measured (harness run), failures printed with
  classification; grain-erasure subset is also kernel-decided
  in Steward.Measure.convert_grain_erasure_refused.

  Phase 2 fuzz denominator declared BEFORE running:
  seed 20261222, N = 20000 generated expressions, LCG
  (1103515245, 12345, 2^31), base expressions from the core
  list below, mutation operators: insert-char, delete-char,
  replace-char, append-exponent, add-annotation, add-prefix,
  add-coefficient, swap-operator. Invariants on every
  admitted case: pure canonical idempotence, kind/family
  round-trip through canonical form, annotation grain
  preserved through canonical form, grain-erasure conversion
  refused when annotation nonempty, linear convert-to-self
  succeeds. Refused cases counted by operator. Any invariant
  failure prints the expression; exit code 1.

  Run: lake exe ucum-conformance
  No axiom, no sorry, no native_decide.
-/
import Steward

open Steward.Measure
open Steward.UCUMCanonical (canonicalFormPure crossEqBool)

namespace UCUMConformance

structure Case where
  stratum : String
  expr : String
  parse : Bool := true
  kind : String := ""
  ann : Option String := none
  canon : Option String := none
  convTo : String := ""
  convVal : Option Exact := none
  convRefuse : Bool := false
  value : Exact := ⟨1, 1⟩

def kindName : UnitKind → String
  | .linear => "linear"
  | .affine => "affine"
  | .logarithmic => "logarithmic"
  | .arbitrary => "arbitrary"
  | .equivalent => "equivalent"
  | .special => "special"

def check (c : Case) : List String :=
  let tag := c.stratum ++ " " ++ c.expr
  match parseUnit c.expr with
  | none =>
    if c.parse then [tag ++ ": expected parse, refused"]
    else if c.convRefuse && c.convTo != "" &&
        (convertValue c.value c.expr c.convTo).isSome then
      [tag ++ ": expected conversion refusal, converted"]
    else []
  | some u =>
    (if c.parse then [] else [tag ++ ": expected refusal, parsed"])
    ++ (if c.kind == "" || kindName u.kind == c.kind then []
        else [tag ++ ": kind " ++ kindName u.kind
          ++ " != " ++ c.kind])
    ++ (match c.ann with
        | none => []
        | some a => if u.annotation == a then []
          else [tag ++ ": annotation " ++ u.annotation
            ++ " != " ++ a])
    ++ (match c.canon with
        | none => []
        | some k => if canonicalFormPure c.expr == some k then []
          else [tag ++ ": canonical "
            ++ (canonicalFormPure c.expr).getD "none"
            ++ " != " ++ k])
    ++ (if c.convTo == "" then []
        else if c.convRefuse then
          if (convertValue c.value c.expr c.convTo).isNone
          then [] else [tag ++ ": conversion to " ++ c.convTo
            ++ " should refuse"]
        else match c.convVal, convertValue c.value c.expr c.convTo with
          | some v, some got =>
            if crossEqBool got v then []
            else [tag ++ ": conversion to " ++ c.convTo
              ++ " wrong value"]
          | _, _ => [tag ++ ": conversion to " ++ c.convTo
              ++ " refused, expected value"])

def lab : List Case := [
  { stratum := "lab", expr := "mg/dL", kind := "linear",
    canon := some "1/100.kg.m-3", convTo := "g/L",
    convVal := some ⟨1, 100⟩, value := ⟨1, 1⟩ },
  { stratum := "lab", expr := "mmol/L", convTo := "mol/L",
    convVal := some ⟨1, 1000⟩ },
  { stratum := "lab", expr := "umol/L", convTo := "mmol/L",
    convVal := some ⟨1, 1000⟩ },
  { stratum := "lab", expr := "g/dL", convTo := "g/L",
    convVal := some ⟨10, 1⟩ },
  { stratum := "lab", expr := "mg/L", convTo := "ug/mL",
    convVal := some ⟨1, 1⟩ },
  { stratum := "lab", expr := "ng/mL", convTo := "ug/L",
    convVal := some ⟨1, 1⟩ },
  { stratum := "lab", expr := "U/L", kind := "linear" },
  { stratum := "lab", expr := "mEq/L", kind := "equivalent",
    convTo := "mmol/L", convRefuse := true },
  { stratum := "lab", expr := "mEq/L", convTo := "eq/L",
    convVal := some ⟨1, 1000⟩ },
  { stratum := "lab", expr := "osmol/kg", kind := "equivalent",
    convTo := "mol/kg", convRefuse := true },
  { stratum := "lab", expr := "[IU]/L", kind := "arbitrary",
    convTo := "[IU]/mL", convRefuse := true },
  { stratum := "lab", expr := "10*3/uL", kind := "linear" },
  { stratum := "lab", expr := "10*9/L", convTo := "10*3/uL",
    convVal := some ⟨1, 1⟩ },
  { stratum := "lab", expr := "fL", convTo := "uL",
    convVal := some ⟨1, 1000000000⟩ },
  { stratum := "lab", expr := "%", kind := "linear" },
  { stratum := "lab", expr := "g/L", convTo := "mg/dL",
    convVal := some ⟨100, 1⟩ },
  { stratum := "lab", expr := "mmol/mol", kind := "linear" },
  { stratum := "lab", expr := "ug/L", convTo := "ng/mL",
    convVal := some ⟨1, 1⟩ },
  { stratum := "lab", expr := "pmol/L", convTo := "nmol/L",
    convVal := some ⟨1, 1000⟩ },
  { stratum := "lab", expr := "kPa", convTo := "Pa",
    convVal := some ⟨1000, 1⟩ },
  { stratum := "lab", expr := "mm[Hg]", convTo := "kPa",
    convVal := some ⟨133322, 1000000⟩ },  -- essence (ruling C family); exact carried beside in Measure
  { stratum := "lab", expr := "mol/L", convTo := "mmol/L",
    convVal := some ⟨1000, 1⟩ },
  { stratum := "lab", expr := "mol", convTo := "1",
    convRefuse := true },
  { stratum := "lab", expr := "1", convTo := "mol",
    convRefuse := true },
  { stratum := "lab", expr := "s", convTo := "min",
    convVal := some ⟨1, 1⟩, value := ⟨60, 1⟩ },
  { stratum := "lab", expr := "mL/min", convTo := "L/h",
    convVal := some ⟨60, 1000⟩ },
  { stratum := "lab", expr := "mL/min{1.73_m2}",
    ann := some "1.73_m2", convTo := "mL/min",
    convRefuse := true },
  { stratum := "lab", expr := "mg/mmol", kind := "linear" }
]

def vitals : List Case := [
  { stratum := "vitals", expr := "{beats}/min", ann := some "beats",
    canon := some "1/60.s-1{beats}", convTo := "{beats}/h",
    convVal := some ⟨4320, 1⟩, value := ⟨72, 1⟩ },
  { stratum := "vitals", expr := "{breaths}/min",
    ann := some "breaths", convTo := "/min", convRefuse := true },
  { stratum := "vitals", expr := "mm[Hg]", kind := "linear" },
  { stratum := "vitals", expr := "Cel", kind := "affine",
    canon := some "Cel", convTo := "[degF]",
    convVal := some ⟨32, 1⟩, value := ⟨0, 1⟩ },
  { stratum := "vitals", expr := "[degF]", convTo := "Cel",
    convVal := some ⟨100, 1⟩, value := ⟨212, 1⟩ },
  { stratum := "vitals", expr := "K", convTo := "Cel",
    convVal := some ⟨0, 1⟩, value := ⟨5463, 20⟩ },
  { stratum := "vitals", expr := "kg", convTo := "[lb_av]",
    convVal := some ⟨100000000, 45359237⟩ },
  { stratum := "vitals", expr := "cm", convTo := "[in_i]",
    convVal := some ⟨100, 254⟩ },
  { stratum := "vitals", expr := "kg/m2", kind := "linear" },
  { stratum := "vitals", expr := "/min", kind := "linear",
    convTo := "/h", convVal := some ⟨60, 1⟩ },
  { stratum := "vitals", expr := "L/min", convTo := "mL/s",
    convVal := some ⟨1000, 60⟩ },
  { stratum := "vitals", expr := "mL/kg/min", kind := "linear" },
  { stratum := "vitals", expr := "%{SpO2}", ann := some "SpO2",
    convTo := "%", convRefuse := true },
  { stratum := "vitals", expr := "g/dL{Hb}", ann := some "Hb",
    convTo := "g/dL", convRefuse := true },
  { stratum := "vitals", expr := "min", convTo := "s",
    convVal := some ⟨60, 1⟩ },
  { stratum := "vitals", expr := "h", convTo := "min",
    convVal := some ⟨60, 1⟩ },
  { stratum := "vitals", expr := "m/s", convTo := "km/h",
    convVal := some ⟨36, 10⟩ },
  { stratum := "vitals", expr := "[pH]", kind := "logarithmic",
    convTo := "1", convRefuse := true }
]

def dosing : List Case := [
  { stratum := "dosing", expr := "mg/kg", kind := "linear" },
  { stratum := "dosing", expr := "mg/kg/d", convTo := "mg/kg/h",
    convVal := some ⟨1, 24⟩ },
  { stratum := "dosing", expr := "ug/(kg.min)",
    convTo := "mg/(kg.h)", convVal := some ⟨3, 50⟩,
    value := ⟨1, 1⟩ },
  { stratum := "dosing", expr := "mg/mL", convTo := "g/L",
    convVal := some ⟨1, 1⟩ },
  { stratum := "dosing", expr := "mL/h", convTo := "mL/min",
    convVal := some ⟨1, 60⟩ },
  { stratum := "dosing", expr := "[IU]/kg", kind := "arbitrary",
    convTo := "mg/kg", convRefuse := true },
  { stratum := "dosing", expr := "mg/m2", kind := "linear" },
  { stratum := "dosing", expr := "ug/kg/min",
    convTo := "ug/kg/h", convVal := some ⟨60, 1⟩ },
  { stratum := "dosing", expr := "mmol/kg/h", kind := "linear" },
  { stratum := "dosing", expr := "g/kg", convTo := "mg/kg",
    convVal := some ⟨1000, 1⟩ },
  { stratum := "dosing", expr := "mg", convTo := "ug",
    convVal := some ⟨1000, 1⟩ },
  { stratum := "dosing", expr := "L/kg", convTo := "mL/kg",
    convVal := some ⟨1000, 1⟩ }
]

def env : List Case := [
  { stratum := "env", expr := "m", convTo := "[ft_i]",
    convVal := some ⟨1250, 381⟩ },
  { stratum := "env", expr := "[ft_us]", convTo := "m",
    convVal := some ⟨1200, 3937⟩ },
  { stratum := "env", expr := "[ft_i]", convTo := "[ft_us]",
    convVal := some ⟨1499997, 1500000⟩ },
  { stratum := "env", expr := "km/h", convTo := "m/s",
    convVal := some ⟨10, 36⟩ },
  { stratum := "env", expr := "bar", convTo := "kPa",
    convVal := some ⟨100, 1⟩ },
  { stratum := "env", expr := "Pa", convTo := "hPa",
    convVal := some ⟨1, 100⟩ },
  { stratum := "env", expr := "ug/m3", convTo := "mg/m3",
    convVal := some ⟨1, 1000⟩ },
  { stratum := "env", expr := "[ppm]", kind := "linear" },
  { stratum := "env", expr := "[ppb]", convTo := "[ppm]",
    convVal := some ⟨1, 1000⟩ },
  { stratum := "env", expr := "W/m2", kind := "linear" },
  { stratum := "env", expr := "mm/d", convTo := "mm/h",
    convVal := some ⟨1, 24⟩ },
  { stratum := "env", expr := "Cel", convTo := "K",
    convVal := some ⟨5463, 20⟩, value := ⟨0, 1⟩ },
  { stratum := "env", expr := "ha", convTo := "m2",
    convVal := some ⟨10000, 1⟩ },
  { stratum := "env", expr := "L/s", convTo := "m3/s",
    convVal := some ⟨1, 1000⟩ },
  { stratum := "env", expr := "kn", parse := false },
  { stratum := "env", expr := "deg", kind := "equivalent",
    convTo := "rad", convRefuse := true }
]

def grain : List Case := [
  { stratum := "grain", expr := "{beats}/min", convTo := "/min",
    convRefuse := true, value := ⟨72, 1⟩ },
  { stratum := "grain", expr := "/min", convTo := "{beats}/min",
    convRefuse := true, value := ⟨72, 1⟩ },
  { stratum := "grain", expr := "{beats}", convTo := "{cells}",
    convRefuse := true },
  { stratum := "grain", expr := "{verses}", convTo := "{letters}",
    convRefuse := true },
  { stratum := "grain", expr := "{verses}", ann := some "verses",
    convTo := "{verses}", convVal := some ⟨1, 1⟩ },
  { stratum := "grain", expr := "{beats}", ann := some "beats" },
  { stratum := "grain", expr := "1{beats}", ann := some "beats" },
  { stratum := "grain", expr := "2{beats}", parse := false },
  { stratum := "grain", expr := "m{x}", ann := some "x",
    convTo := "m", convRefuse := true },
  { stratum := "grain", expr := "m{x}", convTo := "cm{x}",
    convVal := some ⟨100, 1⟩ },
  { stratum := "grain", expr := "10*3{cells}/uL",
    ann := some "cells", convTo := "10*3/uL",
    convRefuse := true },
  { stratum := "grain", expr := "g.m/{H.B.}", ann := some "H.B." },
  { stratum := "grain", expr := "m{a.}.s{.b}",
    ann := some "a..b", canon := some "m{a..b}.s" },
  { stratum := "grain", expr := "{beats}/min",
    convTo := "{cells}/min", convRefuse := true },
  { stratum := "grain", expr := "mg/dL{glucose}",
    convTo := "g/L{glucose}", convVal := some ⟨1, 100⟩ },
  { stratum := "grain", expr := "mg/dL{glucose}",
    convTo := "g/L", convRefuse := true }
]

def fence : List Case := [
  { stratum := "fence", expr := "Cel/s", parse := false },
  { stratum := "fence", expr := "[pH].m", parse := false },
  { stratum := "fence", expr := "B2", parse := false },
  { stratum := "fence", expr := "m/B", parse := false },
  { stratum := "fence", expr := "/Cel", parse := false },
  { stratum := "fence", expr := "dB", kind := "logarithmic",
    convTo := "B", convRefuse := true },
  { stratum := "fence", expr := "20.dB", kind := "logarithmic" },
  { stratum := "fence", expr := "2.Cel", kind := "affine" },
  { stratum := "fence", expr := "[IU]", kind := "arbitrary",
    convTo := "[IU]", convRefuse := true },
  { stratum := "fence", expr := "L/[IU]", kind := "arbitrary" },
  { stratum := "fence", expr := "m/eq", kind := "equivalent" },
  { stratum := "fence", expr := "eq/L", convTo := "mEq/L",
    convVal := some ⟨1000, 1⟩ },
  { stratum := "fence", expr := "rad", convTo := "1",
    convRefuse := true },
  { stratum := "fence", expr := "mrad", convTo := "rad",
    convVal := some ⟨1, 1⟩, value := ⟨1000, 1⟩ },
  { stratum := "fence", expr := "deg", convTo := "gon",
    convVal := some ⟨10, 9⟩ },
  { stratum := "fence", expr := "deg-1", convTo := "gon-1",
    convVal := some ⟨9, 10⟩ },
  { stratum := "fence", expr := "Bq", convTo := "Hz",
    convRefuse := true },
  { stratum := "fence", expr := "Gy", convTo := "Sv",
    convRefuse := true },
  { stratum := "fence", expr := "mol/L", convTo := "1/L",
    convRefuse := true },
  { stratum := "fence", expr := "mmol", convTo := "mol",
    convVal := some ⟨1, 1000⟩ },
  { stratum := "fence", expr := "[degR]", convTo := "K",
    convVal := some ⟨5, 9⟩ },
  { stratum := "fence", expr := "Np", kind := "logarithmic" },
  { stratum := "fence", expr := "[iU]", kind := "arbitrary" },
  { stratum := "fence", expr := "Cel2", parse := false }
]

def grammar : List Case := [
  { stratum := "grammar", expr := "m^2", parse := false },
  { stratum := "grammar", expr := "m+2", kind := "linear" },
  { stratum := "grammar", expr := "m2", convTo := "cm2",
    convVal := some ⟨10000, 1⟩ },
  { stratum := "grammar", expr := "m-1", kind := "linear" },
  { stratum := "grammar", expr := "2.5m", parse := false },
  { stratum := "grammar", expr := "2*3m", parse := false },
  { stratum := "grammar", expr := "m..s", parse := false },
  { stratum := "grammar", expr := "m//s", parse := false },
  { stratum := "grammar", expr := "m/", parse := false },
  { stratum := "grammar", expr := "/m.s", kind := "linear" },
  { stratum := "grammar", expr := "m{x}{y}", parse := false },
  { stratum := "grammar", expr := "{x}m", parse := false },
  { stratum := "grammar", expr := "m{x}2", parse := false },
  { stratum := "grammar", expr := "m{x", parse := false },
  { stratum := "grammar", expr := "m{}", parse := false },
  { stratum := "grammar", expr := "m x", parse := false },
  { stratum := "grammar", expr := "M", parse := false },
  { stratum := "grammar", expr := "meter", parse := false },
  { stratum := "grammar", expr := "", parse := false },
  { stratum := "grammar", expr := "kg.m/s2",
    canon := some "kg.m.s-2" },
  { stratum := "grammar", expr := "N", canon := some "kg.m.s-2" },
  { stratum := "grammar", expr := "m/(s.kg)", kind := "linear" },
  { stratum := "grammar", expr := "(m", parse := false },
  { stratum := "grammar", expr := "m)", parse := false },
  { stratum := "grammar", expr := "10^", kind := "linear" },
  { stratum := "grammar", expr := "10*3", kind := "linear" },
  { stratum := "grammar", expr := "0m", parse := false },
  { stratum := "grammar", expr := "-m", parse := false },
  { stratum := "grammar", expr := "m.s-2", kind := "linear" },
  { stratum := "grammar", expr := "[lb_av]", convTo := "kg",
    convVal := some ⟨45359237, 100000000⟩ },
  { stratum := "grammar", expr := "Ohm", kind := "linear" },
  { stratum := "grammar", expr := "l", convTo := "L",
    convVal := some ⟨1, 1⟩ }
]

def prefixCases : List Case := [
  { stratum := "prefix", expr := "k[IU]", kind := "arbitrary" },
  { stratum := "prefix", expr := "kmin", parse := false },
  { stratum := "prefix", expr := "k[in_i]", parse := false },
  { stratum := "prefix", expr := "Kim", parse := false },
  { stratum := "prefix", expr := "KiBy", convTo := "By",
    convVal := some ⟨1024, 1⟩ },
  { stratum := "prefix", expr := "MiBy", convTo := "KiBy",
    convVal := some ⟨1024, 1⟩ },
  { stratum := "prefix", expr := "km", convTo := "m",
    convVal := some ⟨1000, 1⟩ },
  { stratum := "prefix", expr := "mm", convTo := "m",
    convVal := some ⟨1, 1000⟩ },
  { stratum := "prefix", expr := "um", convTo := "mm",
    convVal := some ⟨1, 1000⟩ },
  { stratum := "prefix", expr := "nm", convTo := "um",
    convVal := some ⟨1, 1000⟩ },
  { stratum := "prefix", expr := "MHz", convTo := "kHz",
    convVal := some ⟨1000, 1⟩ },
  { stratum := "prefix", expr := "dL", convTo := "L",
    convVal := some ⟨1, 10⟩ },
  { stratum := "prefix", expr := "kb", parse := false },
  { stratum := "prefix", expr := "mCel", kind := "affine" },
  { stratum := "prefix", expr := "d[pH]", parse := false },
  { stratum := "prefix", expr := "fL", kind := "linear" }
]

def coeff : List Case := [
  { stratum := "coeff", expr := "2m", canon := some "2.m",
    convTo := "m", convVal := some ⟨2, 1⟩ },
  { stratum := "coeff", expr := "2Cel", convTo := "Cel",
    convVal := some ⟨2, 1⟩ },
  { stratum := "coeff", expr := "10*3m", convTo := "m",
    convVal := some ⟨1000, 1⟩ },
  { stratum := "coeff", expr := "2/m", kind := "linear" },
  { stratum := "coeff", expr := "1", kind := "linear",
    convTo := "%", convVal := some ⟨100, 1⟩ },
  { stratum := "coeff", expr := "%", convTo := "1",
    convVal := some ⟨1, 100⟩ },
  { stratum := "coeff", expr := "2.5", kind := "linear" },
  { stratum := "coeff", expr := "2.5.m", kind := "linear" },
  { stratum := "coeff", expr := "%.Cel", kind := "affine" },
  { stratum := "coeff", expr := "Cel/2", kind := "affine" },
  { stratum := "coeff", expr := "1000g", convTo := "kg",
    convVal := some ⟨1, 1⟩ },
  { stratum := "coeff", expr := "60s", convTo := "min",
    convVal := some ⟨1, 1⟩ },
  { stratum := "coeff", expr := "3{beats}", parse := false },
  { stratum := "coeff", expr := "1{x}", ann := some "x" },
  { stratum := "coeff", expr := "m{beats}", ann := some "beats",
    convTo := "cm{beats}", convVal := some ⟨100, 1⟩ },
  { stratum := "coeff", expr := "2kg", convTo := "g",
    convVal := some ⟨2000, 1⟩ },
  { stratum := "coeff", expr := "10*-3m", parse := false },
  { stratum := "coeff", expr := "10*0m", kind := "linear" }
]

def corpus : List Case :=
  lab ++ vitals ++ dosing ++ env ++ grain ++ fence
    ++ grammar ++ prefixCases ++ coeff

/-! ## Seeded fuzz -/

def lcg (x : Nat) : Nat := (1103515245 * x + 12345) % 2147483648

def bases : List String := [
  "mg/dL", "{beats}/min", "kg.m/s2", "Cel", "[IU]/L", "mEq/L",
  "mm[Hg]", "10*3/uL", "/min", "mol/L", "deg", "dB", "KiBy",
  "ug/(kg.min)", "m2", "{verses}", "2m", "kPa", "fL", "rad"]

def opNames : List String := [
  "insert-char", "delete-char", "replace-char",
  "append-exponent", "add-annotation", "add-prefix",
  "add-coefficient", "swap-operator"]

def mutate (seed : Nat) (base : String) : String × Nat :=
  let op := seed % 8
  let cs := base.toList
  let pos := if cs.isEmpty then 0 else (seed / 8) % cs.length
  let ch := "mx/.{}[]2-*".toList.getD ((seed / 64) % 10) 'x'
  let out := match op with
    | 0 => String.mk (cs.take pos ++ [ch] ++ cs.drop pos)
    | 1 => String.mk (cs.take pos ++ cs.drop (pos + 1))
    | 2 => String.mk (cs.take pos ++ [ch] ++ cs.drop (pos + 1))
    | 3 => base ++ "2"
    | 4 => base ++ "{fuzz}"
    | 5 => "k" ++ base
    | 6 => "2" ++ base
    | _ => String.mk (cs.map (fun c =>
        if c = '.' then '/' else if c = '/' then '.' else c))
  (out, op)

structure FuzzCounts where
  total : Nat := 0
  admitted : Nat := 0
  refused : Nat := 0
  invariantFailures : List String := []
  refusedByOp : List Nat := [0,0,0,0,0,0,0,0]

def bumpAt : List Nat → Nat → List Nat
  | [], _ => []
  | n :: rest, 0 => (n + 1) :: rest
  | n :: rest, i + 1 => n :: bumpAt rest i

def fuzzOne (c : FuzzCounts) (seed : Nat) : FuzzCounts :=
  let base := bases.getD (seed % bases.length) "m"
  let (expr, op) := mutate (lcg seed) base
  let c := { c with total := c.total + 1 }
  match parseUnit expr with
  | none => ⟨c.total, c.admitted, c.refused + 1,
      c.invariantFailures, bumpAt (c.refusedByOp) op⟩
  | some u =>
    let c := { c with admitted := c.admitted + 1 }
    let fails : List String :=
      (match canonicalFormPure expr with
       | none => [expr ++ ": admitted but no pure canonical"]
       | some canon =>
         (if canonicalFormPure canon == some canon then []
          else [expr ++ ": pure idempotence -> " ++ canon])
         ++ (match parseUnit canon with
             | none => [expr ++ ": canonical refused " ++ canon]
             | some v =>
               (if v.kind == u.kind then []
                else [expr ++ ": kind roundtrip"])
               ++ (if v.family == u.family then []
                   else [expr ++ ": family roundtrip"])
               ++ (if v.annotation == u.annotation then []
                   else [expr ++ ": grain roundtrip"])))
      ++ (if u.annotation == "" then []
          else if (convert ⟨Exact.one, u⟩
              ⟨u.original, u.canonical, "", u.dim, u.factor, u.offset, u.kind, u.family⟩).isNone
            then []
          else [expr ++ ": grain erasure converted"])
      ++ (if u.kind == .linear &&
            (convert ⟨Exact.one, u⟩ u).isNone
          then [expr ++ ": linear convert-self refused"]
          else [])
    { c with invariantFailures := c.invariantFailures ++ fails }

def runFuzz (n : Nat) : FuzzCounts :=
  (List.range n).foldl
    (fun c i => fuzzOne c (20261222 + i * 2654435761 % 2147483648))
    {}

end UCUMConformance

open UCUMConformance

def main : IO UInt32 := do
  let strata := ["lab", "vitals", "dosing", "env", "grain",
    "fence", "grammar", "prefix", "coeff"]
  let mut failures : List String := []
  for s in strata do
    let cs := corpus.filter (fun c => c.stratum == s)
    let fs := (cs.map check).join
    failures := failures ++ fs
    IO.println (s ++ ": " ++ toString (cs.length - fs.length)
      ++ "/" ++ toString cs.length ++ " cases pass")
  IO.println ("corpus total: "
    ++ toString (corpus.length - failures.length) ++ "/"
    ++ toString corpus.length)
  for f in failures do IO.println ("FAIL " ++ f)
  let fz := runFuzz 20000
  IO.println ("fuzz seed=20261222 N=" ++ toString fz.total
    ++ " admitted=" ++ toString fz.admitted
    ++ " refused=" ++ toString fz.refused
    ++ " invariantFailures="
    ++ toString fz.invariantFailures.length)
  IO.println ("fuzz refusedByOp " ++ toString fz.refusedByOp
    ++ " ops=" ++ toString opNames)
  for f in fz.invariantFailures.take 20 do
    IO.println ("FUZZFAIL " ++ f)
  return if failures.isEmpty && fz.invariantFailures.isEmpty
    then 0 else 1
