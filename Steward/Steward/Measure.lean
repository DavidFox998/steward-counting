/-
  Steward.Measure — verified measurement: UCUM quantities with receipts.

  Operation No Quarter foundation layer. Exact rational magnitudes
  (no floats anywhere), UCUM unit-expression parsing for a declared
  subset, dimension vectors, affine temperature, logarithmic and
  arbitrary units fenced (never silently converted), annotations
  preserved in receipts, uncertainty intervals.

  Declared UCUM subset: factors joined by `.` and `/` (division
  negates the next factor), parenthesised terms (a denominator
  group negates every factor inside it), integer or `10*n`
  coefficients, all 24 UCUM prefixes (SI + IEC binary), trailing or `^`
  exponents, `{annotation}` segments. The full UCUM table remains
  outside this subset; unknown codes parse to `none` — a printed
  failure, not a guess.

  Subset expansion 2026-12-21, after inspecting the seven real
  clinical spellings the smoke suite printed as failures:
  * `U` (enzyme/catalytic unit, defined as umol/min) and femto
    `f` are ordinary linear expansions.
  * `eq`/`Eq` and `osm`/`osmol` parse as quantity-kind-fenced
    equivalents: they convert only within their own family
    (mEq/L to eq/L, mosm/kg to osmol/kg), never silently to
    mol/mmol — the species charge / osmotic-particle count is
    not in the unit, so that conversion is not ours to make.
  * Arbitrary units may compound (`[IU]/L` parses and receipts)
    but never convert, to anything.
  * Parentheses group (`ug/(kg.min)`); a decimal body-surface
    denominator (`mL/(min.1.73_m2)`) still fails here — BSA
    normalisation is an annotation, and the FHIR bridge declares
    that repair in the open (Steward.FHIRUCUM).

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
    are fenced: they parse and receipt, but never convert.
    Equivalent units (eq, osm) are quantity-kind fenced: exact
    factors, but conversion only within the same declared family,
    never to plain amount (mol). -/
inductive UnitKind where
  | linear
  | affine
  | logarithmic
  | arbitrary
  | equivalent
deriving DecidableEq, Repr

structure UnitDef where
  code : String
  dim : Dimension
  /-- Multiplicative factor to the SI base combination. -/
  factor : Exact
  /-- Additive offset to base (affine units only; else zero). -/
  offset : Exact
  kind : UnitKind
  /-- Quantity-kind family for equivalent units ("eq", "osm");
      empty for every other kind. -/
  family : String
deriving Repr

private def dimL : Dimension := ⟨1, 0, 0, 0, 0, 0, 0⟩
private def dimM : Dimension := ⟨0, 1, 0, 0, 0, 0, 0⟩
private def dimT : Dimension := ⟨0, 0, 1, 0, 0, 0, 0⟩
private def dimI : Dimension := ⟨0, 0, 0, 1, 0, 0, 0⟩
private def dimTh : Dimension := ⟨0, 0, 0, 0, 1, 0, 0⟩
private def dimN : Dimension := ⟨0, 0, 0, 0, 0, 1, 0⟩
private def dimJ : Dimension := ⟨0, 0, 0, 0, 0, 0, 1⟩

private def lin (code : String) (dim : Dimension) (f : Exact) : UnitDef :=
  ⟨code, dim, f, Exact.zero, .linear, ""⟩

/-- Quantity-kind-fenced equivalent unit (eq, osm): factor is
    exact, conversion stays inside `family`. -/
private def equiv (code family : String) (dim : Dimension)
    (f : Exact) : UnitDef :=
  ⟨code, dim, f, Exact.zero, .equivalent, family⟩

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
  -- Enzyme unit U: catalytic activity, defined as umol/min, so
  -- 1 U = 10^-6 mol / 60 s exactly. Linear; method comparability
  -- is a clinical judgement this module does not make.
  lin "U" ⟨0, 0, -1, 0, 0, 1, 0⟩ ⟨1, 60000000⟩,
  -- Equivalents: eq/Eq (charge equivalents) and osm/osmol
  -- (osmotic particles). Amount dimension, exact factor 1, but
  -- quantity-kind fenced — see UnitKind.equivalent.
  equiv "eq" "eq" dimN Exact.one,
  equiv "Eq" "eq" dimN Exact.one,
  equiv "osm" "osm" dimN Exact.one,
  equiv "osmol" "osm" dimN Exact.one,
  ⟨"Cel", dimTh, Exact.one, ⟨5463, 20⟩, .affine, ""⟩,
  ⟨"[degF]", dimTh, ⟨5, 9⟩, ⟨45967, 180⟩, .affine, ""⟩,
  ⟨"[IU]", Dimension.zero, Exact.one, Exact.zero, .arbitrary, ""⟩,
  ⟨"[arb'U]", Dimension.zero, Exact.one, Exact.zero, .arbitrary, ""⟩,
  ⟨"B", Dimension.zero, Exact.one, Exact.zero, .logarithmic, ""⟩,
  ⟨"[pH]", Dimension.zero, Exact.one, Exact.zero, .logarithmic, ""⟩,
  -- Tranche 2026-12-21 (test expansion): definitions stated from
  -- SI/IEC and exact customary definitions, independently of the
  -- UCUM essence table (not transcribed; see measurement doc).
  -- Quantity-kind families fence angle/activity/dose/info kinds
  -- whose SI dimension alone would erase the kind.
  equiv "rad" "rad" Dimension.zero Exact.one,
  equiv "sr" "sr" Dimension.zero Exact.one,
  equiv "deg" "deg" Dimension.zero Exact.one,
  equiv "gon" "deg" Dimension.zero ⟨9, 10⟩,
  equiv "'" "deg" Dimension.zero ⟨1, 60⟩,
  equiv "''" "deg" Dimension.zero ⟨1, 3600⟩,
  lin "F" ⟨-2, -1, 4, 2, 0, 0, 0⟩ Exact.one,
  lin "S" ⟨-2, -1, 3, 2, 0, 0, 0⟩ Exact.one,
  lin "Wb" ⟨2, 1, -2, -1, 0, 0, 0⟩ Exact.one,
  lin "T" ⟨0, 1, -2, -1, 0, 0, 0⟩ Exact.one,
  lin "H" ⟨2, 1, -2, -2, 0, 0, 0⟩ Exact.one,
  lin "lm" dimJ Exact.one,
  lin "lx" ⟨-2, 0, 0, 0, 0, 0, 1⟩ Exact.one,
  equiv "Bq" "Bq" ⟨0, 0, -1, 0, 0, 0, 0⟩ Exact.one,
  equiv "Gy" "Gy" ⟨2, 0, -2, 0, 0, 0, 0⟩ Exact.one,
  equiv "Sv" "Sv" ⟨2, 0, -2, 0, 0, 0, 0⟩ Exact.one,
  lin "kat" ⟨0, 0, -1, 0, 0, 1, 0⟩ Exact.one,
  lin "ha" ⟨2, 0, 0, 0, 0, 0, 0⟩ ⟨10000, 1⟩,
  lin "ar" ⟨2, 0, 0, 0, 0, 0, 0⟩ ⟨100, 1⟩,
  lin "t" dimM ⟨1000, 1⟩,
  lin "bar" ⟨-1, 1, -2, 0, 0, 0, 0⟩ ⟨100000, 1⟩,
  lin "[atm]" ⟨-1, 1, -2, 0, 0, 0, 0⟩ ⟨101325, 1⟩,
  lin "[eV]" ⟨2, 1, -2, 0, 0, 0, 0⟩ ⟨1602176634, 10000000000000000000000000000⟩,
  lin "[yd_i]" dimL ⟨9144, 10000⟩,
  lin "[mi_i]" dimL ⟨1609344, 1000⟩,
  lin "[nmi_i]" dimL ⟨1852, 1⟩,
  lin "[oz_av]" dimM ⟨45359237, 1600000000⟩,
  lin "[gal_us]" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨3785411784, 1000000000000⟩,
  lin "[qt_us]" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨946352946, 1000000000000⟩,
  lin "[pt_us]" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨473176473, 1000000000000⟩,
  lin "[foz_us]" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨295735295625, 10000000000000000⟩,
  lin "dyn" ⟨1, 1, -2, 0, 0, 0, 0⟩ ⟨1, 100000⟩,
  lin "erg" ⟨2, 1, -2, 0, 0, 0, 0⟩ ⟨1, 10000000⟩,
  lin "Gal" ⟨1, 0, -2, 0, 0, 0, 0⟩ ⟨1, 100⟩,
  lin "P" ⟨-1, 1, -1, 0, 0, 0, 0⟩ ⟨1, 10⟩,
  lin "St" ⟨2, 0, -1, 0, 0, 0, 0⟩ ⟨1, 10000⟩,
  lin "Mx" ⟨2, 1, -2, -1, 0, 0, 0⟩ ⟨1, 100000000⟩,
  lin "G" ⟨0, 1, -2, -1, 0, 0, 0⟩ ⟨1, 10000⟩,
  equiv "Oe" "Oe" ⟨-1, 0, 0, 1, 0, 0, 0⟩ Exact.one,
  lin "cal_IT" ⟨2, 1, -2, 0, 0, 0, 0⟩ ⟨41868, 10000⟩,
  lin "[cal]" ⟨2, 1, -2, 0, 0, 0, 0⟩ ⟨4184, 1000⟩,
  lin "[Btu_IT]" ⟨2, 1, -2, 0, 0, 0, 0⟩ ⟨105505585262, 100000000⟩,
  lin "a_j" dimT ⟨31557600, 1⟩,
  lin "a_g" dimT ⟨31556952, 1⟩,
  lin "[ly]" dimL ⟨9460730472580800, 1⟩,
  lin "[AU]" dimL ⟨149597870700, 1⟩,
  lin "[ppm]" Dimension.zero ⟨1, 1000000⟩,
  lin "[ppb]" Dimension.zero ⟨1, 1000000000⟩,
  lin "[pph]" Dimension.zero ⟨1, 100⟩,
  lin "[ppt]" Dimension.zero ⟨1, 1000000000000⟩,
  equiv "bit" "info" Dimension.zero Exact.one,
  equiv "By" "info" Dimension.zero ⟨8, 1⟩,
  equiv "Bd" "Bd" ⟨0, 0, -1, 0, 0, 0, 0⟩ Exact.one,
  ⟨"[degR]", dimTh, ⟨5, 9⟩, Exact.zero, .affine, ""⟩,
  ⟨"Np", Dimension.zero, Exact.one, Exact.zero, .logarithmic, ""⟩,
  ⟨"[iU]", Dimension.zero, Exact.one, Exact.zero, .arbitrary, ""⟩
]

/-- Metric prefixes (declared subset), exact powers of ten.
    Prefixes are char lists: `String.startsWith` does not reduce
    in the kernel, and conformance examples are kernel-decided. -/
def prefixTable : List (List Char × Exact) := [
  (['K','i'], ⟨1024, 1⟩), (['M','i'], ⟨1048576, 1⟩),
  (['G','i'], ⟨1073741824, 1⟩), (['T','i'], ⟨1099511627776, 1⟩),
  (['d','a'], ⟨10, 1⟩),
  (['Y'], ⟨1000000000000000000000000, 1⟩),
  (['Z'], ⟨1000000000000000000000, 1⟩),
  (['E'], ⟨1000000000000000000, 1⟩), (['P'], ⟨1000000000000000, 1⟩),
  (['T'], ⟨1000000000000, 1⟩), (['G'], ⟨1000000000, 1⟩),
  (['M'], ⟨1000000, 1⟩), (['k'], ⟨1000, 1⟩), (['h'], ⟨100, 1⟩),
  (['d'], ⟨1, 10⟩), (['c'], ⟨1, 100⟩), (['m'], ⟨1, 1000⟩),
  (['u'], ⟨1, 1000000⟩), (['n'], ⟨1, 1000000000⟩),
  (['p'], ⟨1, 1000000000000⟩), (['f'], ⟨1, 1000000000000000⟩),
  (['a'], ⟨1, 1000000000000000000⟩),
  (['z'], ⟨1, 1000000000000000000000⟩),
  (['y'], ⟨1, 1000000000000000000000000⟩)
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
            Exact.zero, u.kind, u.family⟩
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

/-- Split into signed factors at `.` and `/`, honouring
    parenthesised terms: a group after `/` negates every factor
    inside it (`ug/(kg.min)` = ug.kg-1.min-1), a group after `.`
    or at the start preserves signs, and groups nest. `/` outside
    a group negates only the next factor, as UCUM left-to-right
    evaluation requires. Malformed grouping — unbalanced, empty
    group, operator at a group boundary, juxtaposition or an
    exponent after `)` — is `none`, printed as failure.
    Arguments: chars, sign of the factor being accumulated, stack
    of enclosing group base signs, current factor (reversed),
    whether the previous token was a closing group, factors so
    far. -/
private def splitFactorsP :
    List Char → Int → List Int → List Char → Bool →
    List (Int × List Char) → Option (List (Int × List Char))
  | [], sign, [], cur, afterGroup, acc =>
      if cur.isEmpty then
        if afterGroup then some acc else none
      else some (acc ++ [(sign, cur.reverse)])
  | [], _, _ :: _, _, _, _ => none
  | '(' :: rest, sign, stack, [], false, acc =>
      splitFactorsP rest sign (sign :: stack) [] false acc
  | '(' :: _, _, _, _, _, _ => none
  | ')' :: rest, sign, base :: stack, cur, afterGroup, acc =>
      if cur.isEmpty && !afterGroup then none
      else splitFactorsP rest base stack [] true
        (if cur.isEmpty then acc else acc ++ [(sign, cur.reverse)])
  | ')' :: _, _, [], _, _, _ => none
  | '.' :: rest, sign, stack, cur, afterGroup, acc =>
      if cur.isEmpty && !afterGroup then none
      else splitFactorsP rest (stack.head?.getD 1) stack [] false
        (if cur.isEmpty then acc else acc ++ [(sign, cur.reverse)])
  | '/' :: rest, sign, stack, cur, afterGroup, acc =>
      if cur.isEmpty && !afterGroup then none
      else splitFactorsP rest (-(stack.head?.getD 1)) stack [] false
        (if cur.isEmpty then acc else acc ++ [(sign, cur.reverse)])
  | c :: rest, sign, stack, cur, false, acc =>
      splitFactorsP rest sign stack (c :: cur) false acc
  | _ :: _, _, _, _, true, _ => none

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
  family : String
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
        .linear, "", "1"⟩
    else
      match lookupUnitChars codeChars with
      | none => none
      | some u =>
        if u.kind = .affine && e ≠ 1 then none
        else if (u.kind = .logarithmic || u.kind = .arbitrary
            || u.kind = .equivalent) && e ≠ 1 then none
        else
          some ⟨u.dim.scale e, coeff.mul (u.factor.powInt e),
            if u.kind = .affine then u.offset else Exact.zero,
            u.kind, u.family,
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
  /-- Equivalent family ("eq"/"osm") when kind is equivalent. -/
  family : String
deriving Repr

private def insertSorted (s : String) : List String → List String
  | [] => [s]
  | x :: rest => if s ≤ x then s :: x :: rest else x :: insertSorted s rest

private def sortStrings : List String → List String
  | [] => []
  | s :: rest => insertSorted s (sortStrings rest)

/-- Parse a UCUM expression in the declared subset. Affine and
    logarithmic units are valid only standing alone with exponent
    1. Arbitrary and equivalent units may compound with linear
    factors (`[IU]/L`, `mEq/L`) — exactly one fenced factor, at
    exponent 1 — and carry their fence into the parsed unit.
    Anything else is `none`, printed as failure. -/
def parseUnit (expr : String) : Option ParsedUnit :=
  let (clean, ann) := stripAnnotations expr.toList false [] []
  if clean.isEmpty then none
  else
    match splitFactorsP clean 1 [] [] false [] with
    | none => none
    | some factors =>
      match factors.mapM (fun (sign, cs) => parseFactor sign cs) with
      | none => none
      | some fs =>
        let fenced := fs.filter (fun f => f.kind ≠ .linear)
        if fenced.length > 1 then none
        else if fenced.any (fun f =>
            f.kind = .affine || f.kind = .logarithmic)
            && fs.length ≠ 1 then none
        else
          let dim := fs.foldl (fun d f => d.add f.dim) Dimension.zero
          let factor := fs.foldl (fun a f => a.mul f.factor) Exact.one
          let kind := match fenced with
            | [f] => f.kind
            | _ => .linear
          let family := match fenced with
            | [f] => f.family
            | _ => ""
          let offset := match fs with
            | [f] => f.offset
            | _ => Exact.zero
          let canonical :=
            String.intercalate "."
              (sortStrings (fs.map ParsedFactor.canonical))
          some ⟨expr, canonical, String.mk ann, dim, factor, offset,
            kind, family⟩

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

/-- Convert, or `none`: dimension mismatch; a logarithmic or
    arbitrary unit on either side (fenced, never converted, even
    compounded); or an equivalent unit converting outside its
    declared family (mEq/L never becomes mmol/L here). -/
def convert (q : Quantity) (target : ParsedUnit) : Option Quantity :=
  if q.unit.dim ≠ target.dim then none
  else if q.unit.kind = .logarithmic || q.unit.kind = .arbitrary
      || target.kind = .logarithmic || target.kind = .arbitrary then none
  else if (q.unit.kind = .equivalent || target.kind = .equivalent)
      && !(q.unit.kind = .equivalent && target.kind = .equivalent
        && q.unit.family = target.family) then none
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

/-! ## Subset expansion conformance (2026-12-21)

The seven spellings the smoke suite printed as failures,
inspected one by one. Six now parse under declared rules; the
BSA decimal denominator still fails in this layer by design. -/

/-- U/L parses (catalytic activity per volume) and converts by
    its definition: 60 U/L = 60 umol/min/L exactly. -/
theorem enzyme_unit_convert :
    Exact.crossEq
      ((convertValue ⟨60, 1⟩ "U/L" "umol/min/L").getD Exact.zero)
      ⟨60, 1⟩ := by
  decide

/-- mEq/L converts inside the eq family: 1000 mEq/L = 1 eq/L. -/
theorem meq_within_family :
    Exact.crossEq
      ((convertValue ⟨1000, 1⟩ "mEq/L" "eq/L").getD Exact.zero)
      ⟨1, 1⟩ := by
  decide

/-- But mEq/L never silently becomes mmol/L: the species charge
    is not in the unit. Quantity-kind fence, printed. -/
theorem meq_not_mmol :
    convertValue ⟨1, 1⟩ "mEq/L" "mmol/L" = none ∧
    convertValue ⟨1, 1⟩ "mmol/L" "mEq/L" = none := by
  constructor <;> decide

/-- osmol/kg converts inside the osm family
    (1000 mosm/kg = 1 osmol/kg) and never to mol/kg. -/
theorem osmol_family_fence :
    Exact.crossEq
        ((convertValue ⟨1000, 1⟩ "mosm/kg" "osmol/kg").getD
          Exact.zero) ⟨1, 1⟩ ∧
    convertValue ⟨1, 1⟩ "osmol/kg" "mol/kg" = none := by
  constructor <;> decide

/-- Femto prefix: fL is a volume; 10^9 fL = 1 uL exactly. -/
theorem femtoliter_convert :
    ((parseUnit "fL").map ParsedUnit.dim) =
        some ⟨3, 0, 0, 0, 0, 0, 0⟩ ∧
    Exact.crossEq
      ((convertValue ⟨1000000000, 1⟩ "fL" "uL").getD Exact.zero)
      ⟨1, 1⟩ := by
  constructor <;> decide

/-- Parenthesised denominator groups: ug/(kg.min) is the same
    unit as ug.kg-1.min-1, dimension and factor. -/
theorem parenthesised_denominator :
    ((parseUnit "ug/(kg.min)").map ParsedUnit.dim) =
        ((parseUnit "ug.kg-1.min-1").map ParsedUnit.dim) ∧
    Exact.crossEq
      (((parseUnit "ug/(kg.min)").map ParsedUnit.factor).getD
        Exact.zero)
      (((parseUnit "ug.kg-1.min-1").map ParsedUnit.factor).getD
        Exact.zero) := by
  constructor <;> decide

/-- Malformed grouping fails printed: unbalanced, empty group,
    exponent after a group. -/
theorem malformed_parentheses_none :
    (parseUnit "ug/(kg.min").isNone = true ∧
    (parseUnit "ug/()").isNone = true ∧
    (parseUnit "ug/(kg.min)2").isNone = true := by
  constructor <;> decide

/-- [IU]/L parses as a compounded arbitrary unit and receipts,
    but never converts — not to [IU]/mL, not to plain 1/L. -/
theorem iu_compound_fenced :
    ((parseUnit "[IU]/L").map ParsedUnit.kind) =
        some UnitKind.arbitrary ∧
    convertValue ⟨5, 1⟩ "[IU]/L" "[IU]/mL" = none ∧
    convertValue ⟨5, 1⟩ "[IU]/L" "1/L" = none := by
  refine ⟨by decide, by decide, by decide⟩

/-- The BSA decimal denominator still fails in Measure: 1.73_m2
    is a normalisation annotation, not a unit factor. The FHIR
    bridge declares the repair; this layer does not guess. -/
theorem bsa_decimal_not_a_unit :
    (parseUnit "mL/(min.1.73_m2)").isNone = true := by
  decide

/-! ## Coverage tranche conformance (2026-12-21) -/

theorem tranche_prefixes_and_rad :
    (parseUnit "Ym").isSome = true ∧ (parseUnit "ym").isSome = true ∧
    (parseUnit "KiBy").isSome = true ∧ (parseUnit "rad").isSome = true ∧
    convertValue ⟨1, 1⟩ "rad" "1" = none ∧
    Exact.crossEq ((convertValue ⟨1000, 1⟩ "mrad" "rad").getD Exact.zero) ⟨1, 1⟩ := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide⟩

theorem tranche_si_and_kinds :
    Exact.crossEq ((convertValue ⟨1, 1⟩ "T" "G").getD Exact.zero) ⟨10000, 1⟩ ∧
    convertValue ⟨1, 1⟩ "Bq" "Hz" = none ∧
    convertValue ⟨1, 1⟩ "Gy" "Sv" = none ∧
    Exact.crossEq ((convertValue ⟨1, 1⟩ "By" "bit").getD Exact.zero) ⟨8, 1⟩ ∧
    Exact.crossEq ((convertValue ⟨49167, 100⟩ "[degR]" "K").getD Exact.zero) ⟨5463, 20⟩ := by
  refine ⟨by decide, by decide, by decide, by decide, by decide⟩

theorem tranche_exact_customary :
    Exact.crossEq ((convertValue ⟨1, 1⟩ "[mi_i]" "m").getD Exact.zero) ⟨1609344, 1000⟩ ∧
    Exact.crossEq ((convertValue ⟨1, 1⟩ "[gal_us]" "L").getD Exact.zero) ⟨3785411784, 1000000000⟩ := by
  constructor <;> decide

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
   | .equivalent =>
     ["equivalent unit: converts only within family " ++ u.family
       ++ ", never to plain amount"]
   | .affine => ["affine unit: offset applied on conversion"]
   | .linear => []⟩

theorem receipt_annotation_carried :
    ((parseUnit "mg{creatinine}/dL").map
      (fun u => (receiptOf u).annotation)) = some "creatinine" := by
  decide

end Steward.Measure
