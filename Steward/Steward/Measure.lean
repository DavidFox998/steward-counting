/-
  Steward.Measure — verified measurement: UCUM quantities with receipts.

  Operation No Quarter foundation layer. Exact rational magnitudes
  (no floats anywhere), UCUM unit-expression parsing for a declared
  subset, dimension vectors, affine temperature, logarithmic,
  special and arbitrary units fenced (never silently converted),
  annotations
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

theorem Exact.mul_pos {a b : Exact}
    (ha : 0 < a.num) (hb : 0 < b.num)
    (ha' : 0 < a.den) (hb' : 0 < b.den) :
    0 < (a.mul b).num ∧ 0 < (a.mul b).den :=
  ⟨Int.mul_pos ha hb, Nat.mul_pos ha' hb'⟩

theorem Exact.inv_pos {a : Exact}
    (ha : 0 < a.num) (ha' : 0 < a.den) :
    0 < a.inv.num ∧ 0 < a.inv.den := by
  unfold Exact.inv
  rw [if_pos (Int.le_of_lt ha)]
  exact ⟨Int.ofNat_pos.mpr ha', Int.natAbs_pos.mpr (Int.ne_of_gt ha)⟩

theorem Exact.powNat_pos {a : Exact} (n : Nat)
    (ha : 0 < a.num) (ha' : 0 < a.den) :
    0 < (a.powNat n).num ∧ 0 < (a.powNat n).den := by
  induction n with
  | zero => exact ⟨by unfold Exact.powNat Exact.one; decide, by unfold Exact.powNat Exact.one; decide⟩
  | succ n ih =>
    unfold Exact.powNat
    exact Exact.mul_pos ha ih.1 ha' ih.2

theorem Exact.powInt_pos {a : Exact} (e : Int)
    (ha : 0 < a.num) (ha' : 0 < a.den) :
    0 < (a.powInt e).num ∧ 0 < (a.powInt e).den := by
  unfold Exact.powInt
  split
  · exact Exact.powNat_pos _ ha ha'
  · exact Exact.powNat_pos _
      (Exact.inv_pos ha ha').1 (Exact.inv_pos ha ha').2

/-- Exact magnitude spelling: `-?digits` or `-?digits/digits`,
    denominator positive. Decimals and floats are refused:
    exactness is declared at entry, never recovered. Shared by
    every receipt schema (Batch, Pipeline) so one spelling rule
    governs all magnitudes. -/
def Exact.parse (s : String) : Option Exact :=
  let parseNat (t : String) : Option Nat :=
    if t.isEmpty || !(t.toList.all (fun c => '0' ≤ c && c ≤ '9'))
    then none
    else some (t.toList.foldl
      (fun acc c => acc * 10 + (c.toNat - 48)) 0)
  let parseInt (t : String) : Option Int :=
    if t.toList.head? == some '-' then
      (parseNat (t.drop 1)).map (fun n => -(n : Int))
    else (parseNat t).map (fun n => (n : Int))
  let rec splitSlash : List Char → List (List Char)
    | [] => [[]]
    | '/' :: rest => [] :: splitSlash rest
    | c :: rest => match splitSlash rest with
        | part :: parts => (c :: part) :: parts
        | [] => [[c]]
  match (splitSlash s.toList).map String.mk with
  | [num] => (parseInt num).map (fun n => ⟨n, 1⟩)
  | [num, den] => do
      let n ← parseInt num
      let d ← parseNat den
      if d == 0 then none else some ⟨n, d⟩
  | _ => none

theorem exact_parse_spelling :
    Exact.parse "19/20" = some ⟨19, 20⟩ ∧
    Exact.parse "-3" = some ⟨-3, 1⟩ ∧
    Exact.parse "1.5" = none ∧
    Exact.parse "1/0" = none := by decide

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
    convert by factor and offset. Logarithmic, special (non-ratio
    scales that are neither affine nor logarithmic: prism
    diopter, percent of slope, Shannon bit, amplitude spectral
    density) and arbitrary units are fenced: they parse and
    receipt, but never convert. Affine, logarithmic and special
    together are the special units of UCUM §21: no product,
    quotient or power (§22.1); scaling by a prefix or a numeric
    factor only (§22.3-5), where the declared subset admits it.
    Equivalent units (eq, osm) are quantity-kind fenced: exact
    factors, but conversion only within the same declared family,
    never to plain amount (mol). -/
inductive UnitKind where
  | linear
  | affine
  | logarithmic
  | arbitrary
  | equivalent
  | special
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

/-- Arbitrary unit: parses and receipts, never converts. -/
private def arb (code : String) : UnitDef :=
  ⟨code, Dimension.zero, Exact.one, Exact.zero, .arbitrary, ""⟩

/-- Logarithmic unit: parses and receipts, never converts. -/
private def logu (code : String) : UnitDef :=
  ⟨code, Dimension.zero, Exact.one, Exact.zero, .logarithmic, ""⟩

/-- Special unit on a non-ratio scale, neither affine nor
    logarithmic (tan/sqrt/ld definitions): parses and receipts,
    never converts, never compounds. `dim` is the dimension of
    the corresponding proper unit. -/
private def spec (code : String) (dim : Dimension) : UnitDef :=
  ⟨code, dim, Exact.one, Exact.zero, .special, ""⟩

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
  -- [degR] is a ratio scale (absolute zero, 5/9 K per degree):
  -- a proper linear unit, not affine/special. It compounds and
  -- takes powers (J/[degR]); it is non-metric, so no prefix.
  lin "[degR]" dimTh ⟨5, 9⟩,
  ⟨"Np", Dimension.zero, Exact.one, Exact.zero, .logarithmic, ""⟩,
  ⟨"[iU]", Dimension.zero, Exact.one, Exact.zero, .arbitrary, ""⟩,
  -- Tranche 2 (2026-12-21): customary atoms, definitions stated
  -- independently (international inch/pound, US survey foot
  -- 1200/3937 m, imperial gallon 4.54609 L, grain = lb/7000).
  -- British _br lengths use the conventional pre-1959 inch
  -- 2.539998 cm; pied chain uses conventional 32.48 cm;
  -- printer point conventional 0.013837 in. Circular mil is
  -- pi/4 mil^2, irrational: arbitrary-fenced, never approximated.
  lin "[fth_i]" dimL ⟨1143, 625⟩,
  lin "[kn_i]" ⟨1, 0, -1, 0, 0, 0, 0⟩ ⟨463, 900⟩,
  lin "[sin_i]" ⟨2, 0, 0, 0, 0, 0, 0⟩ ⟨16129, 25000000⟩,
  lin "[sft_i]" ⟨2, 0, 0, 0, 0, 0, 0⟩ ⟨145161, 1562500⟩,
  lin "[syd_i]" ⟨2, 0, 0, 0, 0, 0, 0⟩ ⟨1306449, 1562500⟩,
  lin "[cin_i]" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨2048383, 125000000000⟩,
  lin "[cft_i]" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨55306341, 1953125000⟩,
  lin "[cyd_i]" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨1493271207, 1953125000⟩,
  lin "[bf_i]" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨18435447, 7812500000⟩,
  lin "[cr_i]" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨884901456, 244140625⟩,
  lin "[mil_i]" dimL ⟨127, 5000000⟩,
  arb "[cml_i]",
  lin "[hd_i]" dimL ⟨127, 1250⟩,
  lin "[acr_ft]" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨75271680000000, 61023377953⟩,
  lin "[acr_i]" ⟨2, 0, 0, 0, 0, 0, 0⟩ ⟨316160658, 78125⟩,
  lin "[ft_us]" dimL ⟨1200, 3937⟩,
  lin "[yd_us]" dimL ⟨3600, 3937⟩,
  lin "[in_us]" dimL ⟨100, 3937⟩,
  lin "[rd_us]" dimL ⟨19800, 3937⟩,
  lin "[ch_us]" dimL ⟨79200, 3937⟩,
  lin "[lk_us]" dimL ⟨792, 3937⟩,
  lin "[rch_us]" dimL ⟨120000, 3937⟩,
  lin "[rlk_us]" dimL ⟨1200, 3937⟩,
  lin "[fth_us]" dimL ⟨7200, 3937⟩,
  lin "[fur_us]" dimL ⟨792000, 3937⟩,
  lin "[mi_us]" dimL ⟨6336000, 3937⟩,
  lin "[acr_us]" ⟨2, 0, 0, 0, 0, 0, 0⟩ ⟨62726400000, 15499969⟩,
  lin "[srd_us]" ⟨2, 0, 0, 0, 0, 0, 0⟩ ⟨392040000, 15499969⟩,
  lin "[smi_us]" ⟨2, 0, 0, 0, 0, 0, 0⟩ ⟨40144896000000, 15499969⟩,
  lin "[sct]" ⟨2, 0, 0, 0, 0, 0, 0⟩ ⟨40144896000000, 15499969⟩,
  lin "[twp]" ⟨2, 0, 0, 0, 0, 0, 0⟩ ⟨1445216256000000, 15499969⟩,
  lin "[mil_us]" dimL ⟨1, 39370⟩,
  lin "[in_br]" dimL ⟨1269999, 50000000⟩,
  lin "[ft_br]" dimL ⟨3809997, 12500000⟩,
  lin "[rd_br]" dimL ⟨125729901, 25000000⟩,
  lin "[ch_br]" dimL ⟨125729901, 6250000⟩,
  lin "[lk_br]" dimL ⟨125729901, 625000000⟩,
  lin "[fth_br]" dimL ⟨11429991, 6250000⟩,
  lin "[pc_br]" dimL ⟨3809997, 5000000⟩,
  lin "[yd_br]" dimL ⟨11429991, 12500000⟩,
  lin "[mi_br]" dimL ⟨125729901, 78125⟩,
  lin "[nmi_br]" dimL ⟨144779886, 78125⟩,
  lin "[kn_br]" ⟨1, 0, -1, 0, 0, 0, 0⟩ ⟨8043327, 15625000⟩,
  lin "[acr_br]" ⟨2, 0, 0, 0, 0, 0, 0⟩ ⟨15808008005469801, 3906250000000⟩,
  lin "[bbl_us]" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨9936705933, 62500000000⟩,
  lin "[gil_us]" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨473176473, 4000000000000⟩,
  lin "[fdr_us]" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨473176473, 128000000000000⟩,
  lin "[min_us]" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨157725491, 2560000000000000⟩,
  lin "[crd_us]" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨884901456, 244140625⟩,
  lin "[bu_us]" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨220244188543, 6250000000000⟩,
  lin "[gal_wi]" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨220244188543, 50000000000000⟩,
  lin "[pk_us]" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨220244188543, 25000000000000⟩,
  lin "[dqt_us]" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨220244188543, 200000000000000⟩,
  lin "[dpt_us]" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨220244188543, 400000000000000⟩,
  lin "[tbs_us]" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨473176473, 32000000000000⟩,
  lin "[tsp_us]" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨157725491, 32000000000000⟩,
  lin "[cup_us]" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨473176473, 2000000000000⟩,
  lin "[foz_m]" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨3, 100000⟩,
  lin "[cup_m]" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨3, 12500⟩,
  lin "[tsp_m]" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨1, 200000⟩,
  lin "[tbs_m]" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨3, 200000⟩,
  lin "[gal_br]" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨454609, 100000000⟩,
  lin "[pk_br]" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨454609, 50000000⟩,
  lin "[bu_br]" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨454609, 12500000⟩,
  lin "[qt_br]" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨454609, 400000000⟩,
  lin "[pt_br]" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨454609, 800000000⟩,
  lin "[gil_br]" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨454609, 3200000000⟩,
  lin "[foz_br]" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨454609, 16000000000⟩,
  lin "[fdr_br]" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨454609, 128000000000⟩,
  lin "[min_br]" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨454609, 7680000000000⟩,
  lin "[gr]" dimM ⟨6479891, 100000000000⟩,
  lin "[dr_av]" dimM ⟨45359237, 25600000000⟩,
  lin "[scwt_av]" dimM ⟨45359237, 1000000⟩,
  lin "[lcwt_av]" dimM ⟨317514659, 6250000⟩,
  lin "[ston_av]" dimM ⟨45359237, 50000⟩,
  lin "[lton_av]" dimM ⟨317514659, 312500⟩,
  lin "[stone_av]" dimM ⟨317514659, 50000000⟩,
  lin "[pwt_tr]" dimM ⟨19439673, 12500000000⟩,
  lin "[oz_tr]" dimM ⟨19439673, 625000000⟩,
  lin "[lb_tr]" dimM ⟨58319019, 156250000⟩,
  lin "[sc_ap]" dimM ⟨6479891, 5000000000⟩,
  lin "[dr_ap]" dimM ⟨19439673, 5000000000⟩,
  lin "[oz_ap]" dimM ⟨19439673, 625000000⟩,
  lin "[lb_ap]" dimM ⟨58319019, 156250000⟩,
  lin "[oz_m]" dimM ⟨7, 250⟩,
  lin "[lne]" dimL ⟨127, 60000⟩,
  lin "[pnt]" dimL ⟨127, 360000⟩,
  lin "[pca]" dimL ⟨127, 30000⟩,
  lin "[pnt_pr]" dimL ⟨1757299, 5000000000⟩,
  lin "[pca_pr]" dimL ⟨5271897, 1250000000⟩,
  lin "[pied]" dimL ⟨203, 625⟩,
  lin "[pouce]" dimL ⟨203, 7500⟩,
  lin "[ligne]" dimL ⟨203, 90000⟩,
  lin "[didot]" dimL ⟨203, 540000⟩,
  lin "[cicero]" dimL ⟨203, 45000⟩,
  -- Tranche 3: dimless/time/constants/cgs/heat/clinical/misc.
  -- Irrational or kind-bound atoms (pi, pc, Gb, Lmb, MET, PRU)
  -- are family-fenced equivalents; arbitrary clinical units and
  -- homeopathic potencies parse/receipt and never convert;
  -- B[...] levels are logarithmic-fenced. Conventional factors
  -- (cal/Btu variants, m[H2O]) stated as conventions.
  lin "10*" ⟨0, 0, 0, 0, 0, 0, 0⟩ ⟨10, 1⟩,
  lin "10^" ⟨0, 0, 0, 0, 0, 0, 0⟩ ⟨10, 1⟩,
  equiv "[pi]" "pi" ⟨0, 0, 0, 0, 0, 0, 0⟩ ⟨1, 1⟩,
  lin "[ppth]" ⟨0, 0, 0, 0, 0, 0, 0⟩ ⟨1, 1000⟩,
  lin "[pptr]" ⟨0, 0, 0, 0, 0, 0, 0⟩ ⟨1, 1000000000000⟩,
  lin "a_t" ⟨0, 0, 1, 0, 0, 0, 0⟩ ⟨3944615652, 125⟩,
  lin "a" ⟨0, 0, 1, 0, 0, 0, 0⟩ ⟨31557600, 1⟩,
  lin "mo_s" ⟨0, 0, 1, 0, 0, 0, 0⟩ ⟨318930372, 125⟩,
  lin "mo_j" ⟨0, 0, 1, 0, 0, 0, 0⟩ ⟨2629800, 1⟩,
  lin "mo_g" ⟨0, 0, 1, 0, 0, 0, 0⟩ ⟨2629746, 1⟩,
  lin "mo" ⟨0, 0, 1, 0, 0, 0, 0⟩ ⟨2629800, 1⟩,
  equiv "u" "u" ⟨0, 1, 0, 0, 0, 0, 0⟩ ⟨8302695333, 5000000000000000000000000000000000000⟩,
  lin "eV" ⟨2, 1, -2, 0, 0, 0, 0⟩ ⟨801088317, 5000000000000000000000000000⟩,
  lin "AU" ⟨1, 0, 0, 0, 0, 0, 0⟩ ⟨149597870700, 1⟩,
  equiv "pc" "pc" ⟨1, 0, 0, 0, 0, 0, 0⟩ ⟨1, 1⟩,
  equiv "[c]" "[c]" ⟨1, 0, -1, 0, 0, 0, 0⟩ ⟨1, 1⟩,
  equiv "[h]" "[h]" ⟨2, 1, -1, 0, 0, 0, 0⟩ ⟨1, 1⟩,
  equiv "[k]" "[k]" ⟨2, 1, -2, 0, -1, 0, 0⟩ ⟨1, 1⟩,
  equiv "[eps_0]" "[eps_0]" ⟨-3, -1, 4, 2, 0, 0, 0⟩ ⟨1, 1⟩,
  equiv "[mu_0]" "[mu_0]" ⟨1, 1, -2, -2, 0, 0, 0⟩ ⟨1, 1⟩,
  equiv "[e]" "[e]" ⟨0, 0, 1, 1, 0, 0, 0⟩ ⟨1, 1⟩,
  equiv "[m_e]" "[m_e]" ⟨0, 1, 0, 0, 0, 0, 0⟩ ⟨1, 1⟩,
  equiv "[m_p]" "[m_p]" ⟨0, 1, 0, 0, 0, 0, 0⟩ ⟨1, 1⟩,
  equiv "[G]" "[G]" ⟨3, -1, -2, 0, 0, 0, 0⟩ ⟨1, 1⟩,
  equiv "[g]" "[g]" ⟨1, 0, -2, 0, 0, 0, 0⟩ ⟨1, 1⟩,
  lin "atm" ⟨-1, 1, -2, 0, 0, 0, 0⟩ ⟨101325, 1⟩,
  lin "gf" ⟨1, 1, -2, 0, 0, 0, 0⟩ ⟨196133, 20000000⟩,
  lin "[lbf_av]" ⟨1, 1, -2, 0, 0, 0, 0⟩ ⟨8896443230521, 2000000000000⟩,
  lin "Ky" ⟨-1, 0, 0, 0, 0, 0, 0⟩ ⟨100, 1⟩,
  lin "Bi" ⟨0, 0, 0, 1, 0, 0, 0⟩ ⟨10, 1⟩,
  equiv "Gb" "Gb" ⟨0, 0, 0, 1, 0, 0, 0⟩ ⟨1, 1⟩,
  lin "sb" ⟨-2, 0, 0, 0, 0, 0, 1⟩ ⟨10000, 1⟩,
  equiv "Lmb" "Lmb" ⟨-2, 0, 0, 0, 0, 0, 1⟩ ⟨1, 1⟩,
  lin "ph" ⟨-2, 0, 0, 0, 0, 0, 1⟩ ⟨10000, 1⟩,
  equiv "Ci" "Bq" ⟨0, 0, -1, 0, 0, 0, 0⟩ ⟨37000000000, 1⟩,
  equiv "R" "R" ⟨0, -1, 1, 1, 0, 0, 0⟩ ⟨129, 500000⟩,
  equiv "RAD" "Gy" ⟨2, 0, -2, 0, 0, 0, 0⟩ ⟨1, 100⟩,
  equiv "REM" "Sv" ⟨2, 0, -2, 0, 0, 0, 0⟩ ⟨1, 100⟩,
  ⟨"[degRe]", dimTh, ⟨5, 4⟩, ⟨5463, 20⟩, .affine, ""⟩,
  lin "cal_[15]" ⟨2, 1, -2, 0, 0, 0, 0⟩ ⟨20929, 5000⟩,
  lin "cal_[20]" ⟨2, 1, -2, 0, 0, 0, 0⟩ ⟨41819, 10000⟩,
  lin "cal_m" ⟨2, 1, -2, 0, 0, 0, 0⟩ ⟨209501, 50000⟩,
  lin "cal_th" ⟨2, 1, -2, 0, 0, 0, 0⟩ ⟨523, 125⟩,
  lin "cal" ⟨2, 1, -2, 0, 0, 0, 0⟩ ⟨523, 125⟩,
  lin "[Cal]" ⟨2, 1, -2, 0, 0, 0, 0⟩ ⟨4184, 1⟩,
  lin "[Btu_39]" ⟨2, 1, -2, 0, 0, 0, 0⟩ ⟨105967, 100⟩,
  lin "[Btu_59]" ⟨2, 1, -2, 0, 0, 0, 0⟩ ⟨5274, 5⟩,
  lin "[Btu_60]" ⟨2, 1, -2, 0, 0, 0, 0⟩ ⟨26367, 25⟩,
  lin "[Btu_m]" ⟨2, 1, -2, 0, 0, 0, 0⟩ ⟨105587, 100⟩,
  lin "[Btu_th]" ⟨2, 1, -2, 0, 0, 0, 0⟩ ⟨21087, 20⟩,
  lin "[Btu]" ⟨2, 1, -2, 0, 0, 0, 0⟩ ⟨21087, 20⟩,
  lin "[HP]" ⟨2, 1, -3, 0, 0, 0, 0⟩ ⟨37284993579113511, 50000000000000⟩,
  lin "tex" ⟨-1, 1, 0, 0, 0, 0, 0⟩ ⟨1, 1000000⟩,
  lin "[den]" ⟨-1, 1, 0, 0, 0, 0, 0⟩ ⟨1, 9000000⟩,
  lin "m[H2O]" ⟨-1, 1, -2, 0, 0, 0, 0⟩ ⟨196133, 20⟩,
  lin "m[Hg]" ⟨-1, 1, -2, 0, 0, 0, 0⟩ ⟨26664477483, 200000⟩,
  lin "[in_i'H2O]" ⟨-1, 1, -2, 0, 0, 0, 0⟩ ⟨24908891, 100000⟩,
  lin "[in_i'Hg]" ⟨-1, 1, -2, 0, 0, 0, 0⟩ ⟨3386388640341, 1000000000⟩,
  lin "[PRU]" ⟨-4, 1, -1, 0, 0, 0, 0⟩ ⟨26664477483, 200⟩,
  lin "[wood'U]" ⟨-4, 1, -1, 0, 0, 0, 0⟩ ⟨79993432449, 10000⟩,
  lin "[diop]" ⟨-1, 0, 0, 0, 0, 0, 0⟩ ⟨1, 1⟩,
  spec "[p'diop]" Dimension.zero,
  spec "%[slope]" Dimension.zero,
  lin "[mesh_i]" ⟨-1, 0, 0, 0, 0, 0, 0⟩ ⟨5000, 127⟩,
  equiv "[Ch]" "Ch" ⟨1, 0, 0, 0, 0, 0, 0⟩ ⟨1, 3000⟩,
  lin "[drp]" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨1, 20000000⟩,
  lin "[hnsf'U]" ⟨0, 0, 0, 0, 0, 0, 0⟩ ⟨1, 1⟩,
  lin "[MET]" ⟨3, -1, -1, 0, 0, 0, 0⟩ ⟨7, 120000000⟩,
  logu "[hp'_X]",
  logu "[hp'_C]",
  logu "[hp'_M]",
  logu "[hp'_Q]",
  arb "[hp_X]",
  arb "[hp_C]",
  arb "[hp_M]",
  arb "[hp_Q]",
  arb "[kp_X]",
  arb "[kp_C]",
  arb "[kp_M]",
  arb "[kp_Q]",
  arb "[UA]",
  lin "g%" ⟨-3, 1, 0, 0, 0, 0, 0⟩ ⟨10, 1⟩,
  lin "[S]" ⟨0, 0, 1, 0, 0, 0, 0⟩ ⟨1, 10000000000000⟩,
  lin "[HPF]" ⟨0, 0, 0, 0, 0, 0, 0⟩ ⟨1, 1⟩,
  lin "[LPF]" ⟨0, 0, 0, 0, 0, 0, 0⟩ ⟨100, 1⟩,
  arb "[USP'U]",
  arb "[GPL'U]",
  arb "[MPL'U]",
  arb "[APL'U]",
  arb "[beth'U]",
  arb "[anti'Xa'U]",
  arb "[todd'U]",
  arb "[dye'U]",
  arb "[smgy'U]",
  arb "[bdsk'U]",
  arb "[ka'U]",
  arb "[knk'U]",
  arb "[mclg'U]",
  arb "[tb'U]",
  arb "[CCID_50]",
  arb "[TCID_50]",
  arb "[EID_50]",
  arb "[PFU]",
  arb "[FFU]",
  arb "[CFU]",
  arb "[IR]",
  arb "[BAU]",
  arb "[Amb'a'1'U]",
  arb "[PNU]",
  arb "[Lf]",
  arb "[D'ag'U]",
  arb "[FEU]",
  arb "[ELU]",
  arb "[EU]",
  lin "D" ⟨1, 0, 1, 1, 0, 0, 0⟩ ⟨1, 299792458000000000000000000000⟩,
  logu "B[SPL]",
  logu "B[V]",
  logu "B[mV]",
  logu "B[uV]",
  logu "B[10.nV]",
  logu "B[W]",
  logu "B[kW]",
  lin "st" ⟨3, 0, 0, 0, 0, 0, 0⟩ ⟨1, 1⟩,
  lin "Ao" ⟨1, 0, 0, 0, 0, 0, 0⟩ ⟨1, 10000000000⟩,
  lin "b" ⟨2, 0, 0, 0, 0, 0, 0⟩ ⟨1, 10000000000000000000000000000⟩,
  lin "att" ⟨-1, 1, -2, 0, 0, 0, 0⟩ ⟨980665, 10⟩,
  lin "mho" ⟨-2, -1, 3, 2, 0, 0, 0⟩ ⟨1, 1⟩,
  lin "[psi]" ⟨-1, 1, -2, 0, 0, 0, 0⟩ ⟨8896443230521, 1290320000⟩,
  equiv "circ" "deg" ⟨0, 0, 0, 0, 0, 0, 0⟩ ⟨360, 1⟩,
  equiv "sph" "sph" ⟨0, 0, 0, 0, 0, 0, 0⟩ ⟨1, 1⟩,
  lin "[car_m]" ⟨0, 1, 0, 0, 0, 0, 0⟩ ⟨1, 5000⟩,
  equiv "[car_Au]" "carAu" ⟨0, 0, 0, 0, 0, 0, 0⟩ ⟨1, 24⟩,
  lin "[smoot]" ⟨1, 0, 0, 0, 0, 0, 0⟩ ⟨8509, 5000⟩,
  spec "[m/s2/Hz^(1/2)]" ⟨1, 0, -2, 0, 0, 0, 0⟩,
  arb "[NTU]",
  arb "[FNU]",
  arb "[Shore_A_scale]",
  arb "[Shore_D_scale]",
  arb "[Shore_OO_scale]",
  lin "[Torr]" ⟨-1, 1, -2, 0, 0, 0, 0⟩ ⟨20265, 152⟩,
  spec "bit_s" Dimension.zero
]


set_option maxRecDepth 10000 in
/-- Finite positivity check, declared denominator: every entry
    of `unitTable`. No entry is exempt by kind; fenced kinds
    carry `Exact.one` or a positive factor by construction,
    and this check verifies that claim instead of trusting it. -/
theorem unitTable_factors_positive :
    unitTable.all (fun u => 0 < u.factor.num && 0 < u.factor.den)
      = true := by decide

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

/-- Finite positivity check, declared denominator: all 24
    prefix factors. -/
theorem prefixTable_factors_positive :
    prefixTable.all (fun p => 0 < p.2.num && 0 < p.2.den)
      = true := by decide

theorem prefixTable_count : prefixTable.length = 24 := by decide

def lookupExact (code : String) : Option UnitDef :=
  unitTable.find? (fun u => u.code = code)

private def hasPrefixChars : List Char → List Char → Bool
  | [], _ => true
  | _ :: _, [] => false
  | p :: ps, c :: cs => p = c && hasPrefixChars ps cs

/-- Declared metric set of this subset: the atoms that may take
    a prefix (UCUM §4/§11: only metric atoms combine with a
    prefix). Defined independently, by category, not transcribed
    from the UCUM essence table (license fence): SI base and
    derived units, SI-accepted and other units in standard metric
    use, the cgs metric family, clinical metric units, and
    information units. Everything else in `unitTable` is
    non-metric in this subset — customary and bracketed legacy
    atoms, calendar time (`min`, `h`, `d`), angle degrees,
    arbitrary units, constants — and a prefix on it is refused,
    printed as `none` (`kmin`, `k[in_i]`, `k[IU]`), even where a
    wider table might admit one: a refusal is a declared subset
    boundary, a false admission would be an error. -/
def metricCodes : List String := [
  -- SI base (UCUM basis: m s g rad K C cd) and SI derived
  "m", "s", "g", "rad", "K", "C", "cd", "A", "mol",
  "Hz", "N", "Pa", "J", "W", "V", "Ohm", "F", "S", "Wb", "T",
  "H", "lm", "lx", "Bq", "Gy", "Sv", "kat", "sr",
  -- SI-accepted / standard metric use
  "L", "l", "t", "ar", "bar", "eV", "pc", "cal", "u",
  "[c]", "[h]", "[k]", "[eps_0]", "[mu_0]", "[e]", "[m_e]",
  "[m_p]", "[G]", "[g]", "[ly]", "cal_[15]", "cal_[20]",
  "cal_m", "cal_IT", "cal_th", "g%", "D", "st",
  -- cgs and metric-legacy family
  "dyn", "erg", "Gal", "P", "St", "Mx", "G", "Oe", "Ky", "Bi",
  "Gb", "sb", "Lmb", "ph", "Ci", "R", "RAD", "REM", "gf",
  "mho", "[Torr]", "tex",
  -- clinical metric units
  "U", "eq", "Eq", "osm", "osmol", "m[H2O]", "m[Hg]",
  "[IU]", "[iU]", "[UA]",
  -- information units
  "bit", "By", "Bd"
]

/-- Special units that may be scaled by a prefix in this subset
    (UCUM §22.3): degree Celsius (SI practice, `mCel`) and the
    level units (`dB`, `dB[SPL]`, `cNp`). The other special
    units take no prefix here (`d[pH]`, `m[degF]` are `none`);
    numeric scaling (§22.5) remains available to all of them. -/
def specialScalingCodes : List String := [
  "Cel", "B", "Np", "B[SPL]", "B[V]", "B[mV]", "B[uV]",
  "B[10.nV]", "B[W]", "B[kW]"
]

/-- Exact table first (so `min`, `mol`, `cd`, `Pa`, `ph`, `Gb`
    win over any prefix reading), then the longest prefix whose
    remainder is a metric atom or a prefix-scalable special unit
    (UCUM §4.4). The scale factor multiplies the factor and
    leaves an affine offset unscaled: `x` in `mCel` is
    `x/1000` degrees Celsius, so kelvin is `x/1000 + 273.15` —
    the prefix scales the measurement value inside the special
    function (§22.4), it does not move the origin. -/
def lookupUnitChars (chars : List Char) : Option UnitDef :=
  match lookupExact (String.mk chars) with
  | some u => some u
  | none =>
    prefixTable.findSome? (fun (p, f) =>
      if hasPrefixChars p chars then
        match lookupExact (String.mk (chars.drop p.length)) with
        | some u =>
          if (metricCodes.contains u.code
              || specialScalingCodes.contains u.code)
              && (!(p = ['K','i'] || p = ['M','i']
                    || p = ['G','i'] || p = ['T','i'])
                  || u.code = "bit" || u.code = "By"
                  || u.code = "Bd") then
            some ⟨String.mk chars, u.dim, f.mul u.factor,
              u.offset, u.kind, u.family⟩
          else none
        | none => none
      else none)

def lookupUnit (code : String) : Option UnitDef :=
  lookupUnitChars code.toList

theorem factor_pos_of_mem_unitTable {u : UnitDef}
    (hu : u ∈ unitTable) :
    0 < u.factor.num ∧ 0 < u.factor.den := by
  have h := List.all_eq_true.mp unitTable_factors_positive u hu
  simpa using h

theorem factor_pos_of_mem_prefixTable {p : List Char × Exact}
    (hp : p ∈ prefixTable) :
    0 < p.2.num ∧ 0 < p.2.den := by
  have h := List.all_eq_true.mp prefixTable_factors_positive p hp
  simpa using h

theorem lookupExact_positive {code : String} {u : UnitDef}
    (h : lookupExact code = some u) :
    0 < u.factor.num ∧ 0 < u.factor.den :=
  factor_pos_of_mem_unitTable (List.mem_of_find?_eq_some h)

theorem findSome_prefix_positive
    (l : List (List Char × Exact))
    (hl : ∀ p ∈ l, 0 < p.2.num ∧ 0 < p.2.den)
    {chars : List Char} {u : UnitDef}
    (h : l.findSome? (fun (p, f) =>
      if hasPrefixChars p chars then
        match lookupExact (String.mk (chars.drop p.length)) with
        | some u =>
          if (metricCodes.contains u.code
              || specialScalingCodes.contains u.code)
              && (!(p = ['K','i'] || p = ['M','i']
                    || p = ['G','i'] || p = ['T','i'])
                  || u.code = "bit" || u.code = "By"
                  || u.code = "Bd") then
            some ⟨String.mk chars, u.dim, f.mul u.factor,
              u.offset, u.kind, u.family⟩
          else none
        | none => none
      else none) = some u) :
    0 < u.factor.num ∧ 0 < u.factor.den := by
  obtain ⟨pf, hmem, hsome⟩ := List.exists_of_findSome?_eq_some h
  obtain ⟨pc, fc⟩ := pf
  simp only [] at hsome
  split at hsome
  · split at hsome
    · rename_i v hv
      split at hsome
      · injection hsome with hsome
        subst hsome
        exact Exact.mul_pos
          (hl (pc, fc) hmem).1
          (lookupExact_positive hv).1
          (hl (pc, fc) hmem).2
          (lookupExact_positive hv).2
      · cases hsome
    · cases hsome
  · cases hsome
theorem lookupUnitChars_positive {chars : List Char} {u : UnitDef}
    (h : lookupUnitChars chars = some u) :
    0 < u.factor.num ∧ 0 < u.factor.den := by
  unfold lookupUnitChars at h
  split at h
  · rename_i v hv
    injection h with h
    subst h
    exact lookupExact_positive hv
  · exact findSome_prefix_positive prefixTable
      (fun p hp => factor_pos_of_mem_prefixTable hp) h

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

/-- Code characters outside brackets; inside brackets every
    character is literal until the matching `]`, so bracketed
    spellings containing grammar characters (`B[10.nV]`,
    `[m/s2/Hz^(1/2)]`) stay one code, while a trailing exponent
    outside brackets (`m2`, `[IU]2`) is still an exponent. -/
private def takeCodeIn : Nat → List Char → List Char × List Char
  | _, [] => ([], [])
  | depth, c :: rest =>
    if depth > 0 || isCodeChar c then
      let depth' := if c = '[' then depth + 1
        else if c = ']' && depth > 0 then depth - 1 else depth
      let (cs, r) := takeCodeIn depth' rest
      (c :: cs, r)
    else ([], c :: rest)

private def takeCode (chars : List Char) : List Char × List Char :=
  takeCodeIn 0 chars

/-- Validate and strip `{annotation}` segments (UCUM §6/§12),
    collecting their text. The annotation is preserved for the
    receipt and discarded semantically, as UCUM requires.
    Rules enforced, each refusal printed as `none`:
    * annotation text is nonempty printable ASCII without
      braces; braces never nest and must balance;
    * at most one annotation per component, placed after an
      annotatable unit (exponent included) or standing alone
      as a component, where it implies the unity `1`
      (`{beats}/min`, `g.m/{H.B.}` — §6.4, §50);
    * an annotation ends its component: `m{x}2`, `{x}m` and
      `m{x}{y}` are refused; a bare numeric factor takes no
      annotation except the unity (`1{x}` admitted, `2{x}`
      refused);
    * braces inside square brackets are atom spelling, not
      annotation; square brackets never nest (§5.4) and must
      balance. -/
private def stripAnnotations :
    List Char → Nat → Bool → List Char → List Char → List Char →
    List Char → Bool → Bool → Option (List Char × List Char)
  | [], depth, inAnn, _, acc, ann, _, _, _ =>
      if inAnn || depth ≠ 0 then none
      else some (acc.reverse, ann)
  | c :: rest, depth, true, annCur, acc, ann, cur, compAnn, _ =>
      if c = '}' then
        if annCur.isEmpty then none
        else stripAnnotations rest depth false [] acc
          (ann ++ annCur.reverse) cur true true
      else if c = '{' then none
      else stripAnnotations rest depth true (c :: annCur) acc ann
        cur compAnn false
  | c :: rest, depth, false, annCur, acc, ann, cur, compAnn,
      prevClose =>
      if prevClose && !(c = '.' || c = '/' || c = ')') then none
      else if c = '{' && depth = 0 then
        if compAnn then none
        else if cur.isEmpty then
          -- Annotation alone as a component implies unity (§6.4).
          stripAnnotations rest depth true [] ('1' :: acc) ann
            ['1'] compAnn false
        else if cur.all isDigitC && cur.reverse ≠ ['1'] then none
        else stripAnnotations rest depth true [] acc ann cur
          compAnn false
      else if c = '}' && depth = 0 then none
      else if c = '[' && depth > 0 then none
      else if c = ']' && depth = 0 then none
      else
        let depth' := if c = '[' then depth + 1
          else if c = ']' then depth - 1 else depth
        let isOp := depth = 0
          && (c = '.' || c = '/' || c = '(' || c = ')')
        stripAnnotations rest depth' false annCur (c :: acc) ann
          (if isOp then [] else c :: cur)
          (if isOp then false else compAnn) false

/-- Decimal-coefficient ambiguity fence: `2.5m` is not a UCUM
    term (no decimal factors, §8); the attached-coefficient
    extension must not launder it into `2 · 5m`. A digit, `.`,
    digits, then a code character outside brackets is refused.
    `2.5` (factor product) and `2.5.m` remain admitted. -/
private def hasDecimalCoeff : List Char → Nat → Bool
  | [], _ => false
  | '[' :: rest, depth => hasDecimalCoeff rest (depth + 1)
  | ']' :: rest, depth =>
      hasDecimalCoeff rest (if depth > 0 then depth - 1 else 0)
  | a :: '.' :: rest, 0 =>
      if isDigitC a then
        match rest with
        | b :: _ =>
          if isDigitC b then
            let (_, r) := takeDigits rest
            match r with
            | c :: _ => isCodeChar c || hasDecimalCoeff rest 0
            | [] => false
          else hasDecimalCoeff rest 0
        | [] => false
      else hasDecimalCoeff ('.' :: rest) 0
  | _ :: rest, depth => hasDecimalCoeff rest depth

/-- Split into signed factors at `.` and `/`, honouring
    parenthesised terms: a group after `/` negates every factor
    inside it (`ug/(kg.min)` = ug.kg-1.min-1), a group after `.`
    or at the start preserves signs, and groups nest. `/` outside
    a group negates only the next factor, as UCUM left-to-right
    evaluation requires. Malformed grouping — unbalanced, empty
    group, operator at a group boundary, juxtaposition or an
    exponent after `)` — is `none`, printed as failure.
    Bracketed spellings are literal: operators inside `[...]`
    do not split (`B[10.nV]`, `[m/s2/Hz^(1/2)]`).
    Arguments: chars, sign of the factor being accumulated, stack
    of enclosing group base signs, current factor (reversed),
    whether the previous token was a closing group, factors so
    far. -/
private def splitFactorsP :
    List Char → Int → List Int → List Char → Bool → Nat →
    List (Int × List Char) → Option (List (Int × List Char))
  | [], sign, [], cur, afterGroup, 0, acc =>
      if cur.isEmpty then
        if afterGroup then some acc else none
      else some (acc ++ [(sign, cur.reverse)])
  | [], _, _, _, _, _, _ => none
  | '(' :: rest, sign, stack, [], false, 0, acc =>
      splitFactorsP rest sign (sign :: stack) [] false 0 acc
  | ')' :: rest, sign, base :: stack, cur, afterGroup, 0, acc =>
      if cur.isEmpty && !afterGroup then none
      else splitFactorsP rest base stack [] true 0
        (if cur.isEmpty then acc else acc ++ [(sign, cur.reverse)])
  | '.' :: rest, sign, stack, cur, afterGroup, 0, acc =>
      if cur.isEmpty && !afterGroup then none
      else splitFactorsP rest (stack.head?.getD 1) stack [] false 0
        (if cur.isEmpty then acc else acc ++ [(sign, cur.reverse)])
  | '/' :: rest, sign, stack, cur, afterGroup, 0, acc =>
      if cur.isEmpty && !afterGroup then none
      else splitFactorsP rest (-(stack.head?.getD 1)) stack [] false 0
        (if cur.isEmpty then acc else acc ++ [(sign, cur.reverse)])
  | c :: rest, sign, stack, cur, afterGroup, depth, acc =>
      -- Inside brackets (depth > 0) every character is literal:
      -- `.` `/` `(` `)` there are spelling, not operators
      -- (`B[10.nV]`, `[m/s2/Hz^(1/2)]`).
      if afterGroup && depth = 0 then none
      else
        let depth' := if c = '[' then depth + 1
          else if c = ']' && depth > 0 then depth - 1 else depth
        splitFactorsP rest sign stack (c :: cur) false depth' acc

/-- Exponent suffix (UCUM §9): digits, optionally signed.
    `m2`, `m-1`, `m+2` are UCUM; `m^2` is not — the caret is
    atom spelling (`10^`, bracketed atoms), never an operator. -/
private def parseExponent : List Char → Option Int
  | [] => some 1
  | '+' :: ds =>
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

/-- A fold of positive factors over a positive accumulator
    stays positive. -/
theorem foldl_mul_factor_pos (fs : List ParsedFactor)
    (h : ∀ f ∈ fs, 0 < f.factor.num ∧ 0 < f.factor.den)
    {acc : Exact} (hacc : 0 < acc.num ∧ 0 < acc.den) :
    0 < (fs.foldl (fun a f => a.mul f.factor) acc).num
      ∧ 0 < (fs.foldl (fun a f => a.mul f.factor) acc).den := by
  induction fs generalizing acc with
  | nil => exact hacc
  | cons f rest ih =>
    simp only [List.foldl_cons]
    exact ih (fun g hg => h g (List.mem_cons_of_mem f hg))
      (Exact.mul_pos hacc.1 (h f (List.mem_cons_self f rest)).1
        hacc.2 (h f (List.mem_cons_self f rest)).2)

/-- Coefficient reading of one factor: `10*n` number-ten
    coefficient, plain integer coefficient, or unity when no
    digit leads. A bad `10*` spelling yields `Exact.zero`,
    which the caller refuses. -/
private def coeffOfChars (chars : List Char) : Exact × List Char :=
  match chars with
  | c :: _ =>
    if isDigitC c then
      let (ds, r) := takeDigits chars
      match r with
      | '*' :: r2 =>
        let (es, r3) := takeDigits r2
        if ds = ['1', '0'] && !es.isEmpty then
          (Exact.ofNat (10 ^ (parseNatChars es)), r3)
        else (Exact.zero, r)
      | _ => (Exact.ofNat (parseNatChars ds), r)
    else (Exact.one, chars)
  | [] => (Exact.one, chars)

private theorem coeffOfChars_spec (chars : List Char) :
    (coeffOfChars chars).1 = Exact.zero ∨
      (0 < (coeffOfChars chars).1.num
        ∧ 0 < (coeffOfChars chars).1.den) := by
  unfold coeffOfChars
  simp only []
  split
  · rename_i c tail
    split
    · split
      · split
        · right
          simp only [Exact.ofNat]
          exact ⟨Int.ofNat_pos.mpr
            (Nat.pos_pow_of_pos _ (by decide)), by decide⟩
        · left; rfl
      · by_cases hn : parseNatChars (takeDigits (c :: tail)).fst = 0
        · left; simp [Exact.ofNat, Exact.zero, hn]
        · right; simp [Exact.ofNat, Nat.pos_of_ne_zero hn]
    · right; simp [Exact.one]
  · right; simp [Exact.one]

/-- Parse one factor: optional coefficient (`10*n` or integer),
    unit code, optional exponent. `sign` is +1 or -1 from `/`. -/
private def parseFactor (sign : Int) (chars : List Char) :
    Option ParsedFactor :=
  -- The number-ten atoms `10*` / `10^` (factor 10, dimensionless)
  -- as a whole factor, with optional exponent: `10*.m`,
  -- `m/10*`, `10*-3`. When a unit code follows the exponent
  -- digits (`10*3{cells}/uL` after annotation stripping) the
  -- coefficient reading below applies instead; both readings
  -- give the same factor where they overlap (`10*3` = 1000).
  let tenAtom : Option (List Char) :=
    match chars with
    | '1' :: '0' :: '*' :: rest => some rest
    | '1' :: '0' :: '^' :: rest => some rest
    | _ => none
  match tenAtom with
  | some rest =>
    match parseExponent rest with
    | some exp =>
      let e := sign * exp
      if e = 0 then none
      else some ⟨Dimension.zero, (⟨10, 1⟩ : Exact).powInt e,
        Exact.zero, .linear, "",
        "10*" ++ (if e = 1 then "" else toString e)⟩
    | none =>
      -- Not a bare ten-atom factor; fall through to the
      -- coefficient reading (`10*3uL` and kin).
      parseFactorCoeff sign chars
  | none => parseFactorCoeff sign chars
where
  parseFactorCoeff (sign : Int) (chars : List Char) :
      Option ParsedFactor :=
    -- `*` is atom spelling (`10*`), not an operator: only
    -- the number-ten coefficient `10*n` is admitted; `2*3m`
    -- is refused, printed (`coeffOfChars` yields zero there).
    let (coeff, rest) : Exact × List Char := coeffOfChars chars
    let (codeChars, expChars) := takeCode rest
    match parseExponent expChars with
    | none => none
    | some exp =>
      let e := sign * exp
      if coeff.isZero then none
      else if codeChars.isEmpty && !expChars.isEmpty then none
      else if codeChars.isEmpty then
        some ⟨Dimension.zero, coeff.powInt sign, Exact.zero,
          .linear, "", "1"⟩
      else
        match lookupUnitChars codeChars with
        | none => none
        | some u =>
          -- Affine, logarithmic and special (non-ratio) units:
          -- exponent 1 only, and `parseUnit` keeps them alone
          -- apart from dimensionless scalar scaling. An attached
          -- coefficient scales them (§22.5): `2Cel` has factor 2
          -- and the unscaled offset, so 1·(2Cel) = 275.15 K.
          -- Arbitrary and equivalent units may carry any nonzero
          -- exponent — denominator included (`L/[IU]`, `m/eq`) —
          -- but never exponent 0, which would erase the fence.
          -- The equivalent family carries the exponent
          -- (`eq^-1`, `deg^-1`) so dimensionless kinds cannot
          -- convert across powers (`rad2` never becomes `rad-1`).
          if (u.kind = .affine || u.kind = .logarithmic
              || u.kind = .special) && e ≠ 1
          then none
          else if (u.kind = .arbitrary || u.kind = .equivalent)
              && e = 0 then none
          else
            some ⟨u.dim.scale e, coeff.mul (u.factor.powInt e),
              if u.kind = .affine then u.offset else Exact.zero,
              u.kind,
              if u.kind = .equivalent && e ≠ 1 then
                u.family ++ "^" ++ toString e
              else u.family,
              (String.mk codeChars) ++
                (if e = 1 then "" else toString e)⟩

theorem parseFactorCoeff_positive {sign : Int} {chars : List Char}
    {f : ParsedFactor}
    (h : parseFactor.parseFactorCoeff sign chars = some f) :
    0 < f.factor.num ∧ 0 < f.factor.den := by
  unfold parseFactor.parseFactorCoeff at h
  simp only [] at h
  split at h
  · cases h
  · rename_i exp _hexp
    split at h
    · cases h
    · rename_i hzero
      have hcoeffpos : 0 < (coeffOfChars chars).1.num
          ∧ 0 < (coeffOfChars chars).1.den := by
        have hspec := coeffOfChars_spec chars
        cases hspec with
        | inl hz =>
          exfalso
          exact hzero (by simp [hz, Exact.zero, Exact.isZero])
        | inr hp => exact hp
      split at h
      · cases h
      · split at h
        · injection h with h
          subst h
          exact Exact.powInt_pos sign hcoeffpos.1 hcoeffpos.2
        · split at h
          · cases h
          · rename_i u hu
            split at h
            · cases h
            · split at h
              · cases h
              · injection h with h
                subst h
                exact Exact.mul_pos hcoeffpos.1
                  (Exact.powInt_pos _
                    (lookupUnitChars_positive hu).1
                    (lookupUnitChars_positive hu).2).1
                  hcoeffpos.2
                  (Exact.powInt_pos _
                    (lookupUnitChars_positive hu).1
                    (lookupUnitChars_positive hu).2).2

theorem parseFactor_positive {sign : Int} {chars : List Char}
    {f : ParsedFactor}
    (h : parseFactor sign chars = some f) :
    0 < f.factor.num ∧ 0 < f.factor.den := by
  unfold parseFactor at h
  simp only [] at h
  split at h
  · split at h
    · split at h
      · cases h
      · injection h with h
        subst h
        exact Exact.powInt_pos _ (by decide) (by decide)
    · exact parseFactorCoeff_positive h
  · exact parseFactorCoeff_positive h

private theorem mem_of_mapM_parseFactor
    {factors : List (Int × List Char)} {fs : List ParsedFactor}
    {f : ParsedFactor}
    (h : factors.mapM (fun (sign, cs) => parseFactor sign cs)
      = some fs)
    (hf : f ∈ fs) :
    ∃ sign cs, parseFactor sign cs = some f := by
  induction factors generalizing fs with
  | nil =>
    simp at h
    subst h
    cases hf
  | cons hd tl ih =>
    obtain ⟨sign, cs⟩ := hd
    simp only [List.mapM_cons] at h
    cases hhead : parseFactor sign cs with
    | none => simp [hhead] at h
    | some g =>
      cases htail : tl.mapM (fun (sign, cs) => parseFactor sign cs) with
      | none => simp [hhead, htail] at h
      | some gs =>
        simp [hhead, htail] at h
        subst h
        cases hf with
        | head => exact ⟨sign, cs, hhead⟩
        | tail _ hf => exact ih htail hf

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

/-- Parse a UCUM expression in the declared subset. Affine,
    logarithmic and special (non-ratio) units take part in no
    product, quotient or power (UCUM §22.1): `Cel/s`, `[pH].m`,
    `B2` are refused, printed. The one admitted companion is
    dimensionless scalar scaling (§22.5): `20.dB`, `2.Cel`,
    `Cel/2`, `%.Cel` scale the special unit, factor multiplied,
    affine offset unscaled. Arbitrary and
    equivalent units may compound at any nonzero exponent,
    denominator included (`[IU]/L`, `L/[IU]`, `mEq/L`, `m/eq`),
    and with each other; the parsed unit carries the fence —
    arbitrary dominates, equivalent families compose sorted
    (`deg*rad`) so conversion stays inside the exact composite
    kind. Anything else is `none`, printed as failure. -/
def parseUnit (expr : String) : Option ParsedUnit :=
  -- UCUM §3: 7-bit ASCII printable only, no white space.
  if !(expr.toList.all
      (fun c => 33 ≤ c.toNat && c.toNat ≤ 126)) then none
  else match stripAnnotations expr.toList 0 false [] [] [] []
      false false with
  | none => none
  | some (clean, ann) =>
  if clean.isEmpty || hasDecimalCoeff clean 0 then none
  else if let some u := lookupExact (String.mk clean) then
    -- Whole-expression exact atom first, so a declared atom
    -- spelling wins over any compound reading of it.
    some ⟨expr, String.mk clean, String.mk ann, u.dim, u.factor,
      u.offset, u.kind, u.family⟩
  else
    -- Leading solidus (§7.3): inverts the component that
    -- directly follows it; `/m.s` is `(1/m).s`, `/min` is
    -- per-minute. A special unit there is still refused by
    -- the §22 fence below (`/Cel` is `none`).
    match (match clean with
      | '/' :: rest => splitFactorsP rest (-1) [] [] false 0 []
      | _ => splitFactorsP clean 1 [] [] false 0 []) with
    | none => none
    | some factors =>
      match factors.mapM (fun (sign, cs) => parseFactor sign cs) with
      | none => none
      | some fs =>
        let fenced := fs.filter (fun f => f.kind ≠ .linear)
        let specials := fs.filter (fun f =>
          f.kind = .affine || f.kind = .logarithmic
            || f.kind = .special)
        if !specials.isEmpty
            && !(specials.length = 1
              && fs.all (fun f =>
                f.kind = .affine || f.kind = .logarithmic
                  || f.kind = .special
                  || (f.kind = .linear
                    && f.dim = Dimension.zero))) then none
        else
          let dim := fs.foldl (fun d f => d.add f.dim) Dimension.zero
          let factor := fs.foldl (fun a f => a.mul f.factor) Exact.one
          let kind :=
            if fenced.any (fun f => f.kind = .arbitrary) then
              .arbitrary
            else match fenced with
              | [] => .linear
              | [f] => f.kind
              | _ => .equivalent
          let family :=
            String.intercalate "*"
              (sortStrings (fenced.filterMap (fun f =>
                if f.kind = .equivalent then some f.family
                else none)))
          -- Only an affine factor carries a nonzero offset, and
          -- it stands alone or with dimensionless scalars, whose
          -- offsets are zero: the sum is the unscaled offset.
          let offset := fs.foldl
            (fun a f => a.add f.offset) Exact.zero
          let canonical :=
            String.intercalate "."
              (sortStrings (fs.map ParsedFactor.canonical))
          some ⟨expr, canonical, String.mk ann, dim, factor, offset,
            kind, family⟩

/-- The parser records the input verbatim: both construction
    sites in `parseUnit` build `⟨expr, ...⟩`. -/
theorem parseUnit_original {expr : String} {u : ParsedUnit}
    (h : parseUnit expr = some u) : u.original = expr := by
  unfold parseUnit at h
  split at h
  · cases h
  · split at h
    · cases h
    · split at h
      · cases h
      · split at h
        · injection h with h; subst h; rfl
        · split at h
          · cases h
          · split at h
            · cases h
            · simp only [] at h
              split at h
              · cases h
              · injection h with h; subst h; rfl

theorem parseUnit_factor_positive {expr : String} {u : ParsedUnit}
    (h : parseUnit expr = some u) :
    0 < u.factor.num ∧ 0 < u.factor.den := by
  unfold parseUnit at h
  split at h
  · cases h
  · split at h
    · cases h
    · split at h
      · cases h
      · split at h
        · rename_i v hv
          injection h with h
          subst h
          exact lookupExact_positive hv
        · split at h
          · cases h
          · split at h
            · cases h
            · rename_i fs hmap
              simp only [] at h
              split at h
              · cases h
              · injection h with h
                subst h
                exact foldl_mul_factor_pos fs
                  (fun f hf => by
                    obtain ⟨sign, cs, hpf⟩ :=
                      mem_of_mapM_parseFactor hmap hf
                    exact parseFactor_positive hpf)
                  ⟨by decide, by decide⟩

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
      || q.unit.kind = .special
      || target.kind = .logarithmic || target.kind = .arbitrary
      || target.kind = .special then none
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


/-! ## Coverage tranches 2–3 conformance (2026-12-21) -/

theorem tranche_customary_and_survey :
    Exact.crossEq ((convertValue ⟨1, 1⟩ "[ft_us]" "m").getD Exact.zero)
        ⟨1200, 3937⟩ ∧
    Exact.crossEq ((convertValue ⟨1, 1⟩ "[gal_br]" "L").getD Exact.zero)
        ⟨454609, 100000⟩ ∧
    Exact.crossEq ((convertValue ⟨7000, 1⟩ "[gr]" "[lb_av]").getD Exact.zero)
        ⟨1, 1⟩ ∧
    convertValue ⟨1, 1⟩ "[cml_i]" "[sin_i]" = none := by
  refine ⟨by decide, by decide, by decide, by decide⟩

theorem tranche_clinical_and_levels :
    ((parseUnit "m[H2O]").map ParsedUnit.dim) =
        some ⟨-1, 1, -2, 0, 0, 0, 0⟩ ∧
    ((parseUnit "[CCID_50]").map ParsedUnit.kind) =
        some UnitKind.arbitrary ∧
    convertValue ⟨1, 1⟩ "[CFU]" "1" = none ∧
    convertValue ⟨1, 1⟩ "B[SPL]" "B" = none ∧
    convertValue ⟨1, 1⟩ "[pi]" "1" = none := by
  refine ⟨by decide, by decide, by decide, by decide, by decide⟩

theorem tranche_time_and_heat :
    Exact.crossEq ((convertValue ⟨1, 1⟩ "a_t" "d").getD Exact.zero)
        ⟨36524219, 100000⟩ ∧
    Exact.crossEq ((convertValue ⟨1, 1⟩ "[Cal]" "cal").getD Exact.zero)
        ⟨1000, 1⟩ ∧
    Exact.crossEq ((convertValue ⟨80, 1⟩ "[degRe]" "Cel").getD Exact.zero)
        ⟨100, 1⟩ := by
  refine ⟨by decide, by decide, by decide⟩

/-! ## Compound-gap fixes (2026-12-21)

The compound measurement (272,382 generated expressions) named
its boundaries; these are the safe fixes, kernel-decided.
Affine/logarithmic compounding stays refused — special
non-ratio units have no compound linear semantics. -/

/-- Fenced denominators parse: `L/[IU]` is arbitrary and never
    converts; `m/eq` is equivalent with exponent-carrying family
    and converts inside it (1 m/eq = 1/1000 m/meq), never to
    plain amount. -/
theorem fenced_denominator_parses :
    ((parseUnit "L/[IU]").map ParsedUnit.kind) =
        some UnitKind.arbitrary ∧
    convertValue ⟨1, 1⟩ "L/[IU]" "L/[arb'U]" = none ∧
    ((parseUnit "m/eq").map ParsedUnit.family) = some "eq^-1" ∧
    Exact.crossEq
      ((convertValue ⟨1, 1⟩ "m/eq" "m/meq").getD Exact.zero)
      ⟨1, 1000⟩ ∧
    convertValue ⟨1, 1⟩ "m/eq" "m/mol" = none := by
  refine ⟨by decide, by decide, by decide, by decide, by decide⟩

/-- Dimensionless equivalent kinds cannot convert across powers:
    the family carries the exponent, so `rad2` never becomes
    `rad-1`, while `deg^-1` converts to `gon^-1` exactly. -/
theorem equivalent_power_fence :
    convertValue ⟨1, 1⟩ "rad2" "rad-1" = none ∧
    Exact.crossEq
      ((convertValue ⟨1, 1⟩ "deg-1" "gon-1").getD Exact.zero)
      ⟨9, 10⟩ ∧
    convertValue ⟨1, 1⟩ "[IU]0" "1" = none := by
  refine ⟨by decide, by decide, by decide⟩

/-- Multiple fenced factors compound with composite identity:
    arbitrary products receipt and never convert; equivalent
    products convert only to the same composite family. -/
theorem multi_fenced_compound :
    ((parseUnit "[IU]/[arb'U]").map ParsedUnit.kind) =
        some UnitKind.arbitrary ∧
    convertValue ⟨1, 1⟩ "[IU]/[arb'U]" "[IU]/[arb'U]" = none ∧
    Exact.crossEq
      ((convertValue ⟨1, 1⟩ "rad.deg" "deg.rad").getD Exact.zero)
      ⟨1, 1⟩ ∧
    convertValue ⟨1, 1⟩ "rad.deg" "deg" = none := by
  refine ⟨by decide, by decide, by decide, by decide⟩

/-- Grammar-character atoms compound: bracketed spellings are
    literal (`[m/s2/Hz^(1/2)].s`), and the number-ten atoms are
    factors (`10*.m` = 10 m, `m/10^` = m/10). The special
    bracket atoms still refuse compound use. -/
theorem grammar_atoms_compound :
    (parseUnit "[m/s2/Hz^(1/2)].s").isNone = true ∧
    ((parseUnit "[m/s2/Hz^(1/2)]").map ParsedUnit.kind) =
        some UnitKind.special ∧
    Exact.crossEq
      ((convertValue ⟨1, 1⟩ "10*.m" "m").getD Exact.zero)
      ⟨10, 1⟩ ∧
    Exact.crossEq
      ((convertValue ⟨1, 1⟩ "m/10^" "m").getD Exact.zero)
      ⟨1, 10⟩ ∧
    (parseUnit "B[10.nV].m").isNone = true := by
  refine ⟨by decide, by decide, by decide, by decide, by decide⟩

/-- Affine/logarithmic compounding stays refused, printed:
    special non-ratio units stand alone (or scalar-scaled)
    or not at all. -/
theorem special_compound_refused :
    (parseUnit "Cel/s").isNone = true ∧
    (parseUnit "[pH].m").isNone = true ∧
    (parseUnit "m/B").isNone = true ∧
    (parseUnit "Cel2").isNone = true := by
  refine ⟨by decide, by decide, by decide, by decide⟩

/-! ## Prefix fencing and special scaling (2026-12-21, accuracy pass)

Prefixes combine only with the declared metric set (§11);
special units scale by prefix or numeric factor (§22.3-5)
and otherwise stand alone; [degR] is ratio, not affine. -/

/-- Non-metric atoms take no prefix, printed: calendar time,
    customary, arbitrary. Metric atoms do; exact atoms win over
    prefix readings (`cd` is candela, not centi-day). -/
theorem metric_prefix_fence :
    (parseUnit "kmin").isNone = true ∧
    (parseUnit "kh").isNone = true ∧
    (parseUnit "k[in_i]").isNone = true ∧
    (parseUnit "k[IU]").isSome = true ∧
    (parseUnit "km").isSome = true ∧
    ((parseUnit "cd").map ParsedUnit.dim) =
      some ⟨0, 0, 0, 0, 0, 0, 1⟩ ∧
    Exact.crossEq
      ((convertValue ⟨1000, 1⟩ "mEq/L" "eq/L").getD Exact.zero)
      ⟨1, 1⟩ := by
  refine ⟨by decide, by decide, by decide, by decide, by decide,
    by decide, by decide⟩

/-- Rules audit 2026-12-21 against UCUM §§3-15, 21-26:
    leading solidus inverts the next component (§7.3);
    annotation alone implies unity (§6.4); annotation placement,
    balance and nonemptiness are enforced (§6); `+` exponents
    admitted, `^` exponents refused (§9); ASCII only (§3);
    decimal coefficients and non-ten `*` refused (§8);
    binary prefixes only on information units (§49);
    `[IU]` is metric, so `k[IU]` parses (§45 table), while
    barn `b` is non-metric, so `kb` is refused (§47 table). -/
theorem ucum_rules_audit :
    (parseUnit "/min").isSome = true ∧
    ((parseUnit "/m.s").map ParsedUnit.dim) =
      some ⟨-1, 0, 1, 0, 0, 0, 0⟩ ∧
    (parseUnit "/Cel").isNone = true ∧
    ((parseUnit "{beats}").map ParsedUnit.annotation) =
      some "beats" ∧
    (parseUnit "{beats}/min").isSome = true ∧
    (parseUnit "g.m/{H.B.}").isSome = true ∧
    (parseUnit "m{x}{y}").isNone = true ∧
    (parseUnit "{x}m").isNone = true ∧
    (parseUnit "m{x}2").isNone = true ∧
    (parseUnit "m{x").isNone = true ∧
    (parseUnit "m{}").isNone = true ∧
    (parseUnit "2{x}").isNone = true ∧
    (parseUnit "1{x}").isSome = true ∧
    (parseUnit "m+2").isSome = true ∧
    (parseUnit "m^2").isNone = true ∧
    (parseUnit "2.5m").isNone = true ∧
    (parseUnit "2*3m").isNone = true ∧
    (parseUnit "2^3").isNone = true ∧
    (parseUnit "Kim").isNone = true ∧
    (parseUnit "KiBy").isSome = true ∧
    (parseUnit "kb").isNone = true ∧
    (parseUnit "k[UA]").isSome = true := by
  refine ⟨by decide, by decide, by decide, by decide, by decide,
    by decide, by decide, by decide, by decide, by decide,
    by decide, by decide, by decide, by decide, by decide,
    by decide, by decide, by decide, by decide, by decide,
    by decide, by decide⟩

/-- Prefix scaling of special units: `mCel` and `kCel` scale the
    value, never the origin (0 mCel = 273.15 K, 1 kCel =
    1273.15 K); `dB` and `dB[SPL]` parse fenced. The other
    special units take no prefix in this subset. -/
theorem special_prefix_scaling :
    Exact.crossEq
      ((convertValue ⟨0, 1⟩ "mCel" "K").getD Exact.zero)
      ⟨5463, 20⟩ ∧
    Exact.crossEq
      ((convertValue ⟨1000, 1⟩ "mCel" "Cel").getD Exact.zero)
      ⟨1, 1⟩ ∧
    Exact.crossEq
      ((convertValue ⟨1, 1⟩ "kCel" "K").getD Exact.zero)
      ⟨25463, 20⟩ ∧
    ((parseUnit "dB").map ParsedUnit.kind) =
      some UnitKind.logarithmic ∧
    ((parseUnit "dB[SPL]").map ParsedUnit.kind) =
      some UnitKind.logarithmic ∧
    (parseUnit "d[pH]").isNone = true ∧
    (parseUnit "m[degF]").isNone = true := by
  refine ⟨by decide, by decide, by decide, by decide, by decide,
    by decide, by decide⟩

/-- Numeric scaling of special units (§22.5), attached or as a
    dimensionless factor: 1·(2Cel) = 1·(2.Cel) = 275.15 K,
    2·(Cel/2) = 274.15 K, `20.dB` and `%.Cel` parse. A zero
    coefficient is not a unit. -/
theorem coefficient_special_scaling :
    Exact.crossEq
      ((convertValue ⟨1, 1⟩ "2Cel" "K").getD Exact.zero)
      ⟨5503, 20⟩ ∧
    Exact.crossEq
      ((convertValue ⟨1, 1⟩ "2.Cel" "K").getD Exact.zero)
      ⟨5503, 20⟩ ∧
    Exact.crossEq
      ((convertValue ⟨2, 1⟩ "Cel/2" "K").getD Exact.zero)
      ⟨5483, 20⟩ ∧
    ((parseUnit "20.dB").map ParsedUnit.kind) =
      some UnitKind.logarithmic ∧
    ((parseUnit "%.Cel").map ParsedUnit.kind) =
      some UnitKind.affine ∧
    (parseUnit "0Cel").isNone = true ∧
    (parseUnit "0m").isNone = true := by
  refine ⟨by decide, by decide, by decide, by decide, by decide,
    by decide, by decide⟩

/-- [degR] is a ratio scale: it compounds, denominators and
    powers included, and converts by factor alone; non-metric,
    so it takes no prefix. -/
theorem degR_ratio_not_affine :
    ((parseUnit "[degR]/h").map ParsedUnit.kind) =
      some UnitKind.linear ∧
    ((parseUnit "J/[degR]").map ParsedUnit.dim) =
      some ⟨2, 1, -2, 0, -1, 0, 0⟩ ∧
    (parseUnit "[degR]2").isSome = true ∧
    Exact.crossEq
      ((convertValue ⟨9, 1⟩ "[degR]" "K").getD Exact.zero)
      ⟨5, 1⟩ ∧
    (parseUnit "m[degR]").isNone = true := by
  refine ⟨by decide, by decide, by decide, by decide, by decide⟩

/-- The remaining special units (prism diopter, percent of
    slope, Shannon bit) are fenced like the logarithmic ones:
    alone or scalar-scaled, never compounded, never converted. -/
theorem special_units_fenced :
    ((parseUnit "[p'diop]").map ParsedUnit.kind) =
      some UnitKind.special ∧
    (parseUnit "[p'diop].m").isNone = true ∧
    (parseUnit "%[slope]/s").isNone = true ∧
    ((parseUnit "bit_s").map ParsedUnit.kind) =
      some UnitKind.special ∧
    (parseUnit "bit_s.s").isNone = true ∧
    convertValue ⟨1, 1⟩ "bit_s" "bit" = none ∧
    ((parseUnit "2.[p'diop]").map ParsedUnit.kind) =
      some UnitKind.special ∧
    (parseUnit "Cel.[IU]").isNone = true ∧
    (parseUnit "Cel.rad").isNone = true := by
  refine ⟨by decide, by decide, by decide, by decide, by decide,
    by decide, by decide, by decide, by decide⟩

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
   | .special => ["special unit: fenced, never converted"]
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
