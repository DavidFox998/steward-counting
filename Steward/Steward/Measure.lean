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
    inch/pound by their exact definitions, mm[Hg] by the essence
    value 133.322 Pa (ruling C family; exact physical value
    carried beside, named, in `mmHgCarriedExact`). -/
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
  -- Ruling C family (2026-12-27): essence 133.322 Pa returned;
  -- exact 133.322387415 Pa carried beside in `mmHgCarriedExact`.
  lin "mm[Hg]" ⟨-1, 1, -2, 0, 0, 0, 0⟩ ⟨133322, 1000⟩,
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
  -- Irrational or kind-bound atoms (pi, Gb, Lmb) are
  -- family-fenced equivalents; arbitrary clinical units and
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
  -- Belt3 correction 2026-12-27: physical constants and other
  -- genuine placeholder fences below are linear with exact
  -- decimal (essence/CODATA) factors; grain fences elsewhere
  -- (sr, Bq, Gy, Sv, deg, [pi] family, osm, bit, [car_Au],
  -- Gb, Lmb, Oe, [cml_i]) are design and stay fenced.
  -- See docs/BELT3-CORRECTION-2026-12-27.md.
  lin "u" ⟨0, 1, 0, 0, 0, 0, 0⟩ ⟨8302695333, 5000000000000000000000000000000000000⟩,
  lin "eV" ⟨2, 1, -2, 0, 0, 0, 0⟩ ⟨801088317, 5000000000000000000000000000⟩,
  lin "AU" ⟨1, 0, 0, 0, 0, 0, 0⟩ ⟨149597870700, 1⟩,
  lin "pc" ⟨1, 0, 0, 0, 0, 0, 0⟩ ⟨30856780000000000, 1⟩,
  lin "[c]" ⟨1, 0, -1, 0, 0, 0, 0⟩ ⟨299792458, 1⟩,
  lin "[h]" ⟨2, 1, -1, 0, 0, 0, 0⟩
    ⟨662607015, 1000000000000000000000000000000000000000000⟩,
  lin "[k]" ⟨2, 1, -2, 0, -1, 0, 0⟩
    ⟨1380649, 100000000000000000000000000000⟩,
  lin "[eps_0]" ⟨-3, -1, 4, 2, 0, 0, 0⟩
    ⟨88541878188, 10000000000000000000000⟩,
  lin "[mu_0]" ⟨1, 1, -2, -2, 0, 0, 0⟩
    ⟨125663706127, 100000000000000000⟩,
  lin "[e]" ⟨0, 0, 1, 1, 0, 0, 0⟩
    ⟨1602176634, 10000000000000000000000000000⟩,
  lin "[m_e]" ⟨0, 1, 0, 0, 0, 0, 0⟩
    ⟨91093837139, 100000000000000000000000000000000000000000⟩,
  lin "[m_p]" ⟨0, 1, 0, 0, 0, 0, 0⟩
    ⟨167262192595, 100000000000000000000000000000000000000⟩,
  lin "[G]" ⟨3, -1, -2, 0, 0, 0, 0⟩ ⟨66743, 1000000000000000⟩,
  lin "[g]" ⟨1, 0, -2, 0, 0, 0, 0⟩ ⟨196133, 20000⟩,
  -- Declared alias of [ly] (essence code is [ly]); same factor.
  lin "ly" dimL ⟨9460730472580800, 1⟩,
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
  lin "R" ⟨0, -1, 1, 1, 0, 0, 0⟩ ⟨129, 500000⟩,
  -- RAD stays Gy-family fenced (belt3 ruling): absorbed dose
  -- grain, like Gy/Sv; linearising would only add erg/g, J/kg
  -- conversions and leave RAD->Gy, REM->RAD blocked anyway.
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
  -- Ruling C (2026-12-27): conversion returns the essence
  -- value 133.3220 kPa = 133322 Pa exactly; the conventional
  -- exact physical value is carried beside it, named, in
  -- `mHgCarriedExact` below -- never silently substituted.
  lin "m[Hg]" ⟨-1, 1, -2, 0, 0, 0, 0⟩ ⟨133322, 1⟩,
  lin "[in_i'H2O]" ⟨-1, 1, -2, 0, 0, 0, 0⟩ ⟨24908891, 100000⟩,
  -- Ruling C family: essence values returned (derived through
  -- the essence definitions m[Hg].[in_i]/m, mm[Hg].s/ml,
  -- mm[Hg].min/L); exact physical values carried beside,
  -- named, in the `*CarriedExact` values below.
  lin "[in_i'Hg]" ⟨-1, 1, -2, 0, 0, 0, 0⟩ ⟨8465947, 2500⟩,
  lin "[PRU]" ⟨-4, 1, -1, 0, 0, 0, 0⟩ ⟨133322000, 1⟩,
  lin "[wood'U]" ⟨-4, 1, -1, 0, 0, 0, 0⟩ ⟨7999320, 1⟩,
  lin "[diop]" ⟨-1, 0, 0, 0, 0, 0, 0⟩ ⟨1, 1⟩,
  spec "[p'diop]" Dimension.zero,
  spec "%[slope]" Dimension.zero,
  lin "[mesh_i]" ⟨-1, 0, 0, 0, 0, 0, 0⟩ ⟨5000, 127⟩,
  lin "[Ch]" ⟨1, 0, 0, 0, 0, 0, 0⟩ ⟨1, 3000⟩,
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
    printed as `none` (`kmin`, `k[in_i]`; `k[IU]` parses —
    `[IU]` is metric per the 2026-12-21 rules audit), even where a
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

/-- Digit helpers are public (2026-12-21, render-normalize):
    the render-parse inverse in Steward.UCUMCanonical renders a
    normalized coefficient with `toString` and re-parses it
    here, so the digit lemmas below must be statable outside
    this module. -/
def isDigitC (c : Char) : Bool := '0' ≤ c && c ≤ '9'
def digitVal (c : Char) : Nat := c.toNat - '0'.toNat

def parseNatChars : List Char → Nat
  | [] => 0
  | c :: rest => digitVal c * 10 ^ rest.length + parseNatChars rest

/-! ## Grain tags, derived from canonical form (David ruling
    2026-12-27, tag-carrying conversion; belt-4 raw-path
    examination: pair-fencing falsified by hand-built
    arbitrary `ParsedUnit` lm -> x -> cd, so the tag is a
    property of the unit itself, derived from its canonical
    form, and conversion preserves it or refuses).

    Fourteen tagged entries: Gy/RAD absorbed-dose,
    Sv/REM dose-equivalent, sr/lm/sph solid-angle,
    Bq/Ci activity, osm/osmol osmotic-amount,
    [car_Au] gold-fineness, bit/By information; plus the
    derived atoms lx/ph carrying solid-angle (lx = lm/m2).
    Prefixes are scalars: tag unchanged (mGy, mSv, kBq,
    mosm, KiBy, mRAD, mREM), EXCEPT prefixed
    [car_Au], fenced unruled (gold fineness is a purity
    ratio; prefixing it is not a ruled scalar operation), and
    prefixed sph, which essence marks isMetric="no" (belt-5
    T4.10 expectation correction 2026-12-28: parser right,
    prefixed-sph scalar ruling amended; msph parse-refuses,
    no behavior change) --
    it derives a distinct unruled tag, so it converts to
    nothing ruled, printed, never silently accepted.
    Compounds carry tags algebraically with exponent:
    numerator present, denominator present inverted
    (lx/lm.m-2 solid-angle, osmol/kg osmotic, Ci/s
    activity, By/s information). Same-tag cancellation
    only, same exponent: Gy/Gy is an untagged ratio, the
    one legitimate tag disappearance. Cross-tag compounds
    carry both tags and convert only to an identical tag
    set. Bare targets fence: tagged -> bare erases,
    bare -> tagged invents. Hand-built untagged units
    (canonical "x") are untagged by default and cannot
    launder a tag through a chain. The equivalent-family
    mechanism stays untouched as the sanctioned crossing
    (Ci<->Bq, By<->bit, osmol<->osm); ~308 untagged table
    entries derive the empty tag set and are untouched. -/

/-- A named grain distinction a unit carries. -/
inductive UnitGrain where
  | absorbedDose
  | doseEquivalent
  | solidAngle
  | activity
  | osmoticAmount
  | goldFineness
  | goldFinenessPrefixedUnruled
  | information
deriving DecidableEq, BEq, Repr

def UnitGrain.name : UnitGrain → String
  | .absorbedDose => "absorbed-dose"
  | .doseEquivalent => "dose-equivalent"
  | .solidAngle => "solid-angle"
  | .activity => "activity"
  | .osmoticAmount => "osmotic-amount"
  | .goldFineness => "gold-fineness"
  | .goldFinenessPrefixedUnruled =>
      "gold-fineness-prefixed-unruled"
  | .information => "information"

/-- Canonical tag order for normalized tag sets. -/
def grainTagOrder : List UnitGrain := [
  .absorbedDose, .doseEquivalent, .solidAngle, .activity,
  .osmoticAmount, .goldFineness,
  .goldFinenessPrefixedUnruled, .information
]

/-- The fourteen tagged entries, plus derived lx/ph. -/
def grainBaseTag : String → Option UnitGrain
  | "Gy" => some .absorbedDose
  | "RAD" => some .absorbedDose
  | "Sv" => some .doseEquivalent
  | "REM" => some .doseEquivalent
  | "sr" => some .solidAngle
  | "lm" => some .solidAngle
  | "sph" => some .solidAngle
  | "lx" => some .solidAngle
  | "ph" => some .solidAngle
  | "Bq" => some .activity
  | "Ci" => some .activity
  | "osm" => some .osmoticAmount
  | "osmol" => some .osmoticAmount
  | "[car_Au]" => some .goldFineness
  | "bit" => some .information
  | "By" => some .information
  | _ => none

/-- Tag of one atom code: exact tagged entry, else one
    scalar prefix stripped (tag unchanged), except prefixed
    [car_Au] which derives the unruled tag, fenced. -/
def grainAtomTag (code : String) : Option UnitGrain :=
  match grainBaseTag code with
  | some t => some t
  | none =>
    prefixTable.findSome? (fun (p, _) =>
      if hasPrefixChars p code.toList then
        let rest := String.mk (code.toList.drop p.length)
        match grainBaseTag rest with
        | some .goldFineness =>
            some .goldFinenessPrefixedUnruled
        | some t => some t
        | none => none
      else none)

/-- Tag and exponent of one canonical factor (`Gy`, `Gy-1`,
    `Gy2`, `lm.m-2` factor `m-2` untagged): trailing digits
    are the exponent only when the remaining base is tagged
    (or carries the `-` sign), so untagged codes ending in
    digits are never misread. -/
def grainFactorTag (factor : String) :
    Option (UnitGrain × Int) :=
  let chars := factor.toList
  let digits := List.reverse
      (List.takeWhile isDigitC (List.reverse chars))
  let rest := chars.take (chars.length - digits.length)
  if digits.isEmpty then
    (grainAtomTag factor).map (fun t => (t, 1))
  else if rest.getLast? = some '-' then
    let base := String.mk (rest.take (rest.length - 1))
    (grainAtomTag base).map
      (fun t => (t, -(parseNatChars digits : Int)))
  else
    match grainAtomTag (String.mk rest) with
    | some t => some (t, (parseNatChars digits : Int))
    | none => (grainAtomTag factor).map (fun t => (t, 1))

/-- Structural split on `.` (kernel-reducible for `decide`;
    `String.splitOn` is not). -/
def splitDotChars : List Char → List (List Char)
  | [] => [[]]
  | '.' :: rest => [] :: splitDotChars rest
  | c :: rest =>
    match splitDotChars rest with
    | [] => [[c]]
    | h :: t => (c :: h) :: t

def grainTagsRawOfCanonical (canonical : String) :
    List (UnitGrain × Int) :=
  ((splitDotChars canonical.toList).map String.mk).filterMap
    grainFactorTag

/-- Normalized tag set: exponents summed per tag, zero
    dropped (same-tag cancellation, the one legitimate
    disappearance), in canonical tag order. Cross-tag
    compounds keep every tag; conversion requires an
    identical set. -/
def grainTagsOfCanonical (canonical : String) :
    List (UnitGrain × Int) :=
  let raw := grainTagsRawOfCanonical canonical
  grainTagOrder.filterMap (fun t =>
    let total := (raw.filter (fun p => p.1 = t)).foldl
      (fun a p => a + p.2) 0
    if total = 0 then none else some (t, total))

/-- A canonical form whose tags all cancelled same-tag:
    an untagged ratio (Gy/Gy), not a bare dimension. -/
def grainCancelledCanonical (canonical : String) : Bool :=
  !(grainTagsRawOfCanonical canonical).isEmpty
    && (grainTagsOfCanonical canonical).isEmpty

theorem digitVal_digitChar {d : Nat} (h : d < 10) :
    digitVal (Nat.digitChar d) = d := by
  have hd : d = 0 ∨ d = 1 ∨ d = 2 ∨ d = 3 ∨ d = 4 ∨ d = 5 ∨
      d = 6 ∨ d = 7 ∨ d = 8 ∨ d = 9 := by omega
  rcases hd with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
    rfl | rfl <;> decide

theorem isDigitC_digitChar {d : Nat} (h : d < 10) :
    isDigitC (Nat.digitChar d) = true := by
  have hd : d = 0 ∨ d = 1 ∨ d = 2 ∨ d = 3 ∨ d = 4 ∨ d = 5 ∨
      d = 6 ∨ d = 7 ∨ d = 8 ∨ d = 9 := by omega
  rcases hd with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
    rfl | rfl <;> decide

/-- Head-weighted digit parsing splits over append: the left
    block is scaled by the width of the right block. -/
theorem parseNatChars_append (xs ys : List Char) :
    parseNatChars (xs ++ ys) =
      parseNatChars xs * 10 ^ ys.length + parseNatChars ys := by
  induction xs with
  | nil => simp [parseNatChars]
  | cons c xs ih =>
    simp only [List.cons_append, List.append_eq, List.length_append,
      parseNatChars, ih, Nat.pow_add]
    rw [Nat.add_mul]
    ac_rfl

private theorem parseNatChars_toDigitsCore :
    ∀ (fuel n : Nat) (ds : List Char), n ≤ fuel →
      parseNatChars (Nat.toDigitsCore 10 fuel n ds) =
        n * 10 ^ ds.length + parseNatChars ds := by
  intro fuel
  induction fuel with
  | zero =>
    intro n ds hn
    have hn0 : n = 0 := by omega
    subst hn0
    rw [Nat.toDigitsCore]
    simp [parseNatChars]
  | succ fuel ih =>
    intro n ds hn
    rw [Nat.toDigitsCore]
    by_cases h10 : n / 10 = 0
    · rw [if_pos h10]
      have hnmod : n % 10 = n := by omega
      have hnlt : n < 10 := by omega
      simp only [List.length_cons, parseNatChars, hnmod,
        digitVal_digitChar hnlt]
    · rw [if_neg h10]
      have hle : n / 10 ≤ fuel := by omega
      rw [ih (n / 10) ((n % 10).digitChar :: ds) hle]
      simp only [List.length_cons, parseNatChars,
        digitVal_digitChar (Nat.mod_lt n (by decide)), Nat.pow_succ]
      have hn_eq : n = n / 10 * 10 + n % 10 := by omega
      have hmul : n * 10 ^ ds.length =
          (n / 10 * 10 + n % 10) * 10 ^ ds.length := by
        rw [← hn_eq]
      rw [hmul, Nat.add_mul]
      ac_rfl

/-- Digit round-trip: parsing the decimal rendering of a
    natural returns it. This is the coefficient half of the
    render-parse inverse (a normalized `p/q` segment renders
    `p` and `q` with `toString` and re-parses them here). -/
theorem parseNatChars_toString (n : Nat) :
    parseNatChars (toString n).toList = n := by
  have h := parseNatChars_toDigitsCore (n + 1) n [] (Nat.le_succ n)
  simp only [List.length_nil, Nat.pow_zero, Nat.mul_one,
    parseNatChars, Nat.add_zero] at h
  have hstr : (toString n).toList = Nat.toDigits 10 n := rfl
  rw [hstr, Nat.toDigits]
  exact h

private theorem toDigitsCore_all_isDigitC :
    ∀ (fuel n : Nat) (ds : List Char),
      ds.all isDigitC = true →
      (Nat.toDigitsCore 10 fuel n ds).all isDigitC = true := by
  intro fuel
  induction fuel with
  | zero =>
    intro n ds hds
    rw [Nat.toDigitsCore]
    exact hds
  | succ fuel ih =>
    intro n ds hds
    rw [Nat.toDigitsCore]
    by_cases h10 : n / 10 = 0
    · rw [if_pos h10]
      simp [List.all_cons,
        isDigitC_digitChar (Nat.mod_lt n (by decide)), hds]
    · rw [if_neg h10]
      exact ih (n / 10) _ (by
        simp [List.all_cons,
          isDigitC_digitChar (Nat.mod_lt n (by decide)), hds])

/-- Every character of a decimal rendering is a digit, so a
    digit-taking parser consumes the whole rendering. -/
theorem toString_all_isDigitC (n : Nat) :
    (toString n).toList.all isDigitC = true := by
  have hstr : (toString n).toList = Nat.toDigits 10 n := rfl
  rw [hstr, Nat.toDigits]
  exact toDigitsCore_all_isDigitC (n + 1) n [] rfl

/-- Positive-integer form: a normalized coefficient numerator
    renders with `toString` and re-parses to its `natAbs`. -/
theorem parseNatChars_toString_int {i : Int} (h : 0 < i) :
    parseNatChars (toString i).toList = i.natAbs := by
  cases i with
  | ofNat m => exact parseNatChars_toString m
  | negSucc m => simp at h

theorem toString_int_all_isDigitC {i : Int} (h : 0 < i) :
    (toString i).toList.all isDigitC = true := by
  cases i with
  | ofNat m => exact toString_all_isDigitC m
  | negSucc m => simp at h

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


/-- Split a family factor at `^`, structurally (kernel-
    reducible for `decide`; `List.span` is not). -/
private def splitCaret : List Char → List Char × List Char
  | [] => ([], [])
  | '^' :: rest => ([], rest)
  | c :: rest =>
    match splitCaret rest with
    | (base, exp) => (c :: base, exp)

/-- Exponent chars after `^`: optional `-`, then digits. -/
private def familyExponent : List Char → Int
  | '-' :: digits => -(parseNatChars digits : Int)
  | [] => 1
  | digits => (parseNatChars digits : Int)

/-- One equivalent-family factor split at `^`: base family and
    exponent (`Gy^-1` -> (`Gy`, -1); bare `Gy` -> (`Gy`, 1)). -/
private def familyFactor (fam : String) : String × Int :=
  match splitCaret fam.toList with
  | (base, exp) => (String.mk base, familyExponent exp)

private def memString (b : String) : List String → Bool
  | [] => false
  | x :: rest => decide (b = x) || memString b rest

private def familyBases : List (String × Int) → List String
  | [] => []
  | p :: rest =>
    let bs := familyBases rest
    if memString p.1 bs then bs else p.1 :: bs

private def familyTotal (b : String) :
    List (String × Int) → Int
  | [] => 0
  | p :: rest =>
    (if p.1 = b then p.2 else 0) + familyTotal b rest

/-- Equivalent families compose algebraically (belt-5 T6.2/T6.3
    repair, David ruling 2026-12-28): same-family exponents
    sum, zero drops, so partial same-tag cancellation reduces
    (`Gy^-1*Gy^2` -> `Gy`, `Gy*Gy^-2` -> `Gy^-1`) with the
    grain-tag exponent intact in the canonical form. Distinct
    families keep every factor, sorted; nothing is erased
    silently -- a fully cancelled family renders empty while
    kind stays equivalent, so it still fences against linear. -/
private def reduceFamilies (fams : List String) : String :=
  let pairs := fams.map familyFactor
  String.intercalate "*" ((sortStrings (familyBases pairs)).filterMap
    (fun b =>
      let total := familyTotal b pairs
      if total = 0 then none
      else if total = 1 then some b
      else some (b ++ "^" ++ toString total)))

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
          let canonical :=
            String.intercalate "."
              (sortStrings (fs.map ParsedFactor.canonical))
          -- Same-tag cancellation (David ruling 2026-12-27):
          -- a compound whose grain tags all cancel same-tag
          -- (Gy/Gy) is an untagged ratio, linear, no family.
          -- Cross-tag compounds keep every tag and the
          -- equivalent fence; nothing is erased silently.
          let cancelled := grainCancelledCanonical canonical
            && !(fenced.any (fun f => f.kind = .arbitrary))
          let kind :=
            if cancelled then .linear
            else if fenced.any (fun f => f.kind = .arbitrary) then
              .arbitrary
            else match fenced with
              | [] => .linear
              | [f] => f.kind
              | _ => .equivalent
          let family :=
            if cancelled then ""
            else reduceFamilies (fenced.filterMap (fun f =>
                if f.kind = .equivalent then some f.family
                else none))
          -- Only an affine factor carries a nonzero offset, and
          -- it stands alone or with dimensionless scalars, whose
          -- offsets are zero: the sum is the unscaled offset.
          let offset := fs.foldl
            (fun a f => a.add f.offset) Exact.zero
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

/-! ## Offset denominator positivity (Ring 1 support)

Parsed offsets have positive denominators, like parsed
factors: affine offsets are positive-denominator table
entries, every other factor carries `Exact.zero`, and the
compound offset is a fold of adds. This is the regime
`crossEq_trans` and the convert composition law need. -/

set_option maxRecDepth 10000 in
/-- Finite check, declared denominator: every entry of
    `unitTable`. -/
theorem unitTable_offsets_den_positive :
    unitTable.all (fun u => 0 < u.offset.den) = true := by decide

theorem offset_den_pos_of_mem_unitTable {u : UnitDef}
    (hu : u ∈ unitTable) : 0 < u.offset.den := by
  have h := List.all_eq_true.mp unitTable_offsets_den_positive u hu
  simpa using h

theorem lookupExact_offset_den_pos {code : String} {u : UnitDef}
    (h : lookupExact code = some u) : 0 < u.offset.den :=
  offset_den_pos_of_mem_unitTable (List.mem_of_find?_eq_some h)

theorem findSome_prefix_offset_den
    (l : List (List Char × Exact))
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
    0 < u.offset.den := by
  obtain ⟨pf, hmem, hsome⟩ := List.exists_of_findSome?_eq_some h
  obtain ⟨pc, fc⟩ := pf
  simp only [] at hsome
  split at hsome
  · split at hsome
    · rename_i v hv
      split at hsome
      · injection hsome with hsome
        subst hsome
        show 0 < v.offset.den
        exact lookupExact_offset_den_pos hv
      · cases hsome
    · cases hsome
  · cases hsome

theorem lookupUnitChars_offset_den_pos {chars : List Char}
    {u : UnitDef} (h : lookupUnitChars chars = some u) :
    0 < u.offset.den := by
  unfold lookupUnitChars at h
  split at h
  · rename_i v hv
    injection h with h
    subst h
    exact lookupExact_offset_den_pos hv
  · exact findSome_prefix_offset_den prefixTable h

theorem parseFactorCoeff_offset_den_pos {sign : Int}
    {chars : List Char} {f : ParsedFactor}
    (h : parseFactor.parseFactorCoeff sign chars = some f) :
    0 < f.offset.den := by
  unfold parseFactor.parseFactorCoeff at h
  simp only [] at h
  split at h
  · cases h
  · split at h
    · cases h
    · split at h
      · cases h
      · split at h
        · injection h with h
          subst h
          exact Nat.zero_lt_one
        · split at h
          · cases h
          · rename_i u hu
            split at h
            · cases h
            · split at h
              · cases h
              · injection h with h
                subst h
                split
                · exact lookupUnitChars_offset_den_pos hu
                · exact Nat.zero_lt_one

theorem parseFactor_offset_den_pos {sign : Int}
    {chars : List Char} {f : ParsedFactor}
    (h : parseFactor sign chars = some f) :
    0 < f.offset.den := by
  unfold parseFactor at h
  simp only [] at h
  split at h
  · split at h
    · split at h
      · cases h
      · injection h with h
        subst h
        exact Nat.zero_lt_one
    · exact parseFactorCoeff_offset_den_pos h
  · exact parseFactorCoeff_offset_den_pos h

/-- A fold of adds over positive-denominator offsets stays
    positive-denominator. -/
theorem foldl_add_offset_den_pos (fs : List ParsedFactor)
    (h : ∀ f ∈ fs, 0 < f.offset.den)
    {acc : Exact} (hacc : 0 < acc.den) :
    0 < (fs.foldl (fun a f => a.add f.offset) acc).den := by
  induction fs generalizing acc with
  | nil => exact hacc
  | cons f rest ih =>
    simp only [List.foldl_cons]
    exact ih (fun g hg => h g (List.mem_cons_of_mem f hg))
      (Nat.mul_pos hacc (h f (List.mem_cons_self f rest)))

theorem parseUnit_offset_den_pos {expr : String} {u : ParsedUnit}
    (h : parseUnit expr = some u) : 0 < u.offset.den := by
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
          exact lookupExact_offset_den_pos hv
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
                exact foldl_add_offset_den_pos fs
                  (fun f hf => by
                    obtain ⟨sign, cs, hpf⟩ :=
                      mem_of_mapM_parseFactor hmap hf
                    exact parseFactor_offset_den_pos hpf)
                  (by decide)

/-! ## Render-parse assembly interface

Generic lemmas for re-parsing a rendered signed-factor string
with at most one annotation segment. The canonical renderer
produces exactly this shape; these lemmas are the assembly
half of its render-parse inverse. -/

/-- Current-component state after scanning simple characters:
    the reversed component after the last operator. -/
private def compAfter (cs : List Char) (cur : List Char) :
    List Char :=
  cs.foldl (fun cur c =>
    if c = '.' || c = '/' || c = '(' || c = ')' then []
    else c :: cur) cur

private theorem stripAnnotations_simple_append
    (cs rest : List Char) (acc ann cur : List Char)
    (compAnn : Bool)
    (hcs : ∀ c ∈ cs, c ≠ '{' ∧ c ≠ '}' ∧ c ≠ '[' ∧ c ≠ ']') :
    stripAnnotations (cs ++ rest) 0 false [] acc ann cur
        compAnn false =
      stripAnnotations rest 0 false [] (cs.reverse ++ acc) ann
        (compAfter cs cur)
        (compAnn && !(cs.any (fun c =>
          c = '.' || c = '/' || c = '(' || c = ')'))) false := by
  induction cs generalizing acc cur compAnn with
  | nil => simp [compAfter]
  | cons c cs ih =>
    have hc := hcs c (by simp)
    have hcs' : ∀ x ∈ cs, x ≠ '{' ∧ x ≠ '}' ∧ x ≠ '[' ∧ x ≠ ']' :=
      fun x hx => hcs x (List.mem_cons_of_mem c hx)
    simp only [List.cons_append]
    simp only [stripAnnotations, hc.1, hc.2.1, hc.2.2.1,
      hc.2.2.2, Bool.false_and, Bool.and_false, decide_False,
      Bool.false_eq_true, if_false, decide_True, Bool.true_and]
    rw [ih (c :: acc)
      (if c = '.' || c = '/' || c = '(' || c = ')' then []
       else c :: cur)
      (if c = '.' || c = '/' || c = '(' || c = ')' then false
       else compAnn) hcs']
    congr 1 <;> simp [List.reverse_cons, List.append_assoc,
      compAfter, Bool.and_assoc, Bool.and_comm, Bool.and_left_comm]

private theorem stripAnnotations_annotation
    (annChars suffix : List Char) (acc ann cur : List Char)
    (hann : annChars ≠ [])
    (hannChars : ∀ c ∈ annChars, c ≠ '{' ∧ c ≠ '}')
    (hcur : cur ≠ [])
    (hcurDigit : cur.all isDigitC = true → cur.reverse = ['1'])
    (hsuffix : suffix = [] ∨ ∃ rest, suffix = '.' :: rest)
    (hsuffixSimple : ∀ c ∈ suffix,
      c ≠ '{' ∧ c ≠ '}' ∧ c ≠ '[' ∧ c ≠ ']') :
    stripAnnotations ('{' :: annChars ++ '}' :: suffix) 0 false []
        acc ann cur false false =
      some (acc.reverse ++ suffix, ann ++ annChars) := by
  -- Open the annotation.
  have hopen : stripAnnotations ('{' :: annChars ++ '}' :: suffix)
        0 false [] acc ann cur false false =
      stripAnnotations (annChars ++ '}' :: suffix) 0 true []
        acc ann cur false false := by
    simp only [stripAnnotations, Bool.false_and, decide_False,
      Bool.false_eq_true, if_false, decide_True, Bool.true_and]
    by_cases hdig : cur.all isDigitC = true
    · have hrev := hcurDigit hdig
      have hcur' : cur = ['1'] := by
        have := congrArg List.reverse hrev
        simpa using this
      simp [hcur']
    · simp [hcur, hdig]
  rw [hopen]
  -- Collect annotation characters.
  have hcollect : ∀ (cs : List Char) (annCur : List Char),
      (∀ c ∈ cs, c ≠ '{' ∧ c ≠ '}') →
      stripAnnotations (cs ++ '}' :: suffix) 0 true annCur
          acc ann cur false false =
        stripAnnotations ('}' :: suffix) 0 true
          (cs.reverse ++ annCur) acc ann cur false false := by
    intro cs
    induction cs with
    | nil => intro annCur _; simp
    | cons c cs ih =>
      intro annCur hc
      have hc' := hc c (by simp)
      have hstep : stripAnnotations
            ((c :: cs) ++ '}' :: suffix) 0 true annCur
            acc ann cur false false =
          stripAnnotations (cs ++ '}' :: suffix) 0 true
            (c :: annCur) acc ann cur false false := by
        simp [List.cons_append, stripAnnotations, hc'.2, hc'.1]
      rw [hstep, ih (c :: annCur)
        (fun x hx => hc x (List.mem_cons_of_mem c hx))]
      congr 1
      simp [List.reverse_cons, List.append_assoc]
  rw [hcollect annChars [] hannChars]
  simp only [List.append_nil]
  -- Close, then scan the simple suffix after the annotation.
  have hannEmpty : annChars.reverse.isEmpty = false := by
    cases annChars with
    | nil => exact absurd rfl hann
    | cons c cs => simp
  simp only [stripAnnotations, hannEmpty,
    Bool.false_eq_true, if_false, decide_True, Bool.true_and,
    List.reverse_reverse]
  cases hsuffix with
  | inl h =>
    subst h
    simp [stripAnnotations, hann]
  | inr h =>
    obtain ⟨rest, rfl⟩ := h
    -- prevClose = true admits the '.' separator.
    simp [stripAnnotations]
    have h := stripAnnotations_simple_append rest [] ('.' :: acc)
      (ann ++ annChars) [] false
      (fun x hx => hsuffixSimple x (List.mem_cons_of_mem '.' hx))
    simp only [List.append_nil] at h
    rw [h]
    simp [stripAnnotations, compAfter]

/-- Strip a rendered string: simple prefix, one annotation
    segment, simple suffix beginning with `.` or empty. -/
theorem stripAnnotations_rendered
    (pre annChars suffix : List Char)
    (hpre : ∀ c ∈ pre,
      c ≠ '{' ∧ c ≠ '}' ∧ c ≠ '[' ∧ c ≠ ']')
    (hann : annChars ≠ [])
    (hannChars : ∀ c ∈ annChars, c ≠ '{' ∧ c ≠ '}')
    (hcur : compAfter pre [] ≠ [])
    (hcurDigit : (compAfter pre []).all isDigitC = true →
      (compAfter pre []).reverse = ['1'])
    (hsuffix : suffix = [] ∨ ∃ rest, suffix = '.' :: rest)
    (hsuffixSimple : ∀ c ∈ suffix,
      c ≠ '{' ∧ c ≠ '}' ∧ c ≠ '[' ∧ c ≠ ']') :
    stripAnnotations
        (pre ++ ('{' :: annChars ++ '}' :: suffix))
        0 false [] [] [] [] false false =
      some (pre ++ suffix, annChars) := by
  have h := stripAnnotations_simple_append pre
    ('{' :: annChars ++ '}' :: suffix) [] [] [] false hpre
  simp only [Bool.false_and] at h
  rw [h]
  have h2 := stripAnnotations_annotation annChars suffix
    (pre.reverse) [] (compAfter pre []) hann hannChars
    hcur hcurDigit hsuffix hsuffixSimple
  simp only [List.append_nil]
  rw [h2]
  simp

/-- Strip a rendered string with no annotation. -/
theorem stripAnnotations_simple
    (cs : List Char)
    (hcs : ∀ c ∈ cs, c ≠ '{' ∧ c ≠ '}' ∧ c ≠ '[' ∧ c ≠ ']') :
    stripAnnotations cs 0 false [] [] [] [] false false =
      some (cs, []) := by
  have h := stripAnnotations_simple_append cs [] [] [] [] false hcs
  simp only [List.append_nil, Bool.false_and] at h
  rw [h]
  simp [stripAnnotations]


/-- Rendered signed-factor characters: first factor bare, each
    later factor preceded by `.` (sign +1) or `/` (sign -1). -/
def signedFactorChars : List (Int × List Char) → List Char
  | [] => []
  | (_, cs) :: rest =>
      cs ++ rest.foldr (fun (sign, cs) acc =>
        (if sign = -1 then '/' else '.') :: cs ++ acc) []

private theorem splitFactorsP_simple_nil
    (cs : List Char) (sign : Int) (cur : List Char)
    (acc : List (Int × List Char))
    (hcs : ∀ c ∈ cs, c ≠ '.' ∧ c ≠ '/' ∧ c ≠ '(' ∧ c ≠ ')'
      ∧ c ≠ '[' ∧ c ≠ ']')
    (hfull : cur.reverse ++ cs ≠ []) :
    splitFactorsP cs sign [] cur false 0 acc =
      some (acc ++ [(sign, cur.reverse ++ cs)]) := by
  induction cs generalizing cur with
  | nil =>
    have hcur : cur ≠ [] := by
      intro h; apply hfull; simp [h]
    simp [splitFactorsP, hcur]
  | cons c cs ih =>
    have hc := hcs c (by simp)
    have hcs' : ∀ x ∈ cs, x ≠ '.' ∧ x ≠ '/' ∧ x ≠ '(' ∧ x ≠ ')'
        ∧ x ≠ '[' ∧ x ≠ ']' :=
      fun x hx => hcs x (List.mem_cons_of_mem c hx)
    have hstep : splitFactorsP (c :: cs) sign [] cur false 0 acc =
        splitFactorsP cs sign [] (c :: cur) false 0 acc := by
      simp [splitFactorsP, hc.1, hc.2.1, hc.2.2.1, hc.2.2.2.1,
        hc.2.2.2.2.1, hc.2.2.2.2.2]
    rw [hstep, ih (c :: cur) hcs' (by
      simpa [List.reverse_cons, List.append_assoc] using hfull)]
    congr 2
    simp [List.reverse_cons, List.append_assoc]

private theorem splitFactorsP_simple_sep
    (cs rest : List Char) (sep : Char) (sign : Int)
    (cur : List Char) (acc : List (Int × List Char))
    (hcs : ∀ c ∈ cs, c ≠ '.' ∧ c ≠ '/' ∧ c ≠ '(' ∧ c ≠ ')'
      ∧ c ≠ '[' ∧ c ≠ ']')
    (hfull : cur.reverse ++ cs ≠ [])
    (hsep : sep = '.' ∨ sep = '/') :
    splitFactorsP (cs ++ sep :: rest) sign [] cur false 0 acc =
      splitFactorsP rest (if sep = '/' then -1 else 1) [] []
        false 0 (acc ++ [(sign, cur.reverse ++ cs)]) := by
  induction cs generalizing cur with
  | nil =>
    have hcur : cur ≠ [] := by
      intro h; apply hfull; simp [h]
    rcases hsep with rfl | rfl <;> simp [splitFactorsP, hcur]
  | cons c cs ih =>
    have hc := hcs c (by simp)
    have hcs' : ∀ x ∈ cs, x ≠ '.' ∧ x ≠ '/' ∧ x ≠ '(' ∧ x ≠ ')'
        ∧ x ≠ '[' ∧ x ≠ ']' :=
      fun x hx => hcs x (List.mem_cons_of_mem c hx)
    have hstep : splitFactorsP ((c :: cs) ++ sep :: rest) sign []
          cur false 0 acc =
        splitFactorsP (cs ++ sep :: rest) sign [] (c :: cur)
          false 0 acc := by
      simp [List.cons_append, splitFactorsP, hc.1, hc.2.1,
        hc.2.2.1, hc.2.2.2.1, hc.2.2.2.2.1, hc.2.2.2.2.2]
    rw [hstep, ih (c :: cur) hcs' (by
      simpa [List.reverse_cons, List.append_assoc] using hfull)]
    congr 2
    simp [List.reverse_cons, List.append_assoc]

/-- Splitting a rendered signed-factor string recovers the
    signed factor list, when the first factor's sign is the
    initial sign and every factor is simple and nonempty. -/
theorem splitFactorsP_signedFactorChars
    (xs : List (Int × List Char)) (sign : Int)
    (acc : List (Int × List Char))
    (hne : xs ≠ [])
    (hhead : ∀ x rest, xs = x :: rest → x.1 = sign)
    (hxs : ∀ x ∈ xs, (x.1 = 1 ∨ x.1 = -1) ∧ x.2 ≠ [] ∧
      ∀ c ∈ x.2, c ≠ '.' ∧ c ≠ '/' ∧ c ≠ '(' ∧ c ≠ ')'
        ∧ c ≠ '[' ∧ c ≠ ']') :
    splitFactorsP (signedFactorChars xs) sign [] [] false 0 acc =
      some (acc ++ xs) := by
  induction xs generalizing sign acc with
  | nil => exact absurd rfl hne
  | cons x rest ih =>
    obtain ⟨xsign, cs⟩ := x
    have hx := hxs (xsign, cs) (by simp)
    have hsign : xsign = sign := hhead (xsign, cs) rest rfl
    subst hsign
    cases rest with
    | nil =>
      simp only [signedFactorChars, List.foldr_nil, List.append_nil]
      have h := splitFactorsP_simple_nil cs xsign [] acc
        hx.2.2 (by simpa using hx.2.1)
      simpa using h
    | cons y rest =>
      obtain ⟨ysign, ycs⟩ := y
      have hy := hxs (ysign, ycs) (by simp)
      have hrest : ∀ z ∈ (ysign, ycs) :: rest,
          (z.1 = 1 ∨ z.1 = -1) ∧ z.2 ≠ [] ∧
          ∀ c ∈ z.2, c ≠ '.' ∧ c ≠ '/' ∧ c ≠ '(' ∧ c ≠ ')'
            ∧ c ≠ '[' ∧ c ≠ ']' :=
        fun z hz => hxs z (List.mem_cons_of_mem _ hz)
      have hrender : signedFactorChars
            ((xsign, cs) :: (ysign, ycs) :: rest) =
          cs ++ (if ysign = -1 then '/' else '.') ::
            signedFactorChars ((ysign, ycs) :: rest) := by
        simp [signedFactorChars, List.append_assoc]
      rw [hrender]
      have hsep : (if ysign = -1 then '/' else '.') = '.' ∨
          (if ysign = -1 then '/' else '.') = '/' := by
        split <;> simp_all
      have h := splitFactorsP_simple_sep cs
        (signedFactorChars ((ysign, ycs) :: rest))
        (if ysign = -1 then '/' else '.') xsign [] acc
        hx.2.2 (by simpa using hx.2.1) hsep
      simp only [List.reverse_nil, List.nil_append] at h
      rw [h]
      have hsign' : (if (if ysign = -1 then '/' else '.') = '/'
          then (-1 : Int) else 1) = ysign := by
        rcases hy.1 with rfl | rfl <;> simp
      rw [hsign', ih ysign (acc ++ [(xsign, cs)]) (by simp)
        (by simp) hrest]
      simp [List.append_assoc]

/-! ## Render–parse interface

The canonical renderer (Steward.UCUMCanonical) builds strings
from a coefficient segment and SI base factors; proving it
re-parses needs factor-level facts about the private parser
above. This section is the minimal exposed surface for that
proof: `ParsesFactor`/`ParsesFactors` name the private
`parseFactor` without exposing it, and the two rendered-shape
lemmas (`parsesFactor_nat`, `parsesFactor_code_exp`) say a
rendered positive integer and a rendered linear code at a
nonzero exponent parse back to the declared factor. Everything
else here is private digit/exponent machinery or Exact/
Dimension algebra the fold over rendered factors needs. -/

/-- Public handle on the private factor parser: `f` is what
    `parseFactor sign chars` returns. Downstream render–parse
    proofs consume this predicate; the parser itself stays
    private. -/
def ParsesFactor (sign : Int) (chars : List Char)
    (f : ParsedFactor) : Prop :=
  parseFactor sign chars = some f

/-- Factor-list form of `ParsesFactor`, in lockstep: the shape
    a signed factor list (coefficient pieces, then base
    factors) presents to the composition lemma. -/
def ParsesFactors : List (Int × List Char) →
    List ParsedFactor → Prop
  | [], [] => True
  | (sign, chars) :: rest, f :: fs =>
      ParsesFactor sign chars f ∧ ParsesFactors rest fs
  | _, _ => False

private theorem mapM_parseFactor_of_parsesFactors
    {xs : List (Int × List Char)} {fs : List ParsedFactor}
    (h : ParsesFactors xs fs) :
    xs.mapM (fun (sign, cs) => parseFactor sign cs) = some fs := by
  induction xs generalizing fs with
  | nil =>
    cases fs with
    | nil => rfl
    | cons f fs => exact False.elim h
  | cons x rest ih =>
    obtain ⟨sign, cs⟩ := x
    cases fs with
    | nil => exact False.elim h
    | cons f fs =>
      have h' : ParsesFactor sign cs f ∧ ParsesFactors rest fs := h
      have hf : parseFactor sign cs = some f := h'.1
      simp [List.mapM_cons, hf, ih h'.2]

theorem Exact.crossEq_mul {a a' b b' : Exact}
    (ha : a.crossEq a') (hb : b.crossEq b') :
    (a.mul b).crossEq (a'.mul b') := by
  unfold Exact.crossEq Exact.mul at *
  simp only [Int.ofNat_mul] at *
  calc (a.num * b.num) * ((a'.den : Int) * (b'.den : Int))
      = (a.num * (a'.den : Int)) * (b.num * (b'.den : Int)) := by ac_rfl
    _ = (a'.num * (a.den : Int)) * (b'.num * (b.den : Int)) := by
        rw [ha, hb]
    _ = (a'.num * b'.num) * ((a.den : Int) * (b.den : Int)) := by ac_rfl

private theorem Exact.crossEq_powNat_one {a : Exact}
    (ha : a.crossEq Exact.one) (n : Nat) :
    (a.powNat n).crossEq Exact.one := by
  induction n with
  | zero =>
    unfold Exact.powNat Exact.crossEq Exact.one
    simp
  | succ n ih =>
    unfold Exact.powNat
    exact Exact.crossEq_mul ha ih

private theorem Exact.crossEq_inv_one {a : Exact}
    (ha : a.crossEq Exact.one) (hnum : 0 < a.num) :
    a.inv.crossEq Exact.one := by
  have hnum_eq : a.num = (a.den : Int) := by
    unfold Exact.crossEq Exact.one at ha
    simpa using ha
  unfold Exact.inv
  rw [if_pos (Int.le_of_lt hnum)]
  unfold Exact.crossEq Exact.one
  simp [hnum_eq]

theorem Exact.crossEq_powInt_one {a : Exact}
    (ha : a.crossEq Exact.one) (hnum : 0 < a.num) (e : Int) :
    (a.powInt e).crossEq Exact.one := by
  unfold Exact.powInt
  split
  · exact Exact.crossEq_powNat_one ha _
  · exact Exact.crossEq_powNat_one (Exact.crossEq_inv_one ha hnum) _

theorem dimension_zero_add (a : Dimension) :
    Dimension.zero.add a = a := by
  cases a; simp [Dimension.add, Dimension.zero]

theorem dimension_add_assoc (a b c : Dimension) :
    (a.add b).add c = a.add (b.add c) := by
  cases a; cases b; cases c; simp [Dimension.add, Int.add_assoc]

theorem dimension_scale_zero (a : Dimension) :
    a.scale 0 = Dimension.zero := by
  cases a; simp [Dimension.scale, Dimension.zero]

theorem Exact.crossEq_refl (a : Exact) : a.crossEq a := rfl

theorem Exact.crossEq_symm {a b : Exact} (h : a.crossEq b) :
    b.crossEq a := h.symm

theorem Exact.crossEq_trans {a b c : Exact}
    (h1 : a.crossEq b) (h2 : b.crossEq c) (hbden : 0 < b.den) :
    a.crossEq c := by
  unfold Exact.crossEq at *
  have hb : (b.den : Int) ≠ 0 := by omega
  have key : (a.num * (c.den : Int)) * (b.den : Int)
      = (c.num * (a.den : Int)) * (b.den : Int) := by
    calc (a.num * (c.den : Int)) * (b.den : Int)
        = (a.num * (b.den : Int)) * (c.den : Int) := by ac_rfl
      _ = (b.num * (a.den : Int)) * (c.den : Int) := by rw [h1]
      _ = (a.den : Int) * (b.num * (c.den : Int)) := by ac_rfl
      _ = (a.den : Int) * (c.num * (b.den : Int)) := by rw [h2]
      _ = (c.num * (a.den : Int)) * (b.den : Int) := by ac_rfl
  exact Int.eq_of_mul_eq_mul_right hb key

private theorem parseNatChars_cons (c : Char) (ds : List Char) :
    parseNatChars (c :: ds)
      = digitVal c * 10 ^ ds.length + parseNatChars ds := rfl

private theorem digitVal_digitChar_base {d : Nat} (h : d < 10) :
    digitVal (Nat.digitChar d) = d ∧ isDigitC (Nat.digitChar d) = true := by
  exact match d, h with
  | 0, _ => by decide
  | 1, _ => by decide
  | 2, _ => by decide
  | 3, _ => by decide
  | 4, _ => by decide
  | 5, _ => by decide
  | 6, _ => by decide
  | 7, _ => by decide
  | 8, _ => by decide
  | 9, _ => by decide
  | n + 10, h => by omega

private theorem toDigitsCore_parse (fuel n : Nat) (ds : List Char)
    (h : n < 10 ^ fuel) :
    parseNatChars (Nat.toDigitsCore 10 fuel n ds)
      = n * 10 ^ ds.length + parseNatChars ds
    ∧ ∀ c ∈ Nat.toDigitsCore 10 fuel n ds,
        isDigitC c = true ∨ c ∈ ds := by
  induction fuel generalizing n ds with
  | zero =>
    have hn : n = 0 := by omega
    subst hn
    exact ⟨by simp [Nat.toDigitsCore, parseNatChars], fun c hc => Or.inr hc⟩
  | succ fuel ih =>
    unfold Nat.toDigitsCore
    simp only []
    by_cases hn : n / 10 = 0
    · rw [if_pos hn]
      have hd : n % 10 = n := by omega
      constructor
      · rw [parseNatChars_cons,
          (digitVal_digitChar_base (by omega : n % 10 < 10)).1, hd]
      · intro c hc
        cases hc with
        | head => exact Or.inl (digitVal_digitChar_base (by omega)).2
        | tail _ hc => exact Or.inr hc
    · rw [if_neg hn]
      have hlt : n / 10 < 10 ^ fuel := by
        rw [Nat.pow_succ] at h
        omega
      obtain ⟨hparse, hdig⟩ := ih (n / 10) (Nat.digitChar (n % 10) :: ds) hlt
      constructor
      · rw [hparse, parseNatChars_cons,
          (digitVal_digitChar_base (by omega : n % 10 < 10)).1]
        simp only [List.length_cons, Nat.pow_succ]
        have hdm : (n / 10) * 10 + n % 10 = n := by omega
        calc n / 10 * (10 ^ ds.length * 10)
              + (n % 10 * 10 ^ ds.length + parseNatChars ds)
            = ((n / 10) * 10 + n % 10) * 10 ^ ds.length
              + parseNatChars ds := by
              rw [Nat.mul_comm (10 ^ ds.length) 10, ← Nat.mul_assoc,
                ← Nat.add_assoc, ← Nat.add_mul]
          _ = n * 10 ^ ds.length + parseNatChars ds := by rw [hdm]
      · intro c hc
        cases hdig c hc with
        | inl h => exact Or.inl h
        | inr h =>
          cases h with
          | head => exact Or.inl (digitVal_digitChar_base (by omega)).2
          | tail _ h => exact Or.inr h

private theorem toDigitsCore_ne_nil (fuel n : Nat) {ds : List Char}
    (hds : ds ≠ []) : Nat.toDigitsCore 10 fuel n ds ≠ [] := by
  induction fuel generalizing n ds with
  | zero => exact hds
  | succ fuel ih =>
    unfold Nat.toDigitsCore
    simp only []
    split
    · intro h; cases h
    · exact ih (n / 10) (by intro h; cases h)

private theorem lt_ten_pow_succ (n : Nat) : n < 10 ^ (n + 1) := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [Nat.pow_succ]
    omega

private theorem parseNatChars_toString_base (n : Nat) :
    parseNatChars (toString n).toList = n
    ∧ (toString n).toList.all isDigitC = true
    ∧ (toString n).toList ≠ [] := by
  have h := toDigitsCore_parse (n + 1) n [] (lt_ten_pow_succ n)
  have hlist : (toString n).toList = Nat.toDigitsCore 10 (n + 1) n [] := rfl
  refine ⟨?_, ?_, ?_⟩
  · rw [hlist, h.1]; simp [parseNatChars]
  · rw [hlist, List.all_eq_true]
    intro c hc
    cases h.2 c hc with
    | inl hd => exact hd
    | inr hd => cases hd
  · rw [hlist]
    unfold Nat.toDigitsCore
    simp only []
    split
    · intro h; cases h
    · exact toDigitsCore_ne_nil n (n / 10) (by intro h; cases h)

private theorem takeDigits_all_digit {cs : List Char}
    (h : cs.all isDigitC = true) : takeDigits cs = (cs, []) := by
  induction cs with
  | nil => rfl
  | cons c rest ih =>
    have hc : isDigitC c = true :=
      List.all_eq_true.mp h c (List.mem_cons_self c rest)
    have hr : rest.all isDigitC = true :=
      List.all_eq_true.mpr (fun x hx =>
        List.all_eq_true.mp h x (List.mem_cons_of_mem c hx))
    unfold takeDigits
    rw [if_pos hc]
    simp only []
    rw [ih hr]

private theorem coeffOfChars_all_digit {cs : List Char}
    (h : cs.all isDigitC = true) (hne : cs ≠ []) :
    coeffOfChars cs = (Exact.ofNat (parseNatChars cs), []) := by
  cases cs with
  | nil => exact absurd rfl hne
  | cons c rest =>
    have hc : isDigitC c = true :=
      List.all_eq_true.mp h c (List.mem_cons_self c rest)
    unfold coeffOfChars
    simp only []
    rw [if_pos hc, takeDigits_all_digit h]

private theorem coeffOfChars_not_digit {c : Char} {rest : List Char}
    (hc : isDigitC c = false) :
    coeffOfChars (c :: rest) = (Exact.one, c :: rest) := by
  unfold coeffOfChars
  simp only []
  rw [if_neg (by simp [hc])]

private theorem parseFactorCoeff_nat (sign : Int) {n : Nat} (hn : 0 < n) :
    parseFactor.parseFactorCoeff sign (toString n).toList
      = some ⟨Dimension.zero, (Exact.ofNat n).powInt sign,
          Exact.zero, .linear, "", "1"⟩ := by
  obtain ⟨hparse, hall, hne⟩ := parseNatChars_toString_base n
  unfold parseFactor.parseFactorCoeff
  simp only []
  rw [coeffOfChars_all_digit hall hne, hparse]
  simp [takeCode, takeCodeIn, parseExponent, Exact.isZero, Exact.ofNat]
  omega

private theorem tenAtom_none_of_all_digit {cs : List Char}
    (h : cs.all isDigitC = true) :
    (match cs with
     | '1' :: '0' :: '*' :: rest => some rest
     | '1' :: '0' :: '^' :: rest => some rest
     | _ => none) = none := by
  split
  · rename_i rest
    have hstar : isDigitC '*' = true :=
      List.all_eq_true.mp h '*'
        (List.mem_cons_of_mem _ (List.mem_cons_of_mem _
          (List.mem_cons_self _ _)))
    simp [isDigitC] at hstar
  · rename_i rest
    have hcaret : isDigitC '^' = true :=
      List.all_eq_true.mp h '^'
        (List.mem_cons_of_mem _ (List.mem_cons_of_mem _
          (List.mem_cons_self _ _)))
    simp [isDigitC] at hcaret
  · rfl

/-- Rendered positive integer re-parses as a dimensionless
    factor: `toString n` at sign `sign` (the coefficient
    pieces `p` and, under `/`, `q` of a rendered `p/q`). The
    number-ten atom reading never fires: every character is a
    digit, so the third character is not `*` or `^`. -/
theorem parsesFactor_nat (sign : Int) {n : Nat} (hn : 0 < n) :
    ParsesFactor sign (toString n).toList
      ⟨Dimension.zero, (Exact.ofNat n).powInt sign,
          Exact.zero, .linear, "", "1"⟩ := by
  obtain ⟨_, hall, _⟩ := parseNatChars_toString_base n
  unfold ParsesFactor parseFactor
  simp only []
  rw [tenAtom_none_of_all_digit hall]
  exact parseFactorCoeff_nat sign hn

/-- Rendered naturals are nonempty digit strings: the
    character-level fact strip/split composition needs about
    coefficient and exponent renderings. -/
theorem toString_nat_chars (n : Nat) :
    (toString n).toList.all (fun c => '0' ≤ c && c ≤ '9') = true
      ∧ (toString n).toList ≠ [] :=
  ⟨(parseNatChars_toString_base n).2.1, (parseNatChars_toString_base n).2.2⟩

private theorem parseExponent_toString_nat (n : Nat) :
    parseExponent (toString n).toList = some (n : Int) := by
  obtain ⟨hparse, hall, hne⟩ := parseNatChars_toString_base n
  cases hlist : (toString n).toList with
  | nil => exact absurd hlist hne
  | cons c rest =>
    have hc : isDigitC c = true :=
      List.all_eq_true.mp hall c (by rw [hlist]; exact List.mem_cons_self c rest)
    unfold parseExponent
    split
    · rename_i heq; cases heq
    · rename_i ds heq
      have : c = '+' := by
        have := congrArg List.head? heq
        simp at this
        exact this
      subst this
      simp [isDigitC] at hc
    · rename_i ds heq
      have : c = '-' := by
        have := congrArg List.head? heq
        simp at this
        exact this
      subst this
      simp [isDigitC] at hc
    · rename_i ds heq
      rw [if_pos]
      · rw [← hlist, hparse]
      · have hall' : (c :: rest).all isDigitC = true := hlist ▸ hall
        simp [hall']

private theorem parseExponent_rendered {e : Int} (he : e ≠ 0) :
    parseExponent (if e = 1 then [] else (toString e).toList)
      = some e := by
  by_cases h1 : e = 1
  · rw [if_pos h1, h1]
    rfl
  · rw [if_neg h1]
    by_cases hpos : 0 < e
    · have hstr : toString e = toString e.natAbs := by
        match e, hpos with
        | .ofNat n, _ => rfl
      rw [hstr, parseExponent_toString_nat]
      congr 1
      omega
    · have hneg : e < 0 := by omega
      have hstr : toString e = "-" ++ toString e.natAbs := by
        match e, hneg with
        | .negSucc n, _ => rfl
      obtain ⟨hparse, hall, hne⟩ := parseNatChars_toString_base e.natAbs
      rw [hstr]
      show parseExponent ('-' :: (toString e.natAbs).toList) = some e
      simp only [parseExponent]
      rw [if_pos (by
        rw [hall]
        exact match (toString e.natAbs).toList, hne with
          | _ :: _, _ => rfl), hparse]
      congr 1
      omega

private theorem takeCodeIn_zero_append {code suffix : List Char}
    (hcode : ∀ c ∈ code, isCodeChar c = true ∧ c ≠ '[' ∧ c ≠ ']')
    (hsuf : takeCodeIn 0 suffix = ([], suffix)) :
    takeCodeIn 0 (code ++ suffix) = (code, suffix) := by
  induction code with
  | nil => exact hsuf
  | cons c rest ih =>
    have hc := hcode c (List.mem_cons_self c rest)
    have hr : ∀ x ∈ rest, isCodeChar x = true ∧ x ≠ '[' ∧ x ≠ ']' :=
      fun x hx => hcode x (List.mem_cons_of_mem c hx)
    show takeCodeIn 0 (c :: (rest ++ suffix)) = (c :: rest, suffix)
    unfold takeCodeIn
    rw [if_pos (by simp [hc.1])]
    simp only []
    have hdepth : (if c = '[' then 0 + 1
        else if c = ']' && 0 > 0 then 0 - 1 else 0) = 0 := by
      rw [if_neg hc.2.1]
      simp
    rw [hdepth, ih hr]

private theorem isCodeChar_of_isDigitC {c : Char} (h : isDigitC c = true) :
    isCodeChar c = false := by
  unfold isDigitC at h
  simp only [Bool.and_eq_true] at h
  obtain ⟨h1, h2⟩ := h
  have h1' : '0' ≤ c := of_decide_eq_true h1
  have h2' : c ≤ '9' := of_decide_eq_true h2
  have hv : c.val.toNat ≤ 57 := h2'
  unfold isCodeChar
  simp [Char.isAlpha, Char.isUpper, Char.isLower]
  refine ⟨⟨⟨⟨⟨⟨fun hle => ?_, fun hle => ?_⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩
  · have h65 : 65 ≤ c.val.toNat := hle; omega
  · have h97 : 97 ≤ c.val.toNat := hle; omega
  · intro hc; subst hc; exact absurd h2' (by decide)
  · intro hc; subst hc; exact absurd h2' (by decide)
  · intro hc; subst hc; exact absurd h1' (by decide)
  · intro hc; subst hc; exact absurd h1' (by decide)
  · intro hc; subst hc; exact absurd h2' (by decide)

private theorem takeCode_rendered_suffix {code : List Char} {e : Int}
    (hcode : ∀ c ∈ code, isCodeChar c = true ∧ c ≠ '[' ∧ c ≠ ']') :
    takeCode (code ++ (if e = 1 then [] else (toString e).toList))
      = (code, if e = 1 then [] else (toString e).toList) := by
  unfold takeCode
  apply takeCodeIn_zero_append hcode
  by_cases h1 : e = 1
  · rw [if_pos h1]
    rfl
  · rw [if_neg h1]
    by_cases hpos : 0 ≤ e
    · have hstr : toString e = toString e.natAbs := by
        match e, hpos with
        | .ofNat n, _ => rfl
      obtain ⟨_, hall, hne⟩ := parseNatChars_toString_base e.natAbs
      cases hlist : (toString e).toList with
      | nil =>
        rw [hstr] at hlist
        exact absurd hlist hne
      | cons c rest =>
        have hc : isDigitC c = true :=
          List.all_eq_true.mp hall c (by
            rw [← hstr, hlist]; exact List.mem_cons_self c rest)
        unfold takeCodeIn
        rw [if_neg (by simp [isCodeChar_of_isDigitC hc])]
    · have hneg : e < 0 := by omega
      have hstr : toString e = "-" ++ toString e.natAbs := by
        match e, hneg with
        | .negSucc n, _ => rfl
      rw [hstr]
      show takeCodeIn 0 ('-' :: (toString e.natAbs).toList)
        = ([], '-' :: (toString e.natAbs).toList)
      unfold takeCodeIn
      rw [if_neg (by decide)]

private theorem isDigitC_false_of_isAlpha {c : Char} (h : c.isAlpha = true) :
    isDigitC c = false := by
  by_cases hd : isDigitC c = true
  · have hcode := isCodeChar_of_isDigitC hd
    unfold isCodeChar at hcode
    simp [h] at hcode
  · simp at hd
    exact hd

private theorem alpha_codeChar {c : Char} (h : c.isAlpha = true) :
    isCodeChar c = true ∧ c ≠ '[' ∧ c ≠ ']' := by
  refine ⟨by simp [isCodeChar, h], ?_, ?_⟩
  · intro hc; subst hc; simp at h
  · intro hc; subst hc; simp at h

private theorem tenAtom_none_of_head_ne_one {c : Char} {rest : List Char}
    (hc : c ≠ '1') :
    (match c :: rest with
     | '1' :: '0' :: '*' :: r => some r
     | '1' :: '0' :: '^' :: r => some r
     | _ => none) = none := by
  split
  · rename_i r heq
    exfalso
    apply hc
    have hhead := congrArg List.head? heq
    simp at hhead
    exact hhead
  · rename_i r heq
    exfalso
    apply hc
    have hhead := congrArg List.head? heq
    simp at hhead
    exact hhead
  · rfl

/-- Rendered linear code at a nonzero exponent re-parses:
    `code` (all letters, so no coefficient or number-ten
    reading) followed by the exponent suffix (`""` at 1,
    `toString e` otherwise, sign included) parses to the
    looked-up unit scaled by `e`, coefficient 1. -/
theorem parsesFactor_code_exp {code : String} {u : UnitDef} {e : Int}
    (halpha : ∀ c ∈ code.toList, c.isAlpha = true)
    (hne : code ≠ "")
    (hlookup : lookupUnitChars code.toList = some u)
    (hkind : u.kind = .linear)
    (he : e ≠ 0) :
    ParsesFactor 1 (code ++ (if e = 1 then "" else toString e)).toList
      ⟨u.dim.scale e, Exact.one.mul (u.factor.powInt e),
          Exact.zero, .linear, u.family,
          code ++ (if e = 1 then "" else toString e)⟩ := by
  have hchars : (code ++ (if e = 1 then "" else toString e)).toList
      = code.toList ++ (if e = 1 then [] else (toString e).toList) := by
    by_cases h1 : e = 1 <;> simp [h1]
  have hcode_ne : code.toList ≠ [] := by
    intro h
    apply hne
    have : String.mk code.toList = String.mk [] := by rw [h]
    simpa using this
  obtain ⟨c, rest, hcode_list⟩ :
      ∃ c rest, code.toList = c :: rest := by
    cases h : code.toList with
    | nil => exact absurd h hcode_ne
    | cons c rest => exact ⟨c, rest, rfl⟩
  have hc_alpha : c.isAlpha = true :=
    halpha c (by rw [hcode_list]; exact List.mem_cons_self c rest)
  have hc_ne_one : c ≠ '1' := by
    intro hc
    subst hc
    simp at hc_alpha
  rw [hchars]
  unfold ParsesFactor parseFactor
  simp only []
  have hten : (match code.toList ++
        (if e = 1 then [] else (toString e).toList) with
      | '1' :: '0' :: '*' :: r => some r
      | '1' :: '0' :: '^' :: r => some r
      | _ => none) = none := by
    rw [hcode_list]
    show (match c :: (rest ++
          (if e = 1 then [] else (toString e).toList)) with
        | '1' :: '0' :: '*' :: r => some r
        | '1' :: '0' :: '^' :: r => some r
        | _ => none) = none
    exact tenAtom_none_of_head_ne_one hc_ne_one
  rw [hten]
  unfold parseFactor.parseFactorCoeff
  simp only []
  have hcoeff : coeffOfChars (code.toList ++
        (if e = 1 then [] else (toString e).toList))
      = (Exact.one, code.toList ++
          (if e = 1 then [] else (toString e).toList)) := by
    rw [hcode_list]
    show coeffOfChars (c :: (rest ++
          (if e = 1 then [] else (toString e).toList)))
        = (Exact.one, c :: (rest ++
            (if e = 1 then [] else (toString e).toList)))
    exact coeffOfChars_not_digit (isDigitC_false_of_isAlpha hc_alpha)
  rw [hcoeff, takeCode_rendered_suffix
    (fun x hx => alpha_codeChar (halpha x hx)),
    parseExponent_rendered he, hlookup]
  have hdata : code.data ≠ [] := hcode_ne
  simp [hkind, hdata, Exact.isZero, Exact.one]


/-! ## Generic composition lemmas for canonical assembly

The canonical renderer (Steward.UCUMCanonical) joins a
coefficient segment, SI base factors and at most one
annotation into one string; re-parsing that string composes
the pieces proved above. This section is the generic half of
that composition, stated without reference to the renderer:
factor lists append, a rendered signed-factor string never
trips the decimal-coefficient fence, the whole-string exact
lookup is settled for rendered shapes, annotations extracted
by the parser are clean, and a stripped signed-factor string
whose factors parse linearly re-parses through `parseUnit`
to the folds over those factors. -/

/-- Factor lists compose by append: coefficient pieces then
    base factors parse as one signed factor list. -/
theorem ParsesFactors_append {xs ys : List (Int × List Char)}
    {fs gs : List ParsedFactor}
    (hxs : ParsesFactors xs fs) (hys : ParsesFactors ys gs) :
    ParsesFactors (xs ++ ys) (fs ++ gs) := by
  induction xs generalizing fs with
  | nil =>
    cases fs with
    | nil => exact hys
    | cons f fs => exact False.elim hxs
  | cons x rest ih =>
    obtain ⟨sign, cs⟩ := x
    cases fs with
    | nil => exact False.elim hxs
    | cons f fs =>
      have h' : ParsesFactor sign cs f ∧ ParsesFactors rest fs :=
        hxs
      exact ⟨h'.1, ih h'.2⟩

/-- A simple factor character — letter, digit, or the `-` of a
    rendered exponent — is none of the grammar characters the
    strip/split/decimal scans treat specially. -/
private theorem simple_char_ne {c : Char}
    (h : c.isAlpha = true ∨ ('0' ≤ c ∧ c ≤ '9') ∨ c = '-') :
    c ≠ '.' ∧ c ≠ '/' ∧ c ≠ '[' ∧ c ≠ ']' ∧ c ≠ '(' ∧ c ≠ ')' := by
  rcases h with h | h | h
  · refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
      intro hc <;> subst hc <;> simp at h
  · obtain ⟨h1, h2⟩ := h
    refine ⟨fun hc => absurd (hc ▸ h1) (by decide),
      fun hc => absurd (hc ▸ h1) (by decide),
      fun hc => absurd (hc ▸ h2) (by decide),
      fun hc => absurd (hc ▸ h2) (by decide),
      fun hc => absurd (hc ▸ h1) (by decide),
      fun hc => absurd (hc ▸ h1) (by decide)⟩
  · subst h
    exact ⟨by decide, by decide, by decide, by decide, by decide,
      by decide⟩

private theorem isDigitC_iff {c : Char} :
    isDigitC c = true ↔ '0' ≤ c ∧ c ≤ '9' := by
  simp [isDigitC]

/-- One decimal-scan step: a non-bracket character not followed
    by `.` is simply dropped. -/
private theorem hasDecimalCoeff_cons_of_snd_ne_dot
    {c d : Char} {t : List Char}
    (hc1 : c ≠ '[') (hc2 : c ≠ ']') (hd : d ≠ '.') :
    hasDecimalCoeff (c :: d :: t) 0 = hasDecimalCoeff (d :: t) 0 := by
  simp [hasDecimalCoeff, hc1, hc2, hd]

private theorem hasDecimalCoeff_singleton {c : Char}
    (hc1 : c ≠ '[') (hc2 : c ≠ ']') :
    hasDecimalCoeff [c] 0 = false := by
  simp [hasDecimalCoeff, hc1, hc2]

/-- A simple character list (no `.`, no brackets) never trips
    the decimal-coefficient fence. -/
private theorem hasDecimalCoeff_simple (cs : List Char)
    (hcs : ∀ c ∈ cs, c ≠ '.' ∧ c ≠ '[' ∧ c ≠ ']') :
    hasDecimalCoeff cs 0 = false := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    have hc := hcs c (List.mem_cons_self c cs)
    have hcs' : ∀ x ∈ cs, x ≠ '.' ∧ x ≠ '[' ∧ x ≠ ']' :=
      fun x hx => hcs x (List.mem_cons_of_mem c hx)
    cases cs with
    | nil => exact hasDecimalCoeff_singleton hc.2.1 hc.2.2
    | cons d cs =>
      have hd := hcs' d (List.mem_cons_self d cs)
      rw [hasDecimalCoeff_cons_of_snd_ne_dot hc.2.1 hc.2.2 hd.1]
      exact ih hcs'

/-- `takeDigits` consumes exactly an all-digit block followed
    by a non-digit head (a separator) or nothing. -/
private theorem takeDigits_append_of_all_digit
    {ds u : List Char}
    (hds : ∀ c ∈ ds, isDigitC c = true)
    (hu : u = [] ∨ ∃ s u', u = s :: u' ∧ isDigitC s = false) :
    takeDigits (ds ++ u) = (ds, u) := by
  induction ds with
  | nil =>
    cases hu with
    | inl h => rw [h]; rfl
    | inr h =>
      obtain ⟨s, u', rfl, hs⟩ := h
      show takeDigits (s :: u') = ([], s :: u')
      unfold takeDigits
      rw [if_neg (by simp [hs])]
  | cons c ds ih =>
    have hc : isDigitC c = true := hds c (List.mem_cons_self c ds)
    have hds' : ∀ x ∈ ds, isDigitC x = true :=
      fun x hx => hds x (List.mem_cons_of_mem c hx)
    show takeDigits (c :: (ds ++ u)) = (c :: ds, u)
    unfold takeDigits
    rw [if_pos hc]
    simp only []
    rw [ih hds']

/-- Scanning one simple factor and its separator: the decimal
    fence sees through to the remaining factors. The only
    trigger shape — digit, `.`, digit run, code character —
    is excluded by `hrest`: a digit-led remainder begins with
    an all-digit block (a coefficient piece) followed by a
    separator or the end, never a code character. -/
private theorem hasDecimalCoeff_append_sep
    {rest : List Char} {sep : Char}
    (hsep : sep = '.' ∨ sep = '/')
    (hrest_head : ∀ b t, rest = b :: t →
      b ≠ '.' ∧ b ≠ '[' ∧ b ≠ ']')
    (hrest : ∀ b t, rest = b :: t → '0' ≤ b ∧ b ≤ '9' →
      ∃ ds u, rest = ds ++ u ∧ ds ≠ []
        ∧ (∀ c ∈ ds, '0' ≤ c ∧ c ≤ '9')
        ∧ (u = [] ∨ ∃ s u', u = s :: u' ∧ (s = '.' ∨ s = '/'))) :
    ∀ {cs : List Char}, cs ≠ []
      → (∀ c ∈ cs, c.isAlpha = true ∨ ('0' ≤ c ∧ c ≤ '9')
          ∨ c = '-')
      → hasDecimalCoeff (cs ++ sep :: rest) 0
          = hasDecimalCoeff rest 0 := by
  intro cs
  induction cs with
  | nil => intro hne; exact absurd rfl hne
  | cons c cs ih =>
    intro _ hcs
    have hc := hcs c (List.mem_cons_self c cs)
    have hcne := simple_char_ne hc
    cases cs with
    | nil =>
      -- One factor character `c`, then the separator.
      show hasDecimalCoeff (c :: sep :: rest) 0
        = hasDecimalCoeff rest 0
      rcases hsep with rfl | rfl
      · -- Separator `.`: the trigger shape, or fall through.
        by_cases hdig : isDigitC c = true
        · cases rest with
          | nil =>
            simp [hasDecimalCoeff, hdig, hcne.2.2.1, hcne.2.2.2.1]
          | cons b t =>
            by_cases hb : isDigitC b = true
            · obtain ⟨ds, u, hrest_eq, _hds_ne, hds, hu⟩ :=
                hrest b t rfl (isDigitC_iff.mp hb)
              have htake : takeDigits (b :: t) = (ds, u) := by
                rw [hrest_eq]
                apply takeDigits_append_of_all_digit
                  (fun x hx => isDigitC_iff.mpr (hds x hx))
                cases hu with
                | inl h => exact Or.inl h
                | inr h =>
                  obtain ⟨s, u', hs_eq, hs⟩ := h
                  refine Or.inr ⟨s, u', hs_eq, ?_⟩
                  rcases hs with rfl | rfl <;> decide
              have hrest_false : u = []
                  → hasDecimalCoeff (b :: t) 0 = false := by
                intro hu0
                rw [hrest_eq, hu0, List.append_nil]
                exact hasDecimalCoeff_simple ds (fun x hx =>
                  let hd := hds x hx
                  ⟨fun h => absurd (h ▸ hd.1) (by decide),
                    fun h => absurd (h ▸ hd.2) (by decide),
                    fun h => absurd (h ▸ hd.2) (by decide)⟩)
              simp [hasDecimalCoeff, hdig, hb, htake,
                hcne.2.2.1, hcne.2.2.2.1]
              cases hu with
              | inl h =>
                rw [h]
                simp [hrest_false h]
              | inr h =>
                obtain ⟨s, u', rfl, hs⟩ := h
                rcases hs with rfl | rfl <;>
                  simp [show isCodeChar '.' = false from by decide,
                    show isCodeChar '/' = false from by decide]
            · have hb' : isDigitC b = false := by
                cases h : isDigitC b with
                | false => rfl
                | true => exact absurd h hb
              simp [hasDecimalCoeff, hdig, hb',
                hcne.2.2.1, hcne.2.2.2.1]
        · -- `c` not a digit: scan restarts at the `.`, which is
          -- then dropped (the next character is not `.`).
          have hdig' : isDigitC c = false := by
            cases h : isDigitC c with
            | false => rfl
            | true => exact absurd h hdig
          have hstep : hasDecimalCoeff (c :: '.' :: rest) 0
              = hasDecimalCoeff ('.' :: rest) 0 := by
            cases rest with
            | nil =>
              simp [hasDecimalCoeff, hdig', hcne.2.2.1,
                hcne.2.2.2.1]
            | cons b t =>
              simp [hasDecimalCoeff, hdig', hcne.2.2.1,
                hcne.2.2.2.1]
          rw [hstep]
          cases rest with
          | nil => rfl
          | cons b t =>
            exact hasDecimalCoeff_cons_of_snd_ne_dot
              (by decide) (by decide) (hrest_head b t rfl).1
      · -- Separator `/` never triggers; drop `c`, then `/`.
        rw [hasDecimalCoeff_cons_of_snd_ne_dot
          hcne.2.2.1 hcne.2.2.2.1 (by decide)]
        cases rest with
        | nil => simp [hasDecimalCoeff]
        | cons b t =>
          exact hasDecimalCoeff_cons_of_snd_ne_dot
            (by decide) (by decide) (hrest_head b t rfl).1
    | cons d cs =>
      have hd := hcs d (by simp)
      have hdne := simple_char_ne hd
      show hasDecimalCoeff (c :: d :: (cs ++ sep :: rest)) 0
        = hasDecimalCoeff rest 0
      rw [hasDecimalCoeff_cons_of_snd_ne_dot
        hcne.2.2.1 hcne.2.2.2.1 hdne.1]
      exact ih (by simp)
        (fun x hx => hcs x (List.mem_cons_of_mem c hx))

/-- A rendered signed-factor string never trips the
    decimal-coefficient fence, when every factor is simple
    (letters, digits, `-`) and either all digits (a
    coefficient piece or the unity) or letter-led (a base
    factor). The fence's trigger — digit `.` digit-run code
    character — would need a digit-led factor containing a
    letter, which the hypotheses exclude; signs are
    irrelevant, so no sign hypothesis is needed. -/
theorem hasDecimalCoeff_signedFactorChars
    {xs : List (Int × List Char)}
    (hxs : ∀ x ∈ xs, x.2 ≠ []
      ∧ (∀ c ∈ x.2, c.isAlpha = true ∨ ('0' ≤ c ∧ c ≤ '9')
          ∨ c = '-')
      ∧ ((∀ c ∈ x.2, '0' ≤ c ∧ c ≤ '9')
          ∨ ∃ c rest, x.2 = c :: rest ∧ c.isAlpha = true)) :
    hasDecimalCoeff (signedFactorChars xs) 0 = false := by
  induction xs with
  | nil => rfl
  | cons x rest ih =>
    obtain ⟨xsign, cs⟩ := x
    have hx := hxs (xsign, cs) (by simp)
    have hrest : ∀ y ∈ rest, y.2 ≠ []
        ∧ (∀ c ∈ y.2, c.isAlpha = true ∨ ('0' ≤ c ∧ c ≤ '9')
            ∨ c = '-')
        ∧ ((∀ c ∈ y.2, '0' ≤ c ∧ c ≤ '9')
            ∨ ∃ c rest, y.2 = c :: rest ∧ c.isAlpha = true) :=
      fun y hy => hxs y (List.mem_cons_of_mem _ hy)
    cases rest with
    | nil =>
      simp only [signedFactorChars, List.foldr_nil,
        List.append_nil]
      exact hasDecimalCoeff_simple cs (fun c hc =>
        let h := simple_char_ne (hx.2.1 c hc)
        ⟨h.1, h.2.2.1, h.2.2.2.1⟩)
    | cons y rest =>
      obtain ⟨ysign, ycs⟩ := y
      have hy := hxs (ysign, ycs) (by simp)
      have hrender : signedFactorChars
            ((xsign, cs) :: (ysign, ycs) :: rest) =
          cs ++ (if ysign = -1 then '/' else '.') ::
            signedFactorChars ((ysign, ycs) :: rest) := by
        simp [signedFactorChars, List.append_assoc]
      rw [hrender]
      have hsep : (if ysign = -1 then '/' else '.') = '.'
          ∨ (if ysign = -1 then '/' else '.') = '/' := by
        split <;> simp_all
      have hhead : ∀ b t,
          signedFactorChars ((ysign, ycs) :: rest) = b :: t →
          b ≠ '.' ∧ b ≠ '[' ∧ b ≠ ']' := by
        intro b t hb
        -- The head character is the head of `ycs`.
        obtain ⟨d, dcs, hycs⟩ : ∃ d dcs, ycs = d :: dcs := by
          cases h : ycs with
          | nil => exact absurd h hy.1
          | cons d dcs => exact ⟨d, dcs, rfl⟩
        have hsig : signedFactorChars ((ysign, ycs) :: rest)
            = d :: (dcs ++ rest.foldr
                (fun (sign, cs) acc =>
                  (if sign = -1 then '/' else '.') :: cs ++ acc)
                []) := by
          simp [signedFactorChars, hycs]
        rw [hsig] at hb
        injection hb with hb _
        have hd := simple_char_ne (hy.2.1 d (by
          rw [hycs]; exact List.mem_cons_self d dcs))
        rw [← hb]
        exact ⟨hd.1, hd.2.2.1, hd.2.2.2.1⟩
      have hdig_rest : ∀ b t,
          signedFactorChars ((ysign, ycs) :: rest) = b :: t →
          '0' ≤ b ∧ b ≤ '9' →
          ∃ ds u, signedFactorChars ((ysign, ycs) :: rest)
              = ds ++ u ∧ ds ≠ []
            ∧ (∀ c ∈ ds, '0' ≤ c ∧ c ≤ '9')
            ∧ (u = [] ∨ ∃ s u', u = s :: u'
                ∧ (s = '.' ∨ s = '/')) := by
        intro b t hb hbdig
        -- A digit head forces the all-digit case for `ycs`:
        -- the letter-led case has a letter head.
        have hycs_digit : ∀ c ∈ ycs, '0' ≤ c ∧ c ≤ '9' := by
          cases hy.2.2 with
          | inl h => exact h
          | inr h =>
            obtain ⟨d, dcs, hycs, hdalpha⟩ := h
            exfalso
            have hycs' : ycs = d :: dcs := hycs
            have hsig : signedFactorChars ((ysign, ycs) :: rest)
                = d :: (dcs ++ rest.foldr
                    (fun (sign, cs) acc =>
                      (if sign = -1 then '/' else '.')
                        :: cs ++ acc) []) := by
              simp [signedFactorChars, hycs']
            rw [hsig] at hb
            injection hb with hb _
            rw [hb] at hdalpha
            have := isDigitC_false_of_isAlpha hdalpha
            rw [isDigitC_iff.mpr hbdig] at this
            cases this
        cases rest with
        | nil =>
          refine ⟨ycs, [], ?_, hy.1, hycs_digit, Or.inl rfl⟩
          simp [signedFactorChars]
        | cons z rest =>
          obtain ⟨zsign, zcs⟩ := z
          refine ⟨ycs,
            (if zsign = -1 then '/' else '.') ::
              signedFactorChars ((zsign, zcs) :: rest), ?_,
            hy.1, hycs_digit, Or.inr ⟨_, _, rfl, ?_⟩⟩
          · simp [signedFactorChars, List.append_assoc]
          · split <;> simp_all
      rw [hasDecimalCoeff_append_sep hsep hhead hdig_rest
        hx.1 hx.2.1]
      exact ih hrest

set_option maxRecDepth 10000 in
/-- Finite check, declared denominator: every entry of
    `unitTable`. The only codes containing `.` or `/` are
    bracketed spellings (`B[10.nV]`, `[m/s2/Hz^(1/2)]`), so a
    bracket-free rendered string containing a separator is
    never a whole-string exact atom. -/
private theorem unitTable_dot_slash_bracketed :
    unitTable.all (fun u =>
      (!u.code.toList.contains '.' && !u.code.toList.contains '/')
        || u.code.toList.contains '[') = true := by
  decide

/-- A bracket-free string over letters, digits, `-`, `.`, `/`
    containing a separator is not an exact atom: multi-factor
    rendered strings always take the compound route in
    `parseUnit`. -/
theorem lookupExact_none_of_separator {clean : List Char}
    (hchars : ∀ c ∈ clean, c.isAlpha = true
      ∨ ('0' ≤ c ∧ c ≤ '9') ∨ c = '-' ∨ c = '.' ∨ c = '/')
    (hsep : '.' ∈ clean ∨ '/' ∈ clean) :
    lookupExact (String.mk clean) = none := by
  cases h : lookupExact (String.mk clean) with
  | none => rfl
  | some u =>
    exfalso
    have hfind : unitTable.find?
        (fun u => u.code = String.mk clean) = some u := h
    have hmem : u ∈ unitTable :=
      List.mem_of_find?_eq_some hfind
    have hcode : u.code = String.mk clean := by
      have hsome := List.find?_some hfind
      simpa using hsome
    have hcode_list : u.code.toList = clean := by
      rw [hcode]; rfl
    have hall := List.all_eq_true.mp
      unitTable_dot_slash_bracketed u hmem
    simp only [Bool.or_eq_true, Bool.and_eq_true,
      Bool.not_eq_true] at hall
    cases hall with
    | inl hno =>
      cases hsep with
      | inl hdot =>
        have hcontains : u.code.toList.contains '.' = true :=
          List.elem_iff.mpr (hcode_list ▸ hdot)
        rw [hcontains] at hno
        exact absurd hno.1 (by decide)
      | inr hslash =>
        have hcontains : u.code.toList.contains '/' = true :=
          List.elem_iff.mpr (hcode_list ▸ hslash)
        rw [hcontains] at hno
        exact absurd hno.2 (by decide)
    | inr hbracket =>
      have hmem_bracket : '[' ∈ clean := by
        have hmem : '[' ∈ u.code.toList :=
          List.elem_iff.mp hbracket
        rwa [hcode_list] at hmem
      have hchar := hchars '[' hmem_bracket
      rcases hchar with h | h | h | h | h
      · simp at h
      · exact absurd h.2 (by decide)
      · exact absurd h (by decide)
      · exact absurd h (by decide)
      · exact absurd h (by decide)

set_option maxRecDepth 10000 in
/-- Finite check, declared denominator: every entry of
    `unitTable`. The only all-digit code is the unity `1`
    (`10*` and `10^` are not all-digit). -/
private theorem unitTable_all_digit_code :
    unitTable.all (fun u =>
      !(u.code.toList.all isDigitC) || u.code = "1") = true := by
  decide

/-- An all-digit rendered string other than the unity — a
    lone coefficient piece — is not an exact atom. -/
theorem lookupExact_none_of_all_digit {clean : List Char}
    (hdigit : ∀ c ∈ clean, '0' ≤ c ∧ c ≤ '9')
    (hne : clean ≠ ['1']) :
    lookupExact (String.mk clean) = none := by
  cases h : lookupExact (String.mk clean) with
  | none => rfl
  | some u =>
    exfalso
    have hfind : unitTable.find?
        (fun u => u.code = String.mk clean) = some u := h
    have hmem : u ∈ unitTable :=
      List.mem_of_find?_eq_some hfind
    have hcode : u.code = String.mk clean := by
      have hsome := List.find?_some hfind
      simpa using hsome
    have hcode_list : u.code.toList = clean := by
      rw [hcode]; rfl
    have hall := List.all_eq_true.mp
      unitTable_all_digit_code u hmem
    simp only [Bool.or_eq_true, Bool.not_eq_true,
      decide_eq_true_eq] at hall
    cases hall with
    | inl hnot =>
      have hall_digit : u.code.toList.all isDigitC = true := by
        rw [hcode_list, List.all_eq_true]
        intro c hc
        exact isDigitC_iff.mpr (hdigit c hc)
      rw [hall_digit] at hnot
      exact absurd hnot (by decide)
    | inr hone =>
      apply hne
      have : clean = "1".toList := by
        rw [← hcode_list, hone]
      exact this

set_option maxRecDepth 10000 in
/-- `kg` is a prefix reading (`k` on `g`), not a table atom:
    a lone rendered `kg` factor takes the compound route.
    Finite check over the whole table. -/
theorem lookupExact_kg_none : lookupExact "kg" = none := by
  have h : (lookupExact "kg").isNone = true := by decide
  cases hlookup : lookupExact "kg" with
  | none => rfl
  | some u => simp [hlookup] at h

/-- Annotation extraction invariant: every character the
    strip scan collects into the annotation either was already
    collected, was in the current annotation buffer, or occurs
    in the unscanned input; and collected characters are never
    braces, provided the incoming buffers are brace-free. The
    inserted unity `1` goes to the clean output, never the
    annotation. -/
private theorem stripAnnotations_ann_spec :
    ∀ (cs : List Char) (depth : Nat) (inAnn : Bool)
      (annCur acc ann cur : List Char) (compAnn prevClose : Bool)
      {clean annOut : List Char},
      stripAnnotations cs depth inAnn annCur acc ann cur
          compAnn prevClose = some (clean, annOut)
      → (∀ c ∈ ann, c ≠ '{' ∧ c ≠ '}')
      → (∀ c ∈ annCur, c ≠ '{' ∧ c ≠ '}')
      → (∀ c ∈ annOut, c ∈ ann ∨ c ∈ annCur ∨ c ∈ cs)
        ∧ ∀ c ∈ annOut, c ≠ '{' ∧ c ≠ '}' := by
  intro cs
  induction cs with
  | nil =>
    intro depth inAnn annCur acc ann cur compAnn prevClose
      clean annOut h hann _hannCur
    simp only [stripAnnotations] at h
    split at h
    · cases h
    · injection h with h
      injection h with _ hannOut
      subst hannOut
      exact ⟨fun c hc => Or.inl hc, hann⟩
  | cons c cs ih =>
    intro depth inAnn annCur acc ann cur compAnn prevClose
      clean annOut h hann hannCur
    cases inAnn with
    | true =>
      simp only [stripAnnotations] at h
      by_cases hc : c = '}'
      · rw [if_pos hc] at h
        by_cases hempty : annCur.isEmpty = true
        · rw [if_pos hempty] at h
          cases h
        · rw [if_neg hempty] at h
          obtain ⟨hmem, hbrace⟩ := ih depth false [] acc
            (ann ++ annCur.reverse) cur true true h
            (by
              intro x hx
              rw [List.mem_append] at hx
              cases hx with
              | inl hx => exact hann x hx
              | inr hx =>
                exact hannCur x (List.mem_reverse.mp hx))
            (by simp)
          refine ⟨fun x hx => ?_, hbrace⟩
          cases hmem x hx with
          | inl hx =>
            rw [List.mem_append] at hx
            cases hx with
            | inl hx => exact Or.inl hx
            | inr hx =>
              exact Or.inr (Or.inl (List.mem_reverse.mp hx))
          | inr hx =>
            cases hx with
            | inl hx => cases hx
            | inr hx => exact Or.inr (Or.inr (List.mem_cons_of_mem c hx))
      · rw [if_neg hc] at h
        by_cases hopen : c = '{'
        · rw [if_pos hopen] at h
          cases h
        · rw [if_neg hopen] at h
          obtain ⟨hmem, hbrace⟩ := ih depth true (c :: annCur)
            acc ann cur compAnn false h hann
            (by
              intro x hx
              cases hx with
              | head => exact ⟨hopen, hc⟩
              | tail _ hx => exact hannCur x hx)
          refine ⟨fun x hx => ?_, hbrace⟩
          cases hmem x hx with
          | inl hx => exact Or.inl hx
          | inr hx =>
            cases hx with
            | inl hx =>
              cases hx with
              | head => exact Or.inr (Or.inr (List.mem_cons_self c cs))
              | tail _ hx => exact Or.inr (Or.inl hx)
            | inr hx =>
              exact Or.inr (Or.inr (List.mem_cons_of_mem c hx))
    | false =>
      simp only [stripAnnotations] at h
      -- Every branch either fails, opens an annotation (the
      -- buffer starts empty), or consumes `c` into the clean
      -- output; in each surviving branch the invariant for
      -- the tail gives the invariant for `c :: cs`.
      split at h
      · cases h
      · split at h
        · split at h
          · cases h
          · split at h
            · obtain ⟨hmem, hbrace⟩ := ih depth true []
                ('1' :: acc) ann ['1'] compAnn false h hann
                (by simp)
              refine ⟨fun x hx => ?_, hbrace⟩
              cases hmem x hx with
              | inl hx => exact Or.inl hx
              | inr hx =>
                cases hx with
                | inl hx => cases hx
                | inr hx =>
                  exact Or.inr (Or.inr (List.mem_cons_of_mem c hx))
            · split at h
              · cases h
              · obtain ⟨hmem, hbrace⟩ := ih depth true [] acc
                  ann cur compAnn false h hann (by simp)
                refine ⟨fun x hx => ?_, hbrace⟩
                cases hmem x hx with
                | inl hx => exact Or.inl hx
                | inr hx =>
                  cases hx with
                  | inl hx => cases hx
                  | inr hx =>
                    exact Or.inr (Or.inr
                      (List.mem_cons_of_mem c hx))
        · split at h
          · cases h
          · split at h
            · cases h
            · split at h
              · cases h
              · obtain ⟨hmem, hbrace⟩ := ih _ false annCur
                  (c :: acc) ann _ _ false h hann hannCur
                refine ⟨fun x hx => ?_, hbrace⟩
                cases hmem x hx with
                | inl hx => exact Or.inl hx
                | inr hx =>
                  cases hx with
                  | inl hx => exact Or.inr (Or.inl hx)
                  | inr hx =>
                    exact Or.inr (Or.inr
                      (List.mem_cons_of_mem c hx))

/-- The annotation a successful parse carries is clean:
    printable ASCII (so no space), no braces. This is what
    rendering it back inside `{...}` needs. -/
theorem parseUnit_annotation_chars {expr : String}
    {u : ParsedUnit} (h : parseUnit expr = some u) :
    ∀ c ∈ u.annotation.toList,
      33 ≤ c.toNat ∧ c.toNat ≤ 126 ∧ c ≠ '{' ∧ c ≠ '}' := by
  unfold parseUnit at h
  split at h
  · cases h
  · rename_i hprint
    have hprint' : ∀ c ∈ expr.toList,
        33 ≤ c.toNat ∧ c.toNat ≤ 126 := by
      have hall : expr.toList.all
          (fun c => 33 ≤ c.toNat && c.toNat ≤ 126) = true := by
        simpa using hprint
      intro c hc
      have := List.all_eq_true.mp hall c hc
      simp only [Bool.and_eq_true, decide_eq_true_eq] at this
      exact this
    split at h
    · cases h
    · rename_i clean ann hstrip
      have hann := stripAnnotations_ann_spec expr.toList 0
        false [] [] [] [] false false hstrip (by simp) (by simp)
      have hann_chars : ∀ c ∈ ann,
          33 ≤ c.toNat ∧ c.toNat ≤ 126 ∧ c ≠ '{' ∧ c ≠ '}' := by
        intro c hc
        have hmem : c ∈ expr.toList := by
          cases hann.1 c hc with
          | inl hmem => cases hmem
          | inr hmem =>
            cases hmem with
            | inl hmem => cases hmem
            | inr hmem => exact hmem
        exact ⟨(hprint' c hmem).1, (hprint' c hmem).2,
          hann.2 c hc⟩
      split at h
      · cases h
      · split at h
        · injection h with h
          subst h
          intro c hc
          exact hann_chars c hc
        · split at h
          · cases h
          · split at h
            · cases h
            · simp only [] at h
              split at h
              · cases h
              · injection h with h
                subst h
                intro c hc
                exact hann_chars c hc

/-- A rendered signed-factor list is nonempty when its head
    factor is. -/
private theorem signedFactorChars_ne_nil
    {xs : List (Int × List Char)} (hne : xs ≠ [])
    (hxs : ∀ x ∈ xs, x.2 ≠ []) :
    signedFactorChars xs ≠ [] := by
  cases xs with
  | nil => exact absurd rfl hne
  | cons x rest =>
    obtain ⟨sign, cs⟩ := x
    have hcs : cs ≠ [] := hxs (sign, cs) (by simp)
    simp only [signedFactorChars]
    cases cs with
    | nil => exact absurd rfl hcs
    | cons c cs => simp

/-- The offset fold over zero-offset factors is zero. -/
private theorem foldl_add_offset_zero (fs : List ParsedFactor)
    (h : ∀ f ∈ fs, f.offset = Exact.zero) :
    fs.foldl (fun a f => a.add f.offset) Exact.zero
      = Exact.zero := by
  have hgen : ∀ (fs : List ParsedFactor) (acc : Exact),
      (∀ f ∈ fs, f.offset = Exact.zero) → acc = Exact.zero →
      fs.foldl (fun a f => a.add f.offset) acc = Exact.zero := by
    intro fs
    induction fs with
    | nil => intro acc _ hacc; exact hacc
    | cons f rest ih =>
      intro acc hfs hacc
      simp only [List.foldl_cons]
      apply ih
      · intro g hg
        exact hfs g (List.mem_cons_of_mem f hg)
      · rw [hacc, hfs f (List.mem_cons_self f rest)]
        rfl
  exact hgen fs Exact.zero h rfl

/-- Composition: an expression that strips to a rendered
    signed-factor string (head sign `+1`, simple nonempty
    factors) whose factors parse to linear zero-offset factors
    re-parses through `parseUnit` to the folds over those
    factors, carrying the stripped annotation. The
    whole-string exact route is unified by `hexact`: either
    the rendered string is not an exact atom (the compound
    route, factor fold on the nose), or it is one whose
    fields already match the folds (the singleton cases
    `1`, `A`, `K`, `cd`, `m`, `mol`, `s`), in which case the
    factor is cross-equal to the fold. The decimal fence is a
    hypothesis here; `hasDecimalCoeff_signedFactorChars`
    discharges it for rendered shapes, and
    `lookupExact_none_of_separator` /
    `lookupExact_none_of_all_digit` / `lookupExact_kg_none`
    discharge the first disjunct of `hexact` outside the
    exact singletons. -/
theorem parseUnit_of_strip_signed {expr : String}
    {xs : List (Int × List Char)} {fs : List ParsedFactor}
    {annChars : List Char}
    (hprint : expr.toList.all
      (fun c => 33 ≤ c.toNat && c.toNat ≤ 126) = true)
    (hstrip : stripAnnotations expr.toList 0 false [] [] [] []
        false false
      = some (signedFactorChars xs, annChars))
    (hparse : ParsesFactors xs fs)
    (hkind : ∀ f ∈ fs, f.kind = .linear)
    (hoffset : ∀ f ∈ fs, f.offset = Exact.zero)
    (hne : xs ≠ [])
    (hhead : ∀ x rest, xs = x :: rest → x.1 = 1)
    (hxs : ∀ x ∈ xs, (x.1 = 1 ∨ x.1 = -1) ∧ x.2 ≠ []
      ∧ ∀ c ∈ x.2, c ≠ '.' ∧ c ≠ '/' ∧ c ≠ '(' ∧ c ≠ ')'
        ∧ c ≠ '[' ∧ c ≠ ']')
    (hdecimal : hasDecimalCoeff (signedFactorChars xs) 0
      = false)
    (hexact : lookupExact (String.mk (signedFactorChars xs))
        = none
      ∨ ∃ u0, lookupExact (String.mk (signedFactorChars xs))
          = some u0
        ∧ u0.dim = fs.foldl (fun d f => d.add f.dim)
            Dimension.zero
        ∧ u0.factor.crossEq
            (fs.foldl (fun a f => a.mul f.factor) Exact.one)
        ∧ u0.kind = .linear ∧ u0.family = ""
        ∧ u0.offset = Exact.zero) :
    ∃ u', parseUnit expr = some u'
      ∧ u'.original = expr
      ∧ u'.annotation = String.mk annChars
      ∧ u'.dim = fs.foldl (fun d f => d.add f.dim)
          Dimension.zero
      ∧ u'.factor.crossEq
          (fs.foldl (fun a f => a.mul f.factor) Exact.one)
      ∧ u'.kind = .linear ∧ u'.family = ""
      ∧ u'.offset = Exact.zero := by
  have hclean_ne : signedFactorChars xs ≠ [] :=
    signedFactorChars_ne_nil hne (fun x hx => (hxs x hx).2.1)
  have hclean_empty : (signedFactorChars xs).isEmpty = false := by
    cases h : signedFactorChars xs with
    | nil => exact absurd h hclean_ne
    | cons c cs => rfl
  unfold parseUnit
  rw [if_neg (by rw [hprint]; decide), hstrip]
  simp only []
  rw [if_neg (by simp [hclean_empty, hdecimal])]
  cases hexact with
  | inr hexact =>
    obtain ⟨u0, hu0, hdim, hfactor, hkind0, hfamily0,
      hoffset0⟩ := hexact
    rw [hu0]
    exact ⟨⟨expr, String.mk (signedFactorChars xs),
        String.mk annChars, u0.dim, u0.factor, u0.offset,
        u0.kind, u0.family⟩, rfl, rfl, rfl, hdim, hfactor,
      hkind0, hfamily0, hoffset0⟩
  | inl hnone =>
    rw [hnone]
    -- The head character is the head of the first factor,
    -- never `/`, so splitting starts at sign `+1` and recovers
    -- `xs` exactly.
    have hsplit : (match signedFactorChars xs with
        | '/' :: rest =>
            splitFactorsP rest (-1) [] [] false 0 []
        | _ => splitFactorsP (signedFactorChars xs) 1 [] []
            false 0 []) = some xs := by
      obtain ⟨x, rest, rfl⟩ : ∃ x rest, xs = x :: rest := by
        cases xs with
        | nil => exact absurd rfl hne
        | cons x rest => exact ⟨x, rest, rfl⟩
      obtain ⟨sign, cs⟩ := x
      have hsign : sign = 1 := hhead (sign, cs) rest rfl
      subst hsign
      have hx := hxs (1, cs) (by simp)
      obtain ⟨c, cs', rfl⟩ : ∃ c cs', cs = c :: cs' := by
        cases cs with
        | nil => exact absurd rfl hx.2.1
        | cons c cs' => exact ⟨c, cs', rfl⟩
      have hc : c ≠ '/' :=
        (hx.2.2 c (List.mem_cons_self c cs')).2.1
      have hsig : signedFactorChars ((1, c :: cs') :: rest)
          = c :: (cs' ++ rest.foldr
              (fun (sign, cs) acc =>
                (if sign = -1 then '/' else '.') :: cs ++ acc)
              []) := by
        simp [signedFactorChars]
      rw [hsig]
      have hmatch : (match c :: (cs' ++ rest.foldr
            (fun (sign, cs) acc =>
              (if sign = -1 then '/' else '.') :: cs ++ acc)
            []) with
          | '/' :: rest =>
              splitFactorsP rest (-1) [] [] false 0 []
          | _ => splitFactorsP (c :: (cs' ++ rest.foldr
              (fun (sign, cs) acc =>
                (if sign = -1 then '/' else '.') :: cs ++ acc)
              [])) 1 [] [] false 0 [])
          = splitFactorsP (signedFactorChars ((1, c :: cs')
              :: rest)) 1 [] [] false 0 [] := by
        rw [hsig]
        split
        · rename_i rest' hcons
          exfalso
          apply hc
          have hhead' := congrArg List.head? hcons
          simp at hhead'
          exact hhead'
        · rfl
      rw [hmatch]
      have h := splitFactorsP_signedFactorChars
        ((1, c :: cs') :: rest) 1 [] (by simp)
        (by
          intro x rest' hcons
          injection hcons with h1 _
          rw [← h1])
        hxs
      simpa using h
    rw [hsplit]
    simp only []
    rw [mapM_parseFactor_of_parsesFactors hparse]
    simp only []
    have hfenced : fs.filter (fun f => f.kind ≠ .linear)
        = [] := by
      rw [List.filter_eq_nil]
      intro f hf
      simp [hkind f hf]
    have hspecials : fs.filter (fun f =>
        f.kind = .affine || f.kind = .logarithmic
          || f.kind = .special) = [] := by
      rw [List.filter_eq_nil]
      intro f hf
      simp [hkind f hf]
    exact ⟨⟨expr,
        String.intercalate "."
          (sortStrings (fs.map ParsedFactor.canonical)),
        String.mk annChars,
        fs.foldl (fun d f => d.add f.dim) Dimension.zero,
        fs.foldl (fun a f => a.mul f.factor) Exact.one,
        fs.foldl (fun a f => a.add f.offset) Exact.zero,
        .linear, ""⟩, by
        simp only [hspecials, hfenced]
        simp [sortStrings, String.intercalate, reduceFamilies,
          familyBases], rfl, rfl, rfl,
      Exact.crossEq_refl _, rfl, rfl,
      foldl_add_offset_zero fs hoffset⟩


/-- The unity is an exact atom with zero dimension, factor
    one, linear, no family, no offset: the lone-unity case of
    the exact route in `parseUnit_of_strip_signed`. -/
theorem lookupExact_one :
    ∃ u0, lookupExact "1" = some u0
      ∧ u0.dim = Dimension.zero ∧ u0.factor = Exact.one
      ∧ u0.offset = Exact.zero ∧ u0.kind = .linear
      ∧ u0.family = "" :=
  ⟨_, rfl, rfl, rfl, rfl, rfl, rfl⟩

set_option maxRecDepth 10000 in
/-- Finite check, declared denominator: every entry of
    `unitTable`. A code containing a digit is the unity, a
    bracketed spelling, or a number-ten atom. -/
private theorem unitTable_digit_code :
    unitTable.all (fun u =>
      !(u.code.toList.any isDigitC) || u.code = "1"
        || u.code.toList.contains '['
        || u.code.toList.contains '*'
        || u.code.toList.contains '^') = true := by decide

/-- A clean string containing a digit, not the unity, with no
    bracket or number-ten spelling, is not an exact atom. -/
theorem lookupExact_none_of_digit_clean {s : String}
    (hdigit : ∃ c ∈ s.toList, '0' ≤ c ∧ c ≤ '9')
    (hne : s ≠ "1")
    (hclean : ∀ c ∈ s.toList, c ≠ '[' ∧ c ≠ '*' ∧ c ≠ '^') :
    lookupExact s = none := by
  cases h : lookupExact s with
  | none => rfl
  | some u =>
    exfalso
    have hfind : unitTable.find? (fun u => u.code = s)
        = some u := h
    have hmem : u ∈ unitTable :=
      List.mem_of_find?_eq_some hfind
    have hcode : u.code = s := by
      have hsome := List.find?_some hfind
      simpa using hsome
    have hall := List.all_eq_true.mp unitTable_digit_code u hmem
    simp only [Bool.or_eq_true, Bool.not_eq_true,
      decide_eq_true_eq] at hall
    rcases hall with (((hany | hone) | hbracket) | hstar)
      | hcaret
    · obtain ⟨c, hc, hcdigit⟩ := hdigit
      have hmem_c : c ∈ u.code.toList := hcode ▸ hc
      have htrue : u.code.toList.any isDigitC = true :=
        List.any_eq_true.mpr
          ⟨c, hmem_c, isDigitC_iff.mpr hcdigit⟩
      rw [htrue] at hany
      exact absurd hany (by decide)
    · exact hne (hcode.symm.trans hone)
    · have hmem_bracket : '[' ∈ s.toList := by
        have hmem' : '[' ∈ u.code.toList :=
          List.elem_iff.mp hbracket
        rwa [hcode] at hmem'
      exact (hclean '[' hmem_bracket).1 rfl
    · have hmem_star : '*' ∈ s.toList := by
        have hmem' : '*' ∈ u.code.toList :=
          List.elem_iff.mp hstar
        rwa [hcode] at hmem'
      exact (hclean '*' hmem_star).2.1 rfl
    · have hmem_caret : '^' ∈ s.toList := by
        have hmem' : '^' ∈ u.code.toList :=
          List.elem_iff.mp hcaret
        rwa [hcode] at hmem'
      exact (hclean '^' hmem_caret).2.2 rfl

private theorem toString_int_chars (e : Int) :
    ∀ c ∈ (toString e).toList,
      ('0' ≤ c ∧ c ≤ '9') ∨ c = '-' := by
  by_cases hpos : 0 ≤ e
  · have hstr : toString e = toString e.natAbs := by
      match e, hpos with
      | .ofNat n, _ => rfl
    rw [hstr]
    intro c hc
    left
    have h := List.all_eq_true.mp
      (toString_nat_chars e.natAbs).1 c hc
    simp only [Bool.and_eq_true, decide_eq_true_eq] at h
    exact h
  · have hneg : e < 0 := by omega
    have hstr : toString e = "-" ++ toString e.natAbs := by
      match e, hneg with
      | .negSucc n, _ => rfl
    rw [hstr]
    intro c hc
    have hc' : c ∈ '-' :: (toString e.natAbs).toList := hc
    cases hc' with
    | head => exact Or.inr rfl
    | tail _ hc =>
      left
      have h := List.all_eq_true.mp
        (toString_nat_chars e.natAbs).1 c hc
      simp only [Bool.and_eq_true, decide_eq_true_eq] at h
      exact h

private theorem toString_int_digit_mem (e : Int) :
    ∃ c ∈ (toString e).toList, '0' ≤ c ∧ c ≤ '9' := by
  by_cases hpos : 0 ≤ e
  · have hstr : toString e = toString e.natAbs := by
      match e, hpos with
      | .ofNat n, _ => rfl
    obtain ⟨hall, hne⟩ := toString_nat_chars e.natAbs
    cases hlist : (toString e.natAbs).toList with
    | nil => exact absurd hlist hne
    | cons c rest =>
      refine ⟨c, ?_, ?_⟩
      · rw [hstr, hlist]
        exact List.mem_cons_self c rest
      · have h := List.all_eq_true.mp hall c (by
          rw [hlist]; exact List.mem_cons_self c rest)
        simp only [Bool.and_eq_true, decide_eq_true_eq] at h
        exact h
  · have hneg : e < 0 := by omega
    have hstr : toString e = "-" ++ toString e.natAbs := by
      match e, hneg with
      | .negSucc n, _ => rfl
    obtain ⟨hall, hne⟩ := toString_nat_chars e.natAbs
    cases hlist : (toString e.natAbs).toList with
    | nil => exact absurd hlist hne
    | cons c rest =>
      refine ⟨c, ?_, ?_⟩
      · have hc' : c ∈ '-' :: (toString e.natAbs).toList := by
          rw [hlist]
          exact List.mem_cons_of_mem '-' (List.mem_cons_self c rest)
        rw [hstr]
        exact hc'
      · have h := List.all_eq_true.mp hall c (by
          rw [hlist]; exact List.mem_cons_self c rest)
        simp only [Bool.and_eq_true, decide_eq_true_eq] at h
        exact h

/-- Exact-route discharge for a lone rendered base factor:
    `code` at a nonzero exponent is either not an exact atom
    (any exponent suffix, and `kg` itself), or it is the
    exponent-1 atom for one of the six table bases, with
    factor one, linear, no family, no offset, and the basis
    dimension stated explicitly per code. Together with
    `lookupExact_one` this discharges the `hexact` disjunction
    of `parseUnit_of_strip_signed` for lone-factor renders. -/
theorem lookupExact_rendered_base {code : String} {e : Int}
    (hcode : code ∈ ["A", "K", "cd", "kg", "m", "mol", "s"])
    (he : e ≠ 0) :
    lookupExact (code ++ (if e = 1 then "" else toString e))
        = none
      ∨ e = 1 ∧ code ≠ "kg" ∧ ∃ u0,
          lookupExact (code ++ (if e = 1 then "" else toString e))
            = some u0
          ∧ u0.kind = .linear ∧ u0.family = ""
          ∧ u0.offset = Exact.zero ∧ u0.factor = Exact.one
          ∧ ((code = "A" ∧ u0.dim = ⟨0, 0, 0, 1, 0, 0, 0⟩)
            ∨ (code = "K" ∧ u0.dim = ⟨0, 0, 0, 0, 1, 0, 0⟩)
            ∨ (code = "cd" ∧ u0.dim = ⟨0, 0, 0, 0, 0, 0, 1⟩)
            ∨ (code = "m" ∧ u0.dim = ⟨1, 0, 0, 0, 0, 0, 0⟩)
            ∨ (code = "mol" ∧ u0.dim = ⟨0, 0, 0, 0, 0, 1, 0⟩)
            ∨ (code = "s" ∧ u0.dim = ⟨0, 0, 1, 0, 0, 0, 0⟩)) := by
  have hcode_facts : code.toList ≠ []
      ∧ ∀ c ∈ code.toList, c.isAlpha = true := by
    simp only [List.mem_cons, List.mem_singleton,
      List.not_mem_nil, or_false] at hcode
    rcases hcode with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
      exact ⟨by decide, by decide⟩
  by_cases h1 : e = 1
  · subst h1
    rw [if_pos rfl]
    simp only [String.append_empty]
    simp only [List.mem_cons, List.mem_singleton,
      List.not_mem_nil, or_false] at hcode
    rcases hcode with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact Or.inr ⟨trivial, by decide, _, rfl, rfl, rfl, rfl, rfl,
        Or.inl ⟨rfl, rfl⟩⟩
    · exact Or.inr ⟨trivial, by decide, _, rfl, rfl, rfl, rfl, rfl,
        Or.inr (Or.inl ⟨rfl, rfl⟩)⟩
    · exact Or.inr ⟨trivial, by decide, _, rfl, rfl, rfl, rfl, rfl,
        Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩))⟩
    · exact Or.inl lookupExact_kg_none
    · exact Or.inr ⟨trivial, by decide, _, rfl, rfl, rfl, rfl, rfl,
        Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩)))⟩
    · exact Or.inr ⟨trivial, by decide, _, rfl, rfl, rfl, rfl, rfl,
        Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩))))⟩
    · exact Or.inr ⟨trivial, by decide, _, rfl, rfl, rfl, rfl, rfl,
        Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨rfl, rfl⟩))))⟩
  · rw [if_neg h1]
    refine Or.inl (lookupExact_none_of_digit_clean ?_ ?_ ?_)
    · obtain ⟨c, hc, hcdigit⟩ := toString_int_digit_mem e
      refine ⟨c, ?_, hcdigit⟩
      have happ : (code ++ toString e).toList
          = code.toList ++ (toString e).toList := by simp
      rw [happ]
      exact List.mem_append_right code.toList hc
    · intro hone
      have hlen := congrArg String.length hone
      simp only [String.length_append] at hlen
      have hone_len : ("1" : String).length = 1 := rfl
      have hcode_len : 0 < code.length := by
        have hlen' : code.length = code.toList.length := rfl
        rw [hlen']
        cases hlist : code.toList with
        | nil => exact absurd hlist hcode_facts.1
        | cons c rest => simp [hlist]
      have hsuffix_len : 0 < (toString e).length := by
        obtain ⟨c, hc, -⟩ := toString_int_digit_mem e
        have hlen' : (toString e).length
            = (toString e).toList.length := rfl
        rw [hlen']
        cases hlist : (toString e).toList with
        | nil => rw [hlist] at hc; cases hc
        | cons d rest => simp [hlist]
      omega
    · intro c hc
      have happ : (code ++ toString e).toList
          = code.toList ++ (toString e).toList := by simp
      rw [happ, List.mem_append] at hc
      cases hc with
      | inl hc =>
        have halpha := hcode_facts.2 c hc
        refine ⟨?_, ?_, ?_⟩ <;> intro hceq <;> subst hceq <;>
          simp at halpha
      | inr hc =>
        cases toString_int_chars e c hc with
        | inl hdigit =>
          exact ⟨fun h => absurd (h ▸ hdigit.2) (by decide),
            fun h => absurd (h ▸ hdigit.1) (by decide),
            fun h => absurd (h ▸ hdigit.2) (by decide)⟩
        | inr hminus =>
          subst hminus
          exact ⟨by decide, by decide, by decide⟩

/-- Signed factor lists append at a factor boundary: the
    joined render is the left render, the separator for the
    next factor's sign, then the right render. -/
theorem signedFactorChars_append_cons
    {xs : List (Int × List Char)} {x : Int × List Char}
    {ys : List (Int × List Char)} (hxs : xs ≠ []) :
    signedFactorChars (xs ++ x :: ys)
      = signedFactorChars xs
        ++ (if x.1 = -1 then '/' else '.')
          :: signedFactorChars (x :: ys) := by
  induction xs with
  | nil => exact absurd rfl hxs
  | cons a rest ih =>
    obtain ⟨asign, acs⟩ := a
    obtain ⟨xsign, xcs⟩ := x
    cases rest with
    | nil =>
      simp [signedFactorChars, List.append_assoc]
    | cons b rest =>
      obtain ⟨bsign, bcs⟩ := b
      have h1 : signedFactorChars
            ((asign, acs) :: (bsign, bcs)
              :: (rest ++ (xsign, xcs) :: ys))
          = acs ++ (if bsign = -1 then '/' else '.')
            :: signedFactorChars
              ((bsign, bcs) :: (rest ++ (xsign, xcs) :: ys)) := by
        simp [signedFactorChars, List.append_assoc]
      have h2 : signedFactorChars
            ((asign, acs) :: (bsign, bcs) :: rest)
          = acs ++ (if bsign = -1 then '/' else '.')
            :: signedFactorChars ((bsign, bcs) :: rest) := by
        simp [signedFactorChars, List.append_assoc]
      show signedFactorChars
          ((asign, acs) :: (bsign, bcs)
            :: (rest ++ (xsign, xcs) :: ys)) = _
      rw [h1, h2]
      have hih := ih (by simp)
      rw [show signedFactorChars
            ((bsign, bcs) :: (rest ++ (xsign, xcs) :: ys))
          = signedFactorChars ((bsign, bcs) :: rest)
            ++ (if xsign = -1 then '/' else '.')
              :: signedFactorChars ((xsign, xcs) :: ys) from hih]
      simp [List.append_assoc]

/-- The current component after scanning a simple component
    (no operators) is that component reversed, on top of the
    incoming component. -/
private theorem compAfter_eq_reverse_append
    {cs cur : List Char}
    (hcs : ∀ c ∈ cs, c ≠ '.' ∧ c ≠ '/' ∧ c ≠ '(' ∧ c ≠ ')') :
    compAfter cs cur = cs.reverse ++ cur := by
  induction cs generalizing cur with
  | nil => rfl
  | cons c cs ih =>
    have hc := hcs c (List.mem_cons_self c cs)
    have hcs' : ∀ x ∈ cs,
        x ≠ '.' ∧ x ≠ '/' ∧ x ≠ '(' ∧ x ≠ ')' :=
      fun x hx => hcs x (List.mem_cons_of_mem c hx)
    show compAfter cs
        (if c = '.' || c = '/' || c = '(' || c = ')'
          then [] else c :: cur)
      = (c :: cs).reverse ++ cur
    rw [if_neg (by simp [hc.1, hc.2.1, hc.2.2.1, hc.2.2.2]),
      ih hcs']
    simp [List.reverse_cons, List.append_assoc]

/-- The annotation-placement digit condition, discharged
    from the last component's shape without naming the
    private component scan: a letter-led last component is
    not all digits, and the unity component is `['1']`. -/
private theorem compAfter_digit_of_last
    {pre last : List Char}
    (hcomp : compAfter pre [] = last.reverse)
    (hlast : (∃ c rest, last = c :: rest ∧ c.isAlpha = true)
      ∨ last = ['1']) :
    (compAfter pre []).all isDigitC = true
      → (compAfter pre []).reverse = ['1'] := by
  intro hall
  rw [hcomp] at hall ⊢
  rw [List.reverse_reverse]
  cases hlast with
  | inr h => exact h
  | inl h =>
    obtain ⟨c, rest, rfl, hc⟩ := h
    exfalso
    have hmem : c ∈ (c :: rest).reverse := by simp
    have hd := List.all_eq_true.mp hall c hmem
    rw [isDigitC_false_of_isAlpha hc] at hd
    cases hd

/-- Strip a rendered string whose annotation rides on the
    last (here only) component: `last` is simple and either
    letter-led (a base factor) or the unity, the suffix is
    empty or dot-led and simple. Public wrapper around
    `stripAnnotations_rendered` with the component condition
    discharged from `last`'s shape. -/
theorem stripAnnotations_rendered_last
    {last annChars suffix : List Char}
    (hlast_ne : last ≠ [])
    (hlast_simple : ∀ c ∈ last, c ≠ '.' ∧ c ≠ '/' ∧ c ≠ '('
      ∧ c ≠ ')' ∧ c ≠ '[' ∧ c ≠ ']' ∧ c ≠ '{' ∧ c ≠ '}')
    (hlast_head : (∃ c rest, last = c :: rest
        ∧ c.isAlpha = true) ∨ last = ['1'])
    (hann : annChars ≠ [])
    (hannChars : ∀ c ∈ annChars, c ≠ '{' ∧ c ≠ '}')
    (hsuffix : suffix = [] ∨ ∃ rest, suffix = '.' :: rest)
    (hsuffixSimple : ∀ c ∈ suffix,
      c ≠ '{' ∧ c ≠ '}' ∧ c ≠ '[' ∧ c ≠ ']') :
    stripAnnotations
        (last ++ ('{' :: annChars ++ '}' :: suffix))
        0 false [] [] [] [] false false =
      some (last ++ suffix, annChars) := by
  have hcomp : compAfter last [] = last.reverse := by
    rw [compAfter_eq_reverse_append (fun c hc =>
      let h := hlast_simple c hc
      ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1⟩), List.append_nil]
  refine stripAnnotations_rendered last annChars suffix ?_
    hann hannChars ?_ ?_ hsuffix hsuffixSimple
  · intro c hc
    have h := hlast_simple c hc
    exact ⟨h.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2,
      h.2.2.2.2.1, h.2.2.2.2.2.1⟩
  · rw [hcomp]
    cases last with
    | nil => exact absurd rfl hlast_ne
    | cons c rest => simp
  · exact compAfter_digit_of_last hcomp hlast_head

/-- Strip a rendered string whose annotation rides on a
    last component after a dot: `prefix ++ '.' :: last`, with
    `prefix` brace/bracket-free (separators allowed) and
    `last` simple and letter-led or the unity. Covers a
    coefficient segment followed by an annotated first base
    factor, and a coefficient followed by the annotated
    unity `1`. -/
theorem stripAnnotations_rendered_dot_last
    {pre last annChars suffix : List Char}
    (hpre : ∀ c ∈ pre,
      c ≠ '{' ∧ c ≠ '}' ∧ c ≠ '[' ∧ c ≠ ']')
    (hlast_ne : last ≠ [])
    (hlast_simple : ∀ c ∈ last, c ≠ '.' ∧ c ≠ '/' ∧ c ≠ '('
      ∧ c ≠ ')' ∧ c ≠ '[' ∧ c ≠ ']' ∧ c ≠ '{' ∧ c ≠ '}')
    (hlast_head : (∃ c rest, last = c :: rest
        ∧ c.isAlpha = true) ∨ last = ['1'])
    (hann : annChars ≠ [])
    (hannChars : ∀ c ∈ annChars, c ≠ '{' ∧ c ≠ '}')
    (hsuffix : suffix = [] ∨ ∃ rest, suffix = '.' :: rest)
    (hsuffixSimple : ∀ c ∈ suffix,
      c ≠ '{' ∧ c ≠ '}' ∧ c ≠ '[' ∧ c ≠ ']') :
    stripAnnotations
        ((pre ++ '.' :: last)
          ++ ('{' :: annChars ++ '}' :: suffix))
        0 false [] [] [] [] false false =
      some ((pre ++ '.' :: last) ++ suffix, annChars) := by
  have hcomp : compAfter (pre ++ '.' :: last) []
      = last.reverse := by
    unfold compAfter
    rw [List.foldl_append]
    show compAfter last [] = last.reverse
    rw [compAfter_eq_reverse_append (fun c hc =>
      let h := hlast_simple c hc
      ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1⟩), List.append_nil]
  refine stripAnnotations_rendered (pre ++ '.' :: last)
    annChars suffix ?_ hann hannChars ?_ ?_ hsuffix
    hsuffixSimple
  · intro c hc
    rw [List.mem_append] at hc
    cases hc with
    | inl hc => exact hpre c hc
    | inr hc =>
      cases hc with
      | head => exact ⟨by decide, by decide, by decide, by decide⟩
      | tail _ hc =>
        have h := hlast_simple c hc
        exact ⟨h.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2,
          h.2.2.2.2.1, h.2.2.2.2.2.1⟩
  · rw [hcomp]
    cases last with
    | nil => exact absurd rfl hlast_ne
    | cons c rest => simp
  · exact compAfter_digit_of_last hcomp hlast_head



/-! ### Signed-factor string shape

Character-level shape of a rendered signed-factor string,
for the validity checks (no adjacent separators, head and
last characters are factor characters) and the separator
membership the exact-lookup discharge needs. Factor
hypotheses are stated as nonempty factors with no separator
characters; simple letter/digit/`-` factors satisfy them. -/


private theorem mem_of_head?_eq_some {l : List Char} {c : Char}
    (h : l.head? = some c) : c ∈ l := by
  cases l with
  | nil => cases h
  | cons d rest =>
    injection h with h
    rw [h]
    exact List.mem_cons_self c rest

private theorem getLast?_append_of_ne_nil
    (a b : List Char) (hb : b ≠ []) :
    (a ++ b).getLast? = b.getLast? := by
  induction a with
  | nil => rfl
  | cons c a ih =>
    cases a with
    | nil =>
      cases b with
      | nil => exact absurd rfl hb
      | cons d b => exact List.getLast?_cons_cons
    | cons d a =>
      show (c :: d :: (a ++ b)).getLast? = b.getLast?
      rw [List.getLast?_cons_cons]
      exact ih

/-- Every character of a rendered signed-factor string is a
    factor character or a separator. -/
theorem signedFactorChars_chars {xs : List (Int × List Char)}
    {c : Char} (hc : c ∈ signedFactorChars xs) :
    (∃ x ∈ xs, c ∈ x.2) ∨ c = '.' ∨ c = '/' := by
  have hfoldr : ∀ (rest : List (Int × List Char)) (c : Char),
      c ∈ rest.foldr (fun (sign, cs) acc =>
        (if sign = -1 then '/' else '.') :: cs ++ acc) []
      → (∃ x ∈ rest, c ∈ x.2) ∨ c = '.' ∨ c = '/' := by
    intro rest
    induction rest with
    | nil => intro c hc; cases hc
    | cons y rest ih =>
      obtain ⟨ysign, ycs⟩ := y
      intro c hc
      have hc' : c ∈ (if ysign = -1 then '/' else '.')
          :: ycs ++ rest.foldr (fun (sign, cs) acc =>
            (if sign = -1 then '/' else '.') :: cs ++ acc)
            [] := hc
      cases hc' with
      | head =>
        by_cases hsign : ysign = -1
        · rw [if_pos hsign]
          exact Or.inr (Or.inr rfl)
        · rw [if_neg hsign]
          exact Or.inr (Or.inl rfl)
      | tail _ hc' =>
        cases List.mem_append.mp hc' with
        | inl hc' =>
          exact Or.inl ⟨(ysign, ycs), List.mem_cons_self _ _, hc'⟩
        | inr hc' =>
          cases ih c hc' with
          | inl h =>
            obtain ⟨x, hx, hcx⟩ := h
            exact Or.inl ⟨x, List.mem_cons_of_mem _ hx, hcx⟩
          | inr h => exact Or.inr h
  cases xs with
  | nil => cases hc
  | cons x rest =>
    obtain ⟨xsign, xcs⟩ := x
    have hc' : c ∈ xcs ++ rest.foldr (fun (sign, cs) acc =>
        (if sign = -1 then '/' else '.') :: cs ++ acc) [] := hc
    rw [List.mem_append] at hc'
    cases hc' with
    | inl hc' =>
      exact Or.inl ⟨(xsign, xcs), List.mem_cons_self _ _, hc'⟩
    | inr hc' =>
      cases hfoldr rest c hc' with
      | inl h =>
        obtain ⟨y, hy, hcy⟩ := h
        exact Or.inl ⟨y, List.mem_cons_of_mem _ hy, hcy⟩
      | inr h => exact Or.inr h

/-- Two or more factors render with a separator between the
    first two: `.` for a positive second sign, `/` for `-1`. -/
theorem signedFactorChars_separator_mem_of_cons_cons
    {x y : Int × List Char} {ys : List (Int × List Char)} :
    '.' ∈ signedFactorChars (x :: y :: ys)
      ∨ '/' ∈ signedFactorChars (x :: y :: ys) := by
  obtain ⟨xsign, xcs⟩ := x
  obtain ⟨ysign, ycs⟩ := y
  have hrender : signedFactorChars
        ((xsign, xcs) :: (ysign, ycs) :: ys) =
      xcs ++ (if ysign = -1 then '/' else '.') ::
        signedFactorChars ((ysign, ycs) :: ys) := by
    simp [signedFactorChars, List.append_assoc]
  rw [hrender]
  by_cases hsign : ysign = -1
  · rw [if_pos hsign]
    exact Or.inr (List.mem_append_right xcs
      (List.mem_cons_self '/' _))
  · rw [if_neg hsign]
    exact Or.inl (List.mem_append_right xcs
      (List.mem_cons_self '.' _))

/-- The head character of a rendered signed-factor string is
    the head character of its first factor. -/
theorem signedFactorChars_head?_cons
    {x : Int × List Char} {rest : List (Int × List Char)}
    (hx : x.2 ≠ []) :
    (signedFactorChars (x :: rest)).head? = x.2.head? := by
  obtain ⟨xsign, xcs⟩ := x
  cases xcs with
  | nil => exact absurd rfl hx
  | cons c cs => simp [signedFactorChars]

/-- The head character is a factor character, never a
    separator. -/
theorem signedFactorChars_head_ne_separator
    {xs : List (Int × List Char)} (hne : xs ≠ [])
    (hxs : ∀ x ∈ xs, x.2 ≠ []
      ∧ ∀ c ∈ x.2, c ≠ '.' ∧ c ≠ '/')
    {c : Char} (hc : (signedFactorChars xs).head? = some c) :
    c ≠ '.' ∧ c ≠ '/' := by
  obtain ⟨x, rest, rfl⟩ : ∃ x rest, xs = x :: rest := by
    cases xs with
    | nil => exact absurd rfl hne
    | cons x rest => exact ⟨x, rest, rfl⟩
  have hx := hxs x (List.mem_cons_self x rest)
  rw [signedFactorChars_head?_cons hx.1] at hc
  exact hx.2 c (mem_of_head?_eq_some hc)

/-- The last character of a rendered signed-factor string
    lies in some factor (the last one): separators are never
    last, since every factor is nonempty. -/
theorem signedFactorChars_getLast?_mem_factor
    {xs : List (Int × List Char)}
    (hxs : ∀ x ∈ xs, x.2 ≠ [])
    {c : Char} (hc : (signedFactorChars xs).getLast? = some c) :
    ∃ x ∈ xs, c ∈ x.2 := by
  induction xs with
  | nil => cases hc
  | cons x rest ih =>
    obtain ⟨xsign, xcs⟩ := x
    have _hx : xcs ≠ [] := hxs (xsign, xcs) (by simp)
    have hrest : ∀ y ∈ rest, y.2 ≠ [] :=
      fun y hy => hxs y (List.mem_cons_of_mem _ hy)
    cases rest with
    | nil =>
      refine ⟨(xsign, xcs), List.mem_cons_self _ _, ?_⟩
      have hc' : (xcs ++ ([] : List Char)).getLast? = some c := hc
      rw [List.append_nil] at hc'
      exact List.mem_of_getLast?_eq_some hc'
    | cons y rest =>
      obtain ⟨ysign, ycs⟩ := y
      have hrender : signedFactorChars
            ((xsign, xcs) :: (ysign, ycs) :: rest) =
          xcs ++ (if ysign = -1 then '/' else '.') ::
            signedFactorChars ((ysign, ycs) :: rest) := by
        simp [signedFactorChars, List.append_assoc]
      rw [hrender] at hc
      have htail_ne : ((if ysign = -1 then '/' else '.') ::
          signedFactorChars ((ysign, ycs) :: rest)) ≠ [] := by
        simp
      rw [getLast?_append_of_ne_nil xcs _ htail_ne] at hc
      have hsigned_ne : signedFactorChars ((ysign, ycs) :: rest)
          ≠ [] :=
        signedFactorChars_ne_nil (by simp) hrest
      have hcons_last : ((if ysign = -1 then '/' else '.') ::
            signedFactorChars ((ysign, ycs) :: rest)).getLast?
          = (signedFactorChars ((ysign, ycs) :: rest)).getLast? := by
        cases hsigned : signedFactorChars ((ysign, ycs) :: rest) with
        | nil => exact absurd hsigned hsigned_ne
        | cons d ds => exact List.getLast?_cons_cons
      rw [hcons_last] at hc
      obtain ⟨z, hz, hcz⟩ := ih hrest hc
      exact ⟨z, List.mem_cons_of_mem _ hz, hcz⟩

/-- The last character is a factor character, never a
    separator. -/
theorem signedFactorChars_getLast?_ne_separator
    {xs : List (Int × List Char)}
    (hxs : ∀ x ∈ xs, x.2 ≠ []
      ∧ ∀ c ∈ x.2, c ≠ '.' ∧ c ≠ '/')
    {c : Char} (hc : (signedFactorChars xs).getLast? = some c) :
    c ≠ '.' ∧ c ≠ '/' := by
  obtain ⟨x, hx, hcx⟩ := signedFactorChars_getLast?_mem_factor
    (fun y hy => (hxs y hy).1) hc
  exact (hxs x hx).2 c hcx

/-- No adjacent separators in a character list, in
    decomposition form. -/
private def NoAdjSep (l : List Char) : Prop :=
  ∀ pre a b ys, l = pre ++ a :: b :: ys
    → ¬ ((a = '.' ∨ a = '/') ∧ (b = '.' ∨ b = '/'))

private theorem noAdjSep_of_all_ne {l : List Char}
    (hl : ∀ c ∈ l, c ≠ '.' ∧ c ≠ '/') : NoAdjSep l := by
  intro pre a b ys h hsep
  have ha : a ∈ l := by
    rw [h]
    exact List.mem_append_right pre (List.mem_cons_self a _)
  cases hsep.1 with
  | inl h1 => exact (hl a ha).1 h1
  | inr h1 => exact (hl a ha).2 h1

private theorem noAdjSep_cons_of_head_ne {sep : Char}
    {l : List Char} (hl : NoAdjSep l)
    (hhead : ∀ c, l.head? = some c → c ≠ '.' ∧ c ≠ '/') :
    NoAdjSep (sep :: l) := by
  intro pre a b ys h hsep
  cases pre with
  | nil =>
    injection h with ha hb
    have hb_head : l.head? = some b := by
      rw [hb]
      rfl
    cases hsep.2 with
    | inl h2 => exact (hhead b hb_head).1 h2
    | inr h2 => exact (hhead b hb_head).2 h2
  | cons p pre =>
    injection h with _ htail
    exact hl pre a b ys htail hsep

private theorem noAdjSep_append_of_last_ne {l1 l2 : List Char}
    (h1 : NoAdjSep l1) (h2 : NoAdjSep l2)
    (hlast : ∀ c, l1.getLast? = some c → c ≠ '.' ∧ c ≠ '/') :
    NoAdjSep (l1 ++ l2) := by
  induction l1 with
  | nil => exact h2
  | cons c l1 ih =>
    intro pre a b ys h hsep
    cases pre with
    | nil =>
      injection h with ha hb
      subst ha
      cases l1 with
      | nil =>
        have hc_last : ([c] : List Char).getLast? = some c := rfl
        cases hsep.1 with
        | inl h1' => exact (hlast c hc_last).1 h1'
        | inr h1' => exact (hlast c hc_last).2 h1'
      | cons d l1 =>
        have hb_eq : b = d := by
          have hhead := congrArg List.head? hb
          simp at hhead
          exact hhead.symm
        subst hb_eq
        exact h1 [] c b l1 rfl hsep
    | cons p pre =>
      injection h with _ htail
      have h1' : NoAdjSep l1 :=
        fun pre' a' b' ys' h' => h1 (c :: pre') a' b' ys' (by
          show c :: l1 = (c :: pre') ++ a' :: b' :: ys'
          rw [h']
          rfl)
      have hlast' : ∀ d, l1.getLast? = some d
          → d ≠ '.' ∧ d ≠ '/' := by
        intro d hd
        apply hlast d
        cases hl1 : l1 with
        | nil => rw [hl1] at hd; cases hd
        | cons e l1' =>
          rw [hl1] at hd
          rw [List.getLast?_cons_cons]
          exact hd
      exact ih h1' hlast' pre a b ys htail hsep

/-- A rendered signed-factor string has no adjacent
    separators: separators sit between nonempty factors, so
    each separator's neighbours are factor characters. -/
theorem signedFactorChars_no_adjacent_separators
    {xs : List (Int × List Char)}
    (hxs : ∀ x ∈ xs, x.2 ≠ []
      ∧ ∀ c ∈ x.2, c ≠ '.' ∧ c ≠ '/') :
    ∀ pre a b ys, signedFactorChars xs = pre ++ a :: b :: ys
      → ¬ ((a = '.' ∨ a = '/') ∧ (b = '.' ∨ b = '/')) := by
  have hmain : ∀ xs : List (Int × List Char),
      (∀ x ∈ xs, x.2 ≠ []
        ∧ ∀ c ∈ x.2, c ≠ '.' ∧ c ≠ '/')
      → NoAdjSep (signedFactorChars xs) := by
    intro xs
    induction xs with
    | nil =>
      intro _
      exact noAdjSep_of_all_ne (by simp [signedFactorChars])
    | cons x rest ih =>
      intro hxs
      obtain ⟨xsign, xcs⟩ := x
      have hx := hxs (xsign, xcs) (by simp)
      have hrest : ∀ y ∈ rest, y.2 ≠ []
          ∧ ∀ c ∈ y.2, c ≠ '.' ∧ c ≠ '/' :=
        fun y hy => hxs y (List.mem_cons_of_mem _ hy)
      cases rest with
      | nil =>
        show NoAdjSep (xcs ++ [])
        rw [List.append_nil]
        exact noAdjSep_of_all_ne hx.2
      | cons y rest =>
        obtain ⟨ysign, ycs⟩ := y
        have hrender : signedFactorChars
              ((xsign, xcs) :: (ysign, ycs) :: rest) =
            xcs ++ (if ysign = -1 then '/' else '.') ::
              signedFactorChars ((ysign, ycs) :: rest) := by
          simp [signedFactorChars, List.append_assoc]
        rw [hrender]
        apply noAdjSep_append_of_last_ne
          (noAdjSep_of_all_ne hx.2)
        · apply noAdjSep_cons_of_head_ne (ih hrest)
          intro c hc
          exact signedFactorChars_head_ne_separator (by simp)
            hrest hc
        · intro c hc
          exact hx.2 c (List.mem_of_getLast?_eq_some hc)
  exact hmain xs hxs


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

/-- The grain tag set a parsed unit carries, derived from
    its canonical form (tag-carrying ruling 2026-12-27).
    Hand-built units derive from whatever canonical they
    declare: canonical "x" is untagged, canonical "lm"
    inherits the solid-angle tag. -/
def ParsedUnit.grainTags (u : ParsedUnit) :
    List (UnitGrain × Int) :=
  grainTagsOfCanonical u.canonical

/-- Convert, or `none`: dimension mismatch; a logarithmic or
    arbitrary unit on either side (fenced, never converted, even
    compounded); or an equivalent unit converting outside its
    declared family (mEq/L never becomes mmol/L here); or an
    annotation/grain mismatch ({beats}/min never erases to
    /min, /min never gains {beats}, {verses} never becomes
    {letters} — conformance-corpus finding 2026-12-22: this
    fence previously lived only in Batch/Pipeline/Python,
    while Measure.convert alone was annotation-blind); or a
    grain tag mismatch (tag-carrying ruling 2026-12-27: the
    tag set derived from the canonical form must match
    exactly -- tagged -> bare would erase, bare -> tagged
    would invent, cross-tag compounds convert only to an
    identical set, and no untagged intermediate launders a
    tag through a chain; the equivalent-family mechanism
    remains the sanctioned crossing inside a tag). -/
def convert (q : Quantity) (target : ParsedUnit) : Option Quantity :=
  if q.unit.annotation ≠ target.annotation then none
  else if q.unit.dim ≠ target.dim then none
  else if q.unit.kind = .logarithmic || q.unit.kind = .arbitrary
      || q.unit.kind = .special
      || target.kind = .logarithmic || target.kind = .arbitrary
      || target.kind = .special then none
  else if ((q.unit.kind = .equivalent || target.kind = .equivalent)
      && !(q.unit.kind = .equivalent && target.kind = .equivalent
        && q.unit.family = target.family))
      || q.unit.grainTags ≠ target.grainTags then none
  else if target.canonical = q.unit.canonical
      ∧ target.factor = q.unit.factor
      ∧ target.offset = q.unit.offset then some q
  else
    some ⟨(q.toBase.sub target.offset).div target.factor, target⟩

def convertTo (q : Quantity) (code : String) : Option Quantity :=
  -- Tag-carrying ruling 2026-12-27 supersedes the plain-path
  -- lm/cd pair fence: raw `convert` itself now consults the
  -- derived grain tag set, so plain and raw agree and no
  -- untagged intermediate launders a tag. lm factor bytes
  -- unchanged; lx = lm/m2 untouched.
  (parseUnit code).bind (fun target => convert q target)

def convertValue (value : Exact) (fromCode toCode : String) :
    Option Exact :=
  ((quantity value fromCode).bind (fun q => convertTo q toCode)).map
    Quantity.value

theorem convert_annotation_fence (q : Quantity)
    (target : ParsedUnit)
    (h : q.unit.annotation ≠ target.annotation) :
    convert q target = none := by
  simp [convert, h]

theorem convert_grain_erasure_refused :
    convertValue ⟨72, 1⟩ "{beats}/min" "/min" = none ∧
    convertValue ⟨72, 1⟩ "/min" "{beats}/min" = none ∧
    convertValue ⟨1, 1⟩ "{verses}" "{letters}" = none ∧
    Exact.crossEq
      ((convertValue ⟨72, 1⟩ "{beats}/min" "{beats}/h").getD
        Exact.zero) ⟨4320, 1⟩ := by decide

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


/-! ## Ring 1: conversion / quantity algebra laws (2026-12-22)

General laws, not examples. Declared grain: `Exact.crossEq` is
the semantic equality; it degenerates when a denominator is 0
(`⟨0,0⟩` is crossEq to everything), so cancellation and
transitivity are stated in the positive regime parsed units
supply (factor numerator and denominator positive, offset
denominator positive — `parseUnit_factor_positive`,
`parseUnit_offset_den_pos`). Failures printed: fenced kinds
(logarithmic/arbitrary/special) still never convert, not even
to themselves; the canonical shortcut returns the input
quantity unchanged only when canonical, factor and offset
all agree — canonical alone does not determine factor
(`2m` vs `m`, `parseUnit_canonical_not_coherent`), so
composition needs no coherence hypothesis
(`convert_unit_factor_offset`, `convert_trans`). Measured examples stay examples; these
are Proved, kernel-checked, no axiom/sorry/native_decide. -/

theorem Exact.inv_of_pos_num {b : Exact} (hb : 0 < b.num) :
    b.inv = ⟨(b.den : Int), b.num.natAbs⟩ := by
  unfold Exact.inv
  rw [if_pos (Int.le_of_lt hb)]

theorem Exact.mul_comm_cross (a b : Exact) :
    (a.mul b).crossEq (b.mul a) := by
  obtain ⟨an, ad⟩ := a; obtain ⟨bn, bd⟩ := b
  simp only [Exact.crossEq, Exact.sub, Exact.neg, Exact.add, Exact.mul,
    Exact.zero, Exact.one, Int.ofNat_mul, Int.add_mul, Int.mul_add,
    Int.neg_mul, Int.mul_neg, Int.mul_assoc, Int.mul_left_comm,
    Int.mul_comm, Int.add_assoc, Int.add_left_comm, Int.add_comm,
    Int.ofNat_one, Int.mul_one, Int.one_mul, Int.mul_zero, Int.zero_mul,
    Int.add_zero, Int.zero_add, Int.natAbs_ofNat]
  try omega

theorem Exact.mul_assoc_cross (a b c : Exact) :
    ((a.mul b).mul c).crossEq (a.mul (b.mul c)) := by
  obtain ⟨an, ad⟩ := a; obtain ⟨bn, bd⟩ := b; obtain ⟨cn, cd⟩ := c
  simp only [Exact.crossEq, Exact.sub, Exact.neg, Exact.add, Exact.mul,
    Exact.zero, Exact.one, Int.ofNat_mul, Int.add_mul, Int.mul_add,
    Int.neg_mul, Int.mul_neg, Int.mul_assoc, Int.mul_left_comm,
    Int.mul_comm, Int.add_assoc, Int.add_left_comm, Int.add_comm,
    Int.ofNat_one, Int.mul_one, Int.one_mul, Int.mul_zero, Int.zero_mul,
    Int.add_zero, Int.zero_add, Int.natAbs_ofNat]
  try omega

theorem Exact.add_comm_cross (a b : Exact) :
    (a.add b).crossEq (b.add a) := by
  obtain ⟨an, ad⟩ := a; obtain ⟨bn, bd⟩ := b
  simp only [Exact.crossEq, Exact.sub, Exact.neg, Exact.add, Exact.mul,
    Exact.zero, Exact.one, Int.ofNat_mul, Int.add_mul, Int.mul_add,
    Int.neg_mul, Int.mul_neg, Int.mul_assoc, Int.mul_left_comm,
    Int.mul_comm, Int.add_assoc, Int.add_left_comm, Int.add_comm,
    Int.ofNat_one, Int.mul_one, Int.one_mul, Int.mul_zero, Int.zero_mul,
    Int.add_zero, Int.zero_add, Int.natAbs_ofNat]
  try omega

theorem Exact.add_assoc_cross (a b c : Exact) :
    ((a.add b).add c).crossEq (a.add (b.add c)) := by
  obtain ⟨an, ad⟩ := a; obtain ⟨bn, bd⟩ := b; obtain ⟨cn, cd⟩ := c
  simp only [Exact.crossEq, Exact.sub, Exact.neg, Exact.add, Exact.mul,
    Exact.zero, Exact.one, Int.ofNat_mul, Int.add_mul, Int.mul_add,
    Int.neg_mul, Int.mul_neg, Int.mul_assoc, Int.mul_left_comm,
    Int.mul_comm, Int.add_assoc, Int.add_left_comm, Int.add_comm,
    Int.ofNat_one, Int.mul_one, Int.one_mul, Int.mul_zero, Int.zero_mul,
    Int.add_zero, Int.zero_add, Int.natAbs_ofNat]
  try omega

theorem Exact.mul_add_cross (a b c : Exact) :
    (a.mul (b.add c)).crossEq ((a.mul b).add (a.mul c)) := by
  obtain ⟨an, ad⟩ := a; obtain ⟨bn, bd⟩ := b; obtain ⟨cn, cd⟩ := c
  simp only [Exact.crossEq, Exact.sub, Exact.neg, Exact.add, Exact.mul,
    Exact.zero, Exact.one, Int.ofNat_mul, Int.add_mul, Int.mul_add,
    Int.neg_mul, Int.mul_neg, Int.mul_assoc, Int.mul_left_comm,
    Int.mul_comm, Int.add_assoc, Int.add_left_comm, Int.add_comm,
    Int.ofNat_one, Int.mul_one, Int.one_mul, Int.mul_zero, Int.zero_mul,
    Int.add_zero, Int.zero_add, Int.natAbs_ofNat]
  try omega

theorem Exact.add_mul_cross (a b c : Exact) :
    ((a.add b).mul c).crossEq ((a.mul c).add (b.mul c)) := by
  obtain ⟨an, ad⟩ := a; obtain ⟨bn, bd⟩ := b; obtain ⟨cn, cd⟩ := c
  simp only [Exact.crossEq, Exact.sub, Exact.neg, Exact.add, Exact.mul,
    Exact.zero, Exact.one, Int.ofNat_mul, Int.add_mul, Int.mul_add,
    Int.neg_mul, Int.mul_neg, Int.mul_assoc, Int.mul_left_comm,
    Int.mul_comm, Int.add_assoc, Int.add_left_comm, Int.add_comm,
    Int.ofNat_one, Int.mul_one, Int.one_mul, Int.mul_zero, Int.zero_mul,
    Int.add_zero, Int.zero_add, Int.natAbs_ofNat]
  try omega

theorem Exact.zero_add_cross (a : Exact) :
    (Exact.zero.add a).crossEq a := by
  obtain ⟨an, ad⟩ := a
  simp only [Exact.crossEq, Exact.sub, Exact.neg, Exact.add, Exact.mul,
    Exact.zero, Exact.one, Int.ofNat_mul, Int.add_mul, Int.mul_add,
    Int.neg_mul, Int.mul_neg, Int.mul_assoc, Int.mul_left_comm,
    Int.mul_comm, Int.add_assoc, Int.add_left_comm, Int.add_comm,
    Int.ofNat_one, Int.mul_one, Int.one_mul, Int.mul_zero, Int.zero_mul,
    Int.add_zero, Int.zero_add, Int.natAbs_ofNat]
  try omega

theorem Exact.one_mul_cross (a : Exact) :
    (Exact.one.mul a).crossEq a := by
  obtain ⟨an, ad⟩ := a
  simp only [Exact.crossEq, Exact.sub, Exact.neg, Exact.add, Exact.mul,
    Exact.zero, Exact.one, Int.ofNat_mul, Int.add_mul, Int.mul_add,
    Int.neg_mul, Int.mul_neg, Int.mul_assoc, Int.mul_left_comm,
    Int.mul_comm, Int.add_assoc, Int.add_left_comm, Int.add_comm,
    Int.ofNat_one, Int.mul_one, Int.one_mul, Int.mul_zero, Int.zero_mul,
    Int.add_zero, Int.zero_add, Int.natAbs_ofNat]
  try omega

theorem Exact.mul_zero_cross (a : Exact) :
    (a.mul Exact.zero).crossEq Exact.zero := by
  obtain ⟨an, ad⟩ := a
  simp only [Exact.crossEq, Exact.sub, Exact.neg, Exact.add, Exact.mul,
    Exact.zero, Exact.one, Int.ofNat_mul, Int.add_mul, Int.mul_add,
    Int.neg_mul, Int.mul_neg, Int.mul_assoc, Int.mul_left_comm,
    Int.mul_comm, Int.add_assoc, Int.add_left_comm, Int.add_comm,
    Int.ofNat_one, Int.mul_one, Int.one_mul, Int.mul_zero, Int.zero_mul,
    Int.add_zero, Int.zero_add, Int.natAbs_ofNat]
  try omega

theorem Exact.zero_mul_cross (a : Exact) :
    (Exact.zero.mul a).crossEq Exact.zero := by
  obtain ⟨an, ad⟩ := a
  simp only [Exact.crossEq, Exact.sub, Exact.neg, Exact.add, Exact.mul,
    Exact.zero, Exact.one, Int.ofNat_mul, Int.add_mul, Int.mul_add,
    Int.neg_mul, Int.mul_neg, Int.mul_assoc, Int.mul_left_comm,
    Int.mul_comm, Int.add_assoc, Int.add_left_comm, Int.add_comm,
    Int.ofNat_one, Int.mul_one, Int.one_mul, Int.mul_zero, Int.zero_mul,
    Int.add_zero, Int.zero_add, Int.natAbs_ofNat]
  try omega

theorem Exact.neg_add_cancel_cross (a : Exact) :
    (a.add a.neg).crossEq Exact.zero := by
  obtain ⟨an, ad⟩ := a
  simp only [Exact.crossEq, Exact.sub, Exact.neg, Exact.add, Exact.mul,
    Exact.zero, Exact.one, Int.ofNat_mul, Int.add_mul, Int.mul_add,
    Int.neg_mul, Int.mul_neg, Int.mul_assoc, Int.mul_left_comm,
    Int.mul_comm, Int.add_assoc, Int.add_left_comm, Int.add_comm,
    Int.ofNat_one, Int.mul_one, Int.one_mul, Int.mul_zero, Int.zero_mul,
    Int.add_zero, Int.zero_add, Int.natAbs_ofNat]
  try omega

theorem Exact.sub_self_cross (a : Exact) :
    (a.sub a).crossEq Exact.zero := by
  obtain ⟨an, ad⟩ := a
  simp only [Exact.crossEq, Exact.sub, Exact.neg, Exact.add, Exact.mul,
    Exact.zero, Exact.one, Int.ofNat_mul, Int.add_mul, Int.mul_add,
    Int.neg_mul, Int.mul_neg, Int.mul_assoc, Int.mul_left_comm,
    Int.mul_comm, Int.add_assoc, Int.add_left_comm, Int.add_comm,
    Int.ofNat_one, Int.mul_one, Int.one_mul, Int.mul_zero, Int.zero_mul,
    Int.add_zero, Int.zero_add, Int.natAbs_ofNat]
  try omega

theorem Exact.sub_add_cancel_cross (a b : Exact) :
    ((a.sub b).add b).crossEq a := by
  obtain ⟨an, ad⟩ := a; obtain ⟨bn, bd⟩ := b
  simp only [Exact.crossEq, Exact.sub, Exact.neg, Exact.add, Exact.mul,
    Exact.zero, Exact.one, Int.ofNat_mul, Int.add_mul, Int.mul_add,
    Int.neg_mul, Int.mul_neg, Int.mul_assoc, Int.mul_left_comm,
    Int.mul_comm, Int.add_assoc, Int.add_left_comm, Int.add_comm,
    Int.ofNat_one, Int.mul_one, Int.one_mul, Int.mul_zero, Int.zero_mul,
    Int.add_zero, Int.zero_add, Int.natAbs_ofNat]
  try omega

theorem Exact.add_sub_cancel_cross (a b : Exact) :
    ((a.add b).sub b).crossEq a := by
  obtain ⟨an, ad⟩ := a; obtain ⟨bn, bd⟩ := b
  simp only [Exact.crossEq, Exact.sub, Exact.neg, Exact.add, Exact.mul,
    Exact.zero, Exact.one, Int.ofNat_mul, Int.add_mul, Int.mul_add,
    Int.neg_mul, Int.mul_neg, Int.mul_assoc, Int.mul_left_comm,
    Int.mul_comm, Int.add_assoc, Int.add_left_comm, Int.add_comm,
    Int.ofNat_one, Int.mul_one, Int.one_mul, Int.mul_zero, Int.zero_mul,
    Int.add_zero, Int.zero_add, Int.natAbs_ofNat]
  try omega

theorem Exact.neg_neg (a : Exact) : a.neg.neg = a := by
  obtain ⟨an, ad⟩ := a
  simp [Exact.neg]

/-- Congruence of addition. `crossEq_mul` already exists;
    this is its additive twin. No positivity needed: the
    cleared identity is a consequence of the two hypotheses
    as polynomial identities. -/
theorem Exact.crossEq_add {a a' b b' : Exact}
    (ha : a.crossEq a') (hb : b.crossEq b') :
    (a.add b).crossEq (a'.add b') := by
  unfold Exact.crossEq Exact.add at *
  simp only [Int.ofNat_mul] at *
  calc (a.num * (b.den : Int) + b.num * (a.den : Int))
        * ((a'.den : Int) * (b'.den : Int))
      = (a.num * (a'.den : Int)) * ((b.den : Int) * (b'.den : Int))
        + (b.num * (b'.den : Int)) * ((a.den : Int) * (a'.den : Int)) := by
        simp only [Int.add_mul, Int.mul_add]; ac_rfl
    _ = (a'.num * (a.den : Int)) * ((b.den : Int) * (b'.den : Int))
        + (b'.num * (b.den : Int)) * ((a.den : Int) * (a'.den : Int)) := by
        rw [ha, hb]
    _ = (a'.num * (b'.den : Int) + b'.num * (a'.den : Int))
        * ((a.den : Int) * (b.den : Int)) := by
        simp only [Int.add_mul, Int.mul_add]; ac_rfl

theorem Exact.crossEq_neg {a b : Exact} (h : a.crossEq b) :
    a.neg.crossEq b.neg := by
  unfold Exact.crossEq Exact.neg at *
  simp only [Int.neg_mul, Int.mul_neg] at *
  try omega

theorem Exact.crossEq_sub {a a' b b' : Exact}
    (ha : a.crossEq a') (hb : b.crossEq b') :
    (a.sub b).crossEq (a'.sub b') :=
  Exact.crossEq_add ha (Exact.crossEq_neg hb)

theorem Exact.crossEq_inv_of_pos {a b : Exact}
    (h : a.crossEq b) (ha : 0 < a.num) (hb : 0 < b.num) :
    a.inv.crossEq b.inv := by
  rw [Exact.inv_of_pos_num ha, Exact.inv_of_pos_num hb]
  unfold Exact.crossEq at *
  simp only [Int.natAbs_of_nonneg (Int.le_of_lt ha),
    Int.natAbs_of_nonneg (Int.le_of_lt hb),
    Int.mul_assoc, Int.mul_left_comm, Int.mul_comm] at *
  try omega

theorem Exact.crossEq_div_of_pos {a a' b b' : Exact}
    (ha : a.crossEq a') (hb : b.crossEq b')
    (hbpos : 0 < b.num) (hb'pos : 0 < b'.num) :
    (a.div b).crossEq (a'.div b') :=
  Exact.crossEq_mul ha (Exact.crossEq_inv_of_pos hb hbpos hb'pos)

theorem Exact.mul_inv_cancel_cross {a : Exact} (ha : 0 < a.num) :
    (a.mul a.inv).crossEq Exact.one := by
  rw [Exact.inv_of_pos_num ha]
  obtain ⟨an, ad⟩ := a
  simp only [] at ha
  simp only [Exact.crossEq, Exact.sub, Exact.neg, Exact.add, Exact.mul,
    Exact.zero, Exact.one, Int.ofNat_mul, Int.add_mul, Int.mul_add,
    Int.neg_mul, Int.mul_neg, Int.mul_assoc, Int.mul_left_comm,
    Int.mul_comm, Int.add_assoc, Int.add_left_comm, Int.add_comm,
    Int.ofNat_one, Int.mul_one, Int.one_mul, Int.mul_zero, Int.zero_mul,
    Int.add_zero, Int.zero_add, Int.natAbs_ofNat,
    Int.natAbs_of_nonneg (Int.le_of_lt ha)]
  try omega

theorem Exact.inv_mul_cancel_cross {a : Exact} (ha : 0 < a.num) :
    (a.inv.mul a).crossEq Exact.one := by
  rw [Exact.inv_of_pos_num ha]
  obtain ⟨an, ad⟩ := a
  simp only [] at ha
  simp only [Exact.crossEq, Exact.mul, Exact.one, Int.ofNat_mul,
    Int.natAbs_of_nonneg (Int.le_of_lt ha),
    Int.mul_assoc, Int.mul_left_comm, Int.mul_comm,
    Int.ofNat_one, Int.mul_one, Int.one_mul]
  try omega

theorem Exact.div_self_cross {a : Exact} (ha : 0 < a.num) :
    (a.div a).crossEq Exact.one :=
  Exact.mul_inv_cancel_cross ha

theorem Exact.div_mul_cancel_cross (a : Exact) {b : Exact}
    (hb : 0 < b.num) :
    ((a.div b).mul b).crossEq a := by
  unfold Exact.div
  rw [Exact.inv_of_pos_num hb]
  obtain ⟨an, ad⟩ := a; obtain ⟨bn, bd⟩ := b
  simp only [] at hb
  simp only [Exact.crossEq, Exact.sub, Exact.neg, Exact.add, Exact.mul,
    Exact.zero, Exact.one, Int.ofNat_mul, Int.add_mul, Int.mul_add,
    Int.neg_mul, Int.mul_neg, Int.mul_assoc, Int.mul_left_comm,
    Int.mul_comm, Int.add_assoc, Int.add_left_comm, Int.add_comm,
    Int.ofNat_one, Int.mul_one, Int.one_mul, Int.mul_zero, Int.zero_mul,
    Int.add_zero, Int.zero_add, Int.natAbs_ofNat,
    Int.natAbs_of_nonneg (Int.le_of_lt hb)]
  try omega

theorem Exact.mul_div_cancel_cross (a : Exact) {b : Exact}
    (hb : 0 < b.num) :
    ((a.mul b).div b).crossEq a := by
  unfold Exact.div
  rw [Exact.inv_of_pos_num hb]
  obtain ⟨an, ad⟩ := a; obtain ⟨bn, bd⟩ := b
  simp only [] at hb
  simp only [Exact.crossEq, Exact.sub, Exact.neg, Exact.add, Exact.mul,
    Exact.zero, Exact.one, Int.ofNat_mul, Int.add_mul, Int.mul_add,
    Int.neg_mul, Int.mul_neg, Int.mul_assoc, Int.mul_left_comm,
    Int.mul_comm, Int.add_assoc, Int.add_left_comm, Int.add_comm,
    Int.ofNat_one, Int.mul_one, Int.one_mul, Int.mul_zero, Int.zero_mul,
    Int.add_zero, Int.zero_add, Int.natAbs_ofNat,
    Int.natAbs_of_nonneg (Int.le_of_lt hb)]
  try omega

theorem Exact.inv_inv_cross {a : Exact} (ha : 0 < a.num) :
    a.inv.inv.crossEq a := by
  rw [Exact.inv_of_pos_num ha]
  unfold Exact.inv
  rw [if_pos (Int.ofNat_nonneg a.den)]
  obtain ⟨an, ad⟩ := a
  simp only [] at ha
  simp only [Exact.crossEq, Exact.sub, Exact.neg, Exact.add, Exact.mul,
    Exact.zero, Exact.one, Int.ofNat_mul, Int.add_mul, Int.mul_add,
    Int.neg_mul, Int.mul_neg, Int.mul_assoc, Int.mul_left_comm,
    Int.mul_comm, Int.add_assoc, Int.add_left_comm, Int.add_comm,
    Int.ofNat_one, Int.mul_one, Int.one_mul, Int.mul_zero, Int.zero_mul,
    Int.add_zero, Int.zero_add, Int.natAbs_ofNat,
    Int.natAbs_of_nonneg (Int.le_of_lt ha)]
  try omega

theorem Exact.div_div_cross (a : Exact) {b c : Exact}
    (hb : 0 < b.num) (hc : 0 < c.num) :
    ((a.div b).div c).crossEq (a.div (b.mul c)) := by
  unfold Exact.div
  rw [Exact.inv_of_pos_num hb, Exact.inv_of_pos_num hc,
    Exact.inv_of_pos_num (Int.mul_pos hb hc)]
  obtain ⟨an, ad⟩ := a; obtain ⟨bn, bd⟩ := b; obtain ⟨cn, cd⟩ := c
  simp only [] at hb hc
  simp only [Exact.crossEq, Exact.sub, Exact.neg, Exact.add, Exact.mul,
    Exact.zero, Exact.one, Int.ofNat_mul, Int.add_mul, Int.mul_add,
    Int.neg_mul, Int.mul_neg, Int.mul_assoc, Int.mul_left_comm,
    Int.mul_comm, Int.add_assoc, Int.add_left_comm, Int.add_comm,
    Int.ofNat_one, Int.mul_one, Int.one_mul, Int.mul_zero, Int.zero_mul,
    Int.add_zero, Int.zero_add, Int.natAbs_ofNat,
    Int.natAbs_of_nonneg (Int.le_of_lt hb),
    Int.natAbs_of_nonneg (Int.le_of_lt hc),
    Int.natAbs_of_nonneg (Int.le_of_lt (Int.mul_pos hb hc))]
  try omega

theorem Exact.mul_div_assoc_cross (a b : Exact) {c : Exact}
    (hc : 0 < c.num) :
    ((a.mul b).div c).crossEq (a.mul (b.div c)) := by
  unfold Exact.div
  rw [Exact.inv_of_pos_num hc]
  obtain ⟨an, ad⟩ := a; obtain ⟨bn, bd⟩ := b; obtain ⟨cn, cd⟩ := c
  simp only [] at hc
  simp only [Exact.crossEq, Exact.sub, Exact.neg, Exact.add, Exact.mul,
    Exact.zero, Exact.one, Int.ofNat_mul, Int.add_mul, Int.mul_add,
    Int.neg_mul, Int.mul_neg, Int.mul_assoc, Int.mul_left_comm,
    Int.mul_comm, Int.add_assoc, Int.add_left_comm, Int.add_comm,
    Int.ofNat_one, Int.mul_one, Int.one_mul, Int.mul_zero, Int.zero_mul,
    Int.add_zero, Int.zero_add, Int.natAbs_ofNat,
    Int.natAbs_of_nonneg (Int.le_of_lt hc)]
  try omega

/-- Typed-convert refl at the Exact level: `v * (f/f) = v`. -/
theorem Exact.mul_div_self_cross (v : Exact) {f : Exact}
    (hf : 0 < f.num) :
    (v.mul (f.div f)).crossEq v := by
  unfold Exact.div
  rw [Exact.inv_of_pos_num hf]
  obtain ⟨vn, vd⟩ := v; obtain ⟨fn, fd⟩ := f
  simp only [] at hf
  simp only [Exact.crossEq, Exact.sub, Exact.neg, Exact.add, Exact.mul,
    Exact.zero, Exact.one, Int.ofNat_mul, Int.add_mul, Int.mul_add,
    Int.neg_mul, Int.mul_neg, Int.mul_assoc, Int.mul_left_comm,
    Int.mul_comm, Int.add_assoc, Int.add_left_comm, Int.add_comm,
    Int.ofNat_one, Int.mul_one, Int.one_mul, Int.mul_zero, Int.zero_mul,
    Int.add_zero, Int.zero_add, Int.natAbs_ofNat,
    Int.natAbs_of_nonneg (Int.le_of_lt hf)]
  try omega

/-- Typed-convert composition at the Exact level: sequential
    factors compose, the middle factor cancels. -/
theorem Exact.mul_div_mul_div_cross (v f₁ : Exact) {f₂ f₃ : Exact}
    (hf₂ : 0 < f₂.num) (hf₃ : 0 < f₃.num) :
    ((v.mul (f₁.div f₂)).mul (f₂.div f₃)).crossEq
      (v.mul (f₁.div f₃)) := by
  unfold Exact.div
  rw [Exact.inv_of_pos_num hf₂, Exact.inv_of_pos_num hf₃]
  obtain ⟨vn, vd⟩ := v; obtain ⟨a₁, d₁⟩ := f₁
  obtain ⟨a₂, d₂⟩ := f₂; obtain ⟨a₃, d₃⟩ := f₃
  simp only [] at hf₂ hf₃
  simp only [Exact.crossEq, Exact.sub, Exact.neg, Exact.add, Exact.mul,
    Int.ofNat_mul, Int.add_mul, Int.mul_add, Int.neg_mul, Int.mul_neg,
    Int.mul_assoc, Int.mul_left_comm, Int.mul_comm, Int.natAbs_of_nonneg (Int.le_of_lt hf₂), Int.natAbs_of_nonneg (Int.le_of_lt hf₃)]
  try omega

/-- Typed-convert round-trip at the Exact level. -/
theorem Exact.mul_div_roundtrip_cross (v : Exact) {f₁ f₂ : Exact}
    (hf₁ : 0 < f₁.num) (hf₂ : 0 < f₂.num) :
    ((v.mul (f₁.div f₂)).mul (f₂.div f₁)).crossEq v := by
  unfold Exact.div
  rw [Exact.inv_of_pos_num hf₂, Exact.inv_of_pos_num hf₁]
  obtain ⟨vn, vd⟩ := v; obtain ⟨a₁, d₁⟩ := f₁; obtain ⟨a₂, d₂⟩ := f₂
  simp only [] at hf₁ hf₂
  simp only [Exact.crossEq, Exact.sub, Exact.neg, Exact.add, Exact.mul,
    Int.ofNat_mul, Int.add_mul, Int.mul_add, Int.neg_mul, Int.mul_neg,
    Int.mul_assoc, Int.mul_left_comm, Int.mul_comm, Int.natAbs_of_nonneg (Int.le_of_lt hf₁), Int.natAbs_of_nonneg (Int.le_of_lt hf₂)]
  try omega

/-- `(v * (f₁/f₂)) * f₂ = v * f₁`: typed convert preserves
    value-times-factor (the typed `toBase`, offset zero). -/
theorem Exact.mul_div_mul_cancel_cross (v f₁ : Exact) {f₂ : Exact}
    (hf₂ : 0 < f₂.num) :
    ((v.mul (f₁.div f₂)).mul f₂).crossEq (v.mul f₁) := by
  unfold Exact.div
  rw [Exact.inv_of_pos_num hf₂]
  obtain ⟨vn, vd⟩ := v; obtain ⟨a₁, d₁⟩ := f₁; obtain ⟨a₂, d₂⟩ := f₂
  simp only [] at hf₂
  simp only [Exact.crossEq, Exact.sub, Exact.neg, Exact.add, Exact.mul,
    Exact.zero, Exact.one, Int.ofNat_mul, Int.add_mul, Int.mul_add,
    Int.neg_mul, Int.mul_neg, Int.mul_assoc, Int.mul_left_comm,
    Int.mul_comm, Int.add_assoc, Int.add_left_comm, Int.add_comm,
    Int.ofNat_one, Int.mul_one, Int.one_mul, Int.mul_zero, Int.zero_mul,
    Int.add_zero, Int.zero_add, Int.natAbs_ofNat,
    Int.natAbs_of_nonneg (Int.le_of_lt hf₂)]
  try omega

/-- Affine convert preserves base value, Exact level:
    `((x - o)/f) * f + o = x`. -/
theorem Exact.sub_div_mul_add_cross (x o : Exact) {f : Exact}
    (hf : 0 < f.num) :
    (((x.sub o).div f).mul f |>.add o).crossEq x := by
  unfold Exact.div
  rw [Exact.inv_of_pos_num hf]
  obtain ⟨xn, xd⟩ := x; obtain ⟨on, od⟩ := o; obtain ⟨fn, fd⟩ := f
  simp only [] at hf
  simp only [Exact.crossEq, Exact.sub, Exact.neg, Exact.add, Exact.mul,
    Int.ofNat_mul, Int.add_mul, Int.mul_add, Int.neg_mul, Int.mul_neg,
    Int.mul_assoc, Int.mul_left_comm, Int.mul_comm, Int.natAbs_of_nonneg (Int.le_of_lt hf)]
  try omega

/-- Affine identity at the Exact level:
    `((v*f + o) - o)/f = v`. -/
theorem Exact.add_sub_div_cancel_cross (v o : Exact) {f : Exact}
    (hf : 0 < f.num) :
    (((v.mul f).add o).sub o |>.div f).crossEq v := by
  unfold Exact.div
  rw [Exact.inv_of_pos_num hf]
  obtain ⟨vn, vd⟩ := v; obtain ⟨on, od⟩ := o; obtain ⟨fn, fd⟩ := f
  simp only [] at hf
  simp only [Exact.crossEq, Exact.sub, Exact.neg, Exact.add, Exact.mul,
    Int.ofNat_mul, Int.add_mul, Int.mul_add, Int.neg_mul, Int.mul_neg,
    Int.mul_assoc, Int.mul_left_comm, Int.mul_comm, Int.natAbs_of_nonneg (Int.le_of_lt hf)]
  try omega

/-- Affine round-trip at the Exact level: convert by
    `(f₁,o₁) → (f₂,o₂)` and back returns the value. -/
theorem Exact.affine_convert_roundtrip_cross (v : Exact)
    {f₁ o₁ f₂ o₂ : Exact} (hf₁ : 0 < f₁.num) (hf₂ : 0 < f₂.num) :
    (v.mul f₁ |>.add o₁ |>.sub o₂ |>.div f₂ |>.mul f₂ |>.add o₂
      |>.sub o₁ |>.div f₁).crossEq v := by
  unfold Exact.div
  rw [Exact.inv_of_pos_num hf₂, Exact.inv_of_pos_num hf₁]
  obtain ⟨vn, vd⟩ := v; obtain ⟨a₁, d₁⟩ := f₁; obtain ⟨b₁, e₁⟩ := o₁
  obtain ⟨a₂, d₂⟩ := f₂; obtain ⟨b₂, e₂⟩ := o₂
  simp only [] at hf₁ hf₂
  simp only [Exact.crossEq, Exact.sub, Exact.neg, Exact.add, Exact.mul,
    Int.ofNat_mul, Int.add_mul, Int.mul_add, Int.neg_mul, Int.mul_neg,
    Int.mul_assoc, Int.mul_left_comm, Int.mul_comm, Int.natAbs_of_nonneg (Int.le_of_lt hf₁), Int.natAbs_of_nonneg (Int.le_of_lt hf₂)]
  try omega

/-! ### Denominator positivity (the `crossEq_trans` regime) -/

theorem Exact.add_den_pos {a b : Exact}
    (ha : 0 < a.den) (hb : 0 < b.den) : 0 < (a.add b).den :=
  Nat.mul_pos ha hb

theorem Exact.sub_den_pos {a b : Exact}
    (ha : 0 < a.den) (hb : 0 < b.den) : 0 < (a.sub b).den :=
  Nat.mul_pos ha hb

theorem Exact.mul_den_pos {a b : Exact}
    (ha : 0 < a.den) (hb : 0 < b.den) : 0 < (a.mul b).den :=
  Nat.mul_pos ha hb

theorem Exact.neg_den_pos {a : Exact} (ha : 0 < a.den) :
    0 < a.neg.den := ha

theorem Exact.inv_den_pos {a : Exact} (ha : a.num ≠ 0) :
    0 < a.inv.den := by
  unfold Exact.inv
  split <;> exact Int.natAbs_pos.mpr ha

theorem Exact.div_den_pos {a b : Exact}
    (ha : 0 < a.den) (hb : b.num ≠ 0) : 0 < (a.div b).den :=
  Nat.mul_pos ha (Exact.inv_den_pos hb)

theorem Quantity.toBase_den_pos {q : Quantity}
    (hv : 0 < q.value.den) (hf : 0 < q.unit.factor.den)
    (ho : 0 < q.unit.offset.den) : 0 < q.toBase.den :=
  Exact.add_den_pos (Exact.mul_den_pos hv hf) ho

/-! ### Convert laws -/

/-- What a successful convert means, in full: dimensions
    agree, neither side is fenced (logarithmic / arbitrary /
    special), an equivalent side forces both sides equivalent
    in the same family, and the result is either the input
    unchanged (canonical shortcut) or the affine formula
    against the target. Every convert law below is a
    corollary of this characterization. -/
theorem convert_success_cases {q : Quantity} {target : ParsedUnit}
    {q' : Quantity} (h : convert q target = some q') :
    q.unit.dim = target.dim
    ∧ q.unit.kind ≠ .logarithmic ∧ q.unit.kind ≠ .arbitrary
      ∧ q.unit.kind ≠ .special
    ∧ target.kind ≠ .logarithmic ∧ target.kind ≠ .arbitrary
      ∧ target.kind ≠ .special
    ∧ (((q.unit.kind = .equivalent ∨ target.kind = .equivalent) →
        q.unit.kind = .equivalent ∧ target.kind = .equivalent
          ∧ q.unit.family = target.family)
      ∧ q.unit.grainTags = target.grainTags)
    ∧ ((q' = q ∧ target.canonical = q.unit.canonical
          ∧ target.factor = q.unit.factor
          ∧ target.offset = q.unit.offset)
        ∨ (q' = ⟨(q.toBase.sub target.offset).div target.factor,
              target⟩
            ∧ ¬(target.canonical = q.unit.canonical
              ∧ target.factor = q.unit.factor
              ∧ target.offset = q.unit.offset))) := by
  unfold convert at h
  split at h
  · cases h
  · rename_i hann
    split at h
    · cases h
    · rename_i hdim
      split at h
      · cases h
      · rename_i hfence
        split at h
        · cases h
        · rename_i hequiv
          have hdim' : q.unit.dim = target.dim := by
            by_cases hc : q.unit.dim = target.dim
            · exact hc
            · exact absurd hc hdim
          simp only [Bool.or_eq_true, Bool.and_eq_true,
            Bool.not_eq_true, decide_eq_true_eq, not_or, not_and]
            at hfence hequiv
          obtain ⟨hequiv0, htags0⟩ := hequiv
          have htags : q.unit.grainTags = target.grainTags := by
            by_cases hc : q.unit.grainTags = target.grainTags
            · exact hc
            · exact (htags0 hc).elim
          obtain ⟨⟨⟨⟨⟨hf1, hf2⟩, hf3⟩, hf4⟩, hf5⟩, hf6⟩ := hfence
          have hequiv' : (q.unit.kind = .equivalent
                ∨ target.kind = .equivalent) →
              q.unit.kind = .equivalent
                ∧ target.kind = .equivalent
                ∧ q.unit.family = target.family := by
            intro hor
            have h := hequiv0 hor
            by_cases h1 : q.unit.kind = .equivalent
            · by_cases h2 : target.kind = .equivalent
              · refine ⟨h1, h2, ?_⟩
                by_cases h3 : q.unit.family = target.family
                · exact h3
                · simp [h1, h2, h3] at h
              · simp [h1, h2] at h
            · cases hor with
              | inl hk => exact absurd hk h1
              | inr hk => simp [h1, hk] at h
          refine ⟨hdim', hf1, hf2, hf3, hf4, hf5, hf6, ⟨hequiv', htags⟩, ?_⟩
          split at h
          · rename_i hcanon
            injection h with h
            exact Or.inl ⟨h.symm, hcanon⟩
          · rename_i hcanon
            injection h with h
            exact Or.inr ⟨h.symm, hcanon⟩

theorem convert_annotation_eq_of_success {q : Quantity}
    {target : ParsedUnit} {q' : Quantity}
    (h : convert q target = some q') :
    q.unit.annotation = target.annotation := by
  unfold convert at h
  split at h
  · cases h
  · rename_i hann
    by_cases hc : q.unit.annotation = target.annotation
    · exact hc
    · exact absurd hc hann

theorem convert_unit_mem {q : Quantity} {target : ParsedUnit}
    {q' : Quantity} (h : convert q target = some q') :
    q'.unit = q.unit ∨ q'.unit = target := by
  rcases (convert_success_cases h).2.2.2.2.2.2.2.2 with ⟨rfl, -⟩ | ⟨rfl, -⟩
  · exact Or.inl rfl
  · exact Or.inr rfl

/-- The result unit always carries the target's canonical
    form — in the shortcut branch because the canonicals
    already agreed. -/
theorem convert_unit_canonical {q : Quantity} {target : ParsedUnit}
    {q' : Quantity} (h : convert q target = some q') :
    q'.unit.canonical = target.canonical := by
  rcases (convert_success_cases h).2.2.2.2.2.2.2.2 with ⟨rfl, hc, -, -⟩ | ⟨rfl, -⟩
  · exact hc.symm
  · rfl

/-- Parser coherence, discharged at the convert layer
    (2026-12-22): the result unit's factor and offset are
    the target's, in both branches. This is the theorem
    composition needs; canonical equality alone does NOT
    determine factor/offset for parsed units — the factor
    canonical drops the coefficient, so `2m` and `m` share
    canonical `m` with factors 2 and 1
    (`parseUnit_canonical_not_coherent`). The shortcut
    therefore requires factor and offset equality too, and
    `convert_trans` needs no coherence hypothesis. -/
theorem convert_unit_factor_offset {q : Quantity}
    {target : ParsedUnit} {q' : Quantity}
    (h : convert q target = some q') :
    q'.unit.factor = target.factor
      ∧ q'.unit.offset = target.offset := by
  rcases (convert_success_cases h).2.2.2.2.2.2.2.2 with
    ⟨rfl, -, hf, ho⟩ | ⟨rfl, -⟩
  · exact ⟨hf.symm, ho.symm⟩
  · exact ⟨rfl, rfl⟩

/-- Counterexample to canonical coherence as originally
    stated, kernel-decided: `2m` and `m` parse to the same
    canonical form with different factors. Any coherence
    claim must therefore go through factor/offset, not
    canonical alone. -/
theorem parseUnit_canonical_not_coherent :
    (parseUnit "2m").map ParsedUnit.canonical
      = (parseUnit "m").map ParsedUnit.canonical
    ∧ (parseUnit "2m").map ParsedUnit.factor
      ≠ (parseUnit "m").map ParsedUnit.factor := by
  decide

/-- Regression: coefficient-scaled units convert by their
    factor, not by the canonical shortcut. `1 (2m) = 2 m`
    and `1 (2Cel) = 2 Cel` in value. -/
theorem convert_coefficient_scaled :
    Exact.crossEq
      ((convertValue ⟨1, 1⟩ "2m" "m").getD Exact.zero) ⟨2, 1⟩
    ∧ Exact.crossEq
      ((convertValue ⟨1, 1⟩ "2Cel" "Cel").getD Exact.zero)
      ⟨2, 1⟩ := by
  constructor <;> decide

/-- Identity, extended: `convert_same` covered linear and
    affine; equivalent units also convert to themselves
    (same family, trivially). Fenced kinds do not — printed
    failure, by design: `[IU]` to `[IU]` is `none`. -/
theorem convert_same_convertible (q : Quantity)
    (hk : q.unit.kind = .linear ∨ q.unit.kind = .affine
      ∨ q.unit.kind = .equivalent) :
    convert q q.unit = some q := by
  unfold convert
  rcases hk with h | h | h <;> simp [h]

/-- Canonical shortcut, stated plainly: same canonical form
    AND same factor and offset (with dimension, fence and
    family conditions met) returns the input quantity itself
    — unit unchanged, not the target unit. Canonical alone
    is not enough: `2m` and `m` share canonical `m`. -/
theorem convert_canonical_self {q : Quantity} {target : ParsedUnit}
    (hann : q.unit.annotation = target.annotation)
    (hdim : q.unit.dim = target.dim)
    (hqk : q.unit.kind ≠ .logarithmic ∧ q.unit.kind ≠ .arbitrary
      ∧ q.unit.kind ≠ .special)
    (htk : target.kind ≠ .logarithmic ∧ target.kind ≠ .arbitrary
      ∧ target.kind ≠ .special)
    (hequiv : (q.unit.kind = .equivalent
        ∨ target.kind = .equivalent) →
      q.unit.kind = .equivalent ∧ target.kind = .equivalent
        ∧ q.unit.family = target.family)
    (hcanon : target.canonical = q.unit.canonical)
    (hfactor : target.factor = q.unit.factor)
    (hoffset : target.offset = q.unit.offset) :
    convert q target = some q := by
  have htags : q.unit.grainTags = target.grainTags := by
    unfold ParsedUnit.grainTags
    rw [hcanon]
  unfold convert
  rw [if_neg (by simp [hann]),
    if_neg (by simp [hdim]),
    if_neg (by simp [hqk.1, hqk.2.1, hqk.2.2, htk.1, htk.2.1, htk.2.2]),
    if_neg (by
      by_cases h1 : q.unit.kind = .equivalent
      · by_cases h2 : target.kind = .equivalent
        · simp [h1, h2, (hequiv (Or.inl h1)).2.2, htags]
        · exact False.elim (h2 (hequiv (Or.inl h1)).2.1)
      · by_cases h2 : target.kind = .equivalent
        · exact False.elim (h1 (hequiv (Or.inr h2)).1)
        · simp [h1, h2, htags]),
    if_pos ⟨hcanon, hfactor, hoffset⟩]

/-- Convert preserves base value: `q'.toBase` is crossEq
    `q.toBase`, affine offsets included. Only the target
    factor's positivity is needed (the inverse branch);
    parsed targets supply it. -/
theorem convert_toBase_crossEq {q : Quantity} {target : ParsedUnit}
    {q' : Quantity} (h : convert q target = some q')
    (hf : 0 < target.factor.num) :
    q'.toBase.crossEq q.toBase := by
  rcases (convert_success_cases h).2.2.2.2.2.2.2.2 with ⟨hq', -⟩ | ⟨hq', -⟩
  · rw [hq']; exact Exact.crossEq_refl _
  · rw [hq']
    show (((q.toBase.sub target.offset).div target.factor).mul
        target.factor |>.add target.offset).crossEq q.toBase
    exact Exact.sub_div_mul_add_cross q.toBase target.offset hf

/-- Value characterization of a successful convert, uniform
    across both branches: the result value is what its own
    unit's factor/offset make of the input base value. -/
theorem convert_value_toBase_crossEq {q : Quantity}
    {target : ParsedUnit} {q' : Quantity}
    (h : convert q target = some q')
    (hfq : 0 < q.unit.factor.num) :
    q'.value.crossEq
      ((q.toBase.sub q'.unit.offset).div q'.unit.factor) := by
  rcases (convert_success_cases h).2.2.2.2.2.2.2.2 with ⟨hq', -⟩ | ⟨hq', -⟩
  · rw [hq']
    show q.value.crossEq
      (((q.value.mul q.unit.factor).add q.unit.offset).sub
        q.unit.offset |>.div q.unit.factor)
    exact Exact.crossEq_symm
      (Exact.add_sub_div_cancel_cross q.value q.unit.offset hfq)
  · rw [hq']; exact Exact.crossEq_refl _

theorem convert_value_den_pos {q : Quantity} {target : ParsedUnit}
    {q' : Quantity} (h : convert q target = some q')
    (hv : 0 < q.value.den) (hfq : 0 < q.unit.factor.den)
    (hoq : 0 < q.unit.offset.den) (hft : 0 < target.factor.num)
    (hot : 0 < target.offset.den) :
    0 < q'.value.den := by
  rcases (convert_success_cases h).2.2.2.2.2.2.2.2 with ⟨hq', -⟩ | ⟨hq', -⟩
  · rw [hq']; exact hv
  · rw [hq']
    exact Exact.div_den_pos
      (Exact.sub_den_pos (Quantity.toBase_den_pos hv hfq hoq) hot)
      (Int.ne_of_gt hft)

theorem convert_toBase_den_pos {q : Quantity} {target : ParsedUnit}
    {q' : Quantity} (h : convert q target = some q')
    (hv : 0 < q.value.den) (hfq : 0 < q.unit.factor.den)
    (hoq : 0 < q.unit.offset.den) (hft : 0 < target.factor.num)
    (hftd : 0 < target.factor.den) (hot : 0 < target.offset.den) :
    0 < q'.toBase.den := by
  rcases (convert_success_cases h).2.2.2.2.2.2.2.2 with ⟨hq', -⟩ | ⟨hq', -⟩
  · rw [hq']; exact Quantity.toBase_den_pos hv hfq hoq
  · rw [hq']
    exact Quantity.toBase_den_pos
      (Exact.div_den_pos
        (Exact.sub_den_pos (Quantity.toBase_den_pos hv hfq hoq) hot)
        (Int.ne_of_gt hft)) hftd hot

/-- Round-trip: converting there and back succeeds and
    returns a value crossEq to the original, affine and
    equivalent-family units included. The returned unit is
    `q.unit` in the formula branch; in the shortcut branch
    the quantity never changed. Value equality is crossEq,
    not syntactic — denominators are not normalized. -/
theorem convert_roundtrip {q : Quantity} {target : ParsedUnit}
    {q' : Quantity} (h : convert q target = some q')
    (hfq : 0 < q.unit.factor.num) (hft : 0 < target.factor.num) :
    ∃ q'', convert q' q.unit = some q''
      ∧ q''.value.crossEq q.value := by
  have hcases := convert_success_cases h
  rcases hcases.2.2.2.2.2.2.2.2 with ⟨hq', -⟩ | ⟨hq', hcanon⟩
  · have hk : q.unit.kind = .linear ∨ q.unit.kind = .affine
        ∨ q.unit.kind = .equivalent := by
      cases hk : q.unit.kind with
      | linear => exact Or.inl rfl
      | affine => exact Or.inr (Or.inl rfl)
      | equivalent => exact Or.inr (Or.inr rfl)
      | logarithmic => exact absurd hk hcases.2.1
      | arbitrary => exact absurd hk hcases.2.2.1
      | special => exact absurd hk hcases.2.2.2.1
    rw [hq']
    exact ⟨q, convert_same_convertible q hk, Exact.crossEq_refl _⟩
  · rw [hq']
    refine ⟨⟨((⟨(q.toBase.sub target.offset).div target.factor,
        target⟩ : Quantity).toBase.sub q.unit.offset).div
        q.unit.factor, q.unit⟩, ?_, ?_⟩
    · unfold convert
      rw [if_neg (by
            simp [(convert_annotation_eq_of_success h).symm]),
        if_neg (by simp [hcases.1.symm]),
        if_neg (by simp [hcases.2.2.2.2.1, hcases.2.2.2.2.2.1,
          hcases.2.2.2.2.2.2.1, hcases.2.1, hcases.2.2.1,
          hcases.2.2.2.1]),
        if_neg (by
          have heq := hcases.2.2.2.2.2.2.2.1.1
          have htags := hcases.2.2.2.2.2.2.2.1.2
          by_cases h1 : target.kind = .equivalent
          · by_cases h2 : q.unit.kind = .equivalent
            · simp [h1, h2, (heq (Or.inr h1)).2.2.symm, htags.symm]
            · exact False.elim (h2 (heq (Or.inr h1)).1)
          · by_cases h2 : q.unit.kind = .equivalent
            · exact False.elim (h1 (heq (Or.inl h2)).2.1)
            · simp [h1, h2, htags.symm]),
        if_neg (by
          intro hc
          exact hcanon ⟨hc.1.symm, hc.2.1.symm, hc.2.2.symm⟩)]
    · show (q.value.mul q.unit.factor |>.add q.unit.offset
          |>.sub target.offset |>.div target.factor
          |>.mul target.factor |>.add target.offset
          |>.sub q.unit.offset |>.div q.unit.factor).crossEq q.value
      exact Exact.affine_convert_roundtrip_cross q.value hfq hft

/-- Composition / transitivity: converting `q → t₁ → t₂`
    agrees (crossEq) with converting `q → t₂` directly, and
    the direct conversion succeeds. No coherence hypothesis
    (2026-12-22): canonical equality alone does not determine
    factor/offset (`parseUnit_canonical_not_coherent` — `2m`
    vs `m`), so the shortcut requires factor/offset equality
    and `convert_unit_factor_offset` identifies both results
    with `t₂`. Denominator positivity is the `crossEq_trans`
    regime; parsed units supply it. -/
theorem convert_trans {q : Quantity} {t₁ t₂ : ParsedUnit}
    {q₁ q₂ : Quantity}
    (h₁ : convert q t₁ = some q₁) (h₂ : convert q₁ t₂ = some q₂)
    (hfq : 0 < q.unit.factor.num) (hf₁ : 0 < t₁.factor.num)
    (hf₂ : 0 < t₂.factor.num)
    (hv : 0 < q.value.den) (hfqd : 0 < q.unit.factor.den)
    (hoqd : 0 < q.unit.offset.den) (hf₁d : 0 < t₁.factor.den)
    (ho₁d : 0 < t₁.offset.den) (ho₂d : 0 < t₂.offset.den) :
    ∃ q₂', convert q t₂ = some q₂'
      ∧ q₂.value.crossEq q₂'.value := by
  have hc₁ := convert_success_cases h₁
  have hc₂ := convert_success_cases h₂
  have hq₁mem : q₁.unit = q.unit ∨ q₁.unit = t₁ :=
    convert_unit_mem h₁
  have hq₁dim : q₁.unit.dim = q.unit.dim := by
    rcases hq₁mem with h | h
    · rw [h]
    · rw [h]; exact hc₁.1.symm
  have hq₁fac : 0 < q₁.unit.factor.num := by
    rcases hq₁mem with h | h
    · rw [h]; exact hfq
    · rw [h]; exact hf₁
  -- The direct conversion succeeds: dimension, fences and
  -- the equivalent family all compose.
  have hequiv_direct : (q.unit.kind = .equivalent
        ∨ t₂.kind = .equivalent) →
      q.unit.kind = .equivalent ∧ t₂.kind = .equivalent
        ∧ q.unit.family = t₂.family := by
    intro hor
    cases hor with
    | inl hk =>
      have h1 := hc₁.2.2.2.2.2.2.2.1.1 (Or.inl hk)
      have hq₁eq : q₁.unit.kind = .equivalent
          ∧ q₁.unit.family = q.unit.family := by
        rcases hq₁mem with h | h
        · rw [h]; exact ⟨hk, rfl⟩
        · rw [h]; exact ⟨h1.2.1, h1.2.2.symm⟩
      have h2 := hc₂.2.2.2.2.2.2.2.1.1 (Or.inl hq₁eq.1)
      exact ⟨hk, h2.2.1, hq₁eq.2.symm.trans h2.2.2⟩
    | inr hk =>
      have h2 := hc₂.2.2.2.2.2.2.2.1.1 (Or.inr hk)
      rcases hq₁mem with h | h
      · rw [h] at h2; exact ⟨h2.1, hk, h2.2.2⟩
      · rw [h] at h2
        have h1 := hc₁.2.2.2.2.2.2.2.1.1 (Or.inr h2.1)
        exact ⟨h1.1, hk, h1.2.2.trans h2.2.2⟩
  have htags_direct : q.unit.grainTags = t₂.grainTags := by
    have hq₁tags : q₁.unit.grainTags = q.unit.grainTags := by
      rcases hq₁mem with h | h
      · rw [h]
      · rw [h]; exact hc₁.2.2.2.2.2.2.2.1.2.symm
    exact hq₁tags.symm.trans hc₂.2.2.2.2.2.2.2.1.2
  have hdirect_ne : convert q t₂ ≠ none := by
    unfold convert
    rw [if_neg (by
          have ha₁ := convert_annotation_eq_of_success h₁
          have ha₂ := convert_annotation_eq_of_success h₂
          have hq₁ann : q₁.unit.annotation = q.unit.annotation := by
            rcases hq₁mem with h | h
            · rw [h]
            · rw [h]; exact ha₁.symm
          simp [hq₁ann.symm.trans ha₂]),
      if_neg (by
          intro hc
          exact hc (hq₁dim.symm.trans hc₂.1)),
      if_neg (by simp [hc₁.2.1, hc₁.2.2.1, hc₁.2.2.2.1,
        hc₂.2.2.2.2.1, hc₂.2.2.2.2.2.1, hc₂.2.2.2.2.2.2.1]),
      if_neg (by
        by_cases h1 : q.unit.kind = .equivalent
        · by_cases h2 : t₂.kind = .equivalent
          · simp [h1, h2, (hequiv_direct (Or.inl h1)).2.2, htags_direct]
          · exact False.elim (h2 (hequiv_direct (Or.inl h1)).2.1)
        · by_cases h2 : t₂.kind = .equivalent
          · exact False.elim (h1 (hequiv_direct (Or.inr h2)).1)
          · simp [h1, h2, htags_direct])]
    split <;> simp
  obtain ⟨q₂', hdirect⟩ : ∃ q₂', convert q t₂ = some q₂' := by
    cases hd : convert q t₂ with
    | none => exact absurd hd hdirect_ne
    | some q₂' => exact ⟨q₂', rfl⟩
  refine ⟨q₂', hdirect, ?_⟩
  -- Both results carry t₂'s factor/offset
  -- (`convert_unit_factor_offset`, both branches).
  have hq₂mem : q₂.unit = q.unit ∨ q₂.unit = t₁ ∨ q₂.unit = t₂ := by
    rcases convert_unit_mem h₂ with h | h
    · rcases hq₁mem with h' | h'
      · exact Or.inl (h.trans h')
      · exact Or.inr (Or.inl (h.trans h'))
    · exact Or.inr (Or.inr h)
  have hcoh' : q₂.unit.factor = q₂'.unit.factor
      ∧ q₂.unit.offset = q₂'.unit.offset :=
    ⟨(convert_unit_factor_offset h₂).1.trans
        (convert_unit_factor_offset hdirect).1.symm,
      (convert_unit_factor_offset h₂).2.trans
        (convert_unit_factor_offset hdirect).2.symm⟩
  have hf₂u : 0 < q₂.unit.factor.num := by
    rcases hq₂mem with h | h | h
    · rw [h]; exact hfq
    · rw [h]; exact hf₁
    · rw [h]; exact hf₂
  have ho₂u : 0 < q₂.unit.offset.den := by
    rcases hq₂mem with h | h | h
    · rw [h]; exact hoqd
    · rw [h]; exact ho₁d
    · rw [h]; exact ho₂d
  have hchar₂ := convert_value_toBase_crossEq h₂ hq₁fac
  have hchar' := convert_value_toBase_crossEq hdirect hfq
  rw [← hcoh'.1, ← hcoh'.2] at hchar'
  have hmiddle : ((q₁.toBase.sub q₂.unit.offset).div
        q₂.unit.factor).crossEq
      ((q.toBase.sub q₂.unit.offset).div q₂.unit.factor) :=
    Exact.crossEq_div_of_pos
      (Exact.crossEq_sub (convert_toBase_crossEq h₁ hf₁)
        (Exact.crossEq_refl _))
      (Exact.crossEq_refl _) hf₂u hf₂u
  have hAden : 0 < ((q₁.toBase.sub q₂.unit.offset).div
      q₂.unit.factor).den :=
    Exact.div_den_pos
      (Exact.sub_den_pos
        (convert_toBase_den_pos h₁ hv hfqd hoqd hf₁ hf₁d ho₁d)
        ho₂u)
      (Int.ne_of_gt hf₂u)
  have hBden : 0 < ((q.toBase.sub q₂.unit.offset).div
      q₂.unit.factor).den :=
    Exact.div_den_pos
      (Exact.sub_den_pos
        (Quantity.toBase_den_pos hv hfqd hoqd) ho₂u)
      (Int.ne_of_gt hf₂u)
  exact Exact.crossEq_trans
    (Exact.crossEq_trans hchar₂ hmiddle hAden)
    (Exact.crossEq_symm hchar') hBden

/-! ### Parsed-unit corollaries

Positivity hypotheses discharged by the parser:
`parseUnit_factor_positive` and `parseUnit_offset_den_pos`.
The value denominator remains the caller's (magnitudes are
supplied, not parsed, at this layer). -/

theorem convert_toBase_crossEq_of_parsed {q : Quantity}
    {target : ParsedUnit} {q' : Quantity} {expr : String}
    (h : convert q target = some q')
    (ht : parseUnit expr = some target) :
    q'.toBase.crossEq q.toBase :=
  convert_toBase_crossEq h (parseUnit_factor_positive ht).1

theorem convert_roundtrip_of_parsed {q : Quantity}
    {target : ParsedUnit} {q' : Quantity}
    {exprq exprt : String}
    (h : convert q target = some q')
    (hq : parseUnit exprq = some q.unit)
    (ht : parseUnit exprt = some target) :
    ∃ q'', convert q' q.unit = some q''
      ∧ q''.value.crossEq q.value :=
  convert_roundtrip h (parseUnit_factor_positive hq).1
    (parseUnit_factor_positive ht).1

theorem convert_trans_of_parsed {q : Quantity}
    {t₁ t₂ : ParsedUnit} {q₁ q₂ : Quantity}
    {exprq expr₁ expr₂ : String}
    (h₁ : convert q t₁ = some q₁) (h₂ : convert q₁ t₂ = some q₂)
    (hq : parseUnit exprq = some q.unit)
    (ht₁ : parseUnit expr₁ = some t₁)
    (ht₂ : parseUnit expr₂ = some t₂)
    (hv : 0 < q.value.den) :
    ∃ q₂', convert q t₂ = some q₂'
      ∧ q₂.value.crossEq q₂'.value :=
  convert_trans h₁ h₂
    (parseUnit_factor_positive hq).1
    (parseUnit_factor_positive ht₁).1
    (parseUnit_factor_positive ht₂).1
    hv
    (parseUnit_factor_positive hq).2
    (parseUnit_offset_den_pos hq)
    (parseUnit_factor_positive ht₁).2
    (parseUnit_offset_den_pos ht₁)
    (parseUnit_offset_den_pos ht₂)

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

/-- mm[Hg] is pressure with the essence factor (ruling C family). -/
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

set_option maxRecDepth 10000 in
/-- Metric-set recount receipt (2026-12-22): declared
    denominator is `metricCodes` itself — 91 codes, no
    duplicates, every one present in `unitTable`, and prefix
    admission agrees at the printed boundary: `k[IU]` parses
    (metric), `kmin`/`k[in_i]`/`Kim` refuse, `KiBy` parses.
    Against pinned essence v2.3 the set is declared
    independently (license fence); this receipt catches
    internal drift, it does not transcribe the essence
    metric column. -/
theorem metric_set_recount :
    metricCodes.length = 91
    ∧ metricCodes.Nodup
    ∧ metricCodes.all (fun c =>
        unitTable.any (fun u => u.code = c)) = true
    ∧ (parseUnit "k[IU]").isSome = true
    ∧ (parseUnit "kmin").isNone = true
    ∧ (parseUnit "k[in_i]").isNone = true
    ∧ (parseUnit "Kim").isNone = true
    ∧ (parseUnit "KiBy").isSome = true := by
  refine ⟨by decide, by decide, by decide, by decide, by decide,
    by decide, by decide, by decide⟩

/-- Angle decision receipt (2026-12-22): keep the family
    fence, do not carry rad in Measure.Dimension. Angle
    atoms are equivalent-kind, dimensionless in SI, and
    convert only within family (deg/gon exact); rad never
    converts to plain 1 or to deg (no pi in exact rationals),
    and compound angle keeps its family exponent
    (`deg2` family `deg^2`, never `deg-1`). DimVec.rad stays
    0 through `toDimVec` — printed lossy bridge, fence is
    the semantics. Reprice condition: a declared exact-pi
    socket would reopen rad↔deg, never silently. -/
theorem angle_family_fence_decision :
    ((parseUnit "rad").map ParsedUnit.family) = some "rad"
    ∧ ((parseUnit "deg").map ParsedUnit.family) = some "deg"
    ∧ ((parseUnit "deg2").map ParsedUnit.family) = some "deg^2"
    ∧ convertValue ⟨1, 1⟩ "rad" "1" = none
    ∧ convertValue ⟨1, 1⟩ "rad" "deg" = none
    ∧ Exact.crossEq
        ((convertValue ⟨10, 1⟩ "gon" "deg").getD Exact.zero)
        ⟨9, 1⟩ := by
  refine ⟨by decide, by decide, by decide, by decide, by decide,
    by decide⟩

/-! ## Ruling C: mercury family carry both, named (2026-12-27)

Declaration frozen before building (ledger
`docs/MERCURY-FAMILY-C-2026-12-27.md`, constants printed
there before building; single-member step in
`docs/MHG-RULING-C-2026-12-27.md`): for each of the five
named members -- `m[Hg]`, `[in_i'Hg]`, `mm[Hg]`, `[PRU]`,
`[wood'U]` -- conversion returns the essence value; the
exact physical value is carried beside it as a named
annotation, the difference printed per member, never
silently substituted, never dropped. Essence (pinned v2.3,
SHA-256
`950c302aa4c2f5cc9409da6f94130874093b934f67af8bcd2a05f1e8c76d0784`,
table not bundled): `m[Hg]` = 133.3220 kPa = 133322 Pa
exactly; `[in_i'Hg]` = `m[Hg].[in_i]/m`, `[PRU]` =
`mm[Hg].s/ml`, `[wood'U]` = `mm[Hg].min/L`, `mm[Hg]` =
`m[Hg]`/1000, all at essence values. Closure: exactly
these five are defined through mercury in the 313 essence
definition pairs; no sixth dependent exists to treat.
`mm[Hg]` makes no belt3 claim (prefixed form, not an
essence atom); it enters belt3 inside the `[PRU]` /
`[wood'U]` targets. Relative difference is the same for
all five, 77483/26664400000 (approx 2.906e-6), each
definition being linear in the mercury factor. -/

/-- A conversion value with its exact physical counterpart
    carried beside it, named: essence value returned by
    conversion, exact value annotated, difference explicit,
    SI unit of the three values stated. -/
structure CarriedExactValue where
  code : String
  siUnit : String
  essenceValue : Exact
  exactValue : Exact
  difference : Exact
  note : String
deriving Repr

/-- m[Hg]: essence 133322 Pa returned; exact 133322.387415 Pa
    carried beside; difference 0.387415 Pa printed. -/
def mHgCarriedExact : CarriedExactValue :=
  ⟨"m[Hg]", "Pa", ⟨133322, 1⟩, ⟨26664477483, 200000⟩,
   ⟨77483, 200000⟩,
   "conversion returns essence 133.3220 kPa; exact physical value carried beside, difference printed, never silently substituted"⟩

/-- mm[Hg]: essence 133.322 Pa returned; exact
    133.322387415 Pa carried beside; difference
    0.000387415 Pa printed. No belt3 claim: prefixed form. -/
def mmHgCarriedExact : CarriedExactValue :=
  ⟨"mm[Hg]", "Pa", ⟨133322, 1000⟩,
   ⟨133322387415, 1000000000⟩, ⟨77483, 200000000⟩,
   "conversion returns essence m[Hg]/1000 = 133.322 Pa; exact physical value carried beside, difference printed, never silently substituted"⟩

/-- [in_i'Hg]: essence 3386.3788 Pa returned; exact
    3386.388640341 Pa carried beside; difference
    0.009840341 Pa printed. -/
def inHgCarriedExact : CarriedExactValue :=
  ⟨"[in_i'Hg]", "Pa", ⟨8465947, 2500⟩,
   ⟨3386388640341, 1000000000⟩, ⟨9840341, 1000000000⟩,
   "conversion returns essence m[Hg].[in_i]/m = 3386.3788 Pa; exact physical value carried beside, difference printed, never silently substituted"⟩

/-- [PRU]: essence 133322000 Pa.s/m3 returned; exact
    133322387.415 Pa.s/m3 carried beside; difference
    387.415 Pa.s/m3 printed. -/
def pruCarriedExact : CarriedExactValue :=
  ⟨"[PRU]", "Pa.s/m3", ⟨133322000, 1⟩, ⟨26664477483, 200⟩,
   ⟨77483, 200⟩,
   "conversion returns essence mm[Hg].s/ml = 133322000 Pa.s/m3; exact physical value carried beside, difference printed, never silently substituted"⟩

/-- [wood'U]: essence 7999320 Pa.s/m3 returned; exact
    7999343.2449 Pa.s/m3 carried beside; difference
    23.2449 Pa.s/m3 printed. -/
def woodUCarriedExact : CarriedExactValue :=
  ⟨"[wood'U]", "Pa.s/m3", ⟨7999320, 1⟩,
   ⟨79993432449, 10000⟩, ⟨232449, 10000⟩,
   "conversion returns essence mm[Hg].min/L = 7999320 Pa.s/m3; exact physical value carried beside, difference printed, never silently substituted"⟩

/-- The mercury family under ruling C: exactly the five
    named members, no sixth. -/
def mercuryFamilyCarriedExact : List CarriedExactValue :=
  [mHgCarriedExact, inHgCarriedExact, mmHgCarriedExact,
   pruCarriedExact, woodUCarriedExact]

theorem mercury_family_five_named :
    mercuryFamilyCarriedExact.length = 5 ∧
    mercuryFamilyCarriedExact.map CarriedExactValue.code =
      ["m[Hg]", "[in_i'Hg]", "mm[Hg]", "[PRU]", "[wood'U]"] := by
  refine ⟨rfl, rfl⟩

/-- Conversion returns the essence value, in Pa and in kPa. -/
theorem mHg_conversion_returns_essence :
    Exact.crossEq
        ((convertValue ⟨1, 1⟩ "m[Hg]" "Pa").getD Exact.zero)
        ⟨133322, 1⟩ ∧
    Exact.crossEq
        ((convertValue ⟨1, 1⟩ "m[Hg]" "kPa").getD Exact.zero)
        ⟨133322, 1000⟩ := by
  constructor <;> decide

/-- The exact value is carried beside, named, and essence +
    printed difference reconstructs it exactly. -/
theorem mHg_exact_carried_beside :
    mHgCarriedExact.code = "m[Hg]" ∧
    Exact.crossEq mHgCarriedExact.essenceValue ⟨133322, 1⟩ ∧
    Exact.crossEq mHgCarriedExact.exactValue
      ⟨26664477483, 200000⟩ ∧
    Exact.crossEq mHgCarriedExact.difference
      ⟨77483, 200000⟩ ∧
    Exact.crossEq
      (mHgCarriedExact.essenceValue.add
        mHgCarriedExact.difference)
      mHgCarriedExact.exactValue := by
  refine ⟨rfl, by decide, by decide, by decide, by decide⟩

/-- The difference is not dropped and not zero: relative
    difference is exactly 77483/26664400000 (approx 2.906e-6). -/
theorem mHg_difference_printed :
    ¬ Exact.crossEq mHgCarriedExact.difference Exact.zero ∧
    Exact.crossEq
      (mHgCarriedExact.difference.div
        mHgCarriedExact.essenceValue)
      ⟨77483, 26664400000⟩ := by
  constructor <;> decide

/-- mm[Hg] conversion returns the essence value, exactly
    m[Hg]/1000 again under the family ruling. -/
theorem mmHg_conversion_returns_essence :
    Exact.crossEq
        ((convertValue ⟨1, 1⟩ "mm[Hg]" "Pa").getD Exact.zero)
        ⟨133322, 1000⟩ ∧
    Exact.crossEq
        ((convertValue ⟨1, 1⟩ "mm[Hg]" "kPa").getD Exact.zero)
        ⟨133322, 1000000⟩ := by
  constructor <;> decide

theorem mmHg_exact_carried_beside :
    mmHgCarriedExact.code = "mm[Hg]" ∧
    Exact.crossEq mmHgCarriedExact.essenceValue
      ⟨133322, 1000⟩ ∧
    Exact.crossEq mmHgCarriedExact.exactValue
      ⟨133322387415, 1000000000⟩ ∧
    Exact.crossEq mmHgCarriedExact.difference
      ⟨77483, 200000000⟩ ∧
    Exact.crossEq
      (mmHgCarriedExact.essenceValue.add
        mmHgCarriedExact.difference)
      mmHgCarriedExact.exactValue := by
  refine ⟨rfl, by decide, by decide, by decide, by decide⟩

theorem mmHg_difference_printed :
    ¬ Exact.crossEq mmHgCarriedExact.difference Exact.zero ∧
    Exact.crossEq
      (mmHgCarriedExact.difference.div
        mmHgCarriedExact.essenceValue)
      ⟨77483, 26664400000⟩ := by
  constructor <;> decide

/-- [in_i'Hg] conversion returns the essence value, and
    agrees with its essence definition target exactly. -/
theorem inHg_conversion_returns_essence :
    Exact.crossEq
        ((convertValue ⟨1, 1⟩ "[in_i'Hg]" "Pa").getD Exact.zero)
        ⟨8465947, 2500⟩ ∧
    Exact.crossEq
        ((convertValue ⟨1, 1⟩ "[in_i'Hg]"
          "m[Hg].[in_i]/m").getD Exact.zero)
        ⟨1, 1⟩ := by
  constructor <;> decide

theorem inHg_exact_carried_beside :
    inHgCarriedExact.code = "[in_i'Hg]" ∧
    Exact.crossEq inHgCarriedExact.essenceValue
      ⟨8465947, 2500⟩ ∧
    Exact.crossEq inHgCarriedExact.exactValue
      ⟨3386388640341, 1000000000⟩ ∧
    Exact.crossEq inHgCarriedExact.difference
      ⟨9840341, 1000000000⟩ ∧
    Exact.crossEq
      (inHgCarriedExact.essenceValue.add
        inHgCarriedExact.difference)
      inHgCarriedExact.exactValue := by
  refine ⟨rfl, by decide, by decide, by decide, by decide⟩

theorem inHg_difference_printed :
    ¬ Exact.crossEq inHgCarriedExact.difference Exact.zero ∧
    Exact.crossEq
      (inHgCarriedExact.difference.div
        inHgCarriedExact.essenceValue)
      ⟨77483, 26664400000⟩ := by
  constructor <;> decide

/-- [PRU] conversion returns the essence value, and agrees
    with its essence definition target exactly (belt row
    stays PASS). -/
theorem pru_conversion_returns_essence :
    Exact.crossEq
        ((convertValue ⟨1, 1⟩ "[PRU]" "Pa.s/m3").getD
          Exact.zero)
        ⟨133322000, 1⟩ ∧
    Exact.crossEq
        ((convertValue ⟨1, 1⟩ "[PRU]"
          "mm[Hg].s/ml").getD Exact.zero)
        ⟨1, 1⟩ := by
  constructor <;> decide

theorem pru_exact_carried_beside :
    pruCarriedExact.code = "[PRU]" ∧
    Exact.crossEq pruCarriedExact.essenceValue
      ⟨133322000, 1⟩ ∧
    Exact.crossEq pruCarriedExact.exactValue
      ⟨26664477483, 200⟩ ∧
    Exact.crossEq pruCarriedExact.difference
      ⟨77483, 200⟩ ∧
    Exact.crossEq
      (pruCarriedExact.essenceValue.add
        pruCarriedExact.difference)
      pruCarriedExact.exactValue := by
  refine ⟨rfl, by decide, by decide, by decide, by decide⟩

theorem pru_difference_printed :
    ¬ Exact.crossEq pruCarriedExact.difference Exact.zero ∧
    Exact.crossEq
      (pruCarriedExact.difference.div
        pruCarriedExact.essenceValue)
      ⟨77483, 26664400000⟩ := by
  constructor <;> decide

/-- [wood'U] conversion returns the essence value, and
    agrees with its essence definition target exactly
    (belt row stays PASS). -/
theorem woodU_conversion_returns_essence :
    Exact.crossEq
        ((convertValue ⟨1, 1⟩ "[wood'U]" "Pa.s/m3").getD
          Exact.zero)
        ⟨7999320, 1⟩ ∧
    Exact.crossEq
        ((convertValue ⟨1, 1⟩ "[wood'U]"
          "mm[Hg].min/L").getD Exact.zero)
        ⟨1, 1⟩ := by
  constructor <;> decide

theorem woodU_exact_carried_beside :
    woodUCarriedExact.code = "[wood'U]" ∧
    Exact.crossEq woodUCarriedExact.essenceValue
      ⟨7999320, 1⟩ ∧
    Exact.crossEq woodUCarriedExact.exactValue
      ⟨79993432449, 10000⟩ ∧
    Exact.crossEq woodUCarriedExact.difference
      ⟨232449, 10000⟩ ∧
    Exact.crossEq
      (woodUCarriedExact.essenceValue.add
        woodUCarriedExact.difference)
      woodUCarriedExact.exactValue := by
  refine ⟨rfl, by decide, by decide, by decide, by decide⟩

theorem woodU_difference_printed :
    ¬ Exact.crossEq woodUCarriedExact.difference Exact.zero ∧
    Exact.crossEq
      (woodUCarriedExact.difference.div
        woodUCarriedExact.essenceValue)
      ⟨77483, 26664400000⟩ := by
  constructor <;> decide

end Steward.Measure
