/-
  Steward.UCUM — grain-indexed UCUM quantities over Steward.Measure.

  Pasted-design reconciliation (2026-12-21): the design's
  DimVec / ScaleKind / UnitExpr / Quantity / Commensurate / convert /
  spec-pin / receipt shape is adopted, with open corrections:

  * Magnitudes are Steward.Measure.Exact, not Rat, so typed
    quantities share the house exact arithmetic and receipts.
  * `UnitExpr γ` cannot derive DecidableEq/Repr for arbitrary γ;
    those instances are the caller's to supply.
  * Commensurate also requires `same_grain`: without it, a
    {verses} count and a {letters} count (both dimensionless,
    both linear) would convert into each other — exactly the
    grain confusion the design exists to prevent.
  * Logarithmic units get their own ScaleKind constructor,
    matching Measure.UnitKind, instead of folding into `special`.
  * DimVec is the UCUM base (m, s, g, rad, K, C, cd), which is
    NOT Measure.Dimension (SI: length, mass, time, current,
    temperature, amount, luminous). `Dimension.toDimVec` is the
    bridge and it is lossy by design: charge C = current·time,
    radian has no SI dimension, and amount (mol) is a count in
    UCUM, so it drops. The bridge is printed, not hidden.
  * The mg/dL example: pasted scale 10 is relative to g/m3;
    Measure factors are relative to kg/m3, so mg/dL carries
    1/100 and g/m3 carries 1/1000. Same conversion, 90 -> 900.
  * Parser: Measure.parseUnit already exists; this layer adds
    the validation it lacked (balanced braces, no empty factors,
    no spaces) and promotes {annotation} to the grain.

  License fence as in Steward.Measure: independent implementation
  of a declared UCUM subset; UCUM table/spec text not reproduced;
  not a competing standard. No axiom, no sorry.
-/
import Steward.Measure

namespace Steward.UCUM

open Steward.Measure (Exact Dimension ParsedUnit)

/-! ## UCUM base dimension vector -/

/-- The seven UCUM base units: m, s, g, rad, K, C, cd. -/
structure DimVec where
  m : Int := 0
  s : Int := 0
  g : Int := 0
  rad : Int := 0
  K : Int := 0
  C : Int := 0
  cd : Int := 0
deriving DecidableEq, Repr

namespace DimVec

def dimensionless : DimVec := {}

def mul (a b : DimVec) : DimVec :=
  { m := a.m + b.m, s := a.s + b.s, g := a.g + b.g,
    rad := a.rad + b.rad, K := a.K + b.K, C := a.C + b.C,
    cd := a.cd + b.cd }

def div (a b : DimVec) : DimVec :=
  { m := a.m - b.m, s := a.s - b.s, g := a.g - b.g,
    rad := a.rad - b.rad, K := a.K - b.K, C := a.C - b.C,
    cd := a.cd - b.cd }

def pow (a : DimVec) (n : Int) : DimVec :=
  { m := a.m * n, s := a.s * n, g := a.g * n, rad := a.rad * n,
    K := a.K * n, C := a.C * n, cd := a.cd * n }

theorem mul_dimensionless (a : DimVec) : a.mul dimensionless = a := by
  cases a; simp [mul, dimensionless]

theorem dimensionless_mul (a : DimVec) : dimensionless.mul a = a := by
  cases a; simp [mul, dimensionless]

theorem div_self (a : DimVec) : a.div a = dimensionless := by
  cases a; simp [div, dimensionless]

theorem pow_one (a : DimVec) : a.pow 1 = a := by
  cases a; simp [pow]

end DimVec

/-- Bridge from Measure's SI dimension to the UCUM base.
    Charge: C = A·s, so current exponent moves into C and out
    of s. Amount drops (mol is a count in UCUM); rad is 0
    (no SI angle dimension in Measure). Lossy, printed. -/
def toDimVec (d : Dimension) : DimVec :=
  { m := d.length, s := d.time - d.current, g := d.mass,
    rad := 0, K := d.temperature, C := d.current, cd := d.luminous }

/-- Coulomb in SI (time¹·current¹) is C¹ in UCUM base. -/
theorem coulomb_dimvec :
    toDimVec ⟨0, 0, 1, 1, 0, 0, 0⟩ = { C := 1 } := by decide

/-- Ampere in SI (current¹) is C·s⁻¹ in UCUM base. -/
theorem ampere_dimvec :
    toDimVec ⟨0, 0, 0, 1, 0, 0, 0⟩ = { s := -1, C := 1 } := by
  decide

/-! ## Scale kinds and grain-indexed units -/

/-- Linear units convert by exact factor. Affine (`special`),
    logarithmic, and arbitrary units never convert through
    `Commensurate` — they receipt and stop. -/
inductive ScaleKind where
  | linear (factor : Exact)
  | special (scaleId : String)
  | logarithmic (scaleId : String)
  | arbitrary (unitId : String)
deriving DecidableEq, Repr

/-- A UCUM unit expression carrying its grain in the type.
    The {annotation} is promoted to `grain`; `annotation` keeps
    the raw text for the receipt. -/
structure UnitExpr (γ : Type u) where
  rawCode : String
  canonical : String
  annotation : String
  grain : γ
  dim : DimVec
  scale : ScaleKind

/-- A measured quantity: value, with unit and grain in the type. -/
structure Quantity {γ : Type u} (u : UnitExpr γ) where
  value : Exact

/-- Conversion witness: same grain, same UCUM dimension, both
    linear, nonzero target factor. `same_grain` is the correction
    that keeps discrete counts of different kinds apart. -/
structure Commensurate {γ : Type u} (u₁ u₂ : UnitExpr γ) where
  same_grain : u₁.grain = u₂.grain
  same_dim : u₁.dim = u₂.dim
  f₁ : Exact
  f₂ : Exact
  h_lin₁ : u₁.scale = ScaleKind.linear f₁
  h_lin₂ : u₂.scale = ScaleKind.linear f₂
  h_nz : f₂.num ≠ 0

def convert {γ : Type u} {u₁ u₂ : UnitExpr γ}
    (w : Commensurate u₁ u₂) (q : Quantity u₁) : Quantity u₂ :=
  { value := q.value.mul (w.f₁.div w.f₂) }

theorem convert_value {γ : Type u} {u₁ u₂ : UnitExpr γ}
    (w : Commensurate u₁ u₂) (q : Quantity u₁) :
    (convert w q).value = q.value.mul (w.f₁.div w.f₂) := rfl

/-! ## Measure grains -/

/-- Domain grains: continuous physical measurement versus the
    discrete counts Steward actually counts. -/
inductive MeasureGrain where
  | physical
  | verseCount
  | letterCount
  | tokenCount
deriving DecidableEq, Repr

/-- Unify with Steward.Core.Grain: every MeasureGrain is a
    declared grain with inclusion/exclusion stated. -/
def MeasureGrain.toGrain : MeasureGrain → Steward.Grain
  | .physical => ⟨"physical quantity", "UCUM-coded measurement",
      "discrete corpus counts"⟩
  | .verseCount => ⟨"verse", "verses in the pinned witness",
      "letters, tokens, physical quantities"⟩
  | .letterCount => ⟨"letter", "letters at declared grain",
      "verses, tokens, physical quantities"⟩
  | .tokenCount => ⟨"token", "tokens at declared grain",
      "verses, letters, physical quantities"⟩

/-- Annotation text to grain. Unknown annotations are physical
    (e.g. {creatinine}); the three count grains must be named. -/
def grainOfAnnotation : String → MeasureGrain
  | "verses" => .verseCount
  | "letters" => .letterCount
  | "tokens" => .tokenCount
  | _ => .physical

theorem grain_of_verses : grainOfAnnotation "verses" = .verseCount := rfl
theorem grain_of_creatinine :
    grainOfAnnotation "creatinine" = .physical := rfl

/-! ## Parser layer over Measure.parseUnit

Measure.parseUnit silently accepts unbalanced braces and empty
factors; this layer rejects them before parsing, and promotes
the annotation to the grain. -/

private def balancedBraces : List Char → Nat → Bool
  | [], depth => depth = 0
  | '{' :: rest, depth => balancedBraces rest (depth + 1)
  | '}' :: _rest, 0 => false
  | '}' :: rest, depth + 1 => balancedBraces rest depth
  | _ :: rest, depth => balancedBraces rest depth

private def badPair : Char → Char → Bool
  | '.', '.' => true
  | '.', '/' => true
  | '/', '.' => true
  | '/', '/' => true
  | '{', '}' => true
  | '(', '.' => true
  | '(', '/' => true
  | '(', ')' => true
  | '.', ')' => true
  | '/', ')' => true
  | ')', '(' => true
  | _, _ => false

/-- Parentheses balance (grouping itself is Measure's parser;
    this layer rejects the obviously malformed before it). -/
private def balancedParens : List Char → Nat → Bool
  | [], depth => depth = 0
  | '(' :: rest, depth => balancedParens rest (depth + 1)
  | ')' :: _rest, 0 => false
  | ')' :: rest, depth + 1 => balancedParens rest depth
  | _ :: rest, depth => balancedParens rest depth

private def noBadPairs : List Char → Bool
  | [] => true
  | [_] => true
  | a :: b :: rest => !badPair a b && noBadPairs (b :: rest)

/-- Expression validation Measure.parseUnit lacked: nonempty,
    no spaces, balanced nonempty annotations, no empty factors
    (leading/trailing/doubled `.` or `/`). -/
private def okBoundary : Option Char → Bool
  | some '.' => false
  | some '/' => false
  | _ => true

def validExpr (expr : String) : Bool :=
  let cs := expr.toList
  !cs.isEmpty
    && cs.all (fun c => c ≠ ' ')
    && balancedBraces cs 0
    && balancedParens cs 0
    && noBadPairs cs
    && okBoundary cs.head?
    && okBoundary cs.getLast?

def scaleOfParsed (u : ParsedUnit) : ScaleKind :=
  match u.kind with
  | .linear => .linear u.factor
  | .affine => .special u.original
  | .logarithmic => .logarithmic u.original
  | .arbitrary => .arbitrary u.original
  -- Equivalent units (eq/osm) are fenced at the typed layer:
  -- Measure converts them within family; Commensurate does not
  -- carry quantity-kind families, so it refuses rather than
  -- risk an eq-to-mol conversion. Printed, not hidden.
  | .equivalent => .arbitrary u.original

def fromParsed {γ : Type u} (grain : γ) (u : ParsedUnit) : UnitExpr γ :=
  { rawCode := u.original, canonical := u.canonical,
    annotation := u.annotation, grain := grain,
    dim := toDimVec u.dim, scale := scaleOfParsed u }

/-- Parse with a caller-supplied annotation-to-grain map. -/
def parseUnitExprWith {γ : Type u} (grainOf : String → γ)
    (expr : String) : Option (UnitExpr γ) :=
  if validExpr expr then
    (Steward.Measure.parseUnit expr).map
      (fun u => fromParsed (grainOf u.annotation) u)
  else none

def parseUnitExpr (expr : String) : Option (UnitExpr MeasureGrain) :=
  parseUnitExprWith grainOfAnnotation expr

theorem unbalanced_is_none : (parseUnitExpr "mg{").isNone = true := by decide
theorem empty_factor_is_none : (parseUnitExpr "mg//dL").isNone = true := by decide
theorem empty_annotation_is_none :
    (parseUnitExpr "mg{}/dL").isNone = true := by decide
theorem space_is_none : (parseUnitExpr "mg /dL").isNone = true := by decide
theorem unbalanced_paren_is_none :
    (parseUnitExpr "ug/(kg.min").isNone = true := by decide
theorem empty_group_is_none :
    (parseUnitExpr "ug/()").isNone = true := by decide

theorem annotation_promoted_to_grain :
    (parseUnitExpr "1{verses}").map UnitExpr.grain =
      some MeasureGrain.verseCount := by decide

theorem creatinine_stays_physical :
    (parseUnitExpr "mg{creatinine}/dL").map UnitExpr.grain =
      some MeasureGrain.physical := by decide

/-- Canonical form re-parses to the same UCUM dimension:
    round-trip canonicalization for the declared subset example. -/
theorem canonical_roundtrip_mg_dL :
    (((parseUnitExpr "mg/dL").map UnitExpr.canonical).bind
        parseUnitExpr).map UnitExpr.dim =
      (parseUnitExpr "mg/dL").map UnitExpr.dim := by decide

/-! ## Worked example: glucose, typed -/

private def defaultUnit : UnitExpr MeasureGrain :=
  { rawCode := "1", canonical := "1", annotation := "",
    grain := .physical, dim := DimVec.dimensionless,
    scale := .linear Exact.one }

def mgPerDL : UnitExpr MeasureGrain :=
  { rawCode := "mg/dL", canonical := "dL^-1.mg", annotation := "",
    grain := .physical, dim := { m := -3, g := 1 },
    scale := .linear ⟨1, 100⟩ }

def gPerM3 : UnitExpr MeasureGrain :=
  { rawCode := "g/m3", canonical := "g.m^-3", annotation := "",
    grain := .physical, dim := { m := -3, g := 1 },
    scale := .linear ⟨1, 1000⟩ }

/-- The literals above are what the parser produces (grain, dim). -/
theorem mgPerDL_matches_parser :
    (parseUnitExpr "mg/dL").map UnitExpr.dim = some mgPerDL.dim ∧
    (parseUnitExpr "mg/dL").map UnitExpr.grain = some mgPerDL.grain := by
  constructor <;> decide

/-- Factors are Measure's, relative to kg/m3: mg/dL = 1/100,
    g/m3 = 1/1000. (Pasted design used g/m3 as base: 10 and 1.) -/
def glucoseCommensurate : Commensurate mgPerDL gPerM3 where
  same_grain := by decide
  same_dim := by decide
  f₁ := ⟨1, 100⟩
  f₂ := ⟨1, 1000⟩
  h_lin₁ := by decide
  h_lin₂ := by decide
  h_nz := by decide

/-- 90 mg/dL = 900 g/m3, kernel-checked through the typed layer. -/
theorem glucose_typed_convert :
    (convert glucoseCommensurate ⟨⟨90, 1⟩⟩).value.crossEq ⟨900, 1⟩ := by
  decide

/-! ## Discrete grain separation -/

def verseUnit : UnitExpr MeasureGrain :=
  { rawCode := "1{verses}", canonical := "1", annotation := "verses",
    grain := .verseCount, dim := DimVec.dimensionless,
    scale := .linear Exact.one }

def letterUnit : UnitExpr MeasureGrain :=
  { rawCode := "1{letters}", canonical := "1", annotation := "letters",
    grain := .letterCount, dim := DimVec.dimensionless,
    scale := .linear Exact.one }

/-- No conversion witness exists between verse counts and letter
    counts, though both are dimensionless and linear. This is
    what `same_grain` buys; the pasted design without it would
    have admitted the witness. -/
theorem verses_not_commensurate_letters :
    ¬ Nonempty (Commensurate verseUnit letterUnit) := by
  rintro ⟨w⟩
  have hv : verseUnit.grain = MeasureGrain.verseCount := by decide
  have hl : letterUnit.grain = MeasureGrain.letterCount := by decide
  exact absurd (hv.symm.trans (w.same_grain.trans hl)) (by decide)

/-! ## Spec pin and receipt -/

/-- Pin for a frozen UCUM table/spec version. The essence hash
    is caller-supplied; this package does not bundle the UCUM
    table, so no hash is asserted here. -/
structure UCUMSpecPin where
  specVersion : String
  essenceSha : String
  corpusTag : String
deriving DecidableEq, Repr

private def isHex (c : Char) : Bool :=
  ('0' ≤ c && c ≤ '9') || ('a' ≤ c && c ≤ 'f')

/-- A pin is complete only with a version and a 64-char lowercase
    hex SHA-256. Incomplete pins do not publish. -/
def UCUMSpecPin.complete (p : UCUMSpecPin) : Bool :=
  !p.specVersion.isEmpty && p.essenceSha.length = 64
    && p.essenceSha.toList.all isHex

structure MeasurementReceipt {γ : Type u} (u : UnitExpr γ) where
  pin : UCUMSpecPin
  quantity : Quantity u
  canonical : DimVec
  h_canon : u.dim = canonical
  label : Steward.ClaimLabel
  failures : List String

/-- Fenced kinds print a failure; linear units print none. -/
def scaleFailures : ScaleKind → List String
  | .special _ => ["affine/special unit: never converts"]
  | .logarithmic _ => ["logarithmic unit: fenced, never converted"]
  | .arbitrary _ => ["arbitrary unit: fenced, never converted"]
  | .linear _ => []

/-- Receipt for a parsed expression. Fenced kinds and incomplete
    pins print as failures beside the measurement. -/
def receiptOf (pin : UCUMSpecPin) (value : Exact) (expr : String) :
    Option (Σ u : UnitExpr MeasureGrain, MeasurementReceipt u) :=
  (parseUnitExpr expr).map (fun u =>
    ⟨u, { pin := pin, quantity := ⟨value⟩, canonical := u.dim,
          h_canon := rfl, label := .measured,
          failures := scaleFailures u.scale
            ++ (if pin.complete then []
                else ["spec pin incomplete: do not publish"]) }⟩)

theorem pin_incomplete_without_hash :
    UCUMSpecPin.complete ⟨"UCUM 2.2", "", "subset"⟩ = false := by decide

theorem pin_complete_example :
    UCUMSpecPin.complete
      ⟨"UCUM 2.2", "0000000000000000000000000000000000000000000000000000000000000000", "subset"⟩ =
      true := by decide

theorem receipt_fenced_failure_printed :
    scaleFailures (.logarithmic "[pH]") =
      ["logarithmic unit: fenced, never converted"] := rfl

end Steward.UCUM
