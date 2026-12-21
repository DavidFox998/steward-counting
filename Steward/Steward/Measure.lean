/-
  Steward.Measure — verified measurement: UCUM quantities with receipts.

  Operation No Quarter foundation layer. Exact rational magnitudes
  (no floats anywhere), UCUM unit-expression parsing for a declared
  subset, dimension vectors, affine temperature, logarithmic and
  arbitrary units fenced (never silently converted), annotations
  preserved in receipts, uncertainty intervals.

  Declared UCUM subset: factors joined by `.` and `/` (division
  negates the next factor), integer or `10*n` coefficients, metric
  prefixes, trailing or `^` exponents, `{annotation}` segments.
  Parenthesised terms and the full UCUM table are outside this
  subset and parse to `none` — a printed failure, not a guess.

  License fence: UCUM is the Unified Code for Units of Measure
  (Regenstrief Institute / UCUM Organization). This module is an
  independent implementation of a declared subset of the UCUM
  grammar for interchange; it does not reproduce the UCUM table or
  specification text, and it is not a competing units standard.
  UCUM implementation is royalty-free under the UCUM terms; those
  terms travel with any use of the full UCUM system. Code here is
  Apache-2.0 (see root LICENSE / NOTICE / LICENSE-MATRIX.md).

  House discipline: declaration before counting; failures printed;
  no axiom, no sorry. The kernel decides.
-/
import Steward.Core

namespace Steward.Measure

/-! ## Exact rational magnitudes

Zero-dependency package, so exactness is carried by a rational pair
rather than a float. Pairs are not normalized; `crossEq` is the
semantic equality. Denominators are positive in every value the
operations below produce from positive-denominator inputs. -/

structure Exact where
  num : Int
  den : Nat
deriving DecidableEq, Repr

def Exact.ofInt (n : Int) : Exact := ⟨n, 1⟩
def Exact.ofNat (n : Nat) : Exact := ⟨(n : Int), 1⟩
def Exact.zero : Exact := ⟨0, 1⟩
def Exact.one : Exact := ⟨1, 1⟩

/-- Semantic equality by cross-multiplication. -/
def Exact.crossEq (a b : Exact) : Prop :=
  a.num * (b.den : Int) = b.num * (a.den : Int)

instance (a b : Exact) : Decidable (a.crossEq b) :=
  inferInstanceAs (Decidable (_ = _))

def Exact.add (a b : Exact) : Exact :=
  ⟨a.num * (b.den : Int) + b.num * (a.den : Int), a.den * b.den⟩

def Exact.neg (a : Exact) : Exact := ⟨-a.num, a.den⟩
def Exact.sub (a b : Exact) : Exact := a.add b.neg

def Exact.mul (a b : Exact) : Exact :=
  ⟨a.num * b.num, a.den * b.den⟩

def Exact.inv (a : Exact) : Exact :=
  if a.num ≥ 0 then ⟨(a.den : Int), a.num.natAbs⟩
  else ⟨-(a.den : Int), a.num.natAbs⟩

def Exact.div (a b : Exact) : Exact := a.mul b.inv

def Exact.powNat (a : Exact) : Nat → Exact
  | 0 => Exact.one
  | n + 1 => a.mul (a.powNat n)

def Exact.powInt (a : Exact) (e : Int) : Exact :=
  if e ≥ 0 then a.powNat e.natAbs else (a.inv).powNat e.natAbs

/-- `a ≤ b` decided by cross-multiplication (denominators positive). -/
def Exact.le (a b : Exact) : Bool :=
  a.num * (b.den : Int) ≤ b.num * (a.den : Int)

def Exact.isPositive (a : Exact) : Bool := a.num > 0
def Exact.isZero (a : Exact) : Bool := a.num = 0

theorem exact_add_zero_cross (a : Exact) :
    (a.add Exact.zero).crossEq a := by
  simp [Exact.add, Exact.zero, Exact.crossEq]

theorem exact_mul_one_cross (a : Exact) :
    (a.mul Exact.one).crossEq a := by
  simp [Exact.mul, Exact.one, Exact.crossEq]

theorem exact_example : (⟨1, 2⟩ : Exact).add ⟨1, 3⟩ |>.crossEq ⟨5, 6⟩ := by
  decide

/-! ## Dimensions -/

/-- SI dimension vector: length, mass, time, current, temperature,
    amount, luminous intensity. -/
structure Dimension where
  length : Int
  mass : Int
  time : Int
  current : Int
  temperature : Int
  amount : Int
  luminous : Int
deriving DecidableEq, Repr

def Dimension.zero : Dimension := ⟨0, 0, 0, 0, 0, 0, 0⟩

def Dimension.add (a b : Dimension) : Dimension :=
  ⟨a.length + b.length, a.mass + b.mass, a.time + b.time,
   a.current + b.current, a.temperature + b.temperature,
   a.amount + b.amount, a.luminous + b.luminous⟩

def Dimension.scale (a : Dimension) (e : Int) : Dimension :=
  ⟨a.length * e, a.mass * e, a.time * e, a.current * e,
   a.temperature * e, a.amount * e, a.luminous * e⟩

theorem dimension_add_zero (a : Dimension) :
    a.add Dimension.zero = a := by
  cases a; simp [Dimension.add, Dimension.zero]

/-! ## Units -/

/-- Linear units convert by factor. Affine units (temperature)
    convert by factor and offset. Logarithmic and arbitrary units
    are fenced: they parse and receipt, but never convert. -/
inductive UnitKind where
  | linear
  | affine
  | logarithmic
  | arbitrary
deriving DecidableEq, Repr

structure UnitDef where
  code : String
  dim : Dimension
  /-- Multiplicative factor to the SI base combination. -/
  factor : Exact
  /-- Additive offset to base (affine units only; else zero). -/
  offset : Exact
  kind : UnitKind
deriving Repr

private def dimL : Dimension := ⟨1, 0, 0, 0, 0, 0, 0⟩
private def dimM : Dimension := ⟨0, 1, 0, 0, 0, 0, 0⟩
private def dimT : Dimension := ⟨0, 0, 1, 0, 0, 0, 0⟩
private def dimI : Dimension := ⟨0, 0, 0, 1, 0, 0, 0⟩
private def dimTh : Dimension := ⟨0, 0, 0, 0, 1, 0, 0⟩
private def dimN : Dimension := ⟨0, 0, 0, 0, 0, 1, 0⟩
private def dimJ : Dimension := ⟨0, 0, 0, 0, 0, 0, 1⟩

private def lin (code : String) (dim : Dimension) (f : Exact) : UnitDef :=
  ⟨code, dim, f, Exact.zero, .linear⟩

/-- Declared unit table (subset). Factors are exact: gram to
    kilogram, litre to cubic metre, minute/hour/day to second,
    inch/pound by their exact definitions, mmHg by the conventional
    exact value 133.322387415 Pa. -/
def unitTable : List UnitDef := [
  lin "1" Dimension.zero Exact.one,
  lin "m" dimL Exact.one,
  lin "g" dimM ⟨1, 1000⟩,
  lin "s" dimT Exact.one,
  lin "A" dimI Exact.one,
  lin "K" dimTh Exact.one,
  lin "mol" dimN Exact.one,
  lin "cd" dimJ Exact.one,
  lin "L" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨1, 1000⟩,
  lin "l" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨1, 1000⟩,
  lin "Hz" ⟨0, 0, -1, 0, 0, 0, 0⟩ Exact.one,
  lin "N" ⟨1, 1, -2, 0, 0, 0, 0⟩ Exact.one,
  lin "Pa" ⟨-1, 1, -2, 0, 0, 0, 0⟩ Exact.one,
  lin "J" ⟨2, 1, -2, 0, 0, 0, 0⟩ Exact.one,
  lin "W" ⟨2, 1, -3, 0, 0, 0, 0⟩ Exact.one,
  lin "V" ⟨2, 1, -3, -1, 0, 0, 0⟩ Exact.one,
  lin "C" ⟨0, 0, 1, 1, 0, 0, 0⟩ Exact.one,
  lin "Ohm" ⟨2, 1, -3, -2, 0, 0, 0⟩ Exact.one,
  lin "min" dimT ⟨60, 1⟩,
  lin "h" dimT ⟨3600, 1⟩,
  lin "d" dimT ⟨86400, 1⟩,
  lin "wk" dimT ⟨604800, 1⟩,
  lin "%" Dimension.zero ⟨1, 100⟩,
  lin "[in_i]" dimL ⟨254, 10000⟩,
  lin "[ft_i]" dimL ⟨3048, 10000⟩,
  lin "[lb_av]" dimM ⟨45359237, 100000000⟩,
  lin "mm[Hg]" ⟨-1, 1, -2, 0, 0, 0, 0⟩ ⟨133322387415, 1000000000⟩,
  ⟨"Cel", dimTh, Exact.one, ⟨5463, 20⟩, .affine⟩,
  ⟨"[degF]", dimTh, ⟨5, 9⟩, ⟨45967, 180⟩, .affine⟩,
  ⟨"[IU]", Dimension.zero, Exact.one, Exact.zero, .arbitrary⟩,
  ⟨"[arb'U]", Dimension.zero, Exact.one, Exact.zero, .arbitrary⟩,
  ⟨"B", Dimension.zero, Exact.one, Exact.zero, .logarithmic⟩,
  ⟨"[pH]", Dimension.zero, Exact.one, Exact.zero, .logarithmic⟩
]

/-- Metric prefixes (declared subset), exact powers of ten.
    Prefixes are char lists: `String.startsWith` does not reduce
    in the kernel, and conformance examples are kernel-decided. -/
def prefixTable : List (List Char × Exact) := [
  (['d','a'], ⟨10, 1⟩), (['k'], ⟨1000, 1⟩), (['M'], ⟨1000000, 1⟩),
  (['G'], ⟨1000000000, 1⟩), (['h'], ⟨100, 1⟩), (['d'], ⟨1, 10⟩),
  (['c'], ⟨1, 100⟩), (['m'], ⟨1, 1000⟩), (['u'], ⟨1, 1000000⟩),
  (['n'], ⟨1, 1000000000⟩), (['p'], ⟨1, 1000000000000⟩)
]

def lookupExact (code : String) : Option UnitDef :=
  unitTable.find? (fun u => u.code = code)

private def hasPrefixChars : List Char → List Char → Bool
  | [], _ => true
  | _ :: _, [] => false
  | p :: ps, c :: cs => p = c && hasPrefixChars ps cs

/-- Exact table first (so `min`, `mol`, `cd`, `d` win), then a
    metric prefix on a table unit. Affine units take no prefix in
    this subset. -/
def lookupUnitChars (chars : List Char) : Option UnitDef :=
  match lookupExact (String.mk chars) with
  | some u => some u
  | none =>
    prefixTable.findSome? (fun (p, f) =>
      if hasPrefixChars p chars then
        match lookupExact (String.mk (chars.drop p.length)) with
        | some u =>
          if u.kind = .affine then none
          else some ⟨String.mk chars, u.dim, f.mul u.factor,
            Exact.zero, u.kind⟩
        | none => none
      else none)

def lookupUnit (code : String) : Option UnitDef :=
  lookupUnitChars code.toList

/-! ## UCUM expression parser (declared subset) -/

private def isDigitC (c : Char) : Bool := '0' ≤ c && c ≤ '9'
private def digitVal (c : Char) : Nat := c.toNat - '0'.toNat

private def parseNatChars : List Char → Nat
  | [] => 0
  | c :: rest => digitVal c * 10 ^ rest.length + parseNatChars rest

private def takeDigits : List Char → List Char × List Char
  | [] => ([], [])
  | c :: rest =>
    if isDigitC c then
      let (ds, r) := takeDigits rest
      (c :: ds, r)
    else ([], c :: rest)

private def isCodeChar (c : Char) : Bool :=
  c.isAlpha || c = '[' || c = ']' || c = '%' || c = '\'' || c = '_'
  -- '_' included 2026-12-21: without it the table's own [lb_av]
  -- was unreachable (canonical smoke suite caught it).

private def takeCode : List Char → List Char × List Char
  | [] => ([], [])
  | c :: rest =>
    if isCodeChar c then
      let (cs, r) := takeCode rest
      (c :: cs, r)
    else ([], c :: rest)

/-- Strip `{annotation}` segments, collecting their text. The
    annotation is preserved for the receipt and discarded
    semantically, as UCUM requires. -/
private def stripAnnotations :
    List Char → Bool → List Char → List Char → List Char × List Char
  | [], _, acc, ann => (acc.reverse, ann.reverse)
  | '{' :: rest, false, acc, ann => stripAnnotations rest true acc ann
  | '}' :: rest, true, acc, ann => stripAnnotations rest false acc ann
  | c :: rest, true, acc, ann => stripAnnotations rest true acc (c :: ann)
  | c :: rest, false, acc, ann => stripAnnotations rest false (c :: acc) ann

/-- Split into factors at `.` and `/`; `/` negates the next factor. -/
private def splitFactors :
    List Char → Int → List Char → List (Int × List Char) →
    List (Int × List Char)
  | [], sign, cur, acc => (acc ++ [(sign, cur.reverse)])
  | '.' :: rest, sign, cur, acc =>
      splitFactors rest 1 [] (acc ++ [(sign, cur.reverse)])
  | '/' :: rest, sign, cur, acc =>
      splitFactors rest (-1) [] (acc ++ [(sign, cur.reverse)])
  | c :: rest, sign, cur, acc => splitFactors rest sign (c :: cur) acc

private def parseExponent : List Char → Option Int
  | [] => some 1
  | '^' :: '-' :: ds =>
      if ds.all isDigitC && !ds.isEmpty then
        some (-(parseNatChars ds : Int))
      else none
  | '^' :: ds =>
      if ds.all isDigitC && !ds.isEmpty then
        some (parseNatChars ds : Int)
      else none
  | '-' :: ds =>
      if ds.all isDigitC && !ds.isEmpty then
        some (-(parseNatChars ds : Int))
      else none
  | ds =>
      if ds.all isDigitC && !ds.isEmpty then
        some (parseNatChars ds : Int)
      else none

structure ParsedFactor where
  dim : Dimension
  factor : Exact
  offset : Exact
  kind : UnitKind
  canonical : String
deriving Repr

/-- Parse one factor: optional coefficient (`10*n` or integer),
    unit code, optional exponent. `sign` is +1 or -1 from `/`. -/
private def parseFactor (sign : Int) (chars : List Char) :
    Option ParsedFactor :=
  let (coeff, rest) : Exact × List Char :=
    match chars with
    | c :: _ =>
      if isDigitC c then
        let (ds, r) := takeDigits chars
        match r with
        | '*' :: r2 =>
          let (es, r3) := takeDigits r2
          (Exact.ofNat ((parseNatChars ds) ^ (parseNatChars es)), r3)
        | _ => (Exact.ofNat (parseNatChars ds), r)
      else (Exact.one, chars)
    | [] => (Exact.one, chars)
  let (codeChars, expChars) := takeCode rest
  match parseExponent expChars with
  | none => none
  | some exp =>
    let e := sign * exp
    if codeChars.isEmpty then
      if coeff.isZero then none
      else some ⟨Dimension.zero, coeff.powInt sign, Exact.zero,
        .linear, if sign = 1 then "1" else "1"⟩
    else
      match lookupUnitChars codeChars with
      | none => none
      | some u =>
        if u.kind = .affine && e ≠ 1 then none
        else if (u.kind = .logarithmic || u.kind = .arbitrary)
            && e ≠ 1 then none
        else
          some ⟨u.dim.scale e, coeff.mul (u.factor.powInt e),
            if u.kind = .affine then u.offset else Exact.zero,
            u.kind,
            (String.mk codeChars) ++
              (if e = 1 then "" else "^" ++ toString e)⟩

structure ParsedUnit where
  original : String
  canonical : String
  annotation : String
  dim : Dimension
  factor : Exact
  offset : Exact
  kind : UnitKind
deriving Repr

private def insertSorted (s : String) : List String → List String
  | [] => [s]
  | x :: rest => if s ≤ x then s :: x :: rest else x :: insertSorted s rest

private def sortStrings : List String → List String
  | [] => []
  | s :: rest => insertSorted s (sortStrings rest)

/-- Parse a UCUM expression in the declared subset. Affine,
    logarithmic, and arbitrary units are valid only standing alone
    with exponent 1; anything else is `none`, printed as failure. -/
def parseUnit (expr : String) : Option ParsedUnit :=
  let (clean, ann) := stripAnnotations expr.toList false [] []
  if clean.isEmpty then none
  else
    let factors := splitFactors clean 1 [] []
    match factors.mapM (fun (sign, cs) => parseFactor sign cs) with
    | none => none
    | some fs =>
      let fenced := fs.any (fun f => f.kind ≠ .linear)
      if fenced && fs.length ≠ 1 then none
      else
        let dim := fs.foldl (fun d f => d.add f.dim) Dimension.zero
        let factor := fs.foldl (fun a f => a.mul f.factor) Exact.one
        let kind := match fs with
          | [f] => f.kind
          | _ => .linear
        let offset := match fs with
          | [f] => f.offset
          | _ => Exact.zero
        let canonical :=
          String.intercalate "." (sortStrings (fs.map ParsedFactor.canonical))
        some ⟨expr, canonical, String.mk ann, dim, factor, offset, kind⟩

/-! ## Quantities and conversion -/

structure Quantity where
  value : Exact
  unit : ParsedUnit
deriving Repr

def quantity (value : Exact) (code : String) : Option Quantity :=
  (parseUnit code).map (fun u => ⟨value, u⟩)

/-- Value in the SI base combination: `value * factor + offset`. -/
def Quantity.toBase (q : Quantity) : Exact :=
  (q.value.mul q.unit.factor).add q.unit.offset

/-- Convert, or `none`: dimension mismatch, or a logarithmic /
    arbitrary unit on either side (fenced, never converted). -/
def convert (q : Quantity) (target : ParsedUnit) : Option Quantity :=
  if q.unit.dim ≠ target.dim then none
  else if q.unit.kind = .logarithmic || q.unit.kind = .arbitrary
      || target.kind = .logarithmic || target.kind = .arbitrary then none
  else if target.canonical = q.unit.canonical then some q
  else
    some ⟨(q.toBase.sub target.offset).div target.factor, target⟩

def convertTo (q : Quantity) (code : String) : Option Quantity :=
  (parseUnit code).bind (convert q)

def convertValue (value : Exact) (fromCode toCode : String) :
    Option Exact :=
  ((quantity value fromCode).bind (fun q => convertTo q toCode)).map
    Quantity.value

theorem convert_dim_mismatch (q : Quantity) (target : ParsedUnit)
    (h : q.unit.dim ≠ target.dim) : convert q target = none := by
  simp [convert, h]

theorem convert_logarithmic_fenced (q : Quantity) (target : ParsedUnit)
    (h : q.unit.kind = .logarithmic) (hd : q.unit.dim = target.dim) :
    convert q target = none := by
  simp [convert, h, hd]

theorem convert_same (q : Quantity)
    (hk : q.unit.kind = .linear ∨ q.unit.kind = .affine) :
    convert q q.unit = some q := by
  unfold convert
  rcases hk with h | h <;> simp [h]

/-! ## Conformance examples (kernel-decided)

Glucose-style concentration, pressure, cell count, force
decomposition, affine temperature both ways, annotation handling,
and the fences. -/

/-- mg/dL: mass per volume, factor 1/100 to kg/m³. -/
theorem parse_mg_per_dL :
    ((parseUnit "mg/dL").map ParsedUnit.dim) =
      some ⟨-3, 1, 0, 0, 0, 0, 0⟩ ∧
    Exact.crossEq
      (((parseUnit "mg/dL").map ParsedUnit.factor).getD Exact.zero)
      ⟨1, 100⟩ := by
  constructor <;> decide

/-- 95 mg/dL = 0.95 g/L exactly. -/
theorem glucose_convert :
    Exact.crossEq
      ((convertValue ⟨95, 1⟩ "mg/dL" "g/L").getD Exact.zero)
      ⟨95, 100⟩ := by
  decide

/-- mm[Hg] is pressure with the conventional exact factor. -/
theorem parse_mmHg :
    ((parseUnit "mm[Hg]").map ParsedUnit.dim) =
      some ⟨-1, 1, -2, 0, 0, 0, 0⟩ := by
  decide

/-- 10*3/uL: coefficient and micro prefix, count per volume. -/
theorem parse_cell_count :
    ((parseUnit "10*3/uL").map ParsedUnit.dim) =
      some ⟨-3, 0, 0, 0, 0, 0, 0⟩ := by
  decide

/-- kg.m/s2 has the dimension of the newton. -/
theorem parse_force_dim :
    ((parseUnit "kg.m/s2").map ParsedUnit.dim) =
      (parseUnit "N").map ParsedUnit.dim := by
  decide

/-- 0 Cel = 273.15 K; 32 [degF] = 273.15 K. -/
theorem temperature_affine :
    Exact.crossEq
        ((convertValue ⟨0, 1⟩ "Cel" "K").getD Exact.zero)
        ⟨5463, 20⟩ ∧
    Exact.crossEq
        ((convertValue ⟨32, 1⟩ "[degF]" "K").getD Exact.zero)
        ⟨5463, 20⟩ := by
  constructor <;> decide

/-- Annotations are preserved and discarded semantically. -/
theorem annotation_preserved :
    ((parseUnit "mg{creatinine}/dL").map ParsedUnit.annotation) =
        some "creatinine" ∧
    ((parseUnit "mg{creatinine}/dL").map ParsedUnit.dim) =
        (parseUnit "mg/dL").map ParsedUnit.dim := by
  constructor <;> decide

/-- Logarithmic and arbitrary units never convert. -/
theorem fenced_units_do_not_convert :
    convertValue ⟨7, 1⟩ "[pH]" "1" = none ∧
    convertValue ⟨5, 1⟩ "[IU]" "1" = none := by
  constructor <;> decide

/-- Dimension mismatch is a printed failure (`none`), not a guess. -/
theorem mismatch_is_none :
    convertValue ⟨1, 1⟩ "m" "s" = none := by
  decide

/-- Unknown codes are `none`. -/
theorem unknown_is_none :
    (parseUnit "furlong").isNone = true := by
  decide

/-- [lb_av] parses: underscore is a code character (repair
    2026-12-21; the table entry was previously unreachable). -/
theorem parse_lb_av :
    ((parseUnit "[lb_av]").map ParsedUnit.dim) =
      some ⟨0, 1, 0, 0, 0, 0, 0⟩ := by
  decide

/-! ## Uncertainty intervals -/

structure Interval where
  low : Exact
  high : Exact
deriving Repr

def Interval.width (i : Interval) : Exact := i.high.sub i.low

def Interval.contains (i : Interval) (v : Exact) : Bool :=
  i.low.le v && v.le i.high

/-- Scale an interval by a positive factor (unit conversion of a
    linear quantity scales its uncertainty the same way). -/
def Interval.scale (i : Interval) (f : Exact) : Interval :=
  ⟨i.low.mul f, i.high.mul f⟩

theorem interval_width_example :
    (Interval.mk ⟨90, 1⟩ ⟨100, 1⟩).width.crossEq ⟨10, 1⟩ := by
  decide

theorem interval_contains_example :
    (Interval.mk ⟨90, 1⟩ ⟨100, 1⟩).contains ⟨95, 1⟩ = true ∧
    (Interval.mk ⟨90, 1⟩ ⟨100, 1⟩).contains ⟨105, 1⟩ = false := by
  constructor <;> decide

/-! ## Receipts -/

/-- A measurement receipt: what was written, what it canonically
    is, the annotation carried, and the label. Failures (fenced
    kinds, subset limits) print beside the pass. -/
structure MeasureReceipt where
  original : String
  canonical : String
  annotation : String
  dim : Dimension
  kind : UnitKind
  label : ClaimLabel
  failures : List String
deriving Repr

def receiptOf (u : ParsedUnit) : MeasureReceipt :=
  ⟨u.original, u.canonical, u.annotation, u.dim, u.kind, .measured,
   match u.kind with
   | .logarithmic => ["logarithmic unit: fenced, never converted"]
   | .arbitrary => ["arbitrary unit: fenced, never converted"]
   | .affine => ["affine unit: offset applied on conversion"]
   | .linear => []⟩

theorem receipt_annotation_carried :
    ((parseUnit "mg{creatinine}/dL").map
      (fun u => (receiptOf u).annotation)) = some "creatinine" := by
  decide

end Steward.Measure
