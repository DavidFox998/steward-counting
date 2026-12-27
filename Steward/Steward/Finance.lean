/-
  Steward.Finance — ISO 4217 currency grains, exact minor-unit
  arithmetic, declared rounding/allocation, FX and interest only
  through caller-declared sockets.

  Roadmap Step 4 (2026-12-27, Tranche 3), post-v0.2.0 and
  unminted: this module is not covered by the v0.2.0 DOI
  (10.5281/zenodo.25501297) until a later version is minted on
  David's word. Measured, never relabelled Proved. No financial
  advice is given or implied anywhere below; this is arithmetic
  with declared grains.

  Declared grains, stated before any verdict:

  * A currency code is a grain, locked exactly like {beats}:
    `Money .usd` and `Money .eur` are different types and do
    not add. There is no constructor, coercion, or conversion
    between currencies in the typed layer; the runtime layer
    (`DynMoney`) refuses cross-currency addition with `none`,
    printed, never repaired. The only way across currencies is
    a caller-declared FX socket (below).
  * The currency table is a DECLARED SUBSET of ISO 4217 —
    twelve codes: USD EUR GBP JPY CHF CAD AUD CNY INR BRL ZAR
    KWD — with their minor-unit exponents (USD/EUR/... = 2,
    JPY = 0, KWD = 3). No completeness claim is made: a code
    outside the subset parses to `none`, and adding a code is
    a declared table change, not a silent extension. The
    exponent is part of the grain: a yen amount has no minor
    subdivision here, a dinar amount divides into thousandths.
  * Amounts are exact rationals (`Measure.Exact`) in MAJOR
    units. Minor-unit exactness is a decidable property
    (`isMinorExact`), never assumed: 1.005 USD is a perfectly
    good exact amount that is not a whole number of cents, and
    rounding it requires a declared mode. Rounding modes are
    declared values carried in receipts — half-even,
    half-away-from-zero, truncate (toward zero), floor, ceil —
    never a silent default.
  * Allocation splits a minor-unit floor equally and PRINTS
    the remainder: shares plus remainder reconstruct the
    original amount exactly (proved, `allocateEqual_sum`), so
    no fraction of a minor unit is ever dropped silently.
  * FX is socket-only. A rate exists here only as a caller
    declaration carrying declarer, canonical pin, and as-of
    date text; no rate table is bundled, no rate is fetched,
    and the truth of a rate is the declarer's, pinned, never
    claimed. The inverse socket is derived exactly (rate
    reciprocal, same declarer/pin/date — a derivation, not a
    new market claim). A triangle composes only when the
    caller declares the composition with its own
    declarer/pin/date; a composed rate and a separately
    declared direct rate may disagree, both print, and NO
    arbitrage claim is made in either direction.
  * Interest is exact rational arithmetic over a declared
    rate and period count. Day-count is a socket: the caller
    declares the convention name and the numerator/denominator
    day counts with declarer and pin; this module does not
    claim any convention (Act/360, Act/365F, 30/360, ...) is
    correct for any instrument, and computes no calendar.
    Percent and basis points are exact: 1 bp = 1/10000.

  House discipline: declaration before counting; failures
  printed; no axiom, no sorry, no `:= True`, no
  native_decide. The kernel decides.
-/
import Steward.Measure
import Steward.ReceiptJson

namespace Steward.Finance

open Steward.Measure (Exact)

/-! ## Currency grains: a declared ISO 4217 subset -/

/-- The twelve declared currency grains. A code outside this
    subset is not a currency here until the table is extended
    by declaration. -/
inductive Currency where
  | usd | eur | gbp | jpy | chf | cad
  | aud | cny | inr | brl | zar | kwd
deriving DecidableEq, Repr

/-- ISO 4217 alphabetic code, exact spelling. -/
def Currency.code : Currency → String
  | .usd => "USD" | .eur => "EUR" | .gbp => "GBP"
  | .jpy => "JPY" | .chf => "CHF" | .cad => "CAD"
  | .aud => "AUD" | .cny => "CNY" | .inr => "INR"
  | .brl => "BRL" | .zar => "ZAR" | .kwd => "KWD"

/-- Minor-unit exponent of the declared subset: one major unit
    is `10 ^ minorExponent` minor units. JPY = 0 (no minor
    subdivision), KWD = 3 (thousandths), the rest = 2. -/
def Currency.minorExponent : Currency → Nat
  | .jpy => 0
  | .kwd => 3
  | _ => 2

/-- Minor units per major unit, exact. -/
def Currency.minorPerMajor (c : Currency) : Nat :=
  10 ^ c.minorExponent

theorem minorPerMajor_pos (c : Currency) :
    0 < c.minorPerMajor := by
  cases c <;> decide

/-- The declared subset, as a list. Its length is the subset
    size; ISO 4217 as a whole is larger and is not claimed. -/
def declaredCurrencies : List Currency :=
  [.usd, .eur, .gbp, .jpy, .chf, .cad,
   .aud, .cny, .inr, .brl, .zar, .kwd]

/-- Parse an exact ISO spelling. Lowercase, padded, or
    out-of-subset codes refuse as `none`, never repaired. -/
def parseCurrency : String → Option Currency
  | "USD" => some .usd | "EUR" => some .eur
  | "GBP" => some .gbp | "JPY" => some .jpy
  | "CHF" => some .chf | "CAD" => some .cad
  | "AUD" => some .aud | "CNY" => some .cny
  | "INR" => some .inr | "BRL" => some .brl
  | "ZAR" => some .zar | "KWD" => some .kwd
  | _ => none

theorem currency_subset_declared :
    declaredCurrencies.length = 12 ∧
    (declaredCurrencies.map Currency.code).Nodup ∧
    declaredCurrencies.all
      (fun c => parseCurrency c.code == some c) = true ∧
    Currency.usd.minorExponent = 2 ∧
    Currency.eur.minorExponent = 2 ∧
    Currency.jpy.minorExponent = 0 ∧
    Currency.kwd.minorExponent = 3 ∧
    Currency.jpy.minorPerMajor = 1 ∧
    Currency.usd.minorPerMajor = 100 ∧
    Currency.kwd.minorPerMajor = 1000 ∧
    parseCurrency "ZZZ" = none ∧
    parseCurrency "usd" = none ∧
    parseCurrency " USD" = none := by
  refine ⟨by decide, by decide, by decide, rfl, rfl, rfl, rfl,
    rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Unify with `Steward.Core.Grain`: the code is the grain;
    every other currency, and plain numbers, are excluded. -/
def Currency.toGrain (c : Currency) : Steward.Grain :=
  ⟨c.code,
   "amount in " ++ c.code ++
     " major units, minor exponent declared in table",
   "every other currency code; plain dimensionless numbers; " ++
     "any exchange rate"⟩

/-! ## Typed money: same currency only, by typing -/

/-- An exact amount in major units of one declared currency.
    The currency is in the type, so cross-currency addition
    does not elaborate. -/
structure Money (c : Currency) where
  amount : Exact
deriving DecidableEq, Repr

def Money.zero {c : Currency} : Money c := ⟨Exact.zero⟩

/-- Addition is same-currency only, by typing. -/
def Money.add {c : Currency} (a b : Money c) : Money c :=
  ⟨a.amount.add b.amount⟩

/-- Subtraction is same-currency only, by typing. -/
def Money.sub {c : Currency} (a b : Money c) : Money c :=
  ⟨a.amount.sub b.amount⟩

def Money.neg {c : Currency} (a : Money c) : Money c :=
  ⟨a.amount.neg⟩

/-- Scalar multiplication by an exact rational. The scalar is
    dimensionless and declared by the caller; the currency
    grain is unchanged. There is no money-times-money. -/
def Money.scalarMul {c : Currency} (a : Money c)
    (s : Exact) : Money c :=
  ⟨a.amount.mul s⟩

/-- Money built from a whole number of minor units. -/
def Money.ofMinor (c : Currency) (n : Int) : Money c :=
  ⟨⟨n, c.minorPerMajor⟩⟩

theorem money_add_comm {c : Currency} (a b : Money c) :
    (a.add b).amount.crossEq (b.add a).amount :=
  Exact.add_comm_cross a.amount b.amount

theorem money_add_assoc {c : Currency} (a b d : Money c) :
    ((a.add b).add d).amount.crossEq (a.add (b.add d)).amount :=
  Exact.add_assoc_cross a.amount b.amount d.amount

theorem money_add_zero {c : Currency} (a : Money c) :
    (a.add Money.zero).amount.crossEq a.amount :=
  Steward.Measure.exact_add_zero_cross a.amount

theorem money_sub_self {c : Currency} (a : Money c) :
    (a.sub a).amount.crossEq Exact.zero :=
  Exact.sub_self_cross a.amount

theorem money_scalarMul_one {c : Currency} (a : Money c) :
    (a.scalarMul Exact.one).amount.crossEq a.amount :=
  Steward.Measure.exact_mul_one_cross a.amount

theorem money_scalarMul_assoc {c : Currency} (a : Money c)
    (s t : Exact) :
    ((a.scalarMul s).scalarMul t).amount.crossEq
      (a.scalarMul (s.mul t)).amount :=
  Exact.mul_assoc_cross a.amount s t

theorem money_examples :
    ((⟨⟨105, 100⟩⟩ : Money .usd).add ⟨⟨250, 100⟩⟩).amount.crossEq
        ⟨355, 100⟩ ∧
    ((⟨⟨105, 100⟩⟩ : Money .usd).sub ⟨⟨250, 100⟩⟩).amount.crossEq
        ⟨-145, 100⟩ ∧
    ((⟨⟨1000, 1⟩⟩ : Money .jpy).scalarMul ⟨1, 8⟩).amount.crossEq
        ⟨125, 1⟩ ∧
    (Money.ofMinor .usd 105).amount.crossEq ⟨105, 100⟩ ∧
    (Money.ofMinor .jpy 500).amount.crossEq ⟨500, 1⟩ ∧
    (Money.ofMinor .kwd 1234).amount.crossEq ⟨1234, 1000⟩ := by
  refine ⟨by decide, by decide, by decide, by decide, by decide,
    by decide⟩

/-! ## Runtime money: cross-currency refused, printed

Where the currency arrives at runtime (a parsed code, a JSON
field), the grain travels as data and the check is explicit:
mismatched currencies are `none`, never converted, never
summed under one of the two codes. -/

/-- Money with its currency as runtime data. -/
structure DynMoney where
  currency : Currency
  amount : Exact
deriving DecidableEq, Repr

def DynMoney.add (a b : DynMoney) : Option DynMoney :=
  if a.currency = b.currency then
    some ⟨a.currency, a.amount.add b.amount⟩
  else none

def DynMoney.sub (a b : DynMoney) : Option DynMoney :=
  if a.currency = b.currency then
    some ⟨a.currency, a.amount.sub b.amount⟩
  else none

theorem dyn_add_cross_currency_none {a b : DynMoney}
    (h : a.currency ≠ b.currency) : a.add b = none := by
  unfold DynMoney.add
  rw [if_neg h]

theorem dyn_sub_cross_currency_none {a b : DynMoney}
    (h : a.currency ≠ b.currency) : a.sub b = none := by
  unfold DynMoney.sub
  rw [if_neg h]

theorem dyn_add_same_currency {a b : DynMoney}
    (h : a.currency = b.currency) :
    a.add b = some ⟨a.currency, a.amount.add b.amount⟩ := by
  unfold DynMoney.add
  rw [if_pos h]

/-- The exit proof, first half: USD + EUR refuses at runtime,
    exactly as it refuses to elaborate in the typed layer. -/
theorem cross_currency_refused_example :
    DynMoney.add ⟨.usd, ⟨100, 1⟩⟩ ⟨.eur, ⟨100, 1⟩⟩ = none ∧
    DynMoney.sub ⟨.usd, ⟨100, 1⟩⟩ ⟨.jpy, ⟨100, 1⟩⟩ = none ∧
    (DynMoney.add ⟨.usd, ⟨100, 1⟩⟩ ⟨.usd, ⟨50, 1⟩⟩).isSome
      = true := by
  refine ⟨by decide, by decide, by decide⟩

/-! ## Minor units and declared rounding

Rounding is a declared mode, carried as data into receipts.
`roundQuotient` rounds the exact rational `n / d` (d > 0) to
an integer under the mode; `roundToMinor` applies it at the
currency's minor grain. A zero denominator is degenerate
(`Exact` with den 0 is outside the positive-denominator
regime); it rounds to 0 here and no law below claims it. -/

/-- Declared rounding modes. Half-even and half-away differ
    only at exact halves; truncate is toward zero, floor
    toward −∞, ceil toward +∞. The mode is always named. -/
inductive RoundingMode where
  | halfEven
  | halfAwayFromZero
  | truncate
  | floor
  | ceil
deriving DecidableEq, Repr

def RoundingMode.name : RoundingMode → String
  | .halfEven => "half-even"
  | .halfAwayFromZero => "half-away-from-zero"
  | .truncate => "truncate-toward-zero"
  | .floor => "floor"
  | .ceil => "ceil"

/-- Round exact `n / d` to an integer under a declared mode.
    `q = n / d` is floor division and `r = n % d ∈ [0, d)`,
    so every mode is stated off the same floor. -/
def roundQuotient (mode : RoundingMode) (n : Int) (d : Nat) :
    Int :=
  if d = 0 then 0
  else
    let q := n / (d : Int)
    let r := n % (d : Int)
    match mode with
    | .floor => q
    | .ceil => if r = 0 then q else q + 1
    | .truncate => if n ≥ 0 ∨ r = 0 then q else q + 1
    | .halfAwayFromZero =>
        if 2 * r < (d : Int) then q
        else if 2 * r > (d : Int) then q + 1
        else if n ≥ 0 then q + 1 else q
    | .halfEven =>
        if 2 * r < (d : Int) then q
        else if 2 * r > (d : Int) then q + 1
        else if q % 2 = 0 then q else q + 1

/-- The rounded minor-unit count of an amount, under a
    declared mode. -/
def Money.roundedMinor {c : Currency} (mode : RoundingMode)
    (m : Money c) : Int :=
  roundQuotient mode (m.amount.num * (c.minorPerMajor : Int))
    m.amount.den

/-- Round to the minor grain under a declared mode. The mode
    is an argument, never a default. -/
def Money.roundToMinor {c : Currency} (mode : RoundingMode)
    (m : Money c) : Money c :=
  Money.ofMinor c (m.roundedMinor mode)

/-- Is the amount already a whole number of minor units?
    Decided exactly; 1.005 USD is not, 1.05 USD is. -/
def Money.isMinorExact {c : Currency} (m : Money c) : Bool :=
  m.amount.den != 0 &&
    (m.amount.num * (c.minorPerMajor : Int)) %
      (m.amount.den : Int) == 0

/-- A rounding receipt names the mode, the grain, and both
    amounts. The mode travels; it is never dropped. -/
structure RoundingReceipt where
  label : Steward.ClaimLabel := .measured
  currencyCode : String
  minorExponent : Nat
  mode : String
  before : Exact
  after : Exact
deriving DecidableEq, Repr

def Money.roundWithReceipt {c : Currency}
    (mode : RoundingMode) (m : Money c) :
    Money c × RoundingReceipt :=
  let r := m.roundToMinor mode
  (r, { currencyCode := c.code, minorExponent := c.minorExponent,
        mode := mode.name, before := m.amount, after := r.amount })

theorem roundQuotient_exact (mode : RoundingMode)
    (k : Int) {s : Nat} (hs : 0 < s) :
    roundQuotient mode (k * (s : Int)) s = k := by
  unfold roundQuotient
  rw [if_neg (Nat.pos_iff_ne_zero.mp hs)]
  have hdiv : k * (s : Int) / (s : Int) = k :=
    Int.mul_ediv_cancel k (Int.ofNat_ne_zero.mpr
      (Nat.pos_iff_ne_zero.mp hs))
  have hmod : k * (s : Int) % (s : Int) = 0 := by
    rw [Int.mul_comm]
    exact Int.mul_emod_right (s : Int) k
  have hs' : (0 : Int) < (s : Int) := Int.ofNat_pos.mpr hs
  cases mode <;> simp [hdiv, hmod, hs',
    Nat.pos_iff_ne_zero.mp hs]

/-- Rounding is idempotent, every mode, every currency: a
    minor-exact amount is a fixed point of its own rounding. -/
theorem rounding_idempotent {c : Currency}
    (mode : RoundingMode) (m : Money c) :
    (m.roundToMinor mode).roundToMinor mode
      = m.roundToMinor mode := by
  unfold Money.roundToMinor Money.roundedMinor Money.ofMinor
  simp only []
  rw [roundQuotient_exact mode _ (minorPerMajor_pos c)]

/-- A rounded amount is minor-exact, decided in-kernel. -/
theorem rounding_isMinorExact {c : Currency}
    (mode : RoundingMode) (m : Money c) :
    (m.roundToMinor mode).isMinorExact = true := by
  unfold Money.roundToMinor Money.ofMinor Money.isMinorExact
  simp [Int.mul_emod_right,
    Nat.pos_iff_ne_zero.mp (minorPerMajor_pos c)]

theorem rounding_examples :
    -- 1.005 USD: half-even to 100 cents, half-away to 101.
    (⟨⟨201, 200⟩⟩ : Money .usd).roundedMinor .halfEven = 100 ∧
    (⟨⟨201, 200⟩⟩ : Money .usd).roundedMinor .halfAwayFromZero
      = 101 ∧
    -- 1.015 USD: 101.5 cents, half-even to 102 (even).
    (⟨⟨203, 200⟩⟩ : Money .usd).roundedMinor .halfEven = 102 ∧
    -- JPY has no minor unit: 122.5 -> 122, 123.5 -> 124.
    (⟨⟨245, 2⟩⟩ : Money .jpy).roundedMinor .halfEven = 122 ∧
    (⟨⟨247, 2⟩⟩ : Money .jpy).roundedMinor .halfEven = 124 ∧
    -- KWD thousandths: 1.2345 -> 1234 fils half-even.
    (⟨⟨2469, 2000⟩⟩ : Money .kwd).roundedMinor .halfEven
      = 1234 ∧
    -- Negative amounts: modes genuinely differ.
    (⟨⟨-1231, 1000⟩⟩ : Money .usd).roundedMinor .floor = -124 ∧
    (⟨⟨-1231, 1000⟩⟩ : Money .usd).roundedMinor .truncate
      = -123 ∧
    (⟨⟨-1231, 1000⟩⟩ : Money .usd).roundedMinor .ceil = -123 ∧
    (⟨⟨-201, 200⟩⟩ : Money .usd).roundedMinor .halfEven
      = -100 ∧
    (⟨⟨-201, 200⟩⟩ : Money .usd).roundedMinor .halfAwayFromZero
      = -101 ∧
    -- Minor exactness decided, not assumed.
    (⟨⟨201, 200⟩⟩ : Money .usd).isMinorExact = false ∧
    (⟨⟨105, 100⟩⟩ : Money .usd).isMinorExact = true ∧
    (⟨⟨500, 1⟩⟩ : Money .jpy).isMinorExact = true ∧
    -- The receipt names its mode.
    ((⟨⟨201, 200⟩⟩ : Money .usd).roundWithReceipt
      .halfEven).2.mode = "half-even" := by
  refine ⟨by decide, by decide, by decide, by decide, by decide,
    by decide, by decide, by decide, by decide, by decide,
    by decide, by decide, by decide, by decide, rfl⟩

/-- Bound example: half-even rounding of 1.005 USD moves the
    amount by exactly half a minor unit (1/200), no more;
    the printed difference is the bound, attained. -/
theorem rounding_bound_example :
    ((⟨⟨201, 200⟩⟩ : Money .usd).amount.sub
      ((⟨⟨201, 200⟩⟩ : Money .usd).roundToMinor
        .halfEven).amount).crossEq ⟨1, 200⟩ ∧
    Exact.le ⟨1, 200⟩ ⟨1, 200⟩ = true := by
  refine ⟨by decide, by decide⟩

/-! ## Allocation: equal split, remainder printed

`allocateEqual` floors to the minor grain, splits that whole
minor count as evenly as integers allow (the first `r` shares
carry one extra minor unit), and prints the sub-minor
remainder as its own amount. Shares plus remainder equal the
original exactly — proved below, not asserted. Splitting
into zero shares refuses as `none`. -/

/-- `shareMinors q r n`: `n` shares, the first `r` of them
    `q + 1`, the rest `q`. -/
def shareMinors : Int → Nat → Nat → List Int
  | _, _, 0 => []
  | q, 0, n + 1 => q :: shareMinors q 0 n
  | q, r + 1, n + 1 => (q + 1) :: shareMinors q r n

def sumInts : List Int → Int
  | [] => 0
  | x :: xs => x + sumInts xs

theorem shareMinors_length (q : Int) (r n : Nat) :
    (shareMinors q r n).length = n := by
  induction n generalizing r with
  | zero => simp [shareMinors]
  | succ n ih =>
    cases r with
    | zero => simp [shareMinors, ih]
    | succ r => simp [shareMinors, ih]

theorem shareMinors_sum (q : Int) (r n : Nat) :
    sumInts (shareMinors q r n)
      = (n : Int) * q + ((min r n : Nat) : Int) := by
  induction n generalizing r with
  | zero => simp [shareMinors, sumInts]
  | succ n ih =>
    have hcast : (((n + 1 : Nat)) : Int) = (n : Int) + 1 := by
      simp
    cases r with
    | zero =>
      simp [shareMinors, sumInts, ih, hcast, Int.add_mul,
        Int.one_mul]
      omega
    | succ r =>
      simp [shareMinors, sumInts, ih, hcast, Int.add_mul,
        Int.one_mul]
      omega

/-- An allocation: the shares, and the remainder that did not
    divide — printed, never dropped. -/
structure Allocation (c : Currency) where
  shares : List (Money c)
  remainder : Money c
deriving DecidableEq, Repr

/-- Split into `n` equal minor-unit shares. The sub-minor
    fraction of the original is the printed remainder. -/
def allocateEqual {c : Currency} (m : Money c) :
    Nat → Option (Allocation c)
  | 0 => none
  | n + 1 =>
    let base := m.roundedMinor .floor
    let q := base / ((n + 1 : Nat) : Int)
    let r := (base % ((n + 1 : Nat) : Int)).toNat
    some { shares := (shareMinors q r (n + 1)).map
             (Money.ofMinor c),
           remainder := m.sub (Money.ofMinor c base) }

def sumAmounts {c : Currency} : List (Money c) → Exact
  | [] => Exact.zero
  | x :: xs => x.amount.add (sumAmounts xs)

theorem sumAmounts_map_ofMinor (c : Currency) (l : List Int) :
    (sumAmounts (l.map (Money.ofMinor c))).crossEq
      ⟨sumInts l, c.minorPerMajor⟩ := by
  induction l with
  | nil =>
    simp [sumAmounts, sumInts, Exact.crossEq, Exact.zero]
  | cons x xs ih =>
    simp only [List.map_cons, sumAmounts, sumInts]
    have hstep :
        ((Money.ofMinor c x).amount.add
          ⟨sumInts xs, c.minorPerMajor⟩).crossEq
          ⟨x + sumInts xs, c.minorPerMajor⟩ := by
      unfold Money.ofMinor Exact.crossEq Exact.add
      simp only [Int.ofNat_mul, Int.mul_add, Int.add_mul,
        Int.mul_assoc, Int.mul_left_comm, Int.mul_comm,
        Int.add_assoc, Int.add_left_comm, Int.add_comm]
      try omega
    exact Exact.crossEq_trans
      (Exact.crossEq_add (Exact.crossEq_refl _) ih) hstep
      (by
        show 0 < ((Money.ofMinor c x).amount.add
          ⟨sumInts xs, c.minorPerMajor⟩).den
        unfold Money.ofMinor Exact.add
        exact Nat.mul_pos (minorPerMajor_pos c)
          (minorPerMajor_pos c))

/-- The split-sum law: shares plus printed remainder
    reconstruct the original amount exactly (positive-
    denominator regime, which every parsed amount is in). -/
theorem allocateEqual_sum {c : Currency} (m : Money c)
    {n : Nat} (hn : 0 < n) (hden : 0 < m.amount.den)
    {alloc : Allocation c}
    (h : allocateEqual m n = some alloc) :
    ((sumAmounts alloc.shares).add alloc.remainder.amount).crossEq
      m.amount := by
  obtain ⟨n, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
  simp only [allocateEqual, Option.some.injEq] at h
  subst h
  simp only []
  generalize _hbase : m.roundedMinor .floor = base
  generalize hq : base / (((n + 1 : Nat)) : Int) = q
  generalize hr : (base % (((n + 1 : Nat)) : Int)).toNat = r
  have hn1 : (0 : Int) < ((n + 1 : Nat) : Int) := by
    exact Int.ofNat_pos.mpr (Nat.succ_pos n)
  have hrlt : r < n + 1 := by
    have h1 : base % (((n + 1 : Nat)) : Int)
        < (((n + 1 : Nat)) : Int) :=
      Int.emod_lt_of_pos base hn1
    have h2 : 0 ≤ base % (((n + 1 : Nat)) : Int) :=
      Int.emod_nonneg base (Int.ne_of_gt hn1)
    rw [← hr]
    have hcast : (((base % (((n + 1 : Nat)) : Int)).toNat : Nat)
        : Int) = base % (((n + 1 : Nat)) : Int) :=
      Int.toNat_of_nonneg h2
    omega
  have hsum : sumInts (shareMinors q r (n + 1)) = base := by
    have hmin : min r (n + 1) = r := by omega
    rw [shareMinors_sum, hmin]
    have hdecomp := Int.ediv_add_emod base (((n + 1 : Nat)) : Int)
    have h2 : 0 ≤ base % (((n + 1 : Nat)) : Int) :=
      Int.emod_nonneg base (Int.ne_of_gt hn1)
    have hcast : ((r : Nat) : Int)
        = base % (((n + 1 : Nat)) : Int) := by
      rw [← hr]
      exact Int.toNat_of_nonneg h2
    rw [hcast, ← hq]
    omega
  have hshares : (sumAmounts
        ((shareMinors q r (n + 1)).map (Money.ofMinor c))).crossEq
      (Money.ofMinor c base).amount := by
    have := sumAmounts_map_ofMinor c (shareMinors q r (n + 1))
    rw [hsum] at this
    exact this
  have hrem : (m.sub (Money.ofMinor c base)).amount
      = m.amount.sub (Money.ofMinor c base).amount := rfl
  rw [hrem]
  have htotal :
      ((Money.ofMinor c base).amount.add
        (m.amount.sub (Money.ofMinor c base).amount)).crossEq
        m.amount := by
    have hcomm := Exact.add_comm_cross (Money.ofMinor c base).amount
      (m.amount.sub (Money.ofMinor c base).amount)
    have hcancel := Exact.sub_add_cancel_cross m.amount
      (Money.ofMinor c base).amount
    exact Exact.crossEq_trans hcomm hcancel (by
      simp [Exact.sub, Exact.add, Exact.neg, Money.ofMinor,
        minorPerMajor_pos c, hden,
        Nat.mul_pos hden (minorPerMajor_pos c)])
  exact Exact.crossEq_trans
    (Exact.crossEq_add hshares (Exact.crossEq_refl _)) htotal
    (by
      simp only [Exact.add, Exact.sub, Exact.neg, Money.ofMinor]
      exact Nat.mul_pos (minorPerMajor_pos c)
        (Nat.mul_pos hden (minorPerMajor_pos c)))

theorem allocateEqual_length {c : Currency} (m : Money c)
    {n : Nat} (hn : 0 < n) {alloc : Allocation c}
    (h : allocateEqual m n = some alloc) :
    alloc.shares.length = n := by
  obtain ⟨n, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
  simp only [allocateEqual, Option.some.injEq] at h
  subst h
  simp [shareMinors_length]

theorem allocation_examples :
    allocateEqual (⟨⟨0, 1⟩⟩ : Money .usd) 0 = none ∧
    -- 10.00 USD into 3: 334 + 333 + 333 cents, remainder 0.
    (allocateEqual (⟨⟨1000, 100⟩⟩ : Money .usd) 3).map
        (fun a => a.shares.map (fun s => s.roundedMinor .floor))
      = some [334, 333, 333] ∧
    (allocateEqual (⟨⟨1000, 100⟩⟩ : Money .usd) 3).map
        (fun a => decide (a.remainder.amount.crossEq ⟨0, 1⟩))
      = some true ∧
    -- 10.005 USD into 2: 500 + 500 cents, remainder 1/200
    -- printed, not dropped.
    (allocateEqual (⟨⟨2001, 200⟩⟩ : Money .usd) 2).map
        (fun a => a.shares.map (fun s => s.roundedMinor .floor))
      = some [500, 500] ∧
    (allocateEqual (⟨⟨2001, 200⟩⟩ : Money .usd) 2).map
        (fun a => decide (a.remainder.amount.crossEq ⟨1, 200⟩))
      = some true := by
  refine ⟨rfl, by decide, by decide, by decide, by decide⟩

/-! ## FX: caller-declared socket only, no table bundled -/

/-- A declaration is text, not whitespace: a declarer of
    `" "` names nobody. Char-list check so examples decide. -/
def declaredText (t : String) : Bool :=
  t.toList.any (fun ch =>
    ch != ' ' && ch != '\t' && ch != '\n' && ch != '\r')

/-- Caller-declared FX socket: `rate` is units of
    `toCurrency` per one unit of `fromCurrency`, as declared
    by `declarer` at `asOf`, pinned by `pin`. Steward verifies
    completeness and exact arithmetic; the truth of the rate
    is the declarer's. No rate table exists in this package. -/
structure FxSocket where
  fromCurrency : Currency
  toCurrency : Currency
  rate : Exact
  declarer : String
  pin : String
  asOf : String
deriving DecidableEq, Repr

def FxSocket.complete (s : FxSocket) : Bool :=
  s.fromCurrency != s.toCurrency &&
  0 < s.rate.num && 0 < s.rate.den &&
  Steward.ReceiptJson.canonicalSourcePin s.pin &&
  declaredText s.declarer && declaredText s.asOf

/-- Convert through a declared socket, or refuse. An
    incomplete socket (same currency, non-positive rate,
    missing declarer/pin/date) converts nothing. -/
def convertFx (s : FxSocket) (m : Money s.fromCurrency) :
    Option (Money s.toCurrency) :=
  if s.complete then some ⟨m.amount.mul s.rate⟩ else none

/-- Runtime form: the money's currency must match the
    socket's declared source, or refusal. -/
def convertFxDyn (s : FxSocket) (m : DynMoney) :
    Option DynMoney :=
  if s.complete && m.currency = s.fromCurrency then
    some ⟨s.toCurrency, m.amount.mul s.rate⟩
  else none

/-- The inverse socket, derived exactly: reciprocal rate,
    same declarer, pin, and date. A derivation from the
    caller's declaration, not a new market claim. -/
def FxSocket.inverse (s : FxSocket) : FxSocket :=
  { fromCurrency := s.toCurrency, toCurrency := s.fromCurrency,
    rate := s.rate.inv, declarer := s.declarer, pin := s.pin,
    asOf := s.asOf }

theorem fx_inverse_complete {s : FxSocket}
    (h : s.complete = true) : s.inverse.complete = true := by
  unfold FxSocket.complete at h ⊢
  simp only [Bool.and_eq_true, bne_iff_ne, decide_eq_true_eq] at h ⊢
  obtain ⟨⟨⟨⟨⟨hne, hnum⟩, hden⟩, hpin⟩, hdec⟩, hasof⟩ := h
  have hinv := Exact.inv_pos hnum hden
  exact ⟨⟨⟨⟨⟨fun hh => hne hh.symm, hinv.1⟩, hinv.2⟩, hpin⟩,
    hdec⟩, hasof⟩

/-- FX inverse roundtrip: through a complete socket and its
    derived inverse, the amount returns exactly (crossEq),
    for a nonzero — here positive, by completeness — rate. -/
theorem fx_inverse_roundtrip {s : FxSocket}
    (h : s.complete = true) (m : Money s.fromCurrency)
    (hden : 0 < m.amount.den) :
    ((m.amount.mul s.rate).mul s.inverse.rate).crossEq
      m.amount := by
  unfold FxSocket.complete at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨⟨_, hnum⟩, hrden⟩, _⟩, _⟩, _⟩ := h
  have hinvden : 0 < s.inverse.rate.den := (Exact.inv_pos hnum
    hrden).2
  have step1 := Exact.mul_assoc_cross m.amount s.rate
    s.inverse.rate
  have step2 : (m.amount.mul (s.rate.mul s.inverse.rate)).crossEq
      (m.amount.mul Exact.one) :=
    Exact.crossEq_mul (Exact.crossEq_refl _)
      (Exact.mul_inv_cancel_cross hnum)
  have step3 := Steward.Measure.exact_mul_one_cross m.amount
  exact Exact.crossEq_trans
    (Exact.crossEq_trans step1 step2 (by
      simp [Exact.mul, Nat.mul_pos hden
        (Nat.mul_pos hrden hinvden)]))
    step3 (by simp [Exact.mul, Exact.one, hden])

/-- Compose two sockets into a triangle leg — only as a
    fresh caller declaration with its own declarer, pin, and
    date. Mismatched middle currencies, a closed loop, or an
    incomplete leg refuse as `none`. Composition asserts
    nothing about any separately declared direct rate: no
    arbitrage claim is made. -/
def composeFx (declarer pin asOf : String)
    (s₁ s₂ : FxSocket) : Option FxSocket :=
  if s₁.complete && s₂.complete &&
      s₁.toCurrency = s₂.fromCurrency &&
      s₁.fromCurrency != s₂.toCurrency &&
      Steward.ReceiptJson.canonicalSourcePin pin &&
      declaredText declarer && declaredText asOf then
    some { fromCurrency := s₁.fromCurrency,
           toCurrency := s₂.toCurrency,
           rate := s₁.rate.mul s₂.rate,
           declarer := declarer, pin := pin, asOf := asOf }
  else none

theorem fx_compose_rate {declarer pin asOf : String}
    {s₁ s₂ s : FxSocket}
    (h : composeFx declarer pin asOf s₁ s₂ = some s) :
    s.rate = s₁.rate.mul s₂.rate ∧
    s.fromCurrency = s₁.fromCurrency ∧
    s.toCurrency = s₂.toCurrency := by
  unfold composeFx at h
  split at h
  · simp only [Option.some.injEq] at h
    subst h
    exact ⟨rfl, rfl, rfl⟩
  · simp at h

/-- Sequential conversion equals composed-rate conversion,
    exactly: the triangle arithmetic is associativity, and
    nothing more is claimed. -/
theorem fx_triangle_amount (a r₁ r₂ : Exact) :
    ((a.mul r₁).mul r₂).crossEq (a.mul (r₁.mul r₂)) :=
  Exact.mul_assoc_cross a r₁ r₂

private def fixturePin : String :=
  "sha256:0000000000000000000000000000000000000000000000000000000000000000"

/-- Synthetic fixture socket, labelled synthetic: the rate is
    invented for arithmetic verification, not a market rate,
    and no real conversion is claimed. -/
def syntheticUsdEurSocket : FxSocket where
  fromCurrency := .usd
  toCurrency := .eur
  rate := ⟨92, 100⟩
  declarer := "synthetic fixture, not a market rate"
  pin := fixturePin
  asOf := "2026-12-27"

def syntheticEurGbpSocket : FxSocket where
  fromCurrency := .eur
  toCurrency := .gbp
  rate := ⟨85, 100⟩
  declarer := "synthetic fixture, not a market rate"
  pin := fixturePin
  asOf := "2026-12-27"

/-- A separately declared direct USD→GBP fixture whose rate
    deliberately disagrees with the composed triangle
    (0.92 × 0.85 = 0.782 ≠ 0.79). Both print; neither is
    corrected; no arbitrage claim follows. -/
def syntheticUsdGbpSocket : FxSocket where
  fromCurrency := .usd
  toCurrency := .gbp
  rate := ⟨79, 100⟩
  declarer := "synthetic fixture, not a market rate"
  pin := fixturePin
  asOf := "2026-12-27"

theorem fx_examples :
    syntheticUsdEurSocket.complete = true ∧
    (convertFx syntheticUsdEurSocket
      (⟨⟨100, 1⟩⟩ : Money .usd)).map
        (fun m => decide (m.amount.crossEq ⟨92, 1⟩)) = some true ∧
    -- Inverse derived exactly: 100/92 EUR per USD.
    syntheticUsdEurSocket.inverse.rate.crossEq ⟨100, 92⟩ ∧
    syntheticUsdEurSocket.inverse.complete = true ∧
    -- Runtime currency mismatch refuses.
    convertFxDyn syntheticUsdEurSocket ⟨.eur, ⟨100, 1⟩⟩
      = none ∧
    -- Incomplete sockets convert nothing: no declarer, bad
    -- pin, missing date, zero rate, same currency.
    convertFx { syntheticUsdEurSocket with declarer := " " }
      (⟨⟨100, 1⟩⟩ : Money .usd) = none ∧
    convertFx { syntheticUsdEurSocket with pin := "sha256:XYZ" }
      (⟨⟨100, 1⟩⟩ : Money .usd) = none ∧
    convertFx { syntheticUsdEurSocket with asOf := "" }
      (⟨⟨100, 1⟩⟩ : Money .usd) = none ∧
    convertFx { syntheticUsdEurSocket with rate := ⟨0, 1⟩ }
      (⟨⟨100, 1⟩⟩ : Money .usd) = none ∧
    convertFx { syntheticUsdEurSocket with toCurrency := .usd }
      (⟨⟨100, 1⟩⟩ : Money .usd) = none ∧
    -- Triangle composes only under its own declaration, and
    -- its rate disagrees with the direct fixture: printed,
    -- not arbitraged.
    (composeFx "synthetic fixture" fixturePin "2026-12-27"
      syntheticUsdEurSocket syntheticEurGbpSocket).map
        (fun s => decide (s.rate.crossEq ⟨782, 1000⟩)) = some true ∧
    ¬ (⟨782, 1000⟩ : Exact).crossEq ⟨79, 100⟩ ∧
    composeFx " " fixturePin "2026-12-27"
      syntheticUsdEurSocket syntheticEurGbpSocket = none ∧
    composeFx "synthetic fixture" fixturePin "2026-12-27"
      syntheticEurGbpSocket syntheticUsdEurSocket = none := by
  refine ⟨by decide, by decide, by decide, by decide, by decide,
    by decide, by decide, by decide, by decide, by decide,
    by decide, by decide, by decide, by decide⟩

/-! ## Percent and basis points, exact -/

/-- `p` percent as an exact fraction: p/100. -/
def percent (p : Exact) : Exact := p.mul ⟨1, 100⟩

/-- `n` basis points as an exact fraction: n/10000. -/
def bps (n : Int) : Exact := ⟨n, 10000⟩

def Money.applyPercent {c : Currency} (m : Money c)
    (p : Exact) : Money c :=
  m.scalarMul (percent p)

def Money.applyBps {c : Currency} (m : Money c) (n : Int) :
    Money c :=
  m.scalarMul (bps n)

theorem percent_add (a b : Exact) :
    (percent (a.add b)).crossEq ((percent a).add (percent b)) :=
  Exact.add_mul_cross a b ⟨1, 100⟩

theorem bps_percent (n : Int) :
    (bps (100 * n)).crossEq (percent ⟨n, 1⟩) := by
  unfold bps percent Exact.crossEq Exact.mul
  simp only [Int.ofNat_mul]
  omega

theorem percent_bps_examples :
    (percent ⟨5, 1⟩).crossEq ⟨5, 100⟩ ∧
    (bps 25).crossEq ⟨1, 400⟩ ∧
    (bps 100).crossEq (percent ⟨1, 1⟩) ∧
    ((⟨⟨10000, 1⟩⟩ : Money .usd).applyBps 25).amount.crossEq
      ⟨25, 1⟩ ∧
    ((⟨⟨200, 1⟩⟩ : Money .eur).applyPercent
      ⟨5, 2⟩).amount.crossEq ⟨5, 1⟩ := by
  refine ⟨by decide, by decide, by decide, by decide, by decide⟩

/-! ## Interest: declared rate/periods, day-count socket

Simple interest is principal × rate × year-fraction, where
the year fraction comes only from a caller-declared day-count
socket (convention name, numerator days, denominator days,
declarer, pin). Compound amount is principal × (1 + rate) ^
periods at a declared per-period rate. This module claims no
convention is correct for any instrument and computes no
calendar dates; the receipt names the convention the caller
declared. -/

/-- Caller-declared day-count socket. The convention name is
    the caller's label; the day counts are the caller's
    numbers. Nothing here validates either against a market
    convention. -/
structure DayCountSocket where
  convention : String
  numeratorDays : Nat
  denominatorDays : Nat
  declarer : String
  pin : String
deriving DecidableEq, Repr

def DayCountSocket.complete (s : DayCountSocket) : Bool :=
  0 < s.denominatorDays &&
  declaredText s.convention && declaredText s.declarer &&
  Steward.ReceiptJson.canonicalSourcePin s.pin

/-- The declared year fraction, exact. -/
def DayCountSocket.yearFraction (s : DayCountSocket) : Exact :=
  ⟨(s.numeratorDays : Int), s.denominatorDays⟩

/-- Caller-declared interest terms: exact rate, period count
    for compounding, day-count socket for simple accrual,
    declarer and pin for the terms as a whole. -/
structure InterestTerms where
  rate : Exact
  periods : Nat
  dayCount : DayCountSocket
  declarer : String
  pin : String
deriving DecidableEq, Repr

def InterestTerms.complete (t : InterestTerms) : Bool :=
  0 < t.rate.den && t.dayCount.complete &&
  declaredText t.declarer &&
  Steward.ReceiptJson.canonicalSourcePin t.pin

/-- Simple interest, exact: principal × rate × year fraction. -/
def simpleInterest {c : Currency} (principal : Money c)
    (rate yearFraction : Exact) : Money c :=
  principal.scalarMul (rate.mul yearFraction)

/-- Compound amount, exact: principal × (1 + rate) ^ periods
    at the declared per-period rate. -/
def compoundAmount {c : Currency} (principal : Money c)
    (rate : Exact) (periods : Nat) : Money c :=
  principal.scalarMul
    ((Exact.one.add rate).powNat periods)

/-- An accrual receipt names the convention, declarer, and
    pin beside the amounts. Label stays Measured. -/
structure AccrualReceipt where
  label : Steward.ClaimLabel := .measured
  currencyCode : String
  convention : String
  declarer : String
  pin : String
  interest : Exact
  total : Exact
deriving DecidableEq, Repr

/-- Simple accrual through declared terms, or refusal. -/
def accrueSimple {c : Currency} (t : InterestTerms)
    (principal : Money c) :
    Option (Money c × AccrualReceipt) :=
  if t.complete then
    let interest := simpleInterest principal t.rate
      t.dayCount.yearFraction
    let total := principal.add interest
    some (total, { currencyCode := c.code,
                   convention := t.dayCount.convention,
                   declarer := t.declarer, pin := t.pin,
                   interest := interest.amount,
                   total := total.amount })
  else none

/-- Compound accrual through declared terms, or refusal. The
    convention name still prints: the terms carry it even
    though compounding itself is per-period. -/
def accrueCompound {c : Currency} (t : InterestTerms)
    (principal : Money c) :
    Option (Money c × AccrualReceipt) :=
  if t.complete then
    let total := compoundAmount principal t.rate t.periods
    let interest := total.sub principal
    some (total, { currencyCode := c.code,
                   convention := t.dayCount.convention,
                   declarer := t.declarer, pin := t.pin,
                   interest := interest.amount,
                   total := total.amount })
  else none

theorem compound_zero_periods {c : Currency}
    (principal : Money c) (rate : Exact) :
    (compoundAmount principal rate 0).amount.crossEq
      principal.amount := by
  unfold compoundAmount Money.scalarMul Exact.powNat
  exact Steward.Measure.exact_mul_one_cross _

theorem compound_one_period {c : Currency}
    (principal : Money c) (rate : Exact)
    (hp : 0 < principal.amount.den) (hr : 0 < rate.den) :
    (compoundAmount principal rate 1).amount.crossEq
      (principal.add (simpleInterest principal rate
        Exact.one)).amount := by
  unfold compoundAmount simpleInterest Money.scalarMul Money.add
  simp only [Exact.powNat]
  have h1 : (principal.amount.mul
        ((Exact.one.add rate).mul Exact.one)).crossEq
      (principal.amount.mul (Exact.one.add rate)) :=
    Exact.crossEq_mul (Exact.crossEq_refl _)
      (Steward.Measure.exact_mul_one_cross _)
  have h2 : (principal.amount.mul (Exact.one.add rate)).crossEq
      (principal.amount.add
        (principal.amount.mul (rate.mul Exact.one))) := by
    have hdist := Exact.mul_add_cross principal.amount
      Exact.one rate
    have hone := Steward.Measure.exact_mul_one_cross
      principal.amount
    have hrate : (principal.amount.mul rate).crossEq
        (principal.amount.mul (rate.mul Exact.one)) :=
      Exact.crossEq_mul (Exact.crossEq_refl _)
        (Exact.crossEq_symm
          (Steward.Measure.exact_mul_one_cross rate))
    have hsum := Exact.crossEq_add hone hrate
    exact Exact.crossEq_trans hdist hsum (by
      simp only [Exact.add, Exact.mul, Exact.one, Nat.mul_one]
      exact Nat.mul_pos hp (Nat.mul_pos hp hr))
  exact Exact.crossEq_trans h1 h2 (by
    simp only [Exact.mul, Exact.add, Exact.one, Nat.one_mul]
    exact Nat.mul_pos hp hr)

theorem simpleInterest_linear_principal {c : Currency}
    (a b : Money c) (rate yearFraction : Exact) :
    (simpleInterest (a.add b) rate yearFraction).amount.crossEq
      ((simpleInterest a rate yearFraction).add
        (simpleInterest b rate yearFraction)).amount :=
  Exact.add_mul_cross a.amount b.amount (rate.mul yearFraction)

/-- Synthetic Act/360 fixture terms, labelled synthetic. -/
def syntheticAct360DayCount : DayCountSocket where
  convention := "Act/360 (synthetic fixture)"
  numeratorDays := 90
  denominatorDays := 360
  declarer := "synthetic fixture"
  pin := fixturePin

def syntheticAct360Terms : InterestTerms where
  rate := ⟨5, 100⟩
  periods := 4
  dayCount := syntheticAct360DayCount
  declarer := "synthetic fixture"
  pin := fixturePin

/-- Synthetic Act/365F fixture terms: same principal, rate,
    and numerator days; only the declared denominator differs. -/
def syntheticAct365DayCount : DayCountSocket where
  convention := "Act/365F (synthetic fixture)"
  numeratorDays := 90
  denominatorDays := 365
  declarer := "synthetic fixture"
  pin := fixturePin

def syntheticAct365Terms : InterestTerms where
  rate := ⟨5, 100⟩
  periods := 4
  dayCount := syntheticAct365DayCount
  declarer := "synthetic fixture"
  pin := fixturePin

/-- The exit proof, second half: Act/360 vs Act/365F accrual
    differs exactly, and both receipts name their declared
    convention. Neither convention is claimed correct. -/
theorem interest_examples :
    syntheticAct360Terms.complete = true ∧
    syntheticAct365Terms.complete = true ∧
    (accrueSimple syntheticAct360Terms
      (⟨⟨36000, 1⟩⟩ : Money .usd)).map
        (fun r => decide (r.2.interest.crossEq ⟨450, 1⟩)) = some true ∧
    (accrueSimple syntheticAct365Terms
      (⟨⟨36000, 1⟩⟩ : Money .usd)).map
        (fun r => decide (r.2.interest.crossEq ⟨32400, 73⟩)) = some true ∧
    ¬ (⟨450, 1⟩ : Exact).crossEq ⟨32400, 73⟩ ∧
    (accrueSimple syntheticAct360Terms
      (⟨⟨36000, 1⟩⟩ : Money .usd)).map (fun r => r.2.convention)
      = some "Act/360 (synthetic fixture)" ∧
    (accrueSimple syntheticAct365Terms
      (⟨⟨36000, 1⟩⟩ : Money .usd)).map (fun r => r.2.convention)
      = some "Act/365F (synthetic fixture)" ∧
    -- Compound: 1000 at 10% for 2 periods is exactly 1210.
    (compoundAmount (⟨⟨1000, 1⟩⟩ : Money .usd) ⟨10, 100⟩
      2).amount.crossEq ⟨1210, 1⟩ ∧
    (accrueCompound syntheticAct360Terms
      (⟨⟨10000, 1⟩⟩ : Money .usd)).map
        (fun r => decide (r.2.total.crossEq ⟨121550625, 10000⟩)) = some true ∧
    -- Incomplete terms accrue nothing.
    accrueSimple { syntheticAct360Terms with declarer := "" }
      (⟨⟨36000, 1⟩⟩ : Money .usd) = none ∧
    accrueSimple { syntheticAct360Terms with
        dayCount := { syntheticAct360Terms.dayCount with
          denominatorDays := 0 } }
      (⟨⟨36000, 1⟩⟩ : Money .usd) = none := by
  refine ⟨by decide, by decide, by decide, by decide, by decide,
    rfl, rfl, by decide, by decide, by decide, by decide⟩

end Steward.Finance
