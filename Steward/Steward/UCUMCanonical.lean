/-
  Steward.UCUMCanonical — semantic canonical form for UCUM
  expressions in the declared subset, with round-trip checks.

  `Steward.Measure.ParsedUnit.canonical` is syntactic: factors
  sorted, exponents attached. It does not deduplicate equivalent
  units (mg/dL and cg/L differ syntactically, and a coefficient
  like `10*3` is dropped from the string). This module adds the
  semantic form an external FHIR system can deduplicate on:

    canonicalForm e = "<p>/<q>{annotation}.<base factors>"

  where p/q is the exact factor to the SI base combination,
  normalized by gcd, and the base factors are the SI base units
  (A, K, cd, kg, m, mol, s — sorted) at minimal nonzero
  exponents. Equivalent linear units share one canonical string:
  N and kg.m/s2 both canonicalize to "kg.m.s-2"; mg/dL and
  cg/L both to "1/100.kg.m-3". The {annotation} is carried, so
  1{beats}/min and /min never share a canonical form — grain is
  part of identity here, as everywhere in Steward.

  Declared limits, printed rather than hidden:
  * Affine, logarithmic, arbitrary, and equivalent units are
    fenced: their canonical form is the code itself (Cel, [pH],
    [IU]/L, mEq/L), never expanded into base units — so mEq/L
    can never deduplicate into mmol/L.
  * The round-trip property is kernel-decided over a declared
    suite (`canonical_roundtrip_suite`,
    `canonical_idempotent_suite`), not proved for every string
    in the subset. A general parser round-trip proof is future
    work; the suite is the receipt until then.
  * Pure idempotence target, subclass locked 2026-12-21:
    every expression admitted by canonicalFormPure whose parsed
    unit is fenced (any non-linear kind: canonical form is the
    original string, which re-validates and re-parses to itself),
    or linear with positive factor numerator and denominator.
    Non-positive linear factor is outside the subclass:
    coeffSegment would drop it silently, so it is excluded by
    statement, not absorbed. Reachability of a non-positive
    parsed factor is a separate finite check over the unit and
    prefix tables plus coefficient grammar.
  * Semantic round-trip subclass is narrower: the above, plus
    at most one annotation segment. Multiple annotations
    concatenate without separator in Measure.stripAnnotations
    (m{x}.s{y} carries annotation "xy"), so grain identity
    across multiple annotations is not preserved and is not
    claimed. String idempotence is unaffected.
  * Until the render-parse inverse for the linear case is
    proved, both are targets, not theorems. The 228,186 count
    remains Measured, and it measures parseUnit re-parse, not
    canonicalFormPure re-validation.
  * Amount (mol) is an SI base here (Measure.Dimension); the
    UCUM-base DimVec bridge in Steward.UCUM drops it, printed
    there. Canonical form is stated in Measure's SI base.

  License fence as in Steward.Measure/Steward.UCUM: independent
  implementation of a declared UCUM subset; UCUM table/spec text
  not reproduced; not a competing standard. No axiom, no sorry.
-/
import Steward.FHIRUCUM

namespace Steward.UCUMCanonical

open Steward.Measure (Exact Dimension ParsedUnit)

/-! ## Exact normalization -/

/-- Gcd is core `Nat.gcd`: kernel-accelerated, so `decide`
    evaluates normalization even on the mm[Hg] factor. (A
    hand-rolled well-founded gcd does not reduce in the kernel;
    that failure is why this is core's.) -/
def gcdNat (a b : Nat) : Nat := Nat.gcd a b

/-- Normalize an exact rational: divide numerator and denominator
    by their gcd. Zero normalizes to 0/1. -/
def normalizeExact (e : Exact) : Exact :=
  if e.num = 0 then ⟨0, 1⟩
  else
    let g := gcdNat e.num.natAbs e.den
    if g = 0 then e
    else ⟨e.num / (g : Int), e.den / g⟩

theorem normalize_example :
    normalizeExact ⟨10000, 1000000⟩ = ⟨1, 100⟩ := by decide

theorem normalize_zero : normalizeExact ⟨0, 7⟩ = ⟨0, 1⟩ := by decide

/-- Semantic equality of exacts as a decidable check. -/
def crossEqBool (a b : Exact) : Bool :=
  a.num * (b.den : Int) = b.num * (a.den : Int)

/-! ## Canonical form -/

/-- One SI base factor at a nonzero exponent, UCUM syntax. -/
private def baseFactor (code : String) (e : Int) : Option String :=
  if e = 0 then none
  else if e = 1 then some code
  else some (code ++ toString e)

/-- Sorted SI base factors for a dimension: A, K, cd, kg, m,
    mol, s (lexicographic by code). -/
def baseFactors (d : Dimension) : List String :=
  [baseFactor "A" d.current, baseFactor "K" d.temperature,
   baseFactor "cd" d.luminous, baseFactor "kg" d.mass,
   baseFactor "m" d.length, baseFactor "mol" d.amount,
   baseFactor "s" d.time].filterMap id

/-- Coefficient segment: normalized p/q, omitted when 1 and base
    factors follow; "1" alone for the dimensionless unit. The
    annotation does not ride on the coefficient — a numeric
    factor takes no annotation in UCUM grammar; it rides on
    the first base factor instead (see `canonicalOfParsed`). -/
private def coeffSegment (f : Exact) (hasBase : Bool) :
    Option String :=
  let n := normalizeExact f
  if n.num ≤ 0 then none
  else if n.num = 1 && n.den = 1 then
    if hasBase then none else some "1"
  else if n.den = 1 then some (toString n.num)
  else some (toString n.num ++ "/" ++ toString n.den)

/-- Semantic canonical form of a parsed unit. Linear units
    expand to coefficient × SI base factors; fenced kinds
    (affine/logarithmic/arbitrary) canonicalize to themselves. -/
def canonicalOfParsed (u : ParsedUnit) : Option String :=
  match u.kind with
  | .linear =>
    let annSeg :=
      if u.annotation.isEmpty then ""
      else "{" ++ u.annotation ++ "}"
    let bases := match baseFactors u.dim with
      | [] => []
      | b :: rest => (b ++ annSeg) :: rest
    match coeffSegment u.factor (!bases.isEmpty) with
    | some coeff =>
      if bases.isEmpty then
        some (if annSeg.isEmpty then coeff
          else if coeff = "1" then "1" ++ annSeg
          else coeff ++ ".1" ++ annSeg)
      else some (String.intercalate "." (coeff :: bases))
    | none =>
      if bases.isEmpty then some "1"
      else some (String.intercalate "." bases)
  | _ => some u.original

/-- Canonical form of a UCUM expression (clinical parse, so the
    FHIR leading-slash repair `/min` → `1/min` applies and is
    declared in Steward.FHIRUCUM). `none` outside the subset. -/
def canonicalForm (expr : String) : Option String :=
  (Steward.Measure.parseUnit
    (Steward.FHIRUCUM.normalizeClinicalCode expr)).bind
    canonicalOfParsed

/-- Pure-UCUM canonical form: no FHIR spelling repairs.
    `/min` is UCUM (§7.3 leading solidus) and canonicalizes
    here; the BSA decimal spelling is `none` here and
    canonicalizes only through the declared clinical bridge.
    Added 2026-12-21 so non-FHIR consumers never inherit
    clinical repairs silently. -/
def canonicalFormPure (expr : String) : Option String :=
  if Steward.UCUM.validExpr expr then
    (Steward.Measure.parseUnit expr).bind canonicalOfParsed
  else none

/-- Locked subclass for the pure idempotence proof: admitted,
    and linear only with positive factor. Fenced kinds are
    included without condition. Target theorem (proof pending
    the linear render-parse inverse; not claimed yet):
    `canonicalFormPure_idempotent_subclass {expr c} :
    PureCanonicalSubclass expr → canonicalFormPure expr = some c
    → canonicalFormPure c = some c`. -/
def PureCanonicalSubclass (expr : String) : Prop :=
  ∃ u c, Steward.UCUM.validExpr expr = true
    ∧ Steward.Measure.parseUnit expr = some u
    ∧ canonicalOfParsed u = some c
    ∧ (u.kind ≠ .linear
       ∨ (0 < u.factor.num ∧ 0 < u.factor.den))

/-- Fenced half of the locked subclass: canonical form is the
    original string, which already validated and parsed, so
    pure canonical form is a fixed point. -/
theorem canonicalFormPure_idempotent_fenced
    {expr c : String} {u : ParsedUnit}
    (hvalid : Steward.UCUM.validExpr expr = true)
    (hparse : Steward.Measure.parseUnit expr = some u)
    (hkind : u.kind ≠ .linear)
    (hcanon : canonicalOfParsed u = some c) :
    canonicalFormPure c = some c := by
  have horig : u.original = expr :=
    Steward.Measure.parseUnit_original hparse
  have hcanon' : canonicalOfParsed u = some u.original := by
    unfold canonicalOfParsed
    cases hk : u.kind with
    | linear => exact absurd hk hkind
    | affine => simp [hk]
    | logarithmic => simp [hk]
    | arbitrary => simp [hk]
    | equivalent => simp [hk]
    | special => simp [hk]
  have hc : c = expr := by
    rw [hcanon'] at hcanon
    injection hcanon with hcanon
    rw [← hcanon, horig]
  unfold canonicalFormPure
  rw [hc, hvalid]
  simp [hparse, hcanon', horig]

/-- Regression (2026-12-21): the annotation-join counterexample.
    Before the annotation-aware `validExpr` fix,
    `canonicalFormPure "m{a..b}.s"` was `none` — the canonical
    form of an admitted expression failed re-validation. -/
theorem canonical_pure_annotation_join_idempotent :
    canonicalFormPure "m{a.}.s{.b}" = some "m{a..b}.s" ∧
    canonicalFormPure "m{a..b}.s" = some "m{a..b}.s" ∧
    canonicalFormPure "m{(}.s{)}" = some "m{()}.s" ∧
    canonicalFormPure "m{()}.s" = some "m{()}.s" := by
  refine ⟨by decide, by decide, by decide, by decide⟩

theorem canonical_pure_no_clinical_repairs :
    canonicalFormPure "/min" = some "1/60.s-1" ∧
    (canonicalFormPure "mL/(min.1.73_m2)").isNone = true ∧
    canonicalFormPure "mg/dL" = some "1/100.kg.m-3" ∧
    canonicalFormPure "1{beats}/min" =
      some "1/60.s-1{beats}" := by
  refine ⟨by decide, by decide, by decide, by decide⟩

/-! ## Deduplication examples (kernel-decided) -/

/-- N and kg.m/s2 are the same unit, one canonical string. -/
theorem canonical_newton :
    canonicalForm "N" = some "kg.m.s-2" ∧
    canonicalForm "kg.m/s2" = some "kg.m.s-2" := by
  constructor <;> decide

/-- mg/dL and cg/L deduplicate; g/L is a different unit and
    does not join them. -/
theorem canonical_concentration_dedupe :
    canonicalForm "mg/dL" = some "1/100.kg.m-3" ∧
    canonicalForm "cg/L" = some "1/100.kg.m-3" ∧
    canonicalForm "g/L" = some "kg.m-3" := by
  constructor <;> decide

/-- The coefficient the syntactic canonical drops is kept:
    10*3{cells}/uL carries its 10^12 factor and its grain. -/
theorem canonical_cell_count :
    canonicalForm "10*3{cells}/uL" =
      some "1000000000000.m-3{cells}" := by decide

/-- Grain is identity: {beats}/min and /min canonicalize
    differently, forever. -/
theorem canonical_beats_not_plain :
    canonicalForm "1{beats}/min" = some "1/60.s-1{beats}" ∧
    canonicalForm "/min" = some "1/60.s-1" ∧
    canonicalForm "1{beats}/min" ≠ canonicalForm "/min" := by
  refine ⟨by decide, by decide, by decide⟩

/-- Fenced kinds canonicalize to themselves, never expanded. -/
theorem canonical_fenced_self :
    canonicalForm "Cel" = some "Cel" ∧
    canonicalForm "[degF]" = some "[degF]" ∧
    canonicalForm "[pH]" = some "[pH]" ∧
    canonicalForm "[IU]" = some "[IU]" := by
  refine ⟨by decide, by decide, by decide, by decide⟩

/-- Dimensionless: % is 1/100, plain 1 is 1, a verse count
    keeps its grain at coefficient 1. -/
theorem canonical_dimensionless :
    canonicalForm "%" = some "1/100" ∧
    canonicalForm "1" = some "1" ∧
    canonicalForm "1{verses}" = some "1{verses}" := by
  refine ⟨by decide, by decide, by decide⟩

/-- mm[Hg] expands with its conventional exact factor,
    normalized: 133322387415/10^9 = 26664477483/2·10^8. -/
theorem canonical_mmHg :
    canonicalForm "mm[Hg]" =
      some "26664477483/200000000.kg.m-1.s-2" := by decide

/-- Outside the subset is `none`, printed: malformed grouping
    and unknown codes do not canonicalize. The BSA spelling
    canonicalizes through the declared bridge repair, annotation
    carried — it does not become a plain mL/min. -/
theorem canonical_outside_subset :
    (canonicalForm "ug/(kg.min").isNone = true ∧
    (canonicalForm "furlong").isNone = true ∧
    canonicalForm "mL/(min.1.73_m2)" =
      some "1/60000000.m3{1.73_m2}.s-1" ∧
    canonicalForm "mL/(min.1.73_m2)" ≠ canonicalForm "mL/min" := by
  refine ⟨by decide, by decide, by decide, by decide⟩

/-- Equivalent units canonicalize to themselves: mEq/L and
    mmol/L never share a canonical form. -/
theorem canonical_equivalent_fenced :
    canonicalForm "mEq/L" = some "mEq/L" ∧
    canonicalForm "mEq/L" ≠ canonicalForm "mmol/L" ∧
    canonicalForm "[IU]/L" = some "[IU]/L" := by
  refine ⟨by decide, by decide, by decide⟩

/-! ## Round-trip suite

For each expression in the declared suite: the canonical form
re-parses (clinical parse) to the same dimension, the same
grain, and a cross-equal factor; and canonicalizing the
canonical form returns it unchanged. Kernel-decided over the
suite — the receipt until a general proof exists. -/

def roundtripSuite : List String := [
  "mg/dL", "g/L", "mmol/L", "umol/L", "mm[Hg]", "kg.m/s2", "N",
  "1{beats}/min", "/min", "10*3{cells}/uL", "Cel", "[pH]",
  "[IU]", "%", "1", "1{verses}", "kg/m2", "mL/min", "mg/kg",
  "ug.kg-1.min-1", "g/dL", "10*9/L", "Hz", "kPa", "cm",
  "[lb_av]", "mol/L", "cd/m2", "A", "V", "Ohm",
  -- 2026-12-21 subset expansion:
  "U/L", "mEq/L", "osmol/kg", "fL", "ug/(kg.min)", "[IU]/L",
  "mL/(min.1.73_m2)"
]

/-- One round-trip check: canonical form re-parses to same
    dimension, same clinical grain, cross-equal factor. Fenced
    kinds check dimension and grain (factor is not their
    semantics). -/
def roundtripCheck (expr : String) : Bool :=
  match canonicalForm expr,
      Steward.FHIRUCUM.parseClinical expr with
  | some canon, some u₁ =>
    match Steward.FHIRUCUM.parseClinical canon with
    | some u₂ =>
      u₁.dim = u₂.dim && u₁.grain = u₂.grain &&
        (match u₁.scale, u₂.scale with
         | .linear f₁, .linear f₂ => crossEqBool f₁ f₂
         | .linearAmount f₁, .linearAmount f₂ =>
           crossEqBool f₁ f₂
         | _, _ => true)
    | none => false
  | _, _ => false

theorem canonical_roundtrip_suite :
    roundtripSuite.all roundtripCheck = true := by decide

/-- Canonical form is a fixed point on the suite. -/
def idempotentCheck (expr : String) : Bool :=
  match canonicalForm expr with
  | some canon => canonicalForm canon = some canon
  | none => false

theorem canonical_idempotent_suite :
    roundtripSuite.all idempotentCheck = true := by decide

theorem roundtrip_suite_count : roundtripSuite.length = 38 := by decide

end Steward.UCUMCanonical
