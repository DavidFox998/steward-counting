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

open Steward.Measure (Exact Dimension ParsedUnit ParsedFactor ParsesFactor
  ParsesFactors parsesFactor_nat parsesFactor_code_exp lookupUnitChars
  dimension_add_zero dimension_zero_add dimension_add_assoc
  dimension_scale_zero)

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

/-- Normalization preserves the exact value: the normalized
    pair is cross-equal to the original, for every `e`
    (zero numerator and the unreachable `g = 0` branch
    included). The render-parse inverse needs exactly this:
    a re-parsed coefficient is the normalized pair, and it
    must carry the original factor's value. -/
theorem normalizeExact_crossEq (e : Exact) :
    (normalizeExact e).crossEq e := by
  by_cases hnum : e.num = 0
  · simp [normalizeExact, hnum, Exact.crossEq]
  · by_cases hg : gcdNat e.num.natAbs e.den = 0
    · simp [normalizeExact, hnum, hg, Exact.crossEq]
    · generalize hg_def : gcdNat e.num.natAbs e.den = g
      rw [hg_def] at hg
      have hdvd_num : (g : Int) ∣ e.num := by
        have h : g ∣ e.num.natAbs :=
          hg_def.symm ▸ Nat.gcd_dvd_left e.num.natAbs e.den
        exact Int.dvd_natAbs.mp (Int.ofNat_dvd.mpr h)
      have hdvd_den : g ∣ e.den :=
        hg_def.symm ▸ Nat.gcd_dvd_right e.num.natAbs e.den
      have hden_cast : (e.den : Int) =
          ((e.den / g : Nat) : Int) * (g : Int) := by
        rw [← Int.ofNat_mul, Nat.div_mul_cancel hdvd_den]
      simp only [normalizeExact, hnum, ↓reduceIte, hg_def, hg,
        Exact.crossEq]
      calc (e.num / (g : Int)) * (e.den : Int)
          = ((e.num / (g : Int)) * (g : Int)) *
              ((e.den / g : Nat) : Int) := by
            rw [hden_cast]; ac_rfl
        _ = e.num * ((e.den / g : Nat) : Int) := by
            rw [Int.ediv_mul_cancel hdvd_num]

/-- Normalization preserves denominator positivity. -/
theorem normalizeExact_den_pos {e : Exact} (hden : 0 < e.den) :
    0 < (normalizeExact e).den := by
  by_cases hnum : e.num = 0
  · simp [normalizeExact, hnum]
  · have hgpos : 0 < gcdNat e.num.natAbs e.den :=
      Nat.gcd_pos_of_pos_right _ hden
    simp only [normalizeExact, hnum, ↓reduceIte,
      Nat.pos_iff_ne_zero.mp hgpos]
    exact Nat.div_gcd_pos_of_pos_right _ hden

/-- Normalization preserves positivity: a positive exact
    normalizes to a positive exact, so `coeffSegment` never
    drops a positive factor and its rendered numerator and
    denominator are positive digit strings. -/
theorem normalizeExact_pos {e : Exact}
    (hnum : 0 < e.num) (hden : 0 < e.den) :
    0 < (normalizeExact e).num ∧ 0 < (normalizeExact e).den := by
  refine ⟨?_, normalizeExact_den_pos hden⟩
  have hne : e.num ≠ 0 := Int.ne_of_gt hnum
  have hgpos : 0 < gcdNat e.num.natAbs e.den :=
    Nat.gcd_pos_of_pos_right _ hden
  have hdvd_num : (gcdNat e.num.natAbs e.den : Int) ∣ e.num := by
    have h := Nat.gcd_dvd_left e.num.natAbs e.den
    exact Int.dvd_natAbs.mp (Int.ofNat_dvd.mpr h)
  simp only [normalizeExact, hne, ↓reduceIte,
    Nat.pos_iff_ne_zero.mp hgpos]
  exact Int.ediv_pos_of_pos_of_dvd hnum
    (Int.ofNat_nonneg _) hdvd_num

theorem normalize_spec {e:Exact} (h1:0<e.num)(h2:0<e.den):
 0<(normalizeExact e).num ∧ 0<(normalizeExact e).den ∧
 (normalizeExact e).num * (e.den:Int) = e.num * ((normalizeExact e).den:Int) ∧
 Nat.gcd (normalizeExact e).num.natAbs (normalizeExact e).den = 1 := by
  have hgpos : 0 < Nat.gcd e.num.natAbs e.den := Nat.gcd_pos_of_pos_right _ h2
  generalize hg : Nat.gcd e.num.natAbs e.den = g
  rw [hg] at hgpos
  obtain ⟨a, ha⟩ : g ∣ e.num.natAbs := by rw [←hg]; exact Nat.gcd_dvd_left _ _
  obtain ⟨b, hb⟩ : g ∣ e.den := by rw [←hg]; exact Nat.gcd_dvd_right _ _
  have hnum : e.num = (e.num.natAbs : Int) := (Int.natAbs_of_nonneg (Int.le_of_lt h1)).symm
  have ha0 : 0 < a := by cases a with | zero => simp at ha; omega | succ n => omega
  have hb0 : 0 < b := by cases b with | zero => simp at hb; omega | succ n => omega
  have hnorm : normalizeExact e = ⟨(a:Int), b⟩ := by
    unfold normalizeExact gcdNat
    simp only [Int.ne_of_gt h1, hg, Nat.ne_of_gt hgpos, if_false]
    congr 1
    · rw [hnum, ha]
      show ((g*a:Nat):Int)/(g:Int) = (a:Int)
      rw [show ((g*a:Nat):Int)/(g:Int) = ((g*a/g:Nat):Int) from rfl, Nat.mul_div_cancel_left a hgpos]
    · rw [hb]
      exact Nat.mul_div_cancel_left b hgpos
  rw [hnorm]
  refine ⟨Int.ofNat_pos.mpr ha0, hb0, ?_, ?_⟩
  · rw [hnum, ha, hb]
    simp [Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]
  · simp only [Int.natAbs_ofNat]
    have hgcd : Nat.gcd (g*a) (g*b) = g := by rw [←ha, ←hb, hg]
    rw [Nat.gcd_mul_left] at hgcd
    exact Nat.eq_of_mul_eq_mul_left hgpos (by simpa using hgcd)

theorem normalize_scaled {p q t:Nat} (hp:0<p)(hq:0<q)(ht:0<t)
 (hcop:Nat.gcd p q=1):
 normalizeExact ⟨((p*t:Nat):Int), q*t⟩ = ⟨(p:Int),q⟩ := by
  unfold normalizeExact gcdNat
  have hnum : ((p*t:Nat):Int) ≠ 0 := by exact Int.ofNat_ne_zero.mpr (Nat.ne_of_gt (Nat.mul_pos hp ht))
  simp only [hnum, if_false]
  have hgcd : Nat.gcd (p*t) (q*t) = t := by
    rw [Nat.gcd_mul_right, hcop]; simp
  simp only [Int.natAbs_ofNat, hgcd, Nat.ne_of_gt ht, if_false]
  congr 1
  · show ((p*t:Nat):Int)/(t:Int) = (p:Int)
    rw [show ((p*t:Nat):Int)/(t:Int) = ((p*t/t:Nat):Int) from rfl,
      Nat.mul_div_cancel p ht]
  · exact Nat.mul_div_cancel q ht

theorem normalize_idempotent {e:Exact}(h1:0<e.num)(h2:0<e.den):
 normalizeExact (normalizeExact e) = normalizeExact e := by
  have hs := normalize_spec h1 h2
  cases hf : normalizeExact e with
  | mk n d =>
    rw [hf] at hs
    simp only [] at hs
    -- use scaled with t=1? n = natAbs
    have hn : n = (n.natAbs:Int) := (Int.natAbs_of_nonneg (Int.le_of_lt hs.1)).symm
    have hscaled := normalize_scaled (p := n.natAbs) (q := d) (t := 1) (by omega) hs.2.1 (by decide) hs.2.2.2
    simp only [Nat.mul_one] at hscaled
    rw [hn]
    exact hscaled


/-- Reduced positive fractions are unique: cross-equal
    coprime numerator/denominator pairs are equal. Euclid's
    lemma via `Nat.gcd_mul_dvd_mul_gcd`. -/
private theorem reduced_eq_of_cross {p1 q1 p2 q2 : Nat}
    (hp1 : 0 < p1) (_hq1 : 0 < q1) (_hp2 : 0 < p2)
    (_hq2 : 0 < q2)
    (hcop1 : Nat.gcd p1 q1 = 1) (hcop2 : Nat.gcd p2 q2 = 1)
    (h : p1 * q2 = p2 * q1) : p1 = p2 ∧ q1 = q2 := by
  have hdvd : p1 ∣ p2 := by
    have h1 : Nat.gcd p1 (p2 * q1) ∣
        Nat.gcd p1 p2 * Nat.gcd p1 q1 :=
      Nat.gcd_mul_dvd_mul_gcd p1 p2 q1
    rw [hcop1, Nat.mul_one] at h1
    have h2 : Nat.gcd p1 (p2 * q1) = p1 :=
      Nat.gcd_eq_left ⟨q2, h.symm⟩
    rw [h2] at h1
    exact Nat.dvd_trans h1 (Nat.gcd_dvd_right p1 p2)
  have hdvd' : p2 ∣ p1 := by
    have h1 : Nat.gcd p2 (p1 * q2) ∣
        Nat.gcd p2 p1 * Nat.gcd p2 q2 :=
      Nat.gcd_mul_dvd_mul_gcd p2 p1 q2
    rw [hcop2, Nat.mul_one] at h1
    have h2 : Nat.gcd p2 (p1 * q2) = p2 :=
      Nat.gcd_eq_left ⟨q1, h⟩
    rw [h2] at h1
    exact Nat.dvd_trans h1 (Nat.gcd_dvd_right p2 p1)
  have hp : p1 = p2 := Nat.dvd_antisymm hdvd hdvd'
  subst hp
  exact ⟨rfl, Nat.eq_of_mul_eq_mul_left hp1 h.symm⟩

/-- Normalization depends only on the exact value: positive
    cross-equal exacts normalize to the same pair. This is
    what makes the coefficient segment of a re-parsed
    canonical form identical to the original segment, even
    though the re-parsed factor may carry an unreduced
    scale (the kg factor `⟨1000, 1000⟩`). -/
theorem normalizeExact_eq_of_crossEq {a b : Exact}
    (ha1 : 0 < a.num) (ha2 : 0 < a.den)
    (hb1 : 0 < b.num) (hb2 : 0 < b.den)
    (h : a.crossEq b) :
    normalizeExact a = normalizeExact b := by
  have sa := normalize_spec ha1 ha2
  have sb := normalize_spec hb1 hb2
  have hcross : (normalizeExact a).num *
        ((normalizeExact b).den : Int)
      = (normalizeExact b).num *
        ((normalizeExact a).den : Int) := by
    have key : ((normalizeExact a).num *
          ((normalizeExact b).den : Int)) *
          ((a.den : Int) * (b.den : Int))
        = ((normalizeExact b).num *
          ((normalizeExact a).den : Int)) *
          ((a.den : Int) * (b.den : Int)) := by
      calc ((normalizeExact a).num *
              ((normalizeExact b).den : Int)) *
              ((a.den : Int) * (b.den : Int))
          = ((normalizeExact a).num * (a.den : Int)) *
              (((normalizeExact b).den : Int) *
                (b.den : Int)) := by ac_rfl
        _ = (a.num * ((normalizeExact a).den : Int)) *
              (((normalizeExact b).den : Int) *
                (b.den : Int)) := by rw [sa.2.2.1]
        _ = ((normalizeExact a).den : Int) *
              ((a.num * (b.den : Int)) *
                ((normalizeExact b).den : Int)) := by ac_rfl
        _ = ((normalizeExact a).den : Int) *
              ((b.num * (a.den : Int)) *
                ((normalizeExact b).den : Int)) := by
            rw [show a.num * (b.den : Int)
                = b.num * (a.den : Int) from h]
        _ = ((normalizeExact a).den : Int) * (a.den : Int) *
              (b.num * ((normalizeExact b).den : Int)) := by
            ac_rfl
        _ = ((normalizeExact a).den : Int) * (a.den : Int) *
              ((normalizeExact b).num * (b.den : Int)) := by
            rw [sb.2.2.1]
        _ = ((normalizeExact b).num *
              ((normalizeExact a).den : Int)) *
              ((a.den : Int) * (b.den : Int)) := by ac_rfl
    exact Int.eq_of_mul_eq_mul_right
      (Int.ne_of_gt (Int.mul_pos (Int.ofNat_pos.mpr ha2)
        (Int.ofNat_pos.mpr hb2))) key
  obtain ⟨hp, hq⟩ := reduced_eq_of_cross
    (p1 := (normalizeExact a).num.natAbs)
    (q1 := (normalizeExact a).den)
    (p2 := (normalizeExact b).num.natAbs)
    (q2 := (normalizeExact b).den)
    (by have := sa.1; omega) sa.2.1
    (by have := sb.1; omega) sb.2.1
    sa.2.2.2 sb.2.2.2 (by
      apply Int.ofNat.inj
      show (((normalizeExact a).num.natAbs *
          (normalizeExact b).den : Nat) : Int)
        = (((normalizeExact b).num.natAbs *
          (normalizeExact a).den : Nat) : Int)
      rw [Int.ofNat_mul, Int.ofNat_mul]
      have e1 : ((normalizeExact a).num.natAbs : Int)
          = (normalizeExact a).num :=
        Int.natAbs_of_nonneg (by have := sa.1; omega)
      have e2 : ((normalizeExact b).num.natAbs : Int)
          = (normalizeExact b).num :=
        Int.natAbs_of_nonneg (by have := sb.1; omega)
      rw [e1, e2]
      exact hcross)
  cases hna : normalizeExact a with
  | mk n1 d1 =>
    cases hnb : normalizeExact b with
    | mk n2 d2 =>
      rw [hna] at hp hq sa
      rw [hnb] at hp hq sb
      dsimp only at hp hq sa sb
      have hn : n1 = n2 := by
        have e1 : (n1.natAbs : Int) = n1 :=
          Int.natAbs_of_nonneg (by have := sa.1; omega)
        have e2 : (n2.natAbs : Int) = n2 :=
          Int.natAbs_of_nonneg (by have := sb.1; omega)
        rw [← e1, ← e2, hp]
      cases hn
      cases hq
      rfl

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
    included without condition. The subclass statement
    `canonicalFormPure_idempotent_subclass` is proved below;
    factor positivity for every parsed unit widens it to the
    unconditional `canonicalFormPure_idempotent`. -/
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


/-! ## Render–parse lemmas for the linear case

The two rendered pieces of `canonicalOfParsed`, proved to
re-parse at factor level through Measure's exposed
`ParsesFactor`/`ParsesFactors` interface, composed with
stripAnnotations/splitFactorsP/parseUnit in
`canonicalFormPure_idempotent_linear` below. These lemmas are
stated in signed-factor form because a rendered
coefficient `p/q` is two signed factors (`p`, then `q` under
`/`), not one dot-joined factor. -/

/-- Normalization is cross-equal to the original and keeps
    positivity (for positive input; the non-positive case is
    the locked subclass fence, not absorbed here). -/
theorem normalizeExact_spec {f : Exact}
    (hnum : 0 < f.num) (hden : 0 < f.den) :
    (normalizeExact f).crossEq f
      ∧ 0 < (normalizeExact f).num
      ∧ 0 < (normalizeExact f).den := by
  obtain ⟨g, hgpos, hg_dvd_den, hg_dvd_nat, hnorm⟩ :
      ∃ g : Nat, 0 < g ∧ g ∣ f.den ∧ g ∣ f.num.natAbs
        ∧ normalizeExact f = ⟨f.num / (g : Int), f.den / g⟩ := by
    refine ⟨gcdNat f.num.natAbs f.den,
      Nat.gcd_pos_of_pos_right _ hden, Nat.gcd_dvd_right _ _,
      Nat.gcd_dvd_left _ _, ?_⟩
    unfold normalizeExact
    rw [if_neg (by omega : ¬ f.num = 0)]
    simp only []
    rw [if_neg (by
      have hpos := Nat.gcd_pos_of_pos_right f.num.natAbs hden
      show ¬ Nat.gcd f.num.natAbs f.den = 0
      omega)]
  have hg_dvd_num : (g : Int) ∣ f.num := by
    obtain ⟨k, hk⟩ := hg_dvd_nat
    refine ⟨(k : Int), ?_⟩
    have hnum' : f.num = (f.num.natAbs : Int) := by omega
    rw [hnum', hk]
    simp [Int.ofNat_mul]
  have hnum_eq : f.num = (g : Int) * (f.num / (g : Int)) :=
    (Int.mul_ediv_cancel' hg_dvd_num).symm
  have hden_eq : f.den = g * (f.den / g) :=
    (Nat.mul_div_cancel' hg_dvd_den).symm
  rw [hnorm]
  refine ⟨?_, ?_, ?_⟩
  · unfold Exact.crossEq
    simp only []
    calc (f.num / (g : Int)) * (f.den : Int)
        = (f.num / (g : Int)) * ((g : Int) * ((f.den / g : Nat) : Int)) := by
          congr 1
          have hcast := congrArg (fun n : Nat => (n : Int)) hden_eq
          simpa [Int.ofNat_mul] using hcast
      _ = ((g : Int) * (f.num / (g : Int))) * ((f.den / g : Nat) : Int) := by
          ac_rfl
      _ = f.num * ((f.den / g : Nat) : Int) := by
          rw [← hnum_eq]
  · by_cases hpos : 0 < f.num / (g : Int)
    · exact hpos
    · exfalso
      have hprod := Int.mul_nonpos_of_nonneg_of_nonpos
        (show (0 : Int) ≤ (g : Int) by omega)
        (show f.num / (g : Int) ≤ 0 by omega)
      omega
  · obtain ⟨k, hk⟩ := hg_dvd_den
    cases k with
    | zero => simp at hk; omega
    | succ k =>
      have hq : f.den / g = k + 1 := by
        rw [hk, Nat.mul_div_cancel_left _ hgpos]
      show 0 < f.den / g
      omega

private theorem parsesFactors_nat_one {p : Nat} (hp : 0 < p) :
    ParsesFactors [(1, (toString p).toList)]
      [⟨Dimension.zero, ⟨(p : Int), 1⟩, Exact.zero, .linear, "", "1"⟩] := by
  have h := parsesFactor_nat 1 hp
  have hfact : (Exact.ofNat p).powInt 1 = ⟨(p : Int), 1⟩ := by
    simp [Exact.powInt, Exact.powNat, Exact.mul, Exact.one, Exact.ofNat]
  rw [hfact] at h
  exact ⟨h, trivial⟩

private theorem parsesFactors_nat_pair {p q : Nat} (hp : 0 < p) (hq : 0 < q) :
    ParsesFactors [(1, (toString p).toList), (-1, (toString q).toList)]
      [⟨Dimension.zero, ⟨(p : Int), 1⟩, Exact.zero, .linear, "", "1"⟩,
       ⟨Dimension.zero, ⟨1, q⟩, Exact.zero, .linear, "", "1"⟩] := by
  have h1 := parsesFactor_nat 1 hp
  have hfact1 : (Exact.ofNat p).powInt 1 = ⟨(p : Int), 1⟩ := by
    simp [Exact.powInt, Exact.powNat, Exact.mul, Exact.one, Exact.ofNat]
  rw [hfact1] at h1
  have h2 := parsesFactor_nat (-1) hq
  have hfact2 : (Exact.ofNat q).powInt (-1) = ⟨1, q⟩ := by
    simp [Exact.powInt, Exact.powNat, Exact.inv, Exact.mul, Exact.one,
      Exact.ofNat, show (0 : Int) ≤ (q : Int) by omega]
  rw [hfact2] at h2
  exact ⟨h1, h2, trivial⟩

/-- Coefficient segment re-parse: omitted only when the
    factor is cross-equal to 1 and base factors follow;
    otherwise the segment is `p` or `p/q` (positive `p`, `q`,
    including the dimensionless `1`) whose signed factors
    re-parse to dimensionless linear factors with exact
    coefficient `p` resp. `p/q`, cross-equal to the original
    factor. -/
theorem coeffSegment_parse {f : Exact}
    (hnum : 0 < f.num) (hden : 0 < f.den) {hasBase : Bool} :
    match coeffSegment f hasBase with
    | none => hasBase = true ∧ f.crossEq Exact.one
    | some s =>
      (∃ p : Nat, 0 < p ∧ s = toString p
        ∧ ParsesFactors [(1, (toString p).toList)]
            [⟨Dimension.zero, ⟨(p : Int), 1⟩, Exact.zero,
              .linear, "", "1"⟩]
        ∧ (⟨(p : Int), 1⟩ : Exact).crossEq f)
      ∨ (∃ p q : Nat, 0 < p ∧ 0 < q
        ∧ s = toString p ++ "/" ++ toString q
        ∧ ParsesFactors
            [(1, (toString p).toList), (-1, (toString q).toList)]
            [⟨Dimension.zero, ⟨(p : Int), 1⟩, Exact.zero,
              .linear, "", "1"⟩,
             ⟨Dimension.zero, ⟨1, q⟩, Exact.zero, .linear, "", "1"⟩]
        ∧ (⟨(p : Int), q⟩ : Exact).crossEq f) := by
  obtain ⟨hcross, hnnum, hnden⟩ := normalizeExact_spec hnum hden
  unfold coeffSegment
  simp only []
  rw [if_neg (by omega : ¬ (normalizeExact f).num ≤ 0)]
  by_cases hone : (normalizeExact f).num = 1 ∧ (normalizeExact f).den = 1
  · rw [if_pos (by simp [hone.1, hone.2])]
    have hnorm_eq : normalizeExact f = Exact.one := by
      cases h : normalizeExact f with
      | mk n d =>
        rw [h] at hone
        simp only [] at hone
        simp [Exact.one, hone.1, hone.2]
    cases hasBase with
    | true =>
      exact ⟨rfl, by
        rw [hnorm_eq] at hcross
        exact Exact.crossEq_symm hcross⟩
    | false =>
      refine Or.inl ⟨1, by decide, rfl, parsesFactors_nat_one (by decide), ?_⟩
      rw [hnorm_eq] at hcross
      exact hcross
  · rw [if_neg (by
      simp only [Bool.and_eq_true, decide_eq_true_eq]
      omega)]
    by_cases hden1 : (normalizeExact f).den = 1
    · rw [if_pos hden1]
      refine Or.inl ⟨(normalizeExact f).num.natAbs, by omega, ?_,
        parsesFactors_nat_one (by omega), ?_⟩
      · have : (normalizeExact f).num
            = ((normalizeExact f).num.natAbs : Int) := by omega
        rw [this]
        rfl
      · have hnorm_eq : normalizeExact f
            = ⟨((normalizeExact f).num.natAbs : Int), 1⟩ := by
          cases h : normalizeExact f with
          | mk n d =>
            rw [h] at hden1 hnnum
            simp only [] at hden1 hnnum
            have hn : n = (n.natAbs : Int) := by omega
            exact congr (congrArg Exact.mk hn) hden1
        rw [hnorm_eq] at hcross
        exact hcross
    · rw [if_neg hden1]
      refine Or.inr ⟨(normalizeExact f).num.natAbs,
        (normalizeExact f).den, by omega, hnden, ?_,
        parsesFactors_nat_pair (by omega) hnden, ?_⟩
      · have : (normalizeExact f).num
            = ((normalizeExact f).num.natAbs : Int) := by omega
        rw [this]
        rfl
      · have hnorm_eq : normalizeExact f
            = ⟨((normalizeExact f).num.natAbs : Int),
                (normalizeExact f).den⟩ := by
          cases h : normalizeExact f with
          | mk n d =>
            rw [h] at hnnum
            simp only [] at hnnum
            have hn : n = (n.natAbs : Int) := by omega
            exact congr (congrArg Exact.mk hn) rfl
        rw [hnorm_eq] at hcross
        exact hcross

private def baseSlots (d : Dimension) :
    List (String × Dimension × Int) :=
  [("A", ⟨0, 0, 0, 1, 0, 0, 0⟩, d.current),
   ("K", ⟨0, 0, 0, 0, 1, 0, 0⟩, d.temperature),
   ("cd", ⟨0, 0, 0, 0, 0, 0, 1⟩, d.luminous),
   ("kg", ⟨0, 1, 0, 0, 0, 0, 0⟩, d.mass),
   ("m", ⟨1, 0, 0, 0, 0, 0, 0⟩, d.length),
   ("mol", ⟨0, 0, 0, 0, 0, 1, 0⟩, d.amount),
   ("s", ⟨0, 0, 1, 0, 0, 0, 0⟩, d.time)]

private theorem lookupUnitChars_spec {code : String}
    {dim : Dimension} {factor : Exact}
    (hdim : (lookupUnitChars code.toList).map (·.dim) = some dim)
    (hfac : (lookupUnitChars code.toList).map (·.factor) = some factor)
    (hkind : (lookupUnitChars code.toList).map (·.kind) = some .linear)
    (hfam : (lookupUnitChars code.toList).map (·.family) = some "") :
    ∃ u, lookupUnitChars code.toList = some u ∧ u.dim = dim
      ∧ u.factor = factor ∧ u.kind = .linear ∧ u.family = "" := by
  cases h : lookupUnitChars code.toList with
  | none => rw [h] at hdim; cases hdim
  | some u =>
    rw [h] at hdim hfac hkind hfam
    injection hdim with hdim
    injection hfac with hfac
    injection hkind with hkind
    injection hfam with hfam
    exact ⟨u, rfl, hdim, hfac, hkind, hfam⟩


private theorem baseCode_parse {code : String} {basis : Dimension}
    {factor : Exact} {e : Int}
    (halpha : ∀ c ∈ code.toList, c.isAlpha = true)
    (hne : code ≠ "")
    (hdim : (lookupUnitChars code.toList).map (·.dim) = some basis)
    (hfac : (lookupUnitChars code.toList).map (·.factor) = some factor)
    (hkind : (lookupUnitChars code.toList).map (·.kind) = some .linear)
    (hfam : (lookupUnitChars code.toList).map (·.family) = some "")
    (hfac_cross : factor.crossEq Exact.one)
    (hfac_num : 0 < factor.num)
    (he : e ≠ 0) :
    ∃ f, ParsesFactor 1
        (code ++ (if e = 1 then "" else toString e)).toList f
      ∧ f.dim = basis.scale e
      ∧ f.factor.crossEq Exact.one
      ∧ f.kind = .linear ∧ f.offset = Exact.zero ∧ f.family = "" := by
  obtain ⟨u, hlookup, hudim, hufac, hukind, hufam⟩ :=
    lookupUnitChars_spec hdim hfac hkind hfam
  refine ⟨⟨u.dim.scale e, Exact.one.mul (u.factor.powInt e),
    Exact.zero, .linear, u.family,
    code ++ (if e = 1 then "" else toString e)⟩,
    parsesFactor_code_exp halpha hne hlookup hukind he,
    by rw [hudim], ?_, rfl, rfl, hufam⟩
  rw [hufac]
  exact Exact.crossEq_mul (Exact.crossEq_refl Exact.one)
    (Exact.crossEq_powInt_one hfac_cross hfac_num e)

private theorem baseSlot_parse {d : Dimension}
    {code : String} {basis : Dimension} {e : Int}
    (hslot : (code, basis, e) ∈ baseSlots d) (he : e ≠ 0) :
    ∃ f, ParsesFactor 1
        (code ++ (if e = 1 then "" else toString e)).toList f
      ∧ f.dim = basis.scale e
      ∧ f.factor.crossEq Exact.one
      ∧ f.kind = .linear ∧ f.offset = Exact.zero ∧ f.family = "" := by
  simp only [baseSlots, List.mem_cons, List.mem_singleton,
    List.not_mem_nil, or_false] at hslot
  cases hslot with
  | inl h =>
    injection h with h1 h2; injection h2 with h2 h3
    subst h1; subst h2; subst h3
    exact baseCode_parse (factor := ⟨1, 1⟩) (by decide) (by decide) (by decide)
      (by decide) (by decide) (by decide) (by decide) (by decide) he
  | inr h => cases h with
    | inl h =>
      injection h with h1 h2; injection h2 with h2 h3
      subst h1; subst h2; subst h3
      exact baseCode_parse (factor := ⟨1, 1⟩) (by decide) (by decide) (by decide)
        (by decide) (by decide) (by decide) (by decide) (by decide) he
    | inr h => cases h with
      | inl h =>
        injection h with h1 h2; injection h2 with h2 h3
        subst h1; subst h2; subst h3
        exact baseCode_parse (factor := ⟨1, 1⟩) (by decide) (by decide) (by decide)
          (by decide) (by decide) (by decide) (by decide) (by decide) he
      | inr h => cases h with
        | inl h =>
          injection h with h1 h2; injection h2 with h2 h3
          subst h1; subst h2; subst h3
          exact baseCode_parse (factor := ⟨1000, 1000⟩) (by decide) (by decide) (by decide)
            (by decide) (by decide) (by decide) (by decide) (by decide) he
        | inr h => cases h with
          | inl h =>
            injection h with h1 h2; injection h2 with h2 h3
            subst h1; subst h2; subst h3
            exact baseCode_parse (factor := ⟨1, 1⟩) (by decide) (by decide) (by decide)
              (by decide) (by decide) (by decide) (by decide) (by decide) he
          | inr h => cases h with
            | inl h =>
              injection h with h1 h2; injection h2 with h2 h3
              subst h1; subst h2; subst h3
              exact baseCode_parse (factor := ⟨1, 1⟩) (by decide) (by decide) (by decide)
                (by decide) (by decide) (by decide) (by decide) (by decide) he
            | inr h =>
              injection h with h1 h2; injection h2 with h2 h3
              subst h1; subst h2; subst h3
              exact baseCode_parse (factor := ⟨1, 1⟩) (by decide) (by decide) (by decide)
                (by decide) (by decide) (by decide) (by decide) (by decide) he

private theorem foldl_add_dim {α : Type} (dimOf : α → Dimension)
    (xs : List α) (acc : Dimension) :
    xs.foldl (fun a x => a.add (dimOf x)) acc
      = acc.add (xs.foldl (fun a x => a.add (dimOf x)) Dimension.zero) := by
  induction xs generalizing acc with
  | nil => simp [dimension_add_zero]
  | cons x rest ih =>
    simp only [List.foldl_cons]
    rw [ih (acc.add (dimOf x)), ih (Dimension.zero.add (dimOf x)),
      dimension_zero_add]
    exact dimension_add_assoc acc (dimOf x)
      (rest.foldl (fun a x => a.add (dimOf x)) Dimension.zero)

private theorem foldl_mul_crossEq_one (fs : List ParsedFactor)
    (h : ∀ f ∈ fs, f.factor.crossEq Exact.one)
    {acc : Exact} (hacc : acc.crossEq Exact.one) :
    (fs.foldl (fun a f => a.mul f.factor) acc).crossEq Exact.one := by
  induction fs generalizing acc with
  | nil => exact hacc
  | cons f rest ih =>
    simp only [List.foldl_cons]
    exact ih (fun g hg => h g (List.mem_cons_of_mem f hg))
      (Exact.crossEq_mul hacc (h f (List.mem_cons_self f rest)))

private theorem baseFactor_rendered {code : String} {e : Int}
    (he : e ≠ 0) :
    baseFactor code e
      = some (code ++ (if e = 1 then "" else toString e)) := by
  unfold baseFactor
  rw [if_neg he]
  by_cases h1 : e = 1 <;> simp [h1]

private theorem slots_parse (slots : List (String × Dimension × Int))
    (hslot : ∀ slot ∈ slots, slot.2.2 ≠ 0 →
      ∃ f, ParsesFactor 1
          (slot.1 ++ (if slot.2.2 = 1 then "" else toString slot.2.2)).toList f
        ∧ f.dim = slot.2.1.scale slot.2.2
        ∧ f.factor.crossEq Exact.one
        ∧ f.kind = .linear ∧ f.offset = Exact.zero ∧ f.family = "") :
    ∃ fs, ParsesFactors
        ((slots.filterMap (fun slot => baseFactor slot.1 slot.2.2)).map
          (fun s => (1, s.toList))) fs
      ∧ fs.foldl (fun a f => a.add f.dim) Dimension.zero
        = slots.foldl (fun a slot => a.add (slot.2.1.scale slot.2.2))
            Dimension.zero
      ∧ (fs.foldl (fun a f => a.mul f.factor) Exact.one).crossEq
          Exact.one
      ∧ ∀ f ∈ fs, f.factor.crossEq Exact.one ∧ f.kind = .linear
          ∧ f.offset = Exact.zero ∧ f.family = "" := by
  induction slots with
  | nil =>
    exact ⟨[], trivial, rfl, by
      unfold Exact.crossEq Exact.one; simp, fun f hf => by cases hf⟩
  | cons slot rest ih =>
    obtain ⟨code, basis, e⟩ := slot
    have hrest := ih (fun s hs => hslot s (List.mem_cons_of_mem _ hs))
    obtain ⟨fs, hparse, hdim, hfac, hkind⟩ := hrest
    by_cases he : e = 0
    · subst he
      have hbf : baseFactor code 0 = none := by
        unfold baseFactor; rw [if_pos rfl]
      refine ⟨fs, ?_, ?_, hfac, hkind⟩
      · simp only [List.filterMap_cons, hbf]
        exact hparse
      · simp only [List.foldl_cons]
        rw [dimension_scale_zero, dimension_add_zero]
        exact hdim
    · obtain ⟨f, hfparse, hfdim, hffac, hfkind⟩ :=
        hslot (code, basis, e) (List.mem_cons_self _ _) he
      refine ⟨f :: fs, ?_, ?_, ?_, ?_⟩
      · simp only [List.filterMap_cons, baseFactor_rendered he,
          List.map_cons]
        exact ⟨hfparse, hparse⟩
      · simp only [List.foldl_cons]
        rw [foldl_add_dim ParsedFactor.dim fs (Dimension.zero.add f.dim),
          foldl_add_dim (fun slot : String × Dimension × Int =>
            slot.2.1.scale slot.2.2) rest (Dimension.zero.add (basis.scale e)),
          dimension_zero_add, dimension_zero_add, hfdim, hdim]
      · simp only [List.foldl_cons]
        exact foldl_mul_crossEq_one fs
          (fun g hg => (hkind g hg).1)
          (by
            have := Exact.crossEq_mul (Exact.crossEq_refl Exact.one) hffac
            exact this)
      · intro g hg
        cases hg with
        | head => exact ⟨hffac, hfkind⟩
        | tail _ hg => exact hkind g hg

private theorem baseFactors_eq_slots (d : Dimension) :
    baseFactors d
      = (baseSlots d).filterMap (fun slot => baseFactor slot.1 slot.2.2) := by
  unfold baseFactors baseSlots
  rfl

private theorem baseSlots_fold_dim (d : Dimension) :
    (baseSlots d).foldl
        (fun acc slot => acc.add (slot.2.1.scale slot.2.2))
        Dimension.zero = d := by
  cases d
  simp [baseSlots, Dimension.add, Dimension.scale, Dimension.zero]

/-- Base factors re-parse: the rendered SI base factors of a
    dimension parse back, in order, to linear factors whose
    dimensions fold to the dimension and whose factors fold
    cross-equal to 1 (`kg` contributes `⟨1000, 1000⟩` at its
    exponent; every other base contributes `⟨1, 1⟩`). Zero
    exponents render nothing and contribute the zero
    dimension. -/
theorem baseFactors_parse (d : Dimension) :
    ∃ fs, ParsesFactors ((baseFactors d).map (fun s => (1, s.toList))) fs
      ∧ fs.foldl (fun a f => a.add f.dim) Dimension.zero = d
      ∧ (fs.foldl (fun a f => a.mul f.factor) Exact.one).crossEq
          Exact.one
      ∧ ∀ f ∈ fs, f.factor.crossEq Exact.one ∧ f.kind = .linear
          ∧ f.offset = Exact.zero ∧ f.family = "" := by
  obtain ⟨fs, hparse, hdim, hfac, hall⟩ :=
    slots_parse (baseSlots d) (fun slot hslot he => by
      obtain ⟨code, basis, e⟩ := slot
      exact baseSlot_parse hslot he)
  refine ⟨fs, ?_, ?_, hfac, hall⟩
  · rw [baseFactors_eq_slots]
    exact hparse
  · rw [hdim, baseSlots_fold_dim]

private theorem baseSlot_code_alpha {d : Dimension}
    {code : String} {basis : Dimension} {e : Int}
    (hslot : (code, basis, e) ∈ baseSlots d) :
    (∀ c ∈ code.toList, c.isAlpha = true) ∧ code ≠ "" := by
  simp only [baseSlots, List.mem_cons, List.mem_singleton,
    List.not_mem_nil, or_false] at hslot
  cases hslot with
  | inl h =>
    injection h with h1 _; subst h1; exact ⟨by decide, by decide⟩
  | inr h => cases h with
    | inl h =>
      injection h with h1 _; subst h1; exact ⟨by decide, by decide⟩
    | inr h => cases h with
      | inl h =>
        injection h with h1 _; subst h1; exact ⟨by decide, by decide⟩
      | inr h => cases h with
        | inl h =>
          injection h with h1 _; subst h1; exact ⟨by decide, by decide⟩
        | inr h => cases h with
          | inl h =>
            injection h with h1 _; subst h1; exact ⟨by decide, by decide⟩
          | inr h => cases h with
            | inl h =>
              injection h with h1 _; subst h1
              exact ⟨by decide, by decide⟩
            | inr h =>
              injection h with h1 _; subst h1
              exact ⟨by decide, by decide⟩

private theorem exponent_suffix_chars (e : Int) :
    ∀ c ∈ (if e = 1 then "" else toString e).toList,
      ('0' ≤ c ∧ c ≤ '9') ∨ c = '-' := by
  by_cases h1 : e = 1
  · rw [if_pos h1]
    intro c hc
    simp at hc
  · rw [if_neg h1]
    by_cases hpos : 0 ≤ e
    · have hstr : toString e = toString e.natAbs := by
        match e, hpos with
        | .ofNat n, _ => rfl
      rw [hstr]
      intro c hc
      left
      have h := List.all_eq_true.mp
        (Steward.Measure.toString_nat_chars e.natAbs).1 c hc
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
          (Steward.Measure.toString_nat_chars e.natAbs).1 c hc
        simp only [Bool.and_eq_true, decide_eq_true_eq] at h
        exact h

/-- Rendered base factors start with a letter and contain
    only letters, digits, and `-`: no annotation braces,
    brackets, dot, slash, or parentheses for the strip/split
    composition to trip on. -/
theorem baseFactors_chars {d : Dimension} {s : String}
    (hs : s ∈ baseFactors d) :
    (∃ c rest, s.toList = c :: rest ∧ c.isAlpha = true)
      ∧ ∀ c ∈ s.toList,
          c.isAlpha = true ∨ ('0' ≤ c ∧ c ≤ '9') ∨ c = '-' := by
  rw [baseFactors_eq_slots] at hs
  obtain ⟨slot, hslot, hbf⟩ := List.mem_filterMap.mp hs
  obtain ⟨code, basis, e⟩ := slot
  simp only [] at hbf
  have he : e ≠ 0 := by
    intro he
    subst he
    unfold baseFactor at hbf
    rw [if_pos rfl] at hbf
    cases hbf
  have hs_eq : s = code ++ (if e = 1 then "" else toString e) := by
    rw [baseFactor_rendered he] at hbf
    injection hbf with hbf
    exact hbf.symm
  obtain ⟨halpha, hne⟩ := baseSlot_code_alpha hslot
  constructor
  · obtain ⟨c, rest, hcode⟩ : ∃ c rest, code.toList = c :: rest := by
      cases h : code.toList with
      | nil =>
        exfalso
        apply hne
        have hmk : String.mk code.toList = String.mk [] := by rw [h]
        simpa using hmk
      | cons c rest => exact ⟨c, rest, rfl⟩
    refine ⟨c, rest ++ (if e = 1 then "" else toString e).toList, ?_,
      halpha c (by rw [hcode]; exact List.mem_cons_self c rest)⟩
    rw [hs_eq]
    show (code ++ (if e = 1 then "" else toString e)).toList
      = c :: (rest ++ (if e = 1 then "" else toString e).toList)
    have happ : (code ++ (if e = 1 then "" else toString e)).toList
        = code.toList ++ (if e = 1 then "" else toString e).toList := by
      simp
    rw [happ, hcode]
    rfl
  · intro c hc
    rw [hs_eq] at hc
    have happ : (code ++ (if e = 1 then "" else toString e)).toList
        = code.toList ++ (if e = 1 then "" else toString e).toList := by
      simp
    rw [happ, List.mem_append] at hc
    cases hc with
    | inl hc => exact Or.inl (halpha c hc)
    | inr hc =>
      cases exponent_suffix_chars e c hc with
      | inl h => exact Or.inr (Or.inl h)
      | inr h => exact Or.inr (Or.inr h)

/-- Rendered coefficient segments contain only digits and
    `/`. -/
theorem coeffSegment_chars {f : Exact} {hasBase : Bool} {s : String}
    (hnum : 0 < f.num) (hden : 0 < f.den)
    (h : coeffSegment f hasBase = some s) :
    ∀ c ∈ s.toList, ('0' ≤ c ∧ c ≤ '9') ∨ c = '/' := by
  have hparse := coeffSegment_parse hnum hden (hasBase := hasBase)
  rw [h] at hparse
  cases hparse with
  | inl hparse =>
    obtain ⟨p, _hp, hs_eq, -, -⟩ := hparse
    intro c hc
    rw [hs_eq] at hc
    left
    have hdig := List.all_eq_true.mp
      (Steward.Measure.toString_nat_chars p).1 c hc
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hdig
    exact hdig
  | inr hparse =>
    obtain ⟨p, q, _hp, _hq, hs_eq, -, -⟩ := hparse
    intro c hc
    rw [hs_eq] at hc
    have happ : (toString p ++ "/" ++ toString q).toList
        = (toString p).toList ++ ("/" ++ toString q).toList := by
      simp
    rw [happ, List.mem_append] at hc
    cases hc with
    | inl hc =>
      left
      have hdig := List.all_eq_true.mp
        (Steward.Measure.toString_nat_chars p).1 c hc
      simp only [Bool.and_eq_true, decide_eq_true_eq] at hdig
      exact hdig
    | inr hc =>
      have happ2 : ("/" ++ toString q).toList
          = "/".toList ++ (toString q).toList := by simp
      rw [happ2, List.mem_append] at hc
      cases hc with
      | inl hc =>
        right
        simp at hc
        exact hc
      | inr hc =>
        left
        have hdig := List.all_eq_true.mp
          (Steward.Measure.toString_nat_chars q).1 c hc
        simp only [Bool.and_eq_true, decide_eq_true_eq] at hdig
        exact hdig


/-! ## Assembly helpers: folds, intercalation, field equality -/

private theorem foldl_mul_crossEq_of_crossEq_one
    (fs : List ParsedFactor)
    (h : ∀ f ∈ fs, f.factor.crossEq Exact.one)
    {acc target : Exact} (hacc : acc.crossEq target)
    (htarget : 0 < target.den) :
    (fs.foldl (fun a f => a.mul f.factor) acc).crossEq target := by
  induction fs generalizing acc with
  | nil => exact hacc
  | cons f rest ih =>
    simp only [List.foldl_cons]
    apply ih (fun g hg => h g (List.mem_cons_of_mem f hg))
    have hmul := Steward.Measure.Exact.crossEq_mul hacc
      (h f (List.mem_cons_self f rest))
    have hone : (target.mul Exact.one).crossEq target := by
      simp [Exact.mul, Exact.one, Exact.crossEq]
    exact Steward.Measure.Exact.crossEq_trans hmul hone
      (by simp [Exact.mul, Exact.one]; exact htarget)

private theorem foldl_add_dim_zero_of_forall_zero
    (fs : List ParsedFactor)
    (h : ∀ f ∈ fs, f.dim = Dimension.zero) :
    fs.foldl (fun a f => a.add f.dim) Dimension.zero
      = Dimension.zero := by
  induction fs with
  | nil => rfl
  | cons f rest ih =>
    simp only [List.foldl_cons, h f (List.mem_cons_self f rest)]
    have hzero : Dimension.zero.add Dimension.zero
        = Dimension.zero := by decide
    rw [hzero]
    exact ih (fun g hg => h g (List.mem_cons_of_mem f hg))

private theorem intercalate_go_dot (acc : String)
    (ss : List String) :
    String.intercalate.go acc "." ss
      = acc ++ ss.foldr (fun s a => "." ++ s ++ a) "" := by
  induction ss generalizing acc with
  | nil => simp [String.intercalate.go]
  | cons s ss ih =>
    simp [String.intercalate.go, ih, String.append_assoc]

private theorem intercalate_dot_cons (s : String)
    (ss : List String) :
    String.intercalate "." (s :: ss)
      = s ++ ss.foldr (fun t a => "." ++ t ++ a) "" := by
  simp [String.intercalate, intercalate_go_dot]

private theorem foldr_dot_toList (ss : List String) :
    (ss.foldr (fun t a => "." ++ t ++ a) "").toList
      = ss.foldr (fun t a => '.' :: t.toList ++ a) [] := by
  induction ss with
  | nil => rfl
  | cons t ss ih =>
    show (("." ++ t ++
      ss.foldr (fun t a => "." ++ t ++ a) "").toList) = _
    rw [show (("." ++ t ++
          ss.foldr (fun t a => "." ++ t ++ a) "").toList)
        = ("." : String).toList ++ t.toList ++
          (ss.foldr (fun t a => "." ++ t ++ a) "").toList from rfl,
      ih]
    rfl

private theorem intercalate_dot_cons_toList (s : String)
    (ss : List String) :
    (String.intercalate "." (s :: ss)).toList
      = s.toList ++ ss.foldr (fun t a => '.' :: t.toList ++ a) [] := by
  rw [intercalate_dot_cons]
  show (s ++ ss.foldr (fun t a => "." ++ t ++ a) "").toList = _
  rw [show (s ++ ss.foldr (fun t a => "." ++ t ++ a) "").toList
      = s.toList ++
        (ss.foldr (fun t a => "." ++ t ++ a) "").toList from rfl,
    foldr_dot_toList]

/-- The canonical form of a linear unit depends only on its
    dimension, annotation, and normalized factor. A re-parsed
    canonical string with those fields therefore canonicalizes
    to the same string. -/
theorem canonicalOfParsed_eq_of_linear_fields
    {u v : ParsedUnit}
    (hu : u.kind = .linear) (hv : v.kind = .linear)
    (hdim : v.dim = u.dim)
    (hann : v.annotation = u.annotation)
    (hnorm : normalizeExact v.factor
      = normalizeExact u.factor) :
    canonicalOfParsed v = canonicalOfParsed u := by
  have hcoeff : ∀ b : Bool,
      coeffSegment v.factor b = coeffSegment u.factor b := by
    intro b
    unfold coeffSegment
    rw [hnorm]
  unfold canonicalOfParsed
  rw [hu, hv, hdim, hann]
  simp only []
  rw [hcoeff]


/-- Signed-factor rendering appends at a factor boundary:
    the head sign of the right list chooses the separator. -/
private theorem signedFactorChars_append_cons
    (xs : List (Int × List Char)) (y : Int × List Char)
    (ys : List (Int × List Char)) (hxs : xs ≠ []) :
    Steward.Measure.signedFactorChars (xs ++ y :: ys)
      = Steward.Measure.signedFactorChars xs
        ++ (if y.1 = -1 then '/' else '.')
          :: Steward.Measure.signedFactorChars (y :: ys) := by
  induction xs with
  | nil => exact absurd rfl hxs
  | cons x rest ih =>
    obtain ⟨xsign, cs⟩ := x
    cases rest with
    | nil =>
      obtain ⟨ysign, ycs⟩ := y
      simp [Steward.Measure.signedFactorChars, List.append_assoc]
    | cons z rest =>
      have h := ih (by simp)
      obtain ⟨zsign, zcs⟩ := z
      have hleft : Steward.Measure.signedFactorChars
            ((xsign, cs) :: (zsign, zcs) :: (rest ++ y :: ys))
          = cs ++ (if zsign = -1 then '/' else '.')
            :: Steward.Measure.signedFactorChars
              ((zsign, zcs) :: (rest ++ y :: ys)) := by
        simp [Steward.Measure.signedFactorChars, List.append_assoc]
      have hright : Steward.Measure.signedFactorChars
            ((xsign, cs) :: (zsign, zcs) :: rest)
          = cs ++ (if zsign = -1 then '/' else '.')
            :: Steward.Measure.signedFactorChars
              ((zsign, zcs) :: rest) := by
        simp [Steward.Measure.signedFactorChars, List.append_assoc]
      simp only [List.cons_append] at h ⊢
      rw [hleft, hright, h]
      simp [List.append_assoc]

/-- Base-factor strings joined by `.` are the signed-factor
    rendering of the base signed-factor list. -/
private theorem signedFactorChars_baseFactors_cons
    (b : String) (rest : List String) :
    Steward.Measure.signedFactorChars
        (((b :: rest).map (fun s => (1, s.toList))))
      = b.toList
        ++ rest.foldr (fun t a => '.' :: t.toList ++ a) [] := by
  induction rest generalizing b with
  | nil => simp [Steward.Measure.signedFactorChars]
  | cons c rest ih =>
    have h : Steward.Measure.signedFactorChars
          (((b :: c :: rest).map (fun s => (1, s.toList))))
        = b.toList ++ '.' ::
          Steward.Measure.signedFactorChars
            (((c :: rest).map (fun s => (1, s.toList)))) := by
      simp [Steward.Measure.signedFactorChars, List.append_assoc]
    rw [h, ih]
    simp [List.append_assoc]

/-- Coefficient segment in signed-factor form: the rendered
    string is the signed-factor rendering of its factor list,
    whose dimension fold is zero and whose factor fold is
    cross-equal to the original factor. -/
theorem coeffSegment_factors {f : Exact}
    (hnum : 0 < f.num) (hden : 0 < f.den) {hasBase : Bool} :
    match coeffSegment f hasBase with
    | none => hasBase = true ∧ f.crossEq Exact.one
    | some s =>
      ∃ xs fs, ParsesFactors xs fs
        ∧ s.toList = Steward.Measure.signedFactorChars xs
        ∧ fs.foldl (fun a g => a.add g.dim) Dimension.zero
            = Dimension.zero
        ∧ Exact.crossEq
            (fs.foldl (fun a g => a.mul g.factor) Exact.one) f
        ∧ (∀ g ∈ fs, g.kind = .linear ∧ g.offset = Exact.zero)
        ∧ xs ≠ []
        ∧ (∀ x rest, xs = x :: rest → x.1 = 1)
        ∧ (∀ x ∈ xs, x.1 = 1 ∨ x.1 = -1)
        ∧ (∀ x ∈ xs, x.2 ≠ []
            ∧ (∀ c ∈ x.2, '0' ≤ c ∧ c ≤ '9'))
        ∧ (s = "1" ↔ xs = [(1, ['1'])]) := by
  have h := coeffSegment_parse hnum hden (hasBase := hasBase)
  cases hseg : coeffSegment f hasBase with
  | none =>
    rw [hseg] at h
    exact h
  | some s =>
    rw [hseg] at h
    cases h with
    | inl h =>
      obtain ⟨p, hp, hs, hparse, hcross⟩ := h
      refine ⟨[(1, (toString p).toList)],
        [⟨Dimension.zero, ⟨(p : Int), 1⟩, Exact.zero,
          .linear, "", "1"⟩], hparse, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
      · rw [hs]
        simp [Steward.Measure.signedFactorChars]
      · show Dimension.zero.add Dimension.zero = Dimension.zero
        decide
      · simpa [Exact.mul, Exact.one] using hcross
      · intro g hg
        simp at hg
        subst hg
        exact ⟨rfl, rfl⟩
      · simp
      · intro x rest hx
        injection hx with hx _
        rw [← hx]
      · intro x hx
        simp at hx
        subst hx
        exact Or.inl rfl
      · intro x hx
        simp at hx
        subst hx
        refine ⟨(Steward.Measure.toString_nat_chars p).2, ?_⟩
        intro c hc
        have hall := List.all_eq_true.mp
          (Steward.Measure.toString_nat_chars p).1 c hc
        simp only [Bool.and_eq_true, decide_eq_true_eq] at hall
        exact hall
      · constructor
        · intro hs1
          have hp1 : p = 1 := by
            have hlist : (toString p).toList = ['1'] := by
              rw [← hs, hs1]
              rfl
            have hparse1 :=
              Steward.Measure.parseNatChars_toString p
            rw [hlist] at hparse1
            simpa [Steward.Measure.parseNatChars,
              Steward.Measure.digitVal] using hparse1.symm
          subst hp1
          rfl
        · intro hxs
          injection hxs with hxs _
          injection hxs with _ hchars
          rw [hs]
          have : toString p = "1" := by
            apply String.ext
            show (toString p).toList = "1".toList
            rw [hchars]
            rfl
          exact this
    | inr h =>
      obtain ⟨p, q, hp, hq, hs, hparse, hcross⟩ := h
      refine ⟨[(1, (toString p).toList),
          (-1, (toString q).toList)],
        [⟨Dimension.zero, ⟨(p : Int), 1⟩, Exact.zero,
          .linear, "", "1"⟩,
         ⟨Dimension.zero, ⟨1, q⟩, Exact.zero,
          .linear, "", "1"⟩], hparse, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
      · rw [hs]
        simp [Steward.Measure.signedFactorChars, List.append_assoc]
      · show (Dimension.zero.add Dimension.zero).add
            Dimension.zero = Dimension.zero
        decide
      · simpa [Exact.mul, Exact.one] using hcross
      · intro g hg
        simp at hg
        cases hg with
        | inl hg => subst hg; exact ⟨rfl, rfl⟩
        | inr hg => subst hg; exact ⟨rfl, rfl⟩
      · simp
      · intro x rest hx
        injection hx with hx _
        rw [← hx]
      · intro x hx
        simp at hx
        cases hx with
        | inl hx => subst hx; exact Or.inl rfl
        | inr hx => subst hx; exact Or.inr rfl
      · intro x hx
        simp at hx
        cases hx with
        | inl hx =>
          subst hx
          refine ⟨(Steward.Measure.toString_nat_chars p).2, ?_⟩
          intro c hc
          have hall := List.all_eq_true.mp
            (Steward.Measure.toString_nat_chars p).1 c hc
          simp only [Bool.and_eq_true, decide_eq_true_eq] at hall
          exact hall
        | inr hx =>
          subst hx
          refine ⟨(Steward.Measure.toString_nat_chars q).2, ?_⟩
          intro c hc
          have hall := List.all_eq_true.mp
            (Steward.Measure.toString_nat_chars q).1 c hc
          simp only [Bool.and_eq_true, decide_eq_true_eq] at hall
          exact hall
      · constructor
        · intro hs1
          exfalso
          have hslash : '/' ∈ s.toList := by
            rw [hs]
            simp
          rw [hs1] at hslash
          simp at hslash
        · intro hxs
          injection hxs with _ htail
          simp at htail


/-! ## Linear assembly: factor classification and finish -/

/-- Rendered factor classification: nonempty, simple
    characters, and either all digits (coefficient/unity) or
    letter-led (base factor). -/
private def FactorClass (x : Int × List Char) : Prop :=
  x.2 ≠ []
    ∧ (∀ c ∈ x.2, c.isAlpha = true ∨ ('0' ≤ c ∧ c ≤ '9')
        ∨ c = '-')
    ∧ ((∀ c ∈ x.2, '0' ≤ c ∧ c ≤ '9')
        ∨ ∃ c rest, x.2 = c :: rest ∧ c.isAlpha = true)

private theorem factorClass_digit {sign : Int} {cs : List Char}
    (hne : cs ≠ []) (hdig : ∀ c ∈ cs, '0' ≤ c ∧ c ≤ '9') :
    FactorClass (sign, cs) :=
  ⟨hne, fun c hc => Or.inr (Or.inl (hdig c hc)), Or.inl hdig⟩

private theorem factorClass_base {d : Dimension} {b : String}
    (hb : b ∈ baseFactors d) : FactorClass (1, b.toList) := by
  obtain ⟨⟨c, rest, hlist, halpha⟩, hchars⟩ := baseFactors_chars hb
  refine ⟨by rw [hlist]; simp, hchars, Or.inr ⟨c, rest, hlist,
    halpha⟩⟩

private theorem simple_char_ne_all {c : Char}
    (h : c.isAlpha = true ∨ ('0' ≤ c ∧ c ≤ '9') ∨ c = '-') :
    c ≠ '.' ∧ c ≠ '/' ∧ c ≠ '(' ∧ c ≠ ')' ∧ c ≠ '[' ∧ c ≠ ']'
      ∧ c ≠ '{' ∧ c ≠ '}' ∧ c ≠ ' ' := by
  rcases h with h | h | h
  · refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
      intro hc <;> subst hc <;> simp at h
  · obtain ⟨h1, h2⟩ := h
    refine ⟨fun hc => absurd (hc ▸ h1) (by decide),
      fun hc => absurd (hc ▸ h1) (by decide),
      fun hc => absurd (hc ▸ h1) (by decide),
      fun hc => absurd (hc ▸ h1) (by decide),
      fun hc => absurd (hc ▸ h2) (by decide),
      fun hc => absurd (hc ▸ h2) (by decide),
      fun hc => absurd (hc ▸ h2) (by decide),
      fun hc => absurd (hc ▸ h2) (by decide),
      fun hc => absurd (hc ▸ h1) (by decide)⟩
  · subst h
    exact ⟨by decide, by decide, by decide, by decide, by decide,
      by decide, by decide, by decide, by decide⟩

private theorem alpha_printable {c : Char}
    (h : c.isAlpha = true) :
    33 ≤ c.toNat ∧ c.toNat ≤ 126 := by
  unfold Char.isAlpha at h
  simp only [Bool.or_eq_true] at h
  cases h with
  | inl h =>
    unfold Char.isUpper at h
    simp only [Bool.and_eq_true, decide_eq_true_eq] at h
    obtain ⟨h1, h2⟩ := h
    have h1' : 65 ≤ c.toNat := h1
    have h2' : c.toNat ≤ 90 := h2
    omega
  | inr h =>
    unfold Char.isLower at h
    simp only [Bool.and_eq_true, decide_eq_true_eq] at h
    obtain ⟨h1, h2⟩ := h
    have h1' : 97 ≤ c.toNat := h1
    have h2' : c.toNat ≤ 122 := h2
    omega

private theorem simple_char_printable {c : Char}
    (h : c.isAlpha = true ∨ ('0' ≤ c ∧ c ≤ '9') ∨ c = '-'
      ∨ c = '.' ∨ c = '/') :
    33 ≤ c.toNat ∧ c.toNat ≤ 126 := by
  rcases h with h | h | h | h | h
  · exact alpha_printable h
  · obtain ⟨h1, h2⟩ := h
    have h1' : 48 ≤ c.toNat := h1
    have h2' : c.toNat ≤ 57 := h2
    omega
  · subst h; decide
  · subst h; decide
  · subst h; decide

/-- Every factor parsed from a signed-factor list has a
    positive factor, so the factor fold is positive. -/
private theorem fold_factor_pos_of_parsesFactors
    {xs : List (Int × List Char)} {fs : List ParsedFactor}
    (h : ParsesFactors xs fs) :
    0 < (fs.foldl (fun a g => a.mul g.factor) Exact.one).num
      ∧ 0 < (fs.foldl (fun a g => a.mul g.factor)
          Exact.one).den := by
  apply Steward.Measure.foldl_mul_factor_pos fs _ (by decide)
  intro g hg
  -- g is parsed from some signed factor in xs.
  have hgen : ∀ (xs : List (Int × List Char))
      (fs : List ParsedFactor), ParsesFactors xs fs
      → ∀ g ∈ fs, 0 < g.factor.num ∧ 0 < g.factor.den := by
    intro xs
    induction xs with
    | nil =>
      intro fs h g hg
      cases fs with
      | nil => cases hg
      | cons f fs => exact False.elim h
    | cons x rest ih =>
      intro fs h g hg
      obtain ⟨sign, cs⟩ := x
      cases fs with
      | nil => exact False.elim h
      | cons f fs =>
        have h' : Steward.Measure.ParsesFactor sign cs f
            ∧ ParsesFactors rest fs := h
        cases hg with
        | head =>
          exact Steward.Measure.parseFactor_positive h'.1
        | tail _ hg => exact ih fs h'.2 g hg
  exact hgen xs fs h g hg


/-- Finish: a canonical string that validates and re-parses
    to a linear unit with the original dimension/annotation
    and a factor cross-equal to the original factor fold is a
    fixed point of the pure canonical form. -/
private theorem canonicalFormPure_fixed_of_reparse
    {u : ParsedUnit} {c : String} {fs : List ParsedFactor}
    (hu : u.kind = .linear)
    (hfactor : 0 < u.factor.num ∧ 0 < u.factor.den)
    (hcanon : canonicalOfParsed u = some c)
    (hvalid : Steward.UCUM.validExpr c = true)
    (hfoldPos : 0 < (fs.foldl (fun a g => a.mul g.factor)
        Exact.one).num
      ∧ 0 < (fs.foldl (fun a g => a.mul g.factor)
          Exact.one).den)
    (hfactorFold : Exact.crossEq
      (fs.foldl (fun a g => a.mul g.factor) Exact.one) u.factor)
    (hreparse : ∃ u', Steward.Measure.parseUnit c = some u'
      ∧ u'.annotation = u.annotation
      ∧ u'.dim = u.dim
      ∧ u'.factor.crossEq
          (fs.foldl (fun a g => a.mul g.factor) Exact.one)
      ∧ u'.kind = .linear) :
    canonicalFormPure c = some c := by
  obtain ⟨u', hparse', hann', hdim', hfactor', hkind'⟩ :=
    hreparse
  have hpos' := Steward.Measure.parseUnit_factor_positive hparse'
  have hnorm : normalizeExact u'.factor
      = normalizeExact u.factor := by
    rw [normalizeExact_eq_of_crossEq hpos'.1 hpos'.2
      hfoldPos.1 hfoldPos.2 hfactor']
    exact normalizeExact_eq_of_crossEq hfoldPos.1 hfoldPos.2
      hfactor.1 hfactor.2 hfactorFold
  unfold canonicalFormPure
  simp only [hvalid, if_true, hparse']
  show canonicalOfParsed u' = some c
  rw [canonicalOfParsed_eq_of_linear_fields hu hkind'
    hdim' hann' hnorm, hcanon]


private theorem baseFactors_singleton_render {d : Dimension}
    {b : String} (h : baseFactors d = [b]) :
    ∃ (code : String) (e : Int), code ∈ ["A", "K", "cd", "kg", "m", "mol", "s"]
      ∧ e ≠ 0
      ∧ b = code ++ (if e = 1 then "" else toString e) := by
  have hb : b ∈ baseFactors d := by rw [h]; simp
  rw [baseFactors_eq_slots] at hb
  obtain ⟨slot, hslot, hbf⟩ := List.mem_filterMap.mp hb
  obtain ⟨code, basis, e⟩ := slot
  simp only [] at hbf
  have he : e ≠ 0 := by
    intro he
    subst he
    unfold baseFactor at hbf
    rw [if_pos rfl] at hbf
    cases hbf
  have hb_eq : b = code ++ (if e = 1 then "" else toString e) := by
    rw [baseFactor_rendered he] at hbf
    injection hbf with hbf
    exact hbf.symm
  refine ⟨code, e, ?_, he, hb_eq⟩
  simp only [baseSlots, List.mem_cons, List.mem_singleton,
    List.not_mem_nil, or_false] at hslot
  rcases hslot with hslot | hslot | hslot | hslot | hslot
    | hslot | hslot <;> injection hslot with h1 _ <;> subst h1 <;>
    simp

/-- Exact-route discharge when the clean string contains a
    separator: it is not a whole-string exact atom. -/
private theorem hexact_of_separator
    {xs : List (Int × List Char)} {fs : List ParsedFactor}
    (hclass : ∀ x ∈ xs, FactorClass x)
    (hsep : '.' ∈ Steward.Measure.signedFactorChars xs
      ∨ '/' ∈ Steward.Measure.signedFactorChars xs) :
    Steward.Measure.lookupExact
        (String.mk (Steward.Measure.signedFactorChars xs))
        = none
      ∨ ∃ u0, Steward.Measure.lookupExact
          (String.mk (Steward.Measure.signedFactorChars xs))
          = some u0
        ∧ u0.dim = fs.foldl (fun d g => d.add g.dim)
            Dimension.zero
        ∧ u0.factor.crossEq
            (fs.foldl (fun a g => a.mul g.factor) Exact.one)
        ∧ u0.kind = .linear ∧ u0.family = ""
        ∧ u0.offset = Exact.zero := by
  refine Or.inl (Steward.Measure.lookupExact_none_of_separator
    ?_ hsep)
  intro ch hch
  cases Steward.Measure.signedFactorChars_chars hch with
  | inl h =>
    obtain ⟨x, hx, hchx⟩ := h
    have hc := (hclass x hx).2.1 ch hchx
    rcases hc with hc | hc | hc
    · exact Or.inl hc
    · exact Or.inr (Or.inl hc)
    · exact Or.inr (Or.inr (Or.inl hc))
  | inr h =>
    cases h with
    | inl h => subst h; exact Or.inr (Or.inr (Or.inr (Or.inl rfl)))
    | inr h => subst h; exact Or.inr (Or.inr (Or.inr (Or.inr rfl)))

/-- Exact-route discharge for the lone unity. -/
private theorem hexact_unity {fs : List ParsedFactor}
    (hdim : fs.foldl (fun d g => d.add g.dim) Dimension.zero
      = Dimension.zero)
    (hfactor : Exact.crossEq
      (fs.foldl (fun a g => a.mul g.factor) Exact.one)
      Exact.one) :
    Steward.Measure.lookupExact
        (String.mk (Steward.Measure.signedFactorChars
          [(1, ['1'])]))
        = none
      ∨ ∃ u0, Steward.Measure.lookupExact
          (String.mk (Steward.Measure.signedFactorChars
            [(1, ['1'])]))
          = some u0
        ∧ u0.dim = fs.foldl (fun d g => d.add g.dim)
            Dimension.zero
        ∧ u0.factor.crossEq
            (fs.foldl (fun a g => a.mul g.factor) Exact.one)
        ∧ u0.kind = .linear ∧ u0.family = ""
        ∧ u0.offset = Exact.zero := by
  obtain ⟨u0, hu0, hdim0, hfactor0, hoffset0, hkind0,
    hfamily0⟩ := Steward.Measure.lookupExact_one
  refine Or.inr ⟨u0, ?_, ?_, ?_, hkind0, hfamily0, hoffset0⟩
  · show Steward.Measure.lookupExact "1" = some u0
    exact hu0
  · rw [hdim0, hdim]
  · rw [hfactor0]
    exact Steward.Measure.Exact.crossEq_symm hfactor

/-- Exact-route discharge for a lone digit factor other than
    the unity. -/
private theorem hexact_digit_singleton
    {cs : List Char} {fs : List ParsedFactor}
    (hdig : ∀ c ∈ cs, '0' ≤ c ∧ c ≤ '9')
    (hne : cs ≠ ['1']) :
    Steward.Measure.lookupExact
        (String.mk (Steward.Measure.signedFactorChars
          [(1, cs)]))
        = none
      ∨ ∃ u0, Steward.Measure.lookupExact
          (String.mk (Steward.Measure.signedFactorChars
            [(1, cs)]))
          = some u0
        ∧ u0.dim = fs.foldl (fun d g => d.add g.dim)
            Dimension.zero
        ∧ u0.factor.crossEq
            (fs.foldl (fun a g => a.mul g.factor) Exact.one)
        ∧ u0.kind = .linear ∧ u0.family = ""
        ∧ u0.offset = Exact.zero := by
  refine Or.inl ?_
  have h := Steward.Measure.lookupExact_none_of_all_digit
    hdig hne
  simpa [Steward.Measure.signedFactorChars] using h

/-- Exact-route discharge for a lone rendered base factor. -/
private theorem hexact_base_singleton {d : Dimension}
    {b : String} {f : ParsedFactor}
    (hbases : baseFactors d = [b])
    (hparse : ParsesFactors [(1, b.toList)] [f]) :
    Steward.Measure.lookupExact
        (String.mk (Steward.Measure.signedFactorChars
          [(1, b.toList)]))
        = none
      ∨ ∃ u0, Steward.Measure.lookupExact
          (String.mk (Steward.Measure.signedFactorChars
            [(1, b.toList)]))
          = some u0
        ∧ u0.dim = [f].foldl (fun d g => d.add g.dim)
            Dimension.zero
        ∧ u0.factor.crossEq
            ([f].foldl (fun a g => a.mul g.factor) Exact.one)
        ∧ u0.kind = .linear ∧ u0.family = ""
        ∧ u0.offset = Exact.zero := by
  obtain ⟨code, e, hcode, he, hb_eq⟩ :=
    baseFactors_singleton_render hbases
  have hclean : String.mk (Steward.Measure.signedFactorChars
        [(1, b.toList)]) = b := by
    simp [Steward.Measure.signedFactorChars]
  rw [hclean]
  cases Steward.Measure.lookupExact_rendered_base hcode he with
  | inl hnone =>
    refine Or.inl ?_
    rw [hb_eq]
    exact hnone
  | inr hexact =>
    obtain ⟨he1, -, u0, hu0, hkind0, hfamily0, hoffset0,
      hfactor0, -⟩ := hexact
    subst he1
    simp only [if_true, String.append_empty] at hb_eq hu0
    subst hb_eq
    refine Or.inr ⟨u0, hu0, ?_, ?_, hkind0, hfamily0,
      hoffset0⟩
    · -- f is the explicit factor parsed from the exact atom.
      have hlookup : lookupUnitChars b.toList = some u0 := by
        unfold lookupUnitChars
        rw [show String.mk b.toList = b by simp, hu0]
      have halpha : ∀ c ∈ b.toList, c.isAlpha = true := by
        simp only [List.mem_cons, List.mem_singleton,
          List.not_mem_nil, or_false] at hcode
        rcases hcode with rfl | rfl | rfl | rfl | rfl | rfl
          | rfl <;> decide
      have hne : b ≠ "" := by
        simp only [List.mem_cons, List.mem_singleton,
          List.not_mem_nil, or_false] at hcode
        rcases hcode with rfl | rfl | rfl | rfl | rfl | rfl
          | rfl <;> decide
      have hexplicit := parsesFactor_code_exp halpha hne hlookup
        hkind0 (e := 1) (by decide)
      simp only [if_true, String.append_empty] at hexplicit
      have hf : f = ⟨u0.dim.scale 1,
          Exact.one.mul (u0.factor.powInt 1), Exact.zero,
          .linear, u0.family, b⟩ := by
        have h1 : Steward.Measure.ParsesFactor 1 b.toList f :=
          hparse.1
        unfold Steward.Measure.ParsesFactor at h1 hexplicit
        rw [hexplicit] at h1
        injection h1 with h1
        exact h1.symm
      subst hf
      show u0.dim = Dimension.zero.add (u0.dim.scale 1)
      cases hdim : u0.dim with
      | mk l m t i th n j =>
        simp [Dimension.add, Dimension.scale, Dimension.zero]
    · have hlookup : lookupUnitChars b.toList = some u0 := by
        unfold lookupUnitChars
        rw [show String.mk b.toList = b by simp, hu0]
      have halpha : ∀ c ∈ b.toList, c.isAlpha = true := by
        simp only [List.mem_cons, List.mem_singleton,
          List.not_mem_nil, or_false] at hcode
        rcases hcode with rfl | rfl | rfl | rfl | rfl | rfl
          | rfl <;> decide
      have hne : b ≠ "" := by
        simp only [List.mem_cons, List.mem_singleton,
          List.not_mem_nil, or_false] at hcode
        rcases hcode with rfl | rfl | rfl | rfl | rfl | rfl
          | rfl <;> decide
      have hexplicit := parsesFactor_code_exp halpha hne hlookup
        hkind0 (e := 1) (by decide)
      simp only [if_true, String.append_empty] at hexplicit
      have hf : f = ⟨u0.dim.scale 1,
          Exact.one.mul (u0.factor.powInt 1), Exact.zero,
          .linear, u0.family, b⟩ := by
        have h1 : Steward.Measure.ParsesFactor 1 b.toList f :=
          hparse.1
        unfold Steward.Measure.ParsesFactor at h1 hexplicit
        rw [hexplicit] at h1
        injection h1 with h1
        exact h1.symm
      subst hf
      show u0.factor.crossEq
        (Exact.one.mul (Exact.one.mul (u0.factor.powInt 1)))
      rw [hfactor0]
      simp [Exact.mul, Exact.one, Exact.powInt, Exact.powNat,
        Exact.crossEq]


private theorem clean_char_class {xs : List (Int × List Char)}
    (hclass : ∀ x ∈ xs, FactorClass x) {ch : Char}
    (hch : ch ∈ Steward.Measure.signedFactorChars xs) :
    ch.isAlpha = true ∨ ('0' ≤ ch ∧ ch ≤ '9') ∨ ch = '-'
      ∨ ch = '.' ∨ ch = '/' := by
  cases Steward.Measure.signedFactorChars_chars hch with
  | inl h =>
    obtain ⟨x, hx, hchx⟩ := h
    have hc := (hclass x hx).2.1 ch hchx
    rcases hc with hc | hc | hc
    · exact Or.inl hc
    · exact Or.inr (Or.inl hc)
    · exact Or.inr (Or.inr (Or.inl hc))
  | inr h =>
    cases h with
    | inl h => subst h; exact Or.inr (Or.inr (Or.inr (Or.inl rfl)))
    | inr h => subst h; exact Or.inr (Or.inr (Or.inr (Or.inr rfl)))

private theorem validExpr_clean {xs : List (Int × List Char)}
    (hne : xs ≠ []) (hclass : ∀ x ∈ xs, FactorClass x) :
    Steward.UCUM.validExpr
      (String.mk (Steward.Measure.signedFactorChars xs))
      = true := by
  have hfactor_ne : ∀ x ∈ xs, x.2 ≠ []
      ∧ ∀ c ∈ x.2, c ≠ '.' ∧ c ≠ '/' := by
    intro x hx
    have hc := hclass x hx
    refine ⟨hc.1, fun c hcc => ?_⟩
    have hne := simple_char_ne_all (hc.2.1 c hcc)
    exact ⟨hne.1, hne.2.1⟩
  refine Steward.UCUM.validExpr_simple ?_ ?_ ?_ ?_ ?_
  · cases xs with
    | nil => exact absurd rfl hne
    | cons x rest =>
      obtain ⟨sign, cs⟩ := x
      have hcs : cs ≠ [] := (hclass (sign, cs) (by simp)).1
      simp [Steward.Measure.signedFactorChars]
      cases cs with
      | nil => exact absurd rfl hcs
      | cons c cs => simp
  · intro ch hch
    exact clean_char_class hclass hch
  · intro ch hch
    exact (Steward.Measure.signedFactorChars_head_ne_separator
      hne hfactor_ne hch).1
  · intro ch hch
    exact Steward.Measure.signedFactorChars_getLast?_ne_separator
      hfactor_ne hch
  · exact Steward.Measure.signedFactorChars_no_adjacent_separators
      hfactor_ne

private theorem validExpr_rendered_clean
    {xs : List (Int × List Char)} {pre ann suffix : List Char}
    (hne : xs ≠ []) (hclass : ∀ x ∈ xs, FactorClass x)
    (hpre_ne : pre ≠ [])
    (hclean : pre ++ suffix
      = Steward.Measure.signedFactorChars xs)
    (hsuffix : suffix = [] ∨ ∃ rest, suffix = '.' :: rest)
    (hann_ne : ann ≠ [])
    (hann_chars : ∀ c ∈ ann, c ≠ ' ' ∧ c ≠ '{' ∧ c ≠ '}') :
    Steward.UCUM.validExpr
      (String.mk (pre ++ ('{' :: ann ++ '}' :: suffix)))
      = true := by
  have hfactor_ne : ∀ x ∈ xs, x.2 ≠ []
      ∧ ∀ c ∈ x.2, c ≠ '.' ∧ c ≠ '/' := by
    intro x hx
    have hc := hclass x hx
    refine ⟨hc.1, fun c hcc => ?_⟩
    have hne := simple_char_ne_all (hc.2.1 c hcc)
    exact ⟨hne.1, hne.2.1⟩
  have hshape : pre ++ ('{' :: ann ++ '}' :: suffix)
      = pre ++ '{' :: (ann ++ '}' :: suffix) := by
    simp [List.append_assoc]
  rw [hshape]
  refine Steward.UCUM.validExpr_rendered hpre_ne ?_ ?_ ?_ ?_
    hsuffix ?_ hann_ne hann_chars
  · intro ch hch
    apply clean_char_class hclass
    rw [← hclean]
    exact List.mem_append_left suffix hch
  · intro ch hch
    apply clean_char_class hclass
    rw [← hclean]
    exact List.mem_append_right pre hch
  · intro ch hch
    have hhead : (Steward.Measure.signedFactorChars xs).head?
        = some ch := by
      rw [← hclean]
      cases pre with
      | nil => exact absurd rfl hpre_ne
      | cons c rest => simpa using hch
    exact (Steward.Measure.signedFactorChars_head_ne_separator
      hne hfactor_ne hhead).1
  · intro ch hch
    rw [hclean] at hch
    exact Steward.Measure.signedFactorChars_getLast?_ne_separator
      hfactor_ne hch
  · intro pre' a b ys hdecomp
    apply Steward.Measure.signedFactorChars_no_adjacent_separators
      hfactor_ne pre' a b ys
    rw [← hclean, hdecomp]

private theorem printable_clean {xs : List (Int × List Char)}
    (hclass : ∀ x ∈ xs, FactorClass x) :
    (Steward.Measure.signedFactorChars xs).all
      (fun ch => 33 ≤ ch.toNat && ch.toNat ≤ 126) = true := by
  rw [List.all_eq_true]
  intro ch hch
  have h := simple_char_printable (clean_char_class hclass hch)
  simp [h.1, h.2]

private theorem printable_rendered_clean
    {xs : List (Int × List Char)} {pre ann suffix : List Char}
    (hclass : ∀ x ∈ xs, FactorClass x)
    (hclean : pre ++ suffix
      = Steward.Measure.signedFactorChars xs)
    (hann_print : ∀ c ∈ ann,
      33 ≤ c.toNat ∧ c.toNat ≤ 126) :
    (pre ++ ('{' :: ann ++ '}' :: suffix)).all
      (fun ch => 33 ≤ ch.toNat && ch.toNat ≤ 126) = true := by
  rw [List.all_eq_true]
  intro ch hch
  have hbounds : 33 ≤ ch.toNat ∧ ch.toNat ≤ 126 := by
    rw [List.mem_append] at hch
    cases hch with
    | inl hch =>
      apply simple_char_printable
      apply clean_char_class hclass
      rw [← hclean]
      exact List.mem_append_left suffix hch
    | inr hch =>
      cases hch with
      | head => decide
      | tail _ hch =>
        cases List.mem_append.mp hch with
        | inl hch => exact hann_print ch hch
        | inr hch =>
          cases hch with
          | head => decide
          | tail _ hch =>
            apply simple_char_printable
            apply clean_char_class hclass
            rw [← hclean]
            exact List.mem_append_right pre hch
  simp [hbounds.1, hbounds.2]


private theorem factorClass_append {xs ys : List (Int × List Char)}
    (hxs : ∀ x ∈ xs, FactorClass x)
    (hys : ∀ x ∈ ys, FactorClass x) :
    ∀ x ∈ xs ++ ys, FactorClass x := by
  intro x hx
  rw [List.mem_append] at hx
  cases hx with
  | inl hx => exact hxs x hx
  | inr hx => exact hys x hx

private theorem sign_append {xs ys : List (Int × List Char)}
    (hxs : ∀ x ∈ xs, x.1 = 1 ∨ x.1 = -1)
    (hys : ∀ x ∈ ys, x.1 = 1 ∨ x.1 = -1) :
    ∀ x ∈ xs ++ ys, x.1 = 1 ∨ x.1 = -1 := by
  intro x hx
  rw [List.mem_append] at hx
  cases hx with
  | inl hx => exact hxs x hx
  | inr hx => exact hys x hx

private theorem kind_offset_append {fs gs : List ParsedFactor}
    (hfs : ∀ g ∈ fs, g.kind = .linear ∧ g.offset = Exact.zero)
    (hgs : ∀ g ∈ gs, g.kind = .linear ∧ g.offset = Exact.zero) :
    ∀ g ∈ fs ++ gs, g.kind = .linear ∧ g.offset = Exact.zero := by
  intro g hg
  rw [List.mem_append] at hg
  cases hg with
  | inl hg => exact hfs g hg
  | inr hg => exact hgs g hg

private theorem head_append {xs ys : List (Int × List Char)}
    (hne : xs ≠ [])
    (hhead : ∀ x rest, xs = x :: rest → x.1 = 1) :
    ∀ x rest, xs ++ ys = x :: rest → x.1 = 1 := by
  intro x rest h
  cases xs with
  | nil => exact absurd rfl hne
  | cons y ys' =>
    simp only [List.cons_append] at h
    injection h with h _
    rw [← h]
    exact hhead y ys' rfl

private theorem foldl_add_append_of_left_zero
    {fs gs : List ParsedFactor}
    (hfs : fs.foldl (fun d g => d.add g.dim) Dimension.zero
      = Dimension.zero) :
    (fs ++ gs).foldl (fun d g => d.add g.dim) Dimension.zero
      = gs.foldl (fun d g => d.add g.dim) Dimension.zero := by
  rw [List.foldl_append, hfs]

private theorem foldl_mul_append_crossEq
    {fs gs : List ParsedFactor} {target : Exact}
    (hfs : Exact.crossEq
      (fs.foldl (fun a g => a.mul g.factor) Exact.one) target)
    (hgs : ∀ g ∈ gs, g.factor.crossEq Exact.one)
    (htarget : 0 < target.den) :
    Exact.crossEq
      ((fs ++ gs).foldl (fun a g => a.mul g.factor) Exact.one)
      target := by
  rw [List.foldl_append]
  exact foldl_mul_crossEq_of_crossEq_one gs hgs hfs htarget

/-- The unity factor used after a dimensionless coefficient
    carrying an annotation. -/
private def unityFactor : ParsedFactor :=
  ⟨Dimension.zero, Exact.one, Exact.zero, .linear, "", "1"⟩

private theorem parsesFactors_unity :
    ParsesFactors [(1, ['1'])] [unityFactor] := by
  have h := Steward.Measure.parsesFactor_nat 1 (n := 1) (by decide)
  refine ⟨?_, trivial⟩
  have hfactor : (Exact.ofNat 1).powInt 1 = Exact.one := by
    decide
  rw [hfactor] at h
  exact h


private theorem split_hxs_of_class_sign
    {xs : List (Int × List Char)}
    (hsign : ∀ x ∈ xs, x.1 = 1 ∨ x.1 = -1)
    (hclass : ∀ x ∈ xs, FactorClass x) :
    ∀ x ∈ xs, (x.1 = 1 ∨ x.1 = -1) ∧ x.2 ≠ []
      ∧ ∀ ch ∈ x.2, ch ≠ '.' ∧ ch ≠ '/' ∧ ch ≠ '('
        ∧ ch ≠ ')' ∧ ch ≠ '[' ∧ ch ≠ ']' := by
  intro x hx
  have hc := hclass x hx
  refine ⟨hsign x hx, hc.1, fun ch hch => ?_⟩
  have hne := simple_char_ne_all (hc.2.1 ch hch)
  exact ⟨hne.1, hne.2.1, hne.2.2.1, hne.2.2.2.1,
    hne.2.2.2.2.1, hne.2.2.2.2.2.1⟩

private theorem base_class_sign_head {d : Dimension} :
    (∀ x ∈ (baseFactors d).map (fun s => (1, s.toList)),
      FactorClass x)
    ∧ (∀ x ∈ (baseFactors d).map (fun s => (1, s.toList)),
      x.1 = 1 ∨ x.1 = -1)
    ∧ (∀ (x : Int × List Char) rest,
      (baseFactors d).map (fun s => ((1 : Int), s.toList))
        = x :: rest
      → x.1 = 1) := by
  refine ⟨?_, ?_, ?_⟩
  · intro x hx
    obtain ⟨b, hb, rfl⟩ := List.mem_map.mp hx
    exact factorClass_base hb
  · intro x hx
    obtain ⟨b, hb, rfl⟩ := List.mem_map.mp hx
    exact Or.inl rfl
  · intro x rest h
    cases hbases : baseFactors d with
    | nil => simp [hbases] at h
    | cons b bs =>
      simp [hbases] at h
      obtain ⟨rfl, -⟩ := h
      rfl



private theorem fold_crossEq_one_of_parses_unity
    {fs : List ParsedFactor}
    (hparse : ParsesFactors [(1, ['1'])] fs) :
    Exact.crossEq
      (fs.foldl (fun a g => a.mul g.factor) Exact.one)
      Exact.one := by
  cases fs with
  | nil => exact False.elim hparse
  | cons f fs =>
    cases fs with
    | cons g fs => exact False.elim hparse.2
    | nil =>
      have hexplicit := parsesFactors_unity
      have hf : f = unityFactor := by
        have h1 : Steward.Measure.ParsesFactor 1 ['1'] f :=
          hparse.1
        have h2 : Steward.Measure.ParsesFactor 1 ['1']
            unityFactor := hexplicit.1
        unfold Steward.Measure.ParsesFactor at h1 h2
        rw [h2] at h1
        injection h1 with h1
        exact h1.symm
      subst hf
      simp [unityFactor, Exact.mul, Exact.one, Exact.crossEq]


private theorem utf8Size_pos (c : Char) : 0 < c.utf8Size := by
  unfold Char.utf8Size
  simp only []
  split
  · omega
  · split
    · omega
    · split <;> omega

private theorem isEmpty_false_of_toList_ne_nil {s : String}
    (h : s.toList ≠ []) : s.isEmpty = false := by
  cases s with
  | mk cs =>
    cases cs with
    | nil => simp at h
    | cons c cs =>
      have hpos : 0 < String.utf8ByteSize.go (c :: cs) := by
        simp only [String.utf8ByteSize.go]
        have := utf8Size_pos c
        omega
      unfold String.isEmpty String.endPos String.utf8ByteSize
      have hne : ({ byteIdx :=
          String.utf8ByteSize.go (c :: cs) } : String.Pos)
          ≠ 0 := by
        intro hzero
        injection hzero with hzero
        omega
      simp [hne]

/-- Linear half of pure canonical idempotence: the rendered
    coefficient/base/annotation string validates and re-parses
    to the same dimension/annotation and a cross-equal factor,
    hence canonicalizes to itself. Annotation cleanliness is
    the parser's own invariant (`parseUnit_annotation_chars`)
    at the call site. -/
theorem canonicalFormPure_idempotent_linear
    {u : ParsedUnit} {c : String}
    (hu : u.kind = .linear)
    (hfactor : 0 < u.factor.num ∧ 0 < u.factor.den)
    (hann : ∀ ch ∈ u.annotation.toList,
      33 ≤ ch.toNat ∧ ch.toNat ≤ 126 ∧ ch ≠ '{' ∧ ch ≠ '}')
    (hcanon : canonicalOfParsed u = some c) :
    canonicalFormPure c = some c := by
  obtain ⟨fsB, hparseB, hdimB, hfactorB, hallB⟩ :=
    baseFactors_parse u.dim
  have hkindB : ∀ g ∈ fsB,
      g.kind = .linear ∧ g.offset = Exact.zero :=
    fun g hg => ⟨(hallB g hg).2.1, (hallB g hg).2.2.1⟩
  have hfactorOneB : ∀ g ∈ fsB, g.factor.crossEq Exact.one :=
    fun g hg => (hallB g hg).1
  obtain ⟨hclassB, hsignB, hheadB⟩ :=
    base_class_sign_head (d := u.dim)
  have transform : ∀ (xs : List (Int × List Char))
      (fs : List ParsedFactor) (annChars : List Char),
      (∃ u', Steward.Measure.parseUnit c = some u'
        ∧ u'.original = c
        ∧ u'.annotation = String.mk annChars
        ∧ u'.dim = fs.foldl (fun d g => d.add g.dim)
            Dimension.zero
        ∧ u'.factor.crossEq
            (fs.foldl (fun a g => a.mul g.factor) Exact.one)
        ∧ u'.kind = .linear ∧ u'.family = ""
        ∧ u'.offset = Exact.zero)
      → fs.foldl (fun d g => d.add g.dim) Dimension.zero
          = u.dim
      → String.mk annChars = u.annotation
      → ∃ u', Steward.Measure.parseUnit c = some u'
          ∧ u'.annotation = u.annotation
          ∧ u'.dim = u.dim
          ∧ u'.factor.crossEq
              (fs.foldl (fun a g => a.mul g.factor) Exact.one)
          ∧ u'.kind = .linear := by
    intro xs fs annChars hreparse hdim hannString
    obtain ⟨u', hparse', -, hann', hdim', hfactor', hkind',
      -, -⟩ := hreparse
    exact ⟨u', hparse', by rw [hann', hannString],
      by rw [hdim', hdim], hfactor', hkind'⟩
  have finish_case : ∀ (xs : List (Int × List Char))
      (fs : List ParsedFactor),
      Steward.UCUM.validExpr c = true
      → ParsesFactors xs fs
      → (∀ g ∈ fs, g.kind = .linear ∧ g.offset = Exact.zero)
      → fs.foldl (fun d g => d.add g.dim) Dimension.zero = u.dim
      → Exact.crossEq
          (fs.foldl (fun a g => a.mul g.factor) Exact.one)
          u.factor
      → (∃ u', Steward.Measure.parseUnit c = some u'
          ∧ u'.annotation = u.annotation
          ∧ u'.dim = u.dim
          ∧ u'.factor.crossEq
              (fs.foldl (fun a g => a.mul g.factor) Exact.one)
          ∧ u'.kind = .linear)
      → canonicalFormPure c = some c := by
    intro xs fs hvalid hparse hkind hdim hfactorFold hreparse
    exact canonicalFormPure_fixed_of_reparse hu hfactor hcanon
      hvalid (fold_factor_pos_of_parsesFactors hparse)
      hfactorFold hreparse
  unfold canonicalOfParsed at hcanon
  rw [hu] at hcanon
  simp only [] at hcanon
  by_cases hannEmpty : u.annotation = ""
  · have hannSeg : (if u.annotation.isEmpty then ""
        else "{" ++ u.annotation ++ "}") = "" := by
      have hempty : u.annotation.isEmpty = true := by
        rw [hannEmpty]
        exact rfl
      rw [if_pos hempty]
    rw [hannSeg] at hcanon
    cases hbases : baseFactors u.dim with
    | nil =>
      have hdimZero : u.dim = Dimension.zero := by
        cases fsB with
        | nil => simpa using hdimB.symm
        | cons f fs =>
          rw [hbases] at hparseB
          exact False.elim hparseB
      simp only [hbases, List.isEmpty_nil, Bool.not_true] at hcanon
      cases hseg : coeffSegment u.factor false with
      | none =>
        have hcoeff := coeffSegment_factors hfactor.1 hfactor.2
          (hasBase := false)
        rw [hseg] at hcoeff
        cases hcoeff.1
      | some s =>
        rw [hseg] at hcanon
        have hempty : "".isEmpty = true := rfl
        rw [hempty] at hcanon
        simp at hcanon
        subst hcanon
        have hcoeff := coeffSegment_factors hfactor.1 hfactor.2
          (hasBase := false)
        rw [hseg] at hcoeff
        obtain ⟨xs, fs, hparse, hsigned, hdimFs, hfactorFs,
          hkindFs, hne, hhead, hsign, hdigit, hs1⟩ := hcoeff
        have hclass : ∀ x ∈ xs, FactorClass x :=
          fun x hx => factorClass_digit (hdigit x hx).1
            (hdigit x hx).2
        have hdim : fs.foldl (fun d g => d.add g.dim)
            Dimension.zero = u.dim := by rw [hdimFs, hdimZero]
        have hc_list : s.toList
            = Steward.Measure.signedFactorChars xs := hsigned
        have hvalid : Steward.UCUM.validExpr s = true := by
          have h : s = String.mk
              (Steward.Measure.signedFactorChars xs) := by
            apply String.ext
            show s.toList
              = Steward.Measure.signedFactorChars xs
            exact hsigned
          rw [h]
          exact validExpr_clean hne hclass
        have hprint : s.toList.all
            (fun ch => 33 ≤ ch.toNat && ch.toNat ≤ 126)
            = true := by
          rw [hc_list]
          exact printable_clean hclass
        have hstrip := Steward.Measure.stripAnnotations_simple
          (Steward.Measure.signedFactorChars xs)
          (fun ch hch => by
            have hc := clean_char_class hclass hch
            rcases hc with hc | hc | hc | hc | hc
            · have hne := simple_char_ne_all (Or.inl hc)
              exact ⟨hne.2.2.2.2.2.2.1, hne.2.2.2.2.2.2.2.1,
                hne.2.2.2.2.1, hne.2.2.2.2.2.1⟩
            · have hne := simple_char_ne_all (Or.inr (Or.inl hc))
              exact ⟨hne.2.2.2.2.2.2.1, hne.2.2.2.2.2.2.2.1,
                hne.2.2.2.2.1, hne.2.2.2.2.2.1⟩
            · have hne := simple_char_ne_all
                (Or.inr (Or.inr hc))
              exact ⟨hne.2.2.2.2.2.2.1, hne.2.2.2.2.2.2.2.1,
                hne.2.2.2.2.1, hne.2.2.2.2.2.1⟩
            · subst hc; decide
            · subst hc; decide)
        have hdecimal :=
          Steward.Measure.hasDecimalCoeff_signedFactorChars
            (fun x hx => hclass x hx)
        have hexact : Steward.Measure.lookupExact
              (String.mk (Steward.Measure.signedFactorChars xs))
              = none
            ∨ ∃ u0, Steward.Measure.lookupExact
                (String.mk
                  (Steward.Measure.signedFactorChars xs))
                = some u0
              ∧ u0.dim = fs.foldl (fun d g => d.add g.dim)
                  Dimension.zero
              ∧ u0.factor.crossEq
                  (fs.foldl (fun a g => a.mul g.factor)
                    Exact.one)
              ∧ u0.kind = .linear ∧ u0.family = ""
              ∧ u0.offset = Exact.zero := by
          by_cases hs1' : s = "1"
          · have hxs : xs = [(1, ['1'])] := hs1.mp hs1'
            subst hxs
            exact hexact_unity hdimFs
              (fold_crossEq_one_of_parses_unity hparse)
          · cases xs with
            | nil => exact absurd rfl hne
            | cons x rest =>
              obtain ⟨sign, cs⟩ := x
              have hsign1 : sign = 1 := hhead (sign, cs) rest rfl
              subst hsign1
              cases rest with
              | nil =>
                have hcs_ne : cs ≠ ['1'] := by
                  intro hcs
                  apply hs1'
                  have : s.toList = ['1'] := by
                    rw [hsigned]
                    simp [Steward.Measure.signedFactorChars, hcs]
                  apply String.ext
                  show s.toList = "1".toList
                  rw [this]
                  rfl
                exact hexact_digit_singleton
                  (hdigit (1, cs) (by simp)).2 hcs_ne
              | cons y ys =>
                exact hexact_of_separator hclass
                  (Steward.Measure.signedFactorChars_separator_mem_of_cons_cons)
        exact finish_case xs fs hvalid hparse hkindFs hdim
          hfactorFs
          (transform xs fs []
            (Steward.Measure.parseUnit_of_strip_signed
            (xs := xs) (fs := fs) (annChars := [])
            hprint (hc_list.symm ▸ hstrip) hparse
            (fun g hg => (hkindFs g hg).1)
            (fun g hg => (hkindFs g hg).2)
            hne hhead (split_hxs_of_class_sign hsign hclass)
            hdecimal hexact) hdim (by simp [hannEmpty]))
    | cons b rest =>
      have hbasesAnn : (match baseFactors u.dim with
          | [] => []
          | b' :: rest' => (b' ++ "") :: rest')
          = (b ++ "") :: rest := by rw [hbases]
      rw [hbasesAnn] at hcanon
      simp only [String.append_empty, List.isEmpty_cons,
        Bool.not_false] at hcanon
      cases hseg : coeffSegment u.factor true with
      | none =>
        rw [hseg] at hcanon
        simp only [List.isEmpty_cons, Bool.false_eq_true,
          if_false] at hcanon
        injection hcanon with hc
        subst hc
        have hcoeff := coeffSegment_factors hfactor.1 hfactor.2
          (hasBase := true)
        rw [hseg] at hcoeff
        have hfactorFold : Exact.crossEq
            (fsB.foldl (fun a g => a.mul g.factor) Exact.one)
            u.factor :=
          Steward.Measure.Exact.crossEq_trans hfactorB
            (Steward.Measure.Exact.crossEq_symm hcoeff.2)
            (by decide)
        have hc_list : (String.intercalate "." (b :: rest)).toList
            = Steward.Measure.signedFactorChars
              ((baseFactors u.dim).map (fun s => (1, s.toList))) := by
          rw [hbases, intercalate_dot_cons_toList,
            signedFactorChars_baseFactors_cons]
        have hvalid : Steward.UCUM.validExpr
            (String.intercalate "." (b :: rest)) = true := by
          have h : String.intercalate "." (b :: rest)
              = String.mk (Steward.Measure.signedFactorChars
                ((baseFactors u.dim).map
                  (fun s => (1, s.toList)))) := by
            apply String.ext
            show (String.intercalate "." (b :: rest)).toList
              = Steward.Measure.signedFactorChars
                ((baseFactors u.dim).map (fun s => (1, s.toList)))
            exact hc_list
          rw [h]
          refine validExpr_clean ?_ hclassB
          rw [hbases]
          simp
        have hprint : (String.intercalate "." (b :: rest)).toList.all
            (fun ch => 33 ≤ ch.toNat && ch.toNat ≤ 126)
            = true := by
          rw [hc_list]
          exact printable_clean hclassB
        have hstrip := Steward.Measure.stripAnnotations_simple
          (Steward.Measure.signedFactorChars
            ((baseFactors u.dim).map (fun s => (1, s.toList))))
          (fun ch hch => by
            have hc := clean_char_class hclassB hch
            rcases hc with hc | hc | hc | hc | hc
            · have hne := simple_char_ne_all (Or.inl hc)
              exact ⟨hne.2.2.2.2.2.2.1, hne.2.2.2.2.2.2.2.1,
                hne.2.2.2.2.1, hne.2.2.2.2.2.1⟩
            · have hne := simple_char_ne_all (Or.inr (Or.inl hc))
              exact ⟨hne.2.2.2.2.2.2.1, hne.2.2.2.2.2.2.2.1,
                hne.2.2.2.2.1, hne.2.2.2.2.2.1⟩
            · have hne := simple_char_ne_all (Or.inr (Or.inr hc))
              exact ⟨hne.2.2.2.2.2.2.1, hne.2.2.2.2.2.2.2.1,
                hne.2.2.2.2.1, hne.2.2.2.2.2.1⟩
            · subst hc; decide
            · subst hc; decide)
        have hdecimal :=
          Steward.Measure.hasDecimalCoeff_signedFactorChars
            (fun x hx => hclassB x hx)
        have hexact : Steward.Measure.lookupExact
              (String.mk (Steward.Measure.signedFactorChars
                ((baseFactors u.dim).map
                  (fun s => (1, s.toList)))))
              = none
            ∨ ∃ u0, Steward.Measure.lookupExact
                (String.mk (Steward.Measure.signedFactorChars
                  ((baseFactors u.dim).map
                    (fun s => (1, s.toList)))))
                = some u0
              ∧ u0.dim = fsB.foldl (fun d g => d.add g.dim)
                  Dimension.zero
              ∧ u0.factor.crossEq
                  (fsB.foldl (fun a g => a.mul g.factor)
                    Exact.one)
              ∧ u0.kind = .linear ∧ u0.family = ""
              ∧ u0.offset = Exact.zero := by
          cases rest with
          | nil =>
            have hparse1 : ParsesFactors [(1, b.toList)] fsB := by
              rw [hbases] at hparseB
              simpa using hparseB
            cases fsB with
            | nil => exact False.elim hparse1
            | cons f fs =>
              cases fs with
              | cons g fs => exact False.elim hparse1.2
              | nil =>
                have h := hexact_base_singleton hbases hparse1
                simpa [hbases] using h
          | cons b2 rest2 =>
            refine hexact_of_separator hclassB ?_
            rw [hbases]
            exact Steward.Measure.signedFactorChars_separator_mem_of_cons_cons
        exact finish_case
          ((baseFactors u.dim).map (fun s => (1, s.toList)))
          fsB hvalid hparseB hkindB hdimB
          hfactorFold
          (transform
            ((baseFactors u.dim).map (fun s => (1, s.toList)))
            fsB []
            (Steward.Measure.parseUnit_of_strip_signed
            (xs := (baseFactors u.dim).map
              (fun s => (1, s.toList))) (fs := fsB)
            (annChars := [])
            hprint (hc_list.symm ▸ hstrip) hparseB
            (fun g hg => (hkindB g hg).1)
            (fun g hg => (hkindB g hg).2)
            (by rw [hbases]; simp) hheadB
            (split_hxs_of_class_sign hsignB hclassB)
            hdecimal hexact) hdimB (by simp [hannEmpty]))
      | some s =>
        rw [hseg] at hcanon
        simp only [List.isEmpty_cons, Bool.false_eq_true,
          if_false] at hcanon
        injection hcanon with hc
        subst hc
        have hcoeff := coeffSegment_factors hfactor.1 hfactor.2
          (hasBase := true)
        rw [hseg] at hcoeff
        obtain ⟨xsC, fsC, hparseC, hsignedC, hdimC, hfactorC,
          hkindC, hneC, hheadC, hsignC, hdigitC, hs1⟩ := hcoeff
        have hclassC : ∀ x ∈ xsC, FactorClass x :=
          fun x hx => factorClass_digit (hdigitC x hx).1
            (hdigitC x hx).2
        have hparse : ParsesFactors
            (xsC ++ (baseFactors u.dim).map
              (fun s => (1, s.toList))) (fsC ++ fsB) :=
          Steward.Measure.ParsesFactors_append hparseC hparseB
        have hkind : ∀ g ∈ fsC ++ fsB,
            g.kind = .linear ∧ g.offset = Exact.zero :=
          kind_offset_append hkindC hkindB
        have hdim : (fsC ++ fsB).foldl
            (fun d g => d.add g.dim) Dimension.zero = u.dim := by
          rw [foldl_add_append_of_left_zero hdimC]
          exact hdimB
        have hfactorFold : Exact.crossEq
            ((fsC ++ fsB).foldl (fun a g => a.mul g.factor)
              Exact.one) u.factor :=
          foldl_mul_append_crossEq hfactorC hfactorOneB hfactor.2
        have hclass : ∀ x ∈ xsC ++ (baseFactors u.dim).map
            (fun s => (1, s.toList)), FactorClass x :=
          factorClass_append hclassC hclassB
        have hsign : ∀ x ∈ xsC ++ (baseFactors u.dim).map
            (fun s => (1, s.toList)),
            x.1 = 1 ∨ x.1 = -1 :=
          sign_append hsignC hsignB
        have hc_list : (String.intercalate "."
              (s :: b :: rest)).toList
            = Steward.Measure.signedFactorChars
              (xsC ++ (baseFactors u.dim).map
                (fun s => (1, s.toList))) := by
          have hbase : (baseFactors u.dim).map
                (fun s => ((1 : Int), s.toList))
              = ((1 : Int), b.toList) :: rest.map
                (fun s => ((1 : Int), s.toList)) := by
            rw [hbases]
            rfl
          rw [hbase, signedFactorChars_append_cons xsC
            ((1 : Int), b.toList)
            (rest.map (fun s => ((1 : Int), s.toList)))
            hneC]
          simp only [Int.reduceEq, if_false]
          rw [intercalate_dot_cons_toList, ← hsignedC]
          congr 1
          have hbaseSigned := signedFactorChars_baseFactors_cons
            b rest
          simp only [List.map_cons] at hbaseSigned
          rw [hbaseSigned]
          rfl
        have hvalid : Steward.UCUM.validExpr
            (String.intercalate "." (s :: b :: rest)) = true := by
          have h : String.intercalate "." (s :: b :: rest)
              = String.mk (Steward.Measure.signedFactorChars
                (xsC ++ (baseFactors u.dim).map
                  (fun s => (1, s.toList)))) := by
            apply String.ext
            show (String.intercalate "." (s :: b :: rest)).toList
              = Steward.Measure.signedFactorChars
                (xsC ++ (baseFactors u.dim).map
                  (fun s => (1, s.toList)))
            exact hc_list
          rw [h]
          refine validExpr_clean ?_ hclass
          intro hnil
          cases xsC with
          | nil => exact hneC rfl
          | cons x xs => simp at hnil
        have hprint : (String.intercalate "."
              (s :: b :: rest)).toList.all
            (fun ch => 33 ≤ ch.toNat && ch.toNat ≤ 126)
            = true := by
          rw [hc_list]
          exact printable_clean hclass
        have hstrip := Steward.Measure.stripAnnotations_simple
          (Steward.Measure.signedFactorChars
            (xsC ++ (baseFactors u.dim).map
              (fun s => (1, s.toList))))
          (fun ch hch => by
            have hc := clean_char_class hclass hch
            rcases hc with hc | hc | hc | hc | hc
            · have hne := simple_char_ne_all (Or.inl hc)
              exact ⟨hne.2.2.2.2.2.2.1, hne.2.2.2.2.2.2.2.1,
                hne.2.2.2.2.1, hne.2.2.2.2.2.1⟩
            · have hne := simple_char_ne_all (Or.inr (Or.inl hc))
              exact ⟨hne.2.2.2.2.2.2.1, hne.2.2.2.2.2.2.2.1,
                hne.2.2.2.2.1, hne.2.2.2.2.2.1⟩
            · have hne := simple_char_ne_all (Or.inr (Or.inr hc))
              exact ⟨hne.2.2.2.2.2.2.1, hne.2.2.2.2.2.2.2.1,
                hne.2.2.2.2.1, hne.2.2.2.2.2.1⟩
            · subst hc; decide
            · subst hc; decide)
        have hdecimal :=
          Steward.Measure.hasDecimalCoeff_signedFactorChars
            (fun x hx => hclass x hx)
        have hexact := hexact_of_separator (fs := fsC ++ fsB)
          hclass (by
            refine Or.inl ?_
            rw [← hc_list, intercalate_dot_cons_toList]
            exact List.mem_append_right s.toList
              (List.mem_cons_self '.' _))
        exact finish_case
          (xsC ++ (baseFactors u.dim).map
            (fun s => (1, s.toList)))
          (fsC ++ fsB) hvalid hparse hkind
          hdim hfactorFold
          (transform
            (xsC ++ (baseFactors u.dim).map
              (fun s => (1, s.toList)))
            (fsC ++ fsB) []
            (Steward.Measure.parseUnit_of_strip_signed
            (xs := xsC ++ (baseFactors u.dim).map
              (fun s => (1, s.toList))) (fs := fsC ++ fsB)
            (annChars := [])
            hprint (hc_list.symm ▸ hstrip) hparse
            (fun g hg => (hkind g hg).1)
            (fun g hg => (hkind g hg).2)
            (by
              intro hnil
              cases xsC with
              | nil => exact hneC rfl
              | cons x xs => simp at hnil)
            (head_append hneC hheadC)
            (split_hxs_of_class_sign hsign hclass)
            hdecimal hexact) hdim (by simp [hannEmpty]))
  ·
    have hannSeg : (if u.annotation.isEmpty then ""
        else "{" ++ u.annotation ++ "}")
        = "{" ++ u.annotation ++ "}" := by
      have hempty : u.annotation.isEmpty = false :=
        isEmpty_false_of_toList_ne_nil (by
          intro hlist
          apply hannEmpty
          apply String.ext
          show u.annotation.toList = "".toList
          rw [hlist]
          rfl)
      rw [if_neg (by simp [hempty])]
    rw [hannSeg] at hcanon
    have hann_ne : u.annotation.toList ≠ [] := by
      intro hlist
      apply hannEmpty
      apply String.ext
      show u.annotation.toList = "".toList
      rw [hlist]
      rfl
    have hann_chars : ∀ ch ∈ u.annotation.toList,
        ch ≠ ' ' ∧ ch ≠ '{' ∧ ch ≠ '}' := by
      intro ch hch
      have h := hann ch hch
      refine ⟨fun hc => ?_, h.2.2.1, h.2.2.2⟩
      subst hc
      simp at h
    have hann_print : ∀ ch ∈ u.annotation.toList,
        33 ≤ ch.toNat ∧ ch.toNat ≤ 126 :=
      fun ch hch => ⟨(hann ch hch).1, (hann ch hch).2.1⟩
    cases hbases : baseFactors u.dim with
    | nil =>
      have hdimZero : u.dim = Dimension.zero := by
        cases fsB with
        | nil => simpa using hdimB.symm
        | cons f fs =>
          rw [hbases] at hparseB
          exact False.elim hparseB
      simp only [hbases, List.isEmpty_nil, Bool.not_true] at hcanon
      cases hseg : coeffSegment u.factor false with
      | none =>
        have hcoeff := coeffSegment_factors hfactor.1 hfactor.2
          (hasBase := false)
        rw [hseg] at hcoeff
        cases hcoeff.1
      | some s =>
        rw [hseg] at hcanon
        have hcoeff := coeffSegment_factors hfactor.1 hfactor.2
          (hasBase := false)
        rw [hseg] at hcoeff
        obtain ⟨xsC, fsC, hparseC, hsignedC, hdimC, hfactorC,
          hkindC, hneC, hheadC, hsignC, hdigitC, hs1⟩ := hcoeff
        have hclassC : ∀ x ∈ xsC, FactorClass x :=
          fun x hx => factorClass_digit (hdigitC x hx).1
            (hdigitC x hx).2
        by_cases hs1' : s = "1"
        · have hxs : xsC = [(1, ['1'])] := hs1.mp hs1'
          subst hxs
          have hannSeg_ne : ("{" ++ u.annotation ++ "}").isEmpty
              = false :=
            isEmpty_false_of_toList_ne_nil (by simp)
          rw [hannSeg_ne] at hcanon
          simp only [Bool.false_eq_true, if_false,
            if_pos hs1'] at hcanon
          injection hcanon with hc
          subst hc
          have hdim : fsC.foldl (fun d g => d.add g.dim)
              Dimension.zero = u.dim := by rw [hdimC, hdimZero]
          have hc_list : ("1" ++ "{" ++ u.annotation ++ "}").toList
              = ['1'] ++ ('{' :: u.annotation.toList
                  ++ '}' :: []) := by
            simp [List.append_assoc]
          have hvalid : Steward.UCUM.validExpr
              ("1" ++ "{" ++ u.annotation ++ "}") = true := by
            have h : "1" ++ "{" ++ u.annotation ++ "}"
                = String.mk (['1'] ++ ('{' :: u.annotation.toList
                    ++ '}' :: [])) := by
              apply String.ext
              show ("1" ++ "{" ++ u.annotation ++ "}").toList
                = ['1'] ++ ('{' :: u.annotation.toList
                    ++ '}' :: [])
              exact hc_list
            rw [h]
            refine validExpr_rendered_clean (xs := [(1, ['1'])])
              (by simp) ?_ (by simp) ?_ (Or.inl rfl) hann_ne
              hann_chars
            · intro x hx
              simp at hx
              subst hx
              exact factorClass_digit (by simp)
                (by intro c hc; simp at hc; subst hc; decide)
            · simp [Steward.Measure.signedFactorChars]
          have hprint : ("1" ++ "{" ++ u.annotation
                ++ "}").toList.all
              (fun ch => 33 ≤ ch.toNat && ch.toNat ≤ 126)
              = true := by
            rw [hc_list]
            refine printable_rendered_clean
              (xs := [(1, ['1'])]) ?_ ?_ hann_print
            · intro x hx
              simp at hx
              subst hx
              exact factorClass_digit (by simp)
                (by intro c hc; simp at hc; subst hc; decide)
            · simp [Steward.Measure.signedFactorChars]
          have hstrip := Steward.Measure.stripAnnotations_rendered_last
            (last := ['1']) (annChars := u.annotation.toList)
            (suffix := [])
            (by simp)
            (by intro ch hch; simp at hch; subst hch; decide)
            (Or.inr rfl) hann_ne
            (fun ch hch => ⟨(hann ch hch).2.2.1,
              (hann ch hch).2.2.2⟩)
            (Or.inl rfl) (by simp)
          have hdecimal :=
            Steward.Measure.hasDecimalCoeff_signedFactorChars
              (xs := [(1, ['1'])])
              (fun x hx => by
                simp at hx
                subst hx
                exact factorClass_digit (by simp)
                  (by intro c hc; simp at hc; subst hc; decide))
          have hexact := hexact_unity hdimC
            (fold_crossEq_one_of_parses_unity hparseC)
          exact finish_case [(1, ['1'])] fsC hvalid hparseC
            hkindC hdim hfactorC
            (transform [(1, ['1'])] fsC u.annotation.toList
              (Steward.Measure.parseUnit_of_strip_signed
              (xs := [(1, ['1'])]) (fs := fsC)
              (annChars := u.annotation.toList)
              hprint (hc_list.symm ▸ hstrip) hparseC
              (fun g hg => (hkindC g hg).1)
              (fun g hg => (hkindC g hg).2)
              (by simp) (by intro x rest hx; injection hx with hx _; rw [← hx])
              (split_hxs_of_class_sign
                (by intro x hx; simp at hx; subst hx; exact Or.inl rfl)
                (by
                  intro x hx
                  simp at hx
                  subst hx
                  exact factorClass_digit (by simp)
                    (by intro c hc; simp at hc; subst hc; decide)))
              hdecimal hexact) hdim (by simp))
        · have hannSeg_ne : ("{" ++ u.annotation ++ "}").isEmpty
              = false :=
            isEmpty_false_of_toList_ne_nil (by simp)
          rw [hannSeg_ne] at hcanon
          simp only [Bool.false_eq_true, if_false,
            if_neg hs1'] at hcanon
          injection hcanon with hc
          subst hc
          have hparse : ParsesFactors (xsC ++ [(1, ['1'])])
              (fsC ++ [unityFactor]) :=
            Steward.Measure.ParsesFactors_append hparseC
              parsesFactors_unity
          have hkind : ∀ g ∈ fsC ++ [unityFactor],
              g.kind = .linear ∧ g.offset = Exact.zero :=
            kind_offset_append hkindC (by
              intro g hg
              simp at hg
              subst hg
              exact ⟨rfl, rfl⟩)
          have hdim : (fsC ++ [unityFactor]).foldl
              (fun d g => d.add g.dim) Dimension.zero
              = u.dim := by
            rw [foldl_add_append_of_left_zero hdimC, hdimZero]
            decide
          have hfactorFold : Exact.crossEq
              ((fsC ++ [unityFactor]).foldl
                (fun a g => a.mul g.factor) Exact.one)
              u.factor :=
            foldl_mul_append_crossEq hfactorC (by
              intro g hg
              simp at hg
              subst hg
              simp [unityFactor, Exact.crossEq]) hfactor.2
          have hclass : ∀ x ∈ xsC ++ [(1, ['1'])],
              FactorClass x :=
            factorClass_append hclassC (by
              intro x hx
              simp at hx
              subst hx
              exact factorClass_digit (by simp)
                (by intro c hc; simp at hc; subst hc; decide))
          have hsign : ∀ x ∈ xsC ++ [(1, ['1'])],
              x.1 = 1 ∨ x.1 = -1 :=
            sign_append hsignC (by
              intro x hx
              simp at hx
              subst hx
              exact Or.inl rfl)
          have hclean : (s.toList ++ '.' :: ['1']) ++ []
              = Steward.Measure.signedFactorChars
                (xsC ++ [(1, ['1'])]) := by
            simp only [List.append_nil]
            rw [signedFactorChars_append_cons xsC (1, ['1']) []
              hneC]
            rw [← hsignedC]
            simp [Steward.Measure.signedFactorChars]
          have hc_list : (s ++ ".1"
                ++ ("{" ++ u.annotation ++ "}")).toList
              = (s.toList ++ '.' :: ['1'])
                ++ ('{' :: u.annotation.toList ++ '}' :: []) := by
            simp [List.append_assoc]
          have hvalid : Steward.UCUM.validExpr
              (s ++ ".1" ++ ("{" ++ u.annotation ++ "}"))
              = true := by
            have h : s ++ ".1" ++ ("{" ++ u.annotation ++ "}")
                = String.mk ((s.toList ++ '.' :: ['1'])
                    ++ ('{' :: u.annotation.toList
                      ++ '}' :: [])) := by
              apply String.ext
              show (s ++ ".1"
                  ++ ("{" ++ u.annotation ++ "}")).toList
                = (s.toList ++ '.' :: ['1'])
                  ++ ('{' :: u.annotation.toList ++ '}' :: [])
              exact hc_list
            rw [h]
            refine validExpr_rendered_clean
              (xs := xsC ++ [(1, ['1'])])
              ?_ hclass ?_ hclean (Or.inl rfl) hann_ne
              hann_chars
            · intro hnil
              cases xsC with
              | nil => exact hneC rfl
              | cons x xs => simp at hnil
            · intro hnil
              cases hs : s.toList with
              | nil =>
                have : s = "" := by
                  apply String.ext
                  show s.toList = "".toList
                  rw [hs]
                  rfl
                rw [this] at hsignedC
                simp at hsignedC
                cases xsC with
                | nil => exact hneC rfl
                | cons x xs =>
                  obtain ⟨sign, cs⟩ := x
                  have hcs := (hdigitC (sign, cs) (by simp)).1
                  simp [Steward.Measure.signedFactorChars] at hsignedC
                  cases cs with
                  | nil => exact hcs rfl
                  | cons c cs => simp at hsignedC
              | cons c cs => simp [hs] at hnil
          have hprint : (s ++ ".1"
                ++ ("{" ++ u.annotation ++ "}")).toList.all
              (fun ch => 33 ≤ ch.toNat && ch.toNat ≤ 126)
              = true := by
            rw [hc_list]
            exact printable_rendered_clean hclass hclean
              hann_print
          have hstrip :=
            Steward.Measure.stripAnnotations_rendered_dot_last
            (pre := s.toList) (last := ['1'])
            (annChars := u.annotation.toList) (suffix := [])
            (by
              intro ch hch
              rw [hsignedC] at hch
              have hc := clean_char_class hclassC hch
              rcases hc with hc | hc | hc | hc | hc
              · have hne := simple_char_ne_all (Or.inl hc)
                exact ⟨hne.2.2.2.2.2.2.1, hne.2.2.2.2.2.2.2.1,
                  hne.2.2.2.2.1, hne.2.2.2.2.2.1⟩
              · have hne := simple_char_ne_all (Or.inr (Or.inl hc))
                exact ⟨hne.2.2.2.2.2.2.1, hne.2.2.2.2.2.2.2.1,
                  hne.2.2.2.2.1, hne.2.2.2.2.2.1⟩
              · have hne := simple_char_ne_all (Or.inr (Or.inr hc))
                exact ⟨hne.2.2.2.2.2.2.1, hne.2.2.2.2.2.2.2.1,
                  hne.2.2.2.2.1, hne.2.2.2.2.2.1⟩
              · subst hc; decide
              · subst hc; decide)
            (by simp)
            (by intro ch hch; simp at hch; subst hch; decide)
            (Or.inr rfl) hann_ne
            (fun ch hch => ⟨(hann ch hch).2.2.1,
              (hann ch hch).2.2.2⟩)
            (Or.inl rfl) (by simp)
          have hdecimal :=
            Steward.Measure.hasDecimalCoeff_signedFactorChars
              (fun x hx => hclass x hx)
          have hexact := hexact_of_separator
            (fs := fsC ++ [unityFactor]) hclass (by
              refine Or.inl ?_
              rw [← hclean]
              simp)
          exact finish_case (xsC ++ [(1, ['1'])])
            (fsC ++ [unityFactor]) hvalid hparse hkind hdim
            hfactorFold
            (transform (xsC ++ [(1, ['1'])])
              (fsC ++ [unityFactor]) u.annotation.toList
              (Steward.Measure.parseUnit_of_strip_signed
              (xs := xsC ++ [(1, ['1'])])
              (fs := fsC ++ [unityFactor])
              (annChars := u.annotation.toList)
              hprint (hc_list.symm ▸ (hclean ▸ hstrip)) hparse
              (fun g hg => (hkind g hg).1)
              (fun g hg => (hkind g hg).2)
              (by
                intro hnil
                cases xsC with
                | nil => exact hneC rfl
                | cons x xs => simp at hnil)
              (head_append hneC hheadC)
              (split_hxs_of_class_sign hsign hclass)
              hdecimal hexact) hdim (by simp))
    | cons b rest =>
      have hb_mem : b ∈ baseFactors u.dim := by
        rw [hbases]
        simp
      obtain ⟨hb_head, hb_chars⟩ := baseFactors_chars hb_mem
      have hb_ne : b.toList ≠ [] := by
        obtain ⟨ch, rest', hlist, -⟩ := hb_head
        rw [hlist]
        simp
      have hb_simple : ∀ c ∈ b.toList, c ≠ '.' ∧ c ≠ '/'
          ∧ c ≠ '(' ∧ c ≠ ')' ∧ c ≠ '[' ∧ c ≠ ']'
          ∧ c ≠ '{' ∧ c ≠ '}' := by
        intro c hc
        have h := simple_char_ne_all (hb_chars c hc)
        exact ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.1,
          h.2.2.2.2.2.1, h.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.1⟩
      have hfoldr_simple : ∀ ss : List String,
          (∀ s ∈ ss, s ∈ baseFactors u.dim)
          → ∀ c ∈ ss.foldr
              (fun t a => '.' :: t.toList ++ a) [],
            c ≠ '{' ∧ c ≠ '}' ∧ c ≠ '[' ∧ c ≠ ']' := by
        intro ss
        induction ss with
        | nil => intro _ c hc; simp at hc
        | cons s ss ih =>
          intro hmem c hc
          simp only [List.foldr_cons] at hc
          cases hc with
          | head =>
            exact ⟨by decide, by decide, by decide, by decide⟩
          | tail _ hc =>
            cases List.mem_append.mp hc with
            | inl hc =>
              have h := simple_char_ne_all
                ((baseFactors_chars
                  (hmem s (by simp))).2 c hc)
              exact ⟨h.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.1,
                h.2.2.2.2.1, h.2.2.2.2.2.1⟩
            | inr hc =>
              exact ih (fun t ht =>
                hmem t (List.mem_cons_of_mem s ht)) c hc
      have hsuffix_simple : ∀ c ∈ rest.foldr
            (fun t a => '.' :: t.toList ++ a) [],
          c ≠ '{' ∧ c ≠ '}' ∧ c ≠ '[' ∧ c ≠ ']' :=
        hfoldr_simple rest (fun s hs => by
          rw [hbases]
          exact List.mem_cons_of_mem b hs)
      have hsuffix_shape : rest.foldr
              (fun t a => '.' :: t.toList ++ a) [] = []
            ∨ ∃ r, rest.foldr
              (fun t a => '.' :: t.toList ++ a) []
              = '.' :: r := by
        cases rest with
        | nil => exact Or.inl rfl
        | cons x xs =>
          exact Or.inr ⟨x.toList ++ xs.foldr
            (fun t a => '.' :: t.toList ++ a) [], rfl⟩
      have hann_braces : ∀ ch ∈ u.annotation.toList,
          ch ≠ '{' ∧ ch ≠ '}' :=
        fun ch hch => ⟨(hann ch hch).2.2.1, (hann ch hch).2.2.2⟩
      have hbasesAnn : (match baseFactors u.dim with
          | [] => []
          | b' :: rest' =>
            (b' ++ ("{" ++ u.annotation ++ "}")) :: rest')
          = (b ++ ("{" ++ u.annotation ++ "}")) :: rest := by
        rw [hbases]
      rw [hbasesAnn] at hcanon
      simp only [List.isEmpty_cons, Bool.not_false] at hcanon
      cases hseg : coeffSegment u.factor true with
      | none =>
        rw [hseg] at hcanon
        simp only [List.isEmpty_cons, Bool.false_eq_true,
          if_false] at hcanon
        injection hcanon with hc
        subst hc
        have hcoeff := coeffSegment_factors hfactor.1 hfactor.2
          (hasBase := true)
        rw [hseg] at hcoeff
        have hfactorFold : Exact.crossEq
            (fsB.foldl (fun a g => a.mul g.factor) Exact.one)
            u.factor :=
          Steward.Measure.Exact.crossEq_trans hfactorB
            (Steward.Measure.Exact.crossEq_symm hcoeff.2)
            (by decide)
        have hclean : b.toList ++ rest.foldr
              (fun t a => '.' :: t.toList ++ a) []
            = Steward.Measure.signedFactorChars
              ((baseFactors u.dim).map
                (fun s => (1, s.toList))) := by
          rw [hbases, signedFactorChars_baseFactors_cons]
        have hc_list : (String.intercalate "."
              ((b ++ ("{" ++ u.annotation ++ "}"))
                :: rest)).toList
            = b.toList ++ ('{' :: u.annotation.toList
                ++ '}' :: rest.foldr
                  (fun t a => '.' :: t.toList ++ a) []) := by
          rw [intercalate_dot_cons_toList]
          simp [List.append_assoc]
        have hvalid : Steward.UCUM.validExpr
            (String.intercalate "."
              ((b ++ ("{" ++ u.annotation ++ "}"))
                :: rest)) = true := by
          have h : String.intercalate "."
                ((b ++ ("{" ++ u.annotation ++ "}"))
                  :: rest)
              = String.mk (b.toList
                  ++ ('{' :: u.annotation.toList
                    ++ '}' :: rest.foldr
                      (fun t a => '.' :: t.toList ++ a)
                      [])) := by
            apply String.ext
            show (String.intercalate "."
                  ((b ++ ("{" ++ u.annotation ++ "}"))
                    :: rest)).toList
                = b.toList ++ ('{' :: u.annotation.toList
                    ++ '}' :: rest.foldr
                      (fun t a => '.' :: t.toList ++ a) [])
            exact hc_list
          rw [h]
          refine validExpr_rendered_clean
            (xs := (baseFactors u.dim).map
              (fun s => (1, s.toList)))
            ?_ hclassB hb_ne hclean hsuffix_shape hann_ne
            hann_chars
          rw [hbases]
          simp
        have hprint : (String.intercalate "."
              ((b ++ ("{" ++ u.annotation ++ "}"))
                :: rest)).toList.all
            (fun ch => 33 ≤ ch.toNat && ch.toNat ≤ 126)
            = true := by
          rw [hc_list]
          exact printable_rendered_clean hclassB hclean
            hann_print
        have hstrip :=
          Steward.Measure.stripAnnotations_rendered_last
          (last := b.toList)
          (annChars := u.annotation.toList)
          (suffix := rest.foldr
            (fun t a => '.' :: t.toList ++ a) [])
          hb_ne hb_simple (Or.inl hb_head) hann_ne
          hann_braces hsuffix_shape hsuffix_simple
        have hdecimal :=
          Steward.Measure.hasDecimalCoeff_signedFactorChars
            (fun x hx => hclassB x hx)
        have hexact : Steward.Measure.lookupExact
              (String.mk (Steward.Measure.signedFactorChars
                ((baseFactors u.dim).map
                  (fun s => (1, s.toList)))))
              = none
            ∨ ∃ u0, Steward.Measure.lookupExact
                (String.mk (Steward.Measure.signedFactorChars
                  ((baseFactors u.dim).map
                    (fun s => (1, s.toList)))))
                = some u0
              ∧ u0.dim = fsB.foldl (fun d g => d.add g.dim)
                  Dimension.zero
              ∧ u0.factor.crossEq
                  (fsB.foldl (fun a g => a.mul g.factor)
                    Exact.one)
              ∧ u0.kind = .linear ∧ u0.family = ""
              ∧ u0.offset = Exact.zero := by
          cases rest with
          | nil =>
            have hparse1 : ParsesFactors [(1, b.toList)] fsB := by
              rw [hbases] at hparseB
              simpa using hparseB
            cases fsB with
            | nil => exact False.elim hparse1
            | cons f fs =>
              cases fs with
              | cons g fs => exact False.elim hparse1.2
              | nil =>
                have h := hexact_base_singleton hbases hparse1
                simpa [hbases] using h
          | cons b2 rest2 =>
            refine hexact_of_separator hclassB ?_
            rw [hbases]
            exact Steward.Measure.signedFactorChars_separator_mem_of_cons_cons
        exact finish_case
          ((baseFactors u.dim).map (fun s => (1, s.toList)))
          fsB hvalid hparseB hkindB hdimB
          hfactorFold
          (transform
            ((baseFactors u.dim).map (fun s => (1, s.toList)))
            fsB u.annotation.toList
            (Steward.Measure.parseUnit_of_strip_signed
            (xs := (baseFactors u.dim).map
              (fun s => (1, s.toList))) (fs := fsB)
            (annChars := u.annotation.toList)
            hprint (hc_list.symm ▸ (hclean ▸ hstrip)) hparseB
            (fun g hg => (hkindB g hg).1)
            (fun g hg => (hkindB g hg).2)
            (by rw [hbases]; simp) hheadB
            (split_hxs_of_class_sign hsignB hclassB)
            hdecimal hexact) hdimB (by simp))
      | some s =>
        rw [hseg] at hcanon
        simp only [List.isEmpty_cons, Bool.false_eq_true,
          if_false] at hcanon
        injection hcanon with hc
        subst hc
        have hcoeff := coeffSegment_factors hfactor.1 hfactor.2
          (hasBase := true)
        rw [hseg] at hcoeff
        obtain ⟨xsC, fsC, hparseC, hsignedC, hdimC, hfactorC,
          hkindC, hneC, hheadC, hsignC, hdigitC, hs1⟩ := hcoeff
        have hclassC : ∀ x ∈ xsC, FactorClass x :=
          fun x hx => factorClass_digit (hdigitC x hx).1
            (hdigitC x hx).2
        have hparse : ParsesFactors
            (xsC ++ (baseFactors u.dim).map
              (fun s => (1, s.toList))) (fsC ++ fsB) :=
          Steward.Measure.ParsesFactors_append hparseC hparseB
        have hkind : ∀ g ∈ fsC ++ fsB,
            g.kind = .linear ∧ g.offset = Exact.zero :=
          kind_offset_append hkindC hkindB
        have hdim : (fsC ++ fsB).foldl
            (fun d g => d.add g.dim) Dimension.zero = u.dim := by
          rw [foldl_add_append_of_left_zero hdimC]
          exact hdimB
        have hfactorFold : Exact.crossEq
            ((fsC ++ fsB).foldl (fun a g => a.mul g.factor)
              Exact.one) u.factor :=
          foldl_mul_append_crossEq hfactorC hfactorOneB hfactor.2
        have hclass : ∀ x ∈ xsC ++ (baseFactors u.dim).map
            (fun s => (1, s.toList)), FactorClass x :=
          factorClass_append hclassC hclassB
        have hsign : ∀ x ∈ xsC ++ (baseFactors u.dim).map
            (fun s => (1, s.toList)),
            x.1 = 1 ∨ x.1 = -1 :=
          sign_append hsignC hsignB
        have hclean : (s.toList ++ '.' :: b.toList)
              ++ rest.foldr
                (fun t a => '.' :: t.toList ++ a) []
            = Steward.Measure.signedFactorChars
              (xsC ++ (baseFactors u.dim).map
                (fun s => (1, s.toList))) := by
          have hbase : (baseFactors u.dim).map
                (fun s => ((1 : Int), s.toList))
              = ((1 : Int), b.toList) :: rest.map
                (fun s => ((1 : Int), s.toList)) := by
            rw [hbases]
            rfl
          rw [hbase, signedFactorChars_append_cons xsC
            ((1 : Int), b.toList)
            (rest.map (fun s => ((1 : Int), s.toList)))
            hneC]
          simp only [Int.reduceEq, if_false]
          rw [← hsignedC]
          have hbaseSigned := signedFactorChars_baseFactors_cons
            b rest
          simp only [List.map_cons] at hbaseSigned
          rw [hbaseSigned]
          simp [List.append_assoc]
        have hc_list : (String.intercalate "."
              (s :: (b ++ ("{" ++ u.annotation ++ "}"))
                :: rest)).toList
            = (s.toList ++ '.' :: b.toList)
              ++ ('{' :: u.annotation.toList
                ++ '}' :: rest.foldr
                  (fun t a => '.' :: t.toList ++ a) []) := by
          rw [intercalate_dot_cons_toList]
          simp [List.append_assoc]
        have hvalid : Steward.UCUM.validExpr
            (String.intercalate "."
              (s :: (b ++ ("{" ++ u.annotation ++ "}"))
                :: rest)) = true := by
          have h : String.intercalate "."
                (s :: (b ++ ("{" ++ u.annotation ++ "}"))
                  :: rest)
              = String.mk ((s.toList ++ '.' :: b.toList)
                  ++ ('{' :: u.annotation.toList
                    ++ '}' :: rest.foldr
                      (fun t a => '.' :: t.toList ++ a)
                      [])) := by
            apply String.ext
            show (String.intercalate "."
                  (s :: (b ++ ("{" ++ u.annotation ++ "}"))
                    :: rest)).toList
                = (s.toList ++ '.' :: b.toList)
                  ++ ('{' :: u.annotation.toList
                    ++ '}' :: rest.foldr
                      (fun t a => '.' :: t.toList ++ a) [])
            exact hc_list
          rw [h]
          refine validExpr_rendered_clean
            (xs := xsC ++ (baseFactors u.dim).map
              (fun s => (1, s.toList)))
            ?_ hclass ?_ hclean hsuffix_shape hann_ne
            hann_chars
          · intro hnil
            cases xsC with
            | nil => exact hneC rfl
            | cons x xs => simp at hnil
          · cases hs : s.toList with
            | nil => simp [hs]
            | cons c cs => simp [hs]
        have hprint : (String.intercalate "."
              (s :: (b ++ ("{" ++ u.annotation ++ "}"))
                :: rest)).toList.all
            (fun ch => 33 ≤ ch.toNat && ch.toNat ≤ 126)
            = true := by
          rw [hc_list]
          exact printable_rendered_clean hclass hclean
            hann_print
        have hstrip :=
          Steward.Measure.stripAnnotations_rendered_dot_last
          (pre := s.toList) (last := b.toList)
          (annChars := u.annotation.toList)
          (suffix := rest.foldr
            (fun t a => '.' :: t.toList ++ a) [])
          (by
            intro ch hch
            rw [hsignedC] at hch
            have hc := clean_char_class hclassC hch
            rcases hc with hc | hc | hc | hc | hc
            · have hne := simple_char_ne_all (Or.inl hc)
              exact ⟨hne.2.2.2.2.2.2.1, hne.2.2.2.2.2.2.2.1,
                hne.2.2.2.2.1, hne.2.2.2.2.2.1⟩
            · have hne := simple_char_ne_all (Or.inr (Or.inl hc))
              exact ⟨hne.2.2.2.2.2.2.1, hne.2.2.2.2.2.2.2.1,
                hne.2.2.2.2.1, hne.2.2.2.2.2.1⟩
            · have hne := simple_char_ne_all (Or.inr (Or.inr hc))
              exact ⟨hne.2.2.2.2.2.2.1, hne.2.2.2.2.2.2.2.1,
                hne.2.2.2.2.1, hne.2.2.2.2.2.1⟩
            · subst hc; decide
            · subst hc; decide)
          hb_ne hb_simple (Or.inl hb_head) hann_ne
          hann_braces hsuffix_shape hsuffix_simple
        have hdecimal :=
          Steward.Measure.hasDecimalCoeff_signedFactorChars
            (fun x hx => hclass x hx)
        have hexact := hexact_of_separator (fs := fsC ++ fsB)
          hclass (by
            refine Or.inl ?_
            rw [← hclean]
            exact List.mem_append_left _
              (List.mem_append_right s.toList
                (List.mem_cons_self '.' b.toList)))
        exact finish_case
          (xsC ++ (baseFactors u.dim).map
            (fun s => (1, s.toList)))
          (fsC ++ fsB) hvalid hparse hkind
          hdim hfactorFold
          (transform
            (xsC ++ (baseFactors u.dim).map
              (fun s => (1, s.toList)))
            (fsC ++ fsB) u.annotation.toList
            (Steward.Measure.parseUnit_of_strip_signed
            (xs := xsC ++ (baseFactors u.dim).map
              (fun s => (1, s.toList))) (fs := fsC ++ fsB)
            (annChars := u.annotation.toList)
            hprint (hc_list.symm ▸ (hclean ▸ hstrip)) hparse
            (fun g hg => (hkind g hg).1)
            (fun g hg => (hkind g hg).2)
            (by
              intro hnil
              cases xsC with
              | nil => exact hneC rfl
              | cons x xs => simp at hnil)
            (head_append hneC hheadC)
            (split_hxs_of_class_sign hsign hclass)
            hdecimal hexact) hdim (by simp))

/-- Pure canonical idempotence, unconditional: every
    expression whose pure canonical form exists canonicalizes
    to itself. Fenced kinds return the original string;
    linear kinds go through the render–parse inverse, with
    factor positivity and annotation cleanliness discharged
    by the parser's own invariants. The locked subclass is
    therefore every admitted expression. -/
theorem canonicalFormPure_idempotent {expr c : String}
    (h : canonicalFormPure expr = some c) :
    canonicalFormPure c = some c := by
  unfold canonicalFormPure at h
  split at h
  · rename_i hvalid
    cases hparse : Steward.Measure.parseUnit expr with
    | none => simp [hparse] at h
    | some u =>
      simp only [hparse, Option.bind_some] at h
      by_cases hk : u.kind = .linear
      · exact canonicalFormPure_idempotent_linear hk
          (Steward.Measure.parseUnit_factor_positive hparse)
          (Steward.Measure.parseUnit_annotation_chars hparse)
          h
      · exact canonicalFormPure_idempotent_fenced hvalid
          hparse hk h
  · simp at h

/-- The locked subclass statement, now a corollary of the
    unconditional theorem. -/
theorem canonicalFormPure_idempotent_subclass
    {expr c : String}
    (_hsub : PureCanonicalSubclass expr)
    (h : canonicalFormPure expr = some c) :
    canonicalFormPure c = some c :=
  canonicalFormPure_idempotent h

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

/-- mm[Hg] expands with its essence factor (ruling C family,
    exact physical value carried beside in Measure),
    normalized: 133322/1000 = 66661/500. -/
theorem canonical_mmHg :
    canonicalForm "mm[Hg]" =
      some "66661/500.kg.m-1.s-2" := by decide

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

/-- Canonical parser soundness (2026-12-22): success means
    valid expression, successful Measure parse, and a
    defined canonical form of that parse — nothing else is
    admitted. -/
theorem canonicalFormPure_sound {expr c : String}
    (h : canonicalFormPure expr = some c) :
    Steward.UCUM.validExpr expr = true
    ∧ ∃ u, Steward.Measure.parseUnit expr = some u
      ∧ canonicalOfParsed u = some c := by
  unfold canonicalFormPure at h
  split at h
  · rename_i hv
    cases hp : Steward.Measure.parseUnit expr with
    | none => simp [hp] at h
    | some u =>
      simp only [hp, Option.bind_some] at h
      exact ⟨hv, u, rfl, h⟩
  · cases h

/-- Canonical parser completeness, declared-grammar
    relative: valid + parses + canonical defined implies
    pure canonical form succeeds with that value. With
    soundness, admission is exactly the declared triple;
    UCUM-wide completeness remains the coverage counts,
    not this theorem. -/
theorem canonicalFormPure_complete {expr c : String}
    {u : Steward.Measure.ParsedUnit}
    (hv : Steward.UCUM.validExpr expr = true)
    (hp : Steward.Measure.parseUnit expr = some u)
    (hc : canonicalOfParsed u = some c) :
    canonicalFormPure expr = some c := by
  unfold canonicalFormPure
  rw [if_pos hv, hp]; exact hc

/-- Admission equals the locked subclass: positivity is
    discharged for every parse, so no admitted expression
    sits outside `PureCanonicalSubclass`. -/
theorem canonicalFormPure_admitted_iff_subclass
    {expr c : String} :
    canonicalFormPure expr = some c
      ↔ PureCanonicalSubclass expr ∧
        ∃ u, Steward.Measure.parseUnit expr = some u
          ∧ canonicalOfParsed u = some c := by
  constructor
  · intro h
    obtain ⟨hv, u, hp, hc⟩ := canonicalFormPure_sound h
    exact ⟨⟨u, c, hv, hp, hc,
      Or.inr (Steward.Measure.parseUnit_factor_positive hp)⟩,
      u, hp, hc⟩
  · rintro ⟨⟨u, c', hv, hp, hc', _⟩, u₂, hp₂, hc₂⟩
    rw [hp] at hp₂; injection hp₂ with hp₂; subst hp₂
    exact canonicalFormPure_complete hv hp hc₂

end Steward.UCUMCanonical
