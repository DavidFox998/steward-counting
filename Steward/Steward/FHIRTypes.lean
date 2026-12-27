/-
  Steward.FHIRTypes — Ring 2 FHIR datatype fences (Tranche 2,
  2026-12-27): Ratio, Range, SampledData, Bundle receipts, and
  Observation delta-check, on top of Steward.FHIR (Quantity /
  Observation kernel) and Steward.Algebra (interval containment,
  exact order). Post-v0.2.0 and unminted: not covered by the
  v0.2.0 DOI (10.5281/zenodo.25501297) until a later version
  is minted on David's word.

  Declared fences, stated before any verdict:

  * Every quantity in this module must be UCUM-coded
    (`system = http://unitsofmeasure.org`), carry a value, and
    carry no comparator: a comparator quantity is a bound, not
    a value, and bounds do not enter ratio/range/delta
    arithmetic here. Uncoded quantities, which Steward.FHIR
    receipts as allowed-by-FHIR, are refused in this ring,
    printed. Wrong system, missing value, unparseable code:
    issue list, never a guess.
  * Ratio: denominator value nonzero. The ratio is
    dimensionless only when numerator and denominator share
    dimension AND annotation (grain): 1 g / 500 mg converts
    exactly to 2, but {beats} / {cells} is a declared rate
    carrying both codes, never a bare number. A declared
    rate's value is numerator value over denominator value in
    the declared codes (500 mg / 2 h = 250 mg/h). Affine,
    logarithmic, arbitrary and special kinds refuse: a ratio
    of temperature points is not a number here.
  * Range: low and/or high (FHIR allows one-sided ranges;
    neither present is an issue). Ordering is decided after
    converting high into low's unit: low 1 g/L with high
    500 mg/L is inverted and invalid, however 1 < 500 reads.
    Containment converts the candidate into the common
    (low, else high) unit; a candidate that does not convert
    (grain/dimension/kind fence) is `none`, refused, not
    false. Width (the range delta) is high minus low in the
    common unit. Affine endpoints are allowed (ordering
    survives exact affine conversion); logarithmic, arbitrary
    and special kinds refuse.
  * SampledData: origin quantity, period an exact positive
    magnitude in a declared period code that must parse to a
    linear time dimension (period in mg is an issue, printed),
    factor exact and nonzero when present (absent means 1,
    FHIR's default, declared), dimensions a positive Nat,
    data a nonempty exact list whose length is divisible by
    dimensions (no silent reshaping), lower/upper limits
    ordered when both present. Limits are detection bounds in
    FHIR; this kernel checks their order only and does not
    claim data lies inside them. FHIR carries data as a
    string of decimals; the declared subset here is an exact
    list — string parsing is not claimed.
  * Bundle: entries are Observations in this subset (other
    resource types are not claimed). Receipt counts valid and
    invalid entries under the caller's terminology provider,
    prints every entry issue prefixed by its fullUrl, flags
    duplicate fullUrls, and flags a transaction bundle
    carrying invalid entries (atomicity would reject the
    whole bundle — a receipt statement, not a server claim).
    Batch bundles receipt per-entry outcomes. Label is
    Measured: runtime data, never Proved.
  * Delta-check: two Observations must share code codings and
    subject reference, and both values must convert into a
    caller-declared common unit; grain mismatch is refused
    ({beats}/min against /min never subtracts). The delta is
    exact in the declared unit and antisymmetric under
    swapping the observations. Percent delta is delta over
    baseline times 100, only for a nonzero baseline and never
    for an affine point. This is arithmetic, NON-clinical:
    no threshold, significance, or reference-range claim is
    made or implied. A caller may supply a threshold socket
    (declarer, pin, maximum absolute delta); the verdict is
    then a comparison against the caller's declared number,
    receipted as such, and an incomplete socket yields no
    verdict, printed.

  License fences as in Steward.FHIR: FHIR is HL7's, CC0;
  terminologies are not bundled and membership stays the
  caller's provider socket. No axiom, no sorry, no `:= True`,
  no native_decide. The kernel decides.
-/
import Steward.FHIR
import Steward.Algebra

namespace Steward.FHIRTypes

open Steward.Measure (Exact Dimension ParsedUnit UnitKind Interval)

/-! ## Shared quantity fence -/

/-- UCUM fence for Ring 2 quantities: UCUM system, value
    present, no comparator, code parses. Every failure is a
    printed issue; an empty list means the quantity may enter
    the arithmetic below. -/
def quantityIssues (where_ : String)
    (q : Steward.FHIR.Quantity) : List String :=
  (if q.system = Steward.FHIR.ucumSystem then []
   else [where_ ++ ": system is not UCUM ("
     ++ Steward.FHIR.ucumSystem ++ "): " ++ q.system])
  ++ (match q.value with
      | none => [where_ ++ ": quantity without value"]
      | some _ => [])
  ++ (match q.comparator with
      | none => []
      | some _ => [where_
          ++ ": comparator present: a bound is not a value"])
  ++ (if q.system = Steward.FHIR.ucumSystem
        ∧ q.value.isSome then
        match q.toMeasure with
        | some _ => []
        | none => [where_ ++ ": UCUM code does not parse: "
            ++ q.code]
      else [])

/-- Kind fence: logarithmic, arbitrary and special kinds never
    enter Ring 2 arithmetic; affine points enter only where
    `allowAffine` is declared (Range endpoints, SampledData
    origin), never a Ratio. -/
def kindIssues (where_ : String) (q : Steward.FHIR.Quantity)
    (allowAffine : Bool) : List String :=
  match q.toMeasure with
  | none => []
  | some m =>
    if m.unit.kind = .logarithmic || m.unit.kind = .arbitrary
        || m.unit.kind = .special then
      [where_ ++ ": fenced unit kind does not enter FHIR "
        ++ "datatype arithmetic: " ++ q.code]
    else if m.unit.kind = .affine && !allowAffine then
      [where_ ++ ": affine point refused here: " ++ q.code]
    else []

/-- Exact subtraction antisymmetry, the delta-check law's
    arithmetic core: `a - b` is crossEq to `-(b - a)`. -/
theorem exact_sub_antisym_cross (a b : Exact) :
    (a.sub b).crossEq (b.sub a).neg := by
  obtain ⟨an, ad⟩ := a
  obtain ⟨bn, bd⟩ := b
  simp only [Exact.crossEq, Exact.sub, Exact.neg, Exact.add,
    Int.ofNat_mul, Int.add_mul, Int.mul_add, Int.neg_mul,
    Int.mul_neg, Int.mul_assoc, Int.mul_left_comm, Int.mul_comm,
    Int.add_assoc, Int.add_left_comm, Int.add_comm]
  omega

/-- Exact division scale invariance: scaling numerator and
    denominator by one positive exact leaves the quotient
    crossEq. The Ratio law below is this at the FHIR boundary. -/
theorem exact_div_scale_invariant {k a b : Exact}
    (hk : 0 < k.num) (hb : 0 < b.num) :
    ((k.mul a).div (k.mul b)).crossEq (a.div b) := by
  have hkb : 0 < (k.mul b).num := Int.mul_pos hk hb
  unfold Exact.div
  rw [Exact.inv_of_pos_num hkb, Exact.inv_of_pos_num hb]
  obtain ⟨kn, kd⟩ := k
  obtain ⟨an, ad⟩ := a
  obtain ⟨bn, bd⟩ := b
  simp only [] at hk hb
  have hknbn : 0 < kn * bn := Int.mul_pos hk hb
  simp only [Exact.crossEq, Exact.mul, Int.ofNat_mul,
    Int.mul_assoc, Int.mul_left_comm, Int.mul_comm,
    Int.natAbs_of_nonneg (Int.le_of_lt hknbn),
    Int.natAbs_of_nonneg (Int.le_of_lt hb)]
  try omega

/-! ## Ratio -/

/-- FHIR Ratio subset: numerator and denominator quantities. -/
structure Ratio where
  numerator : Steward.FHIR.Quantity
  denominator : Steward.FHIR.Quantity
deriving Repr

def Ratio.issues (r : Ratio) : List String :=
  quantityIssues "numerator" r.numerator
  ++ quantityIssues "denominator" r.denominator
  ++ kindIssues "numerator" r.numerator false
  ++ kindIssues "denominator" r.denominator false
  ++ (if r.numerator.system = r.denominator.system then []
      else ["ratio: numerator and denominator systems differ: "
        ++ r.numerator.system ++ " vs "
        ++ r.denominator.system])
  ++ (match r.denominator.value with
      | some d =>
        if d.mantissa = 0 then
          ["denominator: value is zero; a ratio over zero "
            ++ "is refused, not repaired"]
        else []
      | none => [])

def Ratio.valid (r : Ratio) : Bool := r.issues.isEmpty

/-- What a ratio is: dimensionless only under shared dimension
    and annotation; otherwise a declared rate carrying both
    codes. There is no third reading. -/
inductive RatioKind where
  | dimensionless
  | declaredRate (numeratorCode denominatorCode : String)
deriving DecidableEq, Repr

def Ratio.kind (r : Ratio) : Option RatioKind :=
  match r.numerator.toMeasure, r.denominator.toMeasure with
  | some n, some d =>
    if n.unit.dim = d.unit.dim
        ∧ n.unit.annotation = d.unit.annotation then
      some .dimensionless
    else
      some (.declaredRate n.unit.original d.unit.original)
  | _, _ => none

/-- The exact ratio value, or `none` when invalid. A
    dimensionless ratio converts the numerator into the
    denominator's unit first (1 g / 500 mg = 2, never 1/500);
    a declared rate divides the declared values and keeps
    both codes in `Ratio.kind`. -/
def Ratio.value (r : Ratio) : Option Exact :=
  if r.valid then
    match r.kind, r.numerator.toMeasure,
        r.denominator.toMeasure with
    | some .dimensionless, some n, some d =>
      (Steward.Measure.convert n d.unit).map
        (fun n' => n'.value.div d.value)
    | some (.declaredRate _ _), some n, some d =>
      some (n.value.div d.value)
    | _, _, _ => none
  else none

theorem ratio_value_none_of_invalid {r : Ratio}
    (h : r.valid = false) : r.value = none := by
  unfold Ratio.value
  rw [if_neg (by simp [h])]

/-- Dimensionless means shared dimension and shared grain;
    the annotation is part of the verdict, not decoration. -/
theorem ratio_dimensionless_requires_same_dim_annotation
    {r : Ratio} {n d : Steward.Measure.Quantity}
    (hn : r.numerator.toMeasure = some n)
    (hd : r.denominator.toMeasure = some d)
    (h : r.kind = some .dimensionless) :
    n.unit.dim = d.unit.dim
      ∧ n.unit.annotation = d.unit.annotation := by
  unfold Ratio.kind at h
  rw [hn, hd] at h
  by_cases hc : n.unit.dim = d.unit.dim
      ∧ n.unit.annotation = d.unit.annotation
  · exact hc
  · simp [hc] at h

/-- A declared rate is declared exactly when dimension or
    grain differs: the codes travel with the value. -/
theorem ratio_declared_rate_of_dim_or_grain_mismatch
    {r : Ratio} {n d : Steward.Measure.Quantity}
    (hn : r.numerator.toMeasure = some n)
    (hd : r.denominator.toMeasure = some d)
    (h : ¬ (n.unit.dim = d.unit.dim
      ∧ n.unit.annotation = d.unit.annotation)) :
    r.kind = some (.declaredRate n.unit.original
      d.unit.original) := by
  unfold Ratio.kind
  rw [hn, hd]
  simp [h]

private def ucumQty (mantissa : Int) (code : String) :
    Steward.FHIR.Quantity :=
  ⟨some ⟨mantissa, 0⟩, none, code, Steward.FHIR.ucumSystem,
    code⟩

/-- 1 g / 500 mg is exactly 2, dimensionless: conversion
    happens before division. -/
def ratioGramMilligram : Ratio :=
  ⟨ucumQty 1 "g", ucumQty 500 "mg"⟩

theorem ratio_dimensionless_example :
    ratioGramMilligram.valid = true
    ∧ ratioGramMilligram.kind = some .dimensionless
    ∧ (ratioGramMilligram.value.getD Exact.zero).crossEq
        ⟨2, 1⟩ := by
  refine ⟨?_, ?_, ?_⟩ <;> decide

/-- Scale invariance at the FHIR boundary: 2 g / 1000 mg and
    1 g / 500 mg are the same ratio value, crossEq. -/
theorem ratio_scale_invariance_example :
    ((Ratio.mk (ucumQty 2 "g") (ucumQty 1000 "mg")).value.getD
        Exact.zero).crossEq
      (ratioGramMilligram.value.getD Exact.zero) := by
  decide

/-- 500 mg / 2 h is a declared rate of 250 in mg per h; the
    codes are part of the claim. -/
theorem ratio_declared_rate_example :
    (Ratio.mk (ucumQty 500 "mg") (ucumQty 2 "h")).valid = true
    ∧ (Ratio.mk (ucumQty 500 "mg") (ucumQty 2 "h")).kind
        = some (.declaredRate "mg" "h")
    ∧ ((Ratio.mk (ucumQty 500 "mg") (ucumQty 2 "h")).value.getD
        Exact.zero).crossEq ⟨250, 1⟩ := by
  refine ⟨?_, ?_, ?_⟩ <;> decide

/-- {beats} over {cells}: same dimension (none), different
    grain — a declared rate, never dimensionless. -/
theorem ratio_grain_not_dimensionless_example :
    (Ratio.mk (ucumQty 72 "{beats}")
        (ucumQty 1 "{cells}")).kind
      = some (.declaredRate "{beats}" "{cells}") := by
  decide

/-- Zero denominator, wrong system, and an affine numerator
    are each refused with the failure printed. -/
theorem ratio_fences_example :
    (Ratio.mk (ucumQty 1 "g") (ucumQty 0 "mg")).valid = false
    ∧ (Ratio.mk (ucumQty 1 "g")
        ⟨some ⟨500, 0⟩, none, "mg", "http://example.org",
          "mg"⟩).valid = false
    ∧ (Ratio.mk (ucumQty 20 "Cel") (ucumQty 2 "mg")).valid
        = false
    ∧ (Ratio.mk (ucumQty 1 "g") (ucumQty 0 "mg")).value
        = none := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide

/-! ## Range -/

/-- FHIR Range subset: optional low and high quantities.
    One-sided ranges are FHIR-legal; neither bound is not. -/
structure Range where
  low : Option Steward.FHIR.Quantity
  high : Option Steward.FHIR.Quantity
deriving Repr

/-- Converted bounds in the common unit (low's unit, else
    high's), or `none` when a bound does not parse or high
    does not convert into low's unit. -/
def Range.bounds (r : Range) :
    Option (Option Exact × Option Exact) :=
  match r.low, r.high with
  | some l, some h => do
      let lm ← l.toMeasure
      let hm ← h.toMeasure
      let h' ← Steward.Measure.convert hm lm.unit
      pure (some lm.value, some h'.value)
  | some l, none =>
    l.toMeasure.map (fun lm => (some lm.value, none))
  | none, some h =>
    h.toMeasure.map (fun hm => (none, some hm.value))
  | none, none => none

/-- The common unit containment converts candidates into. -/
def Range.commonUnit (r : Range) : Option ParsedUnit :=
  match r.low, r.high with
  | some l, _ => l.toMeasure.map
      Steward.Measure.Quantity.unit
  | none, some h => h.toMeasure.map
      Steward.Measure.Quantity.unit
  | none, none => none

def Range.issues (r : Range) : List String :=
  (match r.low with
   | some l => quantityIssues "low" l
       ++ kindIssues "low" l true
   | none => [])
  ++ (match r.high with
      | some h => quantityIssues "high" h
          ++ kindIssues "high" h true
      | none => [])
  ++ (match r.low, r.high with
      | none, none =>
        ["range: neither low nor high present"]
      | some l, some h =>
        match l.toMeasure, h.toMeasure with
        | some lm, some hm =>
          match Steward.Measure.convert hm lm.unit with
          | none =>
            ["range: high does not convert into low unit "
              ++ l.code
              ++ " (grain/dimension/kind fence): " ++ h.code]
          | some h' =>
            if lm.value.le h'.value then []
            else ["range: low exceeds high after conversion "
              ++ "to " ++ l.code]
        | _, _ => []
      | _, _ => [])

def Range.valid (r : Range) : Bool := r.issues.isEmpty

/-- Containment: convert the candidate into the common unit
    and compare exactly. `none` is refusal (candidate does
    not convert, or the range has no usable bound), never a
    silent false. -/
def Range.contains (r : Range)
    (q : Steward.FHIR.Quantity) : Option Bool := do
  let (lo, hi) ← r.bounds
  let u ← r.commonUnit
  let m ← q.toMeasure
  let m' ← Steward.Measure.convert m u
  pure ((match lo with
         | some lo => lo.le m'.value
         | none => true)
        && (match hi with
            | some hi => m'.value.le hi
            | none => true))

/-- The range delta: high minus low in the common unit, when
    both bounds are present and convert. -/
def Range.width (r : Range) : Option Exact :=
  match r.bounds with
  | some (some lo, some hi) => some (hi.sub lo)
  | _ => none

/-- The converted bounds as an Algebra interval, when both
    bounds are present. -/
def Range.toInterval (r : Range) : Option Interval :=
  match r.bounds with
  | some (some lo, some hi) => some ⟨lo, hi⟩
  | _ => none

/-- Containment characterization: bounds, common unit, and a
    converted candidate between the bounds decide `contains`
    as `some true`. -/
theorem range_contains_of_bounds {r : Range}
    {q : Steward.FHIR.Quantity} {lo hi : Exact}
    {u : ParsedUnit} {m m' : Steward.Measure.Quantity}
    (hb : r.bounds = some (some lo, some hi))
    (hu : r.commonUnit = some u)
    (hm : q.toMeasure = some m)
    (hc : Steward.Measure.convert m u = some m')
    (hlo : lo.le m'.value = true)
    (hhi : m'.value.le hi = true) :
    r.contains q = some true := by
  unfold Range.contains
  simp [hb, hu, hm, hc, hlo, hhi]

/-- Range subset containment, through Algebra's interval
    subset law: a member of the inner range's interval is a
    member of the outer range's interval, in the positive-
    denominator regime parsed magnitudes supply. -/
theorem range_subset_contains {r s : Range} {i j : Interval}
    {v : Exact}
    (_hr : r.toInterval = some i)
    (_hs : s.toInterval = some j)
    (hsub : Steward.Algebra.intervalSubset i j = true)
    (hv : i.contains v = true)
    (hilow : 0 < i.low.den) (hihigh : 0 < i.high.den) :
    j.contains v = true :=
  Steward.Algebra.intervalSubset_contains hsub hv hilow hihigh

/-- An ordered range's width is nonnegative, exactly. -/
theorem range_width_nonneg {r : Range} {lo hi : Exact}
    (hb : r.bounds = some (some lo, some hi))
    (hle : lo.le hi = true) :
    ∃ w, r.width = some w ∧ Exact.zero.le w = true := by
  refine ⟨hi.sub lo, ?_, ?_⟩
  · unfold Range.width
    simp [hb]
  · exact Steward.Algebra.interval_width_nonneg
      (i := ⟨lo, hi⟩) hle

/-- Cross-unit range: low 500 mg/L, high 1 g/L is valid,
    contains 750 mg/L, excludes 2 g/L, width exactly 500 in
    the common unit mg/L. -/
def rangeMgPerL : Range :=
  ⟨some (ucumQty 500 "mg/L"), some (ucumQty 1 "g/L")⟩

theorem range_cross_unit_example :
    rangeMgPerL.valid = true
    ∧ rangeMgPerL.contains (ucumQty 750 "mg/L") = some true
    ∧ rangeMgPerL.contains (ucumQty 2 "g/L") = some false
    ∧ (rangeMgPerL.width.getD Exact.zero).crossEq ⟨500, 1⟩ := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide

/-- Inverted after conversion: low 1 g/L, high 500 mg/L.
    Raw values read 1 < 500; converted, low exceeds high and
    the failure is printed. A grain-mismatched candidate is
    refused (`none`), not contained and not excluded. -/
theorem range_inverted_and_grain_example :
    (Range.mk (some (ucumQty 1 "g/L"))
        (some (ucumQty 500 "mg/L"))).valid = false
    ∧ (Range.mk (some (ucumQty 1 "g/L"))
        (some (ucumQty 500 "mg/L"))).issues.length = 1
    ∧ rangeMgPerL.contains (ucumQty 72 "{beats}/min") = none
    ∧ (Range.mk none none).valid = false := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide

/-- One-sided range: low only contains above, excludes below. -/
theorem range_one_sided_example :
    (Range.mk (some (ucumQty 10 "mg/dL")) none).valid = true
    ∧ (Range.mk (some (ucumQty 10 "mg/dL")) none).contains
        (ucumQty 15 "mg/dL") = some true
    ∧ (Range.mk (some (ucumQty 10 "mg/dL")) none).contains
        (ucumQty 5 "mg/dL") = some false := by
  refine ⟨?_, ?_, ?_⟩ <;> decide

/-! ## SampledData -/

/-- The time dimension a SampledData period code must parse
    to: length, mass, time, current, temperature, amount,
    luminous — time exponent one, the rest zero. -/
def timeDimension : Dimension := ⟨0, 0, 1, 0, 0, 0, 0⟩

/-- FHIR SampledData subset: origin quantity, exact period in
    a declared period code, optional exact factor (absent is
    FHIR's default 1, declared), dimensions, optional exact
    lower/upper detection limits, and the exact data list.
    FHIR's string-of-decimals data spelling is not claimed. -/
structure SampledData where
  origin : Steward.FHIR.Quantity
  period : Exact
  periodCode : String
  factor : Option Exact
  dimensions : Nat
  lowerLimit : Option Exact
  upperLimit : Option Exact
  data : List Exact
deriving Repr

def SampledData.issues (s : SampledData) : List String :=
  quantityIssues "origin" s.origin
  ++ kindIssues "origin" s.origin true
  ++ (if 0 < s.period.num ∧ 0 < s.period.den then []
      else ["period: not a positive exact magnitude"])
  ++ (match Steward.Measure.parseUnit s.periodCode with
      | none => ["period: code does not parse: "
          ++ s.periodCode]
      | some u =>
        if u.dim = timeDimension ∧ u.kind = .linear then []
        else ["period: code is not a linear time unit: "
          ++ s.periodCode])
  ++ (match s.factor with
      | some f =>
        if f.num = 0 then
          ["factor: zero factor collapses every data point "
            ++ "to the origin; refused"]
        else []
      | none => [])
  ++ (if s.dimensions = 0 then
        ["dimensions: zero dimensions carry no data point"]
      else [])
  ++ (if s.data.isEmpty then
        ["data: no data points in the declared subset"]
      else [])
  ++ (if s.dimensions ≠ 0
        ∧ s.data.length % s.dimensions ≠ 0 then
        ["data: length not divisible by dimensions; "
          ++ "no silent reshaping"]
      else [])
  ++ (match s.lowerLimit, s.upperLimit with
      | some lo, some hi =>
        if lo.le hi then []
        else ["limits: lowerLimit exceeds upperLimit"]
      | _, _ => [])

def SampledData.valid (s : SampledData) : Bool :=
  s.issues.isEmpty

/-- Number of sampled points: data length over dimensions,
    exact when the divisibility fence holds. -/
def SampledData.pointCount (s : SampledData) : Nat :=
  s.data.length / s.dimensions

/-- Reconstruct sample `i`: `dimensions` exact values in the
    origin unit, origin value plus factor times each data
    entry. `none` when the sample is out of range, dimensions
    is zero, or the origin does not parse. -/
def SampledData.valueAt (s : SampledData) (i : Nat) :
    Option (List Exact) :=
  match s.origin.toMeasure with
  | none => none
  | some o =>
    if ((s.data.drop (i * s.dimensions)).take
          s.dimensions).length = s.dimensions
        ∧ s.dimensions ≠ 0 then
      some (((s.data.drop (i * s.dimensions)).take
        s.dimensions).map (fun d =>
          o.value.add ((s.factor.getD Exact.one).mul d)))
    else none

/-- Point count times dimensions is the data length, under
    the divisibility fence. -/
theorem sampled_pointCount_mul_dimensions {s : SampledData}
    (hdiv : s.data.length % s.dimensions = 0) :
    s.pointCount * s.dimensions = s.data.length :=
  Nat.div_mul_cancel (Nat.dvd_of_mod_eq_zero hdiv)

/-- A reconstructed sample carries exactly `dimensions`
    values. -/
theorem sampled_valueAt_length {s : SampledData} {i : Nat}
    {vs : List Exact} (h : s.valueAt i = some vs) :
    vs.length = s.dimensions := by
  unfold SampledData.valueAt at h
  cases ho : s.origin.toMeasure with
  | none => simp [ho] at h
  | some o =>
    simp only [ho] at h
    by_cases hc : ((s.data.drop (i * s.dimensions)).take
        s.dimensions).length = s.dimensions
        ∧ s.dimensions ≠ 0
    · rw [if_pos hc] at h
      injection h with h
      rw [← h]
      simp only [List.length_map]
      exact hc.1
    · rw [if_neg hc] at h
      cases h

/-- Two-dimensional sampled temperatures: origin 36.5 Cel
    (affine origin allowed), period 1000 ms, factor 1/10,
    four data entries in two points; point 1 reconstructs to
    36.7 and 36.8 in the origin unit. -/
def sampledTemperatures : SampledData :=
  ⟨⟨some ⟨365, 1⟩, none, "Cel", Steward.FHIR.ucumSystem,
      "Cel"⟩,
   ⟨1000, 1⟩, "ms", some ⟨1, 10⟩, 2,
   some ⟨30, 1⟩, some ⟨45, 1⟩,
   [⟨0, 1⟩, ⟨1, 1⟩, ⟨2, 1⟩, ⟨3, 1⟩]⟩

theorem sampled_example :
    sampledTemperatures.valid = true
    ∧ sampledTemperatures.pointCount = 2
    ∧ ((sampledTemperatures.valueAt 1).getD []).length = 2
    ∧ ((sampledTemperatures.valueAt 1).getD []).head?.map
        (fun v => decide (v.crossEq ⟨367, 10⟩)) = some true
    ∧ sampledTemperatures.valueAt 2 = none := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> decide

/-- SampledData fences: indivisible data, zero period, a
    period coded in mg, zero dimensions, and inverted limits
    are each invalid with the failure printed. -/
theorem sampled_fences_example :
    ({ sampledTemperatures with
        data := [⟨0, 1⟩, ⟨1, 1⟩, ⟨2, 1⟩] }).valid = false
    ∧ ({ sampledTemperatures with
        period := Exact.zero }).valid = false
    ∧ ({ sampledTemperatures with
        periodCode := "mg" }).valid = false
    ∧ ({ sampledTemperatures with
        dimensions := 0 }).valid = false
    ∧ ({ sampledTemperatures with
        lowerLimit := some ⟨50, 1⟩ }).valid = false := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> decide

/-! ## Bundle receipts -/

/-- FHIR Bundle types (R4 code list). Only transaction and
    batch carry distinct receipt semantics here; the rest
    receipt as collections of entries. -/
inductive BundleType where
  | document | message | transaction | transactionResponse
  | batch | batchResponse | history | searchset | collection
deriving DecidableEq, Repr

/-- One Bundle entry in the declared subset: an Observation
    under its fullUrl. Other resource types are not claimed. -/
structure BundleEntry where
  fullUrl : String
  resource : Steward.FHIR.Observation
deriving Repr

structure Bundle where
  type : BundleType
  entries : List BundleEntry
deriving Repr

/-- Valid entries under the caller's terminology provider,
    counted by Steward.FHIR's bundle traversal. -/
def Bundle.validCount
    (provider : Steward.FHIR.TerminologyProvider)
    (b : Bundle) : Nat :=
  Steward.FHIR.countValid provider
    (b.entries.map BundleEntry.resource)

def Bundle.invalidCount
    (provider : Steward.FHIR.TerminologyProvider)
    (b : Bundle) : Nat :=
  b.entries.length - b.validCount provider

theorem Bundle.validCount_le
    (provider : Steward.FHIR.TerminologyProvider)
    (b : Bundle) :
    b.validCount provider ≤ b.entries.length := by
  unfold Bundle.validCount Steward.FHIR.countValid
  calc ((b.entries.map BundleEntry.resource).filter
        (Steward.FHIR.Observation.valid provider)).length
      ≤ (b.entries.map BundleEntry.resource).length :=
        List.length_filter_le _ _
    _ = b.entries.length := List.length_map _ _

theorem Bundle.valid_add_invalid
    (provider : Steward.FHIR.TerminologyProvider)
    (b : Bundle) :
    b.validCount provider + b.invalidCount provider
      = b.entries.length :=
  Nat.add_sub_cancel' (Bundle.validCount_le provider b)

/-- Append two bundles of one type; unlike types refuse.
    A transaction bundle never silently absorbs a batch. -/
def Bundle.append (a b : Bundle) : Option Bundle :=
  if a.type = b.type then
    some ⟨a.type, a.entries ++ b.entries⟩
  else none

/-- Bundle append counts: valid entries add over append. -/
theorem bundle_validCount_append
    (provider : Steward.FHIR.TerminologyProvider)
    (a b c : Bundle) (h : Bundle.append a b = some c) :
    c.validCount provider
      = a.validCount provider + b.validCount provider := by
  unfold Bundle.append at h
  by_cases ht : a.type = b.type
  · simp [ht] at h
    rw [← h]
    unfold Bundle.validCount
    simp [List.map_append, Steward.FHIR.countValid_append]
  · simp [ht] at h

/-- And invalid entries add over append: no entry is lost or
    double-counted at the seam. -/
theorem bundle_invalidCount_append
    (provider : Steward.FHIR.TerminologyProvider)
    (a b c : Bundle) (h : Bundle.append a b = some c) :
    c.invalidCount provider
      = a.invalidCount provider + b.invalidCount provider := by
  have hv := bundle_validCount_append provider a b c h
  have hlen : c.entries.length
      = a.entries.length + b.entries.length := by
    unfold Bundle.append at h
    by_cases ht : a.type = b.type
    · simp [ht] at h
      rw [← h]
      simp
    · simp [ht] at h
  have ha := Bundle.valid_add_invalid provider a
  have hb := Bundle.valid_add_invalid provider b
  have hc := Bundle.valid_add_invalid provider c
  unfold Bundle.invalidCount
  omega

/-- A Bundle receipt: type, valid/invalid/total counts, every
    issue printed, label Measured. Runtime data is measured,
    never proved. -/
structure BundleReceipt where
  type : BundleType
  validCount : Nat
  invalidCount : Nat
  total : Nat
  issues : List String
  label : Steward.ClaimLabel
deriving Repr

def Bundle.receipt
    (provider : Steward.FHIR.TerminologyProvider)
    (b : Bundle) : BundleReceipt :=
  ⟨b.type, b.validCount provider, b.invalidCount provider,
   b.entries.length,
   b.entries.bind (fun e =>
     (Steward.FHIR.validateObservation provider
       e.resource).map (fun i => e.fullUrl ++ ": " ++ i))
   ++ (if (b.entries.map BundleEntry.fullUrl).any
         (fun u => ((b.entries.map BundleEntry.fullUrl).filter
           (fun v => v == u)).length > 1) then
         ["bundle: duplicate fullUrl entries"]
       else [])
   ++ (if b.type = .transaction
         ∧ b.invalidCount provider ≠ 0 then
         ["bundle: transaction bundle with invalid entries; "
           ++ "atomicity would reject the whole bundle "
           ++ "(receipt statement, not a server claim)"]
       else []),
   .measured⟩

theorem bundle_receipt_label_measured
    (provider : Steward.FHIR.TerminologyProvider)
    (b : Bundle) :
    (b.receipt provider).label = .measured := rfl

theorem bundle_receipt_counts
    (provider : Steward.FHIR.TerminologyProvider)
    (b : Bundle) :
    (b.receipt provider).validCount
        + (b.receipt provider).invalidCount
      = (b.receipt provider).total :=
  Bundle.valid_add_invalid provider b

/-- Batch receipts per-entry outcomes; the same entries as a
    transaction bundle additionally print the atomicity
    failure. Counts are identical; semantics are not. -/
def bundleGlucoseBatch : Bundle :=
  ⟨.batch,
   [⟨"urn:uuid:glucose-1", Steward.FHIR.glucoseObs⟩,
    ⟨"urn:uuid:bad-1", Steward.FHIR.badUnitObs⟩]⟩

theorem bundle_receipt_example :
    (bundleGlucoseBatch.receipt
        Steward.FHIR.structuralOnly).validCount = 1
    ∧ (bundleGlucoseBatch.receipt
        Steward.FHIR.structuralOnly).invalidCount = 1
    ∧ (bundleGlucoseBatch.receipt
        Steward.FHIR.structuralOnly).issues.length = 1
    ∧ (({ bundleGlucoseBatch with type := .transaction }).receipt
        Steward.FHIR.structuralOnly).issues.length = 2
    ∧ (bundleGlucoseBatch.receipt
        Steward.FHIR.structuralOnly).label = .measured := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> decide

/-- Unlike bundle types do not append. -/
theorem bundle_append_type_fence_example :
    Bundle.append bundleGlucoseBatch
      { bundleGlucoseBatch with type := .transaction }
      = none := by
  simp [Bundle.append, bundleGlucoseBatch]

/-! ## Observation delta-check (non-clinical) -/

/-- Caller-declared threshold socket: who declares it, its
    pin, and a maximum absolute delta in the declared common
    unit. Steward bundles no threshold and attaches no
    clinical meaning to the comparison. -/
structure DeltaThreshold where
  declarer : String
  pin : String
  maxAbsDelta : Exact
deriving Repr

def DeltaThreshold.complete (t : DeltaThreshold) : Bool :=
  !t.declarer.isEmpty && !t.pin.isEmpty
    && Exact.zero.le t.maxAbsDelta

/-- Identity fence: same code codings, same subject reference,
    both subjects present. A delta across codes or subjects
    is refused, printed. -/
def identityOk (old new : Steward.FHIR.Observation) : Bool :=
  decide (old.code.codings = new.code.codings)
  && (match old.subject, new.subject with
      | some a, some b => decide (a.reference = b.reference)
      | _, _ => false)

theorem identityOk_symm (a b : Steward.FHIR.Observation) :
    identityOk a b = identityOk b a := by
  unfold identityOk
  cases ha : a.subject <;> cases hb : b.subject <;>
    simp [ha, hb, eq_comm]

/-- The exact delta in the caller-declared common unit:
    new minus old after both convert into it. Grain, dimension
    or kind mismatch on either side is `none`. -/
def deltaValue (unitCode : String)
    (old new : Steward.FHIR.Observation) : Option Exact :=
  old.valueQuantity.bind (fun oq =>
  new.valueQuantity.bind (fun nq =>
  oq.toMeasure.bind (fun om =>
  nq.toMeasure.bind (fun nm =>
  (Steward.Measure.convertTo om unitCode).bind (fun oc =>
  (Steward.Measure.convertTo nm unitCode).bind (fun nc =>
  some (nc.value.sub oc.value)))))))

/-- Percent delta: delta over baseline times 100, exact, only
    for a nonzero baseline and never for an affine point (a
    percent of 20 Cel is not arithmetic this kernel signs). -/
def percentValue (unitCode : String)
    (old new : Steward.FHIR.Observation) : Option Exact := do
  let oq ← old.valueQuantity
  let nq ← new.valueQuantity
  let om ← oq.toMeasure
  let nm ← nq.toMeasure
  if om.unit.kind = .affine || nm.unit.kind = .affine then
    none
  else do
    let oc ← Steward.Measure.convertTo om unitCode
    let nc ← Steward.Measure.convertTo nm unitCode
    if oc.value.num = 0 then none
    else pure ((nc.value.sub oc.value).div oc.value
      |>.mul ⟨100, 1⟩)

/-- A delta-check receipt. `delta = none` is refusal, with the
    reason in `issues`; a printed percent refusal beside a
    present delta is a limit, not an invalidity. The label is
    Measured and no clinical claim rides along. -/
structure DeltaReceipt where
  delta : Option Exact
  unitCode : String
  percentDelta : Option Exact
  thresholdVerdict : Option Bool
  issues : List String
  label : Steward.ClaimLabel
deriving Repr

private def exactAbs (a : Exact) : Exact :=
  if 0 ≤ a.num then a else a.neg

/-- Delta-check two observations in a declared common unit,
    against an optional caller threshold socket. Without a
    socket there is no verdict: arithmetic only, no threshold
    claim, no significance claim, nothing clinical. -/
def deltaCheck (unitCode : String)
    (old new : Steward.FHIR.Observation)
    (threshold : Option DeltaThreshold) : DeltaReceipt :=
  let identity := identityOk old new
  let delta := if identity then deltaValue unitCode old new
    else none
  let percent := if identity then percentValue unitCode old new
    else none
  ⟨delta, unitCode, percent,
   match threshold, delta with
   | some t, some d =>
     if t.complete then
       some ((exactAbs d).le t.maxAbsDelta)
     else none
   | _, _ => none,
   (if decide (old.code.codings = new.code.codings) then []
    else ["delta: code codings differ; cross-code delta "
      ++ "refused"])
   ++ (match old.subject, new.subject with
       | some a, some b =>
         if a.reference = b.reference then []
         else ["delta: subject references differ: "
           ++ a.reference ++ " vs " ++ b.reference]
       | _, _ =>
         ["delta: subject missing on one side; identity "
           ++ "not established"])
   ++ (match old.valueQuantity with
       | none => ["old: no valueQuantity"]
       | some q => quantityIssues "old.valueQuantity" q)
   ++ (match new.valueQuantity with
       | none => ["new: no valueQuantity"]
       | some q => quantityIssues "new.valueQuantity" q)
   ++ (if identity ∧ delta.isNone
         ∧ old.valueQuantity.isSome
         ∧ new.valueQuantity.isSome then
         ["delta: values do not both convert into declared "
           ++ "unit " ++ unitCode
           ++ " (grain/dimension/kind fence)"]
       else [])
   ++ (if delta.isSome ∧ percent.isNone then
         match old.valueQuantity.bind
             Steward.FHIR.Quantity.toMeasure,
           new.valueQuantity.bind
             Steward.FHIR.Quantity.toMeasure with
         | some om, some nm =>
           if om.unit.kind = .affine
               || nm.unit.kind = .affine then
             ["percent: refused for an affine point; "
               ++ "delta stands, percent does not"]
           else
             ["percent: refused; baseline is zero in "
               ++ unitCode]
         | _, _ => []
       else [])
   ++ (match threshold with
       | some t =>
         if t.complete then []
         else ["threshold: caller socket incomplete "
           ++ "(declarer, pin, nonnegative bound required); "
           ++ "no verdict"]
       | none => []),
   .measured⟩

/-- The delta field, unfolded once for the antisymmetry law:
    present only under the identity fence. -/
theorem deltaCheck_delta (unitCode : String)
    (old new : Steward.FHIR.Observation)
    (threshold : Option DeltaThreshold) :
    (deltaCheck unitCode old new threshold).delta
      = if identityOk old new then
          deltaValue unitCode old new
        else none := rfl

theorem deltaCheck_label_measured (unitCode : String)
    (old new : Steward.FHIR.Observation)
    (threshold : Option DeltaThreshold) :
    (deltaCheck unitCode old new threshold).label
      = .measured := rfl

/-- Delta antisymmetry at the value level: swapping old and
    new negates the exact delta, crossEq, in the same declared
    unit. -/
theorem deltaValue_antisym {unitCode : String}
    {old new : Steward.FHIR.Observation} {d : Exact}
    (h : deltaValue unitCode old new = some d) :
    ∃ d', deltaValue unitCode new old = some d'
      ∧ d.crossEq d'.neg := by
  unfold deltaValue at h
  simp only [Option.bind_eq_some] at h
  obtain ⟨oq, hoq, nq, hnq, om, hom, nm, hnm, oc, hoc, nc,
    hnc, hd⟩ := h
  refine ⟨oc.value.sub nc.value, ?_, ?_⟩
  · unfold deltaValue
    simp only [hnq, hoq, hnm, hom, hnc, hoc,
      Option.some_bind]
  · injection hd with hd
    rw [← hd]
    exact exact_sub_antisym_cross nc.value oc.value

/-- Delta antisymmetry at the receipt level: a present delta
    one way is a present, negated delta the other way. The
    percent delta is not antisymmetric (the baseline moves)
    and no such claim is made. -/
theorem deltaCheck_antisym {unitCode : String}
    {old new : Steward.FHIR.Observation}
    {threshold : Option DeltaThreshold} {d : Exact}
    (h : (deltaCheck unitCode old new threshold).delta
      = some d) :
    ∃ d', (deltaCheck unitCode new old threshold).delta
        = some d'
      ∧ d.crossEq d'.neg := by
  rw [deltaCheck_delta] at h
  by_cases hid : identityOk old new = true
  · rw [if_pos hid] at h
    obtain ⟨d', hd', hcross⟩ := deltaValue_antisym h
    refine ⟨d', ?_, hcross⟩
    have hid' : identityOk new old = true := by
      rw [← identityOk_symm]; exact hid
    rw [deltaCheck_delta, if_pos hid']
    exact hd'
  · rw [if_neg hid] at h
    cases h

/-- Glucose 95 to 110 mg/dL: delta exactly 15 in the declared
    unit, percent exactly 1500/95, no threshold socket, so no
    verdict and no clinical claim. Reverse delta is -15. -/
def glucose110Obs : Steward.FHIR.Observation :=
  { Steward.FHIR.glucoseObs with
    id := "glucose-2",
    valueQuantity := some (ucumQty 110 "mg/dL") }

theorem delta_example :
    ((deltaCheck "mg/dL" Steward.FHIR.glucoseObs
        glucose110Obs none).delta.getD Exact.zero).crossEq
      ⟨15, 1⟩
    ∧ ((deltaCheck "mg/dL" Steward.FHIR.glucoseObs
        glucose110Obs none).percentDelta.getD
        Exact.zero).crossEq ⟨1500, 95⟩
    ∧ (deltaCheck "mg/dL" Steward.FHIR.glucoseObs
        glucose110Obs none).thresholdVerdict = none
    ∧ ((deltaCheck "mg/dL" glucose110Obs
        Steward.FHIR.glucoseObs none).delta.getD
        Exact.zero).crossEq ⟨-15, 1⟩
    ∧ (deltaCheck "mg/dL" Steward.FHIR.glucoseObs
        glucose110Obs none).issues.length = 0 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> decide

/-- Grain mismatch refuses: 72 {beats}/min against 80 /min
    never subtracts, in either declared unit. Code mismatch
    refuses likewise. Failures printed. -/
def beatsObs : Steward.FHIR.Observation :=
  { Steward.FHIR.glucoseObs with
    id := "beats-1",
    valueQuantity := some (ucumQty 72 "{beats}/min") }

def plainRateObs : Steward.FHIR.Observation :=
  { Steward.FHIR.glucoseObs with
    id := "rate-1",
    valueQuantity := some (ucumQty 80 "/min") }

theorem delta_grain_and_code_fence_example :
    (deltaCheck "{beats}/min" beatsObs plainRateObs
        none).delta = none
    ∧ (deltaCheck "/min" beatsObs plainRateObs none).delta
        = none
    ∧ !(deltaCheck "{beats}/min" beatsObs plainRateObs
        none).issues.isEmpty
    ∧ (deltaCheck "mg/dL" Steward.FHIR.glucoseObs
        { glucose110Obs with
          code := ⟨[⟨"http://loinc.org", "9999-9", "Other"⟩],
            "Other"⟩ } none).delta = none := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide

/-- Zero baseline: delta stands at exactly 110, percent is
    refused and printed. A complete caller threshold socket
    yields a comparison verdict; an incomplete socket yields
    none. Neither verdict is a clinical claim. -/
theorem delta_zero_baseline_and_threshold_example :
    ((deltaCheck "mg/dL"
        { Steward.FHIR.glucoseObs with
          valueQuantity := some (ucumQty 0 "mg/dL") }
        glucose110Obs none).delta.getD Exact.zero).crossEq
      ⟨110, 1⟩
    ∧ (deltaCheck "mg/dL"
        { Steward.FHIR.glucoseObs with
          valueQuantity := some (ucumQty 0 "mg/dL") }
        glucose110Obs none).percentDelta = none
    ∧ (deltaCheck "mg/dL" Steward.FHIR.glucoseObs
        glucose110Obs
        (some ⟨"caller-declared", "sha256:example",
          ⟨20, 1⟩⟩)).thresholdVerdict = some true
    ∧ (deltaCheck "mg/dL" Steward.FHIR.glucoseObs
        glucose110Obs
        (some ⟨"", "", ⟨20, 1⟩⟩)).thresholdVerdict = none := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide

end Steward.FHIRTypes
