/-
  Steward.Algebra — Ring 1 quantity algebra (Tranche 1,
  2026-12-27): addition, subtraction, scalar action, interval
  containment, canonical-conversion commutation, and the
  general laws of Steward.DosingMath's combine/divide/cancel
  primitives. Post-v0.2.0 and unminted: not covered by the
  v0.2.0 DOI (10.5281/zenodo.25501297) until a later version
  is minted on David's word.

  Declared algebra, stated before any verdict:

  * `addQ` / linear `subQ`: same annotation (grain), same
    dimension, both linear — or both equivalent in the same
    declared family. The right operand is converted into the
    left unit through `Measure.convert`, so 500 mg + 1 g is
    1500 mg and {beats} never adds to {cells} or to a plain
    count. Result unit is the left unit, printed.
  * Affine addition is refused: 20 Cel + 10 Cel is `none`, a
    point plus a point is not a point. Affine subtraction is
    the declared exception: point minus point is a linear
    difference, in a synthetic `differenceUnit` (kind linear,
    offset zero, canonical suffixed `-difference` — declared
    not-a-UCUM-code, never parseable back into an affine
    point). Affine minus linear and linear minus affine are
    refused in this tranche, printed as `none`.
  * Logarithmic, arbitrary and special kinds refuse every
    operation here, scalar action included. Scalar multiply /
    divide act on linear and equivalent quantities only;
    division by a zero scalar refuses.
  * Quantity multiply / divide are not re-invented: they are
    `DosingMath.mulTyped` / `divTyped` (grain-checked, fenced
    kinds refuse, dimensions add/subtract). This module proves
    their general laws and failure propagation.
  * Intervals are `Measure.Interval` (exact endpoints).
    Containment and subset are Bool-decided by cross-
    multiplication; order laws are stated in the positive-
    denominator regime parsed magnitudes supply, because
    `Exact.le` with a zero denominator is degenerate exactly
    as `Exact.crossEq` is.
  * Canonical commutation: converting through a target that
    already agrees canonically (canonical, factor, offset)
    is the identity on the quantity (`convert_canonical_self`
    reused), so it commutes with any further conversion; and
    `canonicalFormPure` is idempotent, so canonicalize-then-
    convert and convert-then-canonicalize agree on the
    declared example.

  Limits printed: `addQ` toBase/commutativity laws carry an
  explicit zero-offset hypothesis on the left unit (parsed
  linear units satisfy it, but no public parser lemma states
  it yet, so the hypothesis is not smuggled). Equivalent-kind
  addition stays inside its family; there is no cross-family
  or affine-plus-difference algebra in this tranche. No
  axiom, no sorry, no `:= True`, no native_decide. The
  kernel decides.
-/
import Steward.DosingMath
import Steward.UCUMCanonical

namespace Steward.Algebra

open Steward.Measure (Exact Quantity ParsedUnit UnitKind Interval
  convert quantity)
open Steward.DosingMath (combineUnit divideUnit mulTyped divTyped
  cancelMass concentrationRate convertToCode)

/-! ## Addition and subtraction of quantities -/

/-- Addable pair: same grain (annotation and derived grain
    tag set, tag-carrying ruling 2026-12-27), same dimension,
    both linear or both equivalent in one declared family.
    Affine, logarithmic, arbitrary and special kinds are not
    addable, ever, in this tranche. -/
def Addable (a b : Quantity) : Prop :=
  a.unit.annotation = b.unit.annotation
    ∧ a.unit.dim = b.unit.dim
    ∧ (a.unit.kind = .linear ∨ a.unit.kind = .equivalent)
    ∧ (b.unit.kind = .linear ∨ b.unit.kind = .equivalent)
    ∧ ((a.unit.kind = .equivalent ∨ b.unit.kind = .equivalent) →
        a.unit.kind = .equivalent ∧ b.unit.kind = .equivalent
          ∧ a.unit.family = b.unit.family)
    ∧ a.unit.grainTags = b.unit.grainTags

instance (a b : Quantity) : Decidable (Addable a b) := by
  unfold Addable; infer_instance

/-- Affine pair: same grain, same dimension, both affine
    points. Only subtraction is defined on such a pair. -/
def AffinePair (a b : Quantity) : Prop :=
  a.unit.annotation = b.unit.annotation
    ∧ a.unit.dim = b.unit.dim
    ∧ a.unit.kind = .affine
    ∧ b.unit.kind = .affine

instance (a b : Quantity) : Decidable (AffinePair a b) := by
  unfold AffinePair; infer_instance

/-- The declared linear difference unit of an affine unit:
    same dimension, factor, annotation and family; kind
    linear, offset zero, and a canonical/original spelling
    suffixed `-difference` so the result can never be read
    back as the affine point unit it came from. -/
def differenceUnit (u : ParsedUnit) : ParsedUnit :=
  ⟨u.original ++ "-difference", u.canonical ++ "-difference",
    u.annotation, u.dim, u.factor, Exact.zero, .linear,
    u.family⟩

/-- Add two quantities, result in the left unit, or `none`:
    grain mismatch, dimension mismatch, affine/fenced kind,
    or equivalent-family mismatch all refuse. -/
def addQ (a b : Quantity) : Option Quantity :=
  if Addable a b then
    (convert b a.unit).map
      (fun b' => ⟨a.value.add b'.value, a.unit⟩)
  else none

/-- Subtract two quantities, result in the left unit, or
    `none`. Linear/equivalent pairs subtract in the left
    unit; an affine pair subtracts to the declared linear
    difference unit; every mixed or fenced pair refuses. -/
def subQ (a b : Quantity) : Option Quantity :=
  if Addable a b then
    (convert b a.unit).map
      (fun b' => ⟨a.value.sub b'.value, a.unit⟩)
  else if AffinePair a b then
    some ⟨(a.toBase.sub b.toBase).div a.unit.factor,
      differenceUnit a.unit⟩
  else none

theorem addQ_none_of_not_addable {a b : Quantity}
    (h : ¬ Addable a b) : addQ a b = none := by
  unfold addQ; rw [if_neg h]

/-- Affine addition is refused, on either side: a point plus
    a point is not a point. -/
theorem addQ_affine_refused {a b : Quantity}
    (h : a.unit.kind = .affine ∨ b.unit.kind = .affine) :
    addQ a b = none := by
  apply addQ_none_of_not_addable
  intro hadd
  rcases h with h | h
  · rcases hadd.2.2.1 with h' | h' <;> rw [h] at h' <;> cases h'
  · rcases hadd.2.2.2.1 with h' | h' <;> rw [h] at h' <;> cases h'

theorem addQ_annotation_mismatch {a b : Quantity}
    (h : a.unit.annotation ≠ b.unit.annotation) :
    addQ a b = none :=
  addQ_none_of_not_addable (fun hadd => h hadd.1)

theorem addQ_dim_mismatch {a b : Quantity}
    (h : a.unit.dim ≠ b.unit.dim) : addQ a b = none :=
  addQ_none_of_not_addable (fun hadd => h hadd.2.1)

/-- An addable pair always adds: the conversion of the right
    operand into the left unit cannot fail once grain,
    dimension, kind and family agree. -/
theorem addQ_some_of_addable {a b : Quantity}
    (h : Addable a b) : ∃ q, addQ a b = some q := by
  obtain ⟨hann, hdim, hka, hkb, heq, htags⟩ := h
  have hconv : ∃ b', convert b a.unit = some b' := by
    unfold convert
    rw [if_neg (by simp [hann.symm]), if_neg (by simp [hdim.symm])]
    rw [if_neg (by
      rcases hka with h' | h' <;> rcases hkb with h'' | h'' <;>
        simp [h', h''])]
    rw [if_neg (by
      by_cases h1 : b.unit.kind = .equivalent
      · have h2 := heq (Or.inr h1)
        simp [h1, h2.1, h2.2.2, htags.symm]
      · by_cases h2 : a.unit.kind = .equivalent
        · exact absurd (heq (Or.inl h2)).2.1 h1
        · simp [h1, h2, htags.symm])]
    split
    · exact ⟨b, rfl⟩
    · exact ⟨_, rfl⟩
  obtain ⟨b', hb'⟩ := hconv
  exact ⟨⟨a.value.add b'.value, a.unit⟩, by
    unfold addQ; rw [if_pos ⟨hann, hdim, hka, hkb, heq, htags⟩, hb']; rfl⟩

/-- Characterization of a successful addition: result unit
    is the left unit, the pair was addable, and the value is
    the left value plus the right value converted left. -/
theorem addQ_some_iff {a b q : Quantity} :
    addQ a b = some q ↔
      Addable a b ∧ ∃ b', convert b a.unit = some b'
        ∧ q = ⟨a.value.add b'.value, a.unit⟩ := by
  unfold addQ
  split
  · rename_i hadd
    constructor
    · intro h
      refine ⟨hadd, ?_⟩
      cases hc : convert b a.unit with
      | none => simp [hc] at h
      | some b' =>
        rw [hc] at h
        cases h
        exact ⟨b', rfl, rfl⟩
    · rintro ⟨-, b', hb', rfl⟩
      simp [hb']
  · rename_i hadd
    constructor
    · intro h; cases h
    · rintro ⟨hadd', -⟩; exact absurd hadd' hadd

/-- Base-value law for addition, positive regime, zero-offset
    left unit stated as a hypothesis (see module limits):
    the sum's base value is the sum of the base values. -/
theorem addQ_toBase_crossEq {a b q : Quantity}
    (h : addQ a b = some q)
    (hoff : a.unit.offset = Exact.zero)
    (hfnum : 0 < a.unit.factor.num)
    (hfden : 0 < a.unit.factor.den)
    (havden : 0 < a.value.den) (hbvden : 0 < b.value.den)
    (hbfden : 0 < b.unit.factor.den)
    (hboden : 0 < b.unit.offset.den)
    (haoden : 0 < a.unit.offset.den) :
    q.toBase.crossEq (a.toBase.add b.toBase) := by
  obtain ⟨-, b', hb', rfl⟩ := addQ_some_iff.mp h
  have hb'den : 0 < b'.value.den :=
    Steward.Measure.convert_value_den_pos hb' hbvden hbfden
      hboden hfnum haoden
  have hfo := Steward.Measure.convert_unit_factor_offset hb'
  have hb'base : b'.toBase.crossEq b.toBase :=
    Steward.Measure.convert_toBase_crossEq hb' hfnum
  show (((a.value.add b'.value).mul a.unit.factor).add
      a.unit.offset).crossEq (a.toBase.add b.toBase)
  rw [hoff]
  refine Exact.crossEq_trans
    (Steward.Measure.exact_add_zero_cross _) ?_
    (Exact.mul_den_pos (Exact.add_den_pos havden hb'den) hfden)
  refine Exact.crossEq_trans (Exact.add_mul_cross _ _ _) ?_
    (Exact.add_den_pos (Exact.mul_den_pos havden hfden)
      (Exact.mul_den_pos hb'den hfden))
  have ha_base : (a.value.mul a.unit.factor).crossEq a.toBase := by
    show (a.value.mul a.unit.factor).crossEq
      ((a.value.mul a.unit.factor).add a.unit.offset)
    rw [hoff]
    exact Exact.crossEq_symm
      (Steward.Measure.exact_add_zero_cross _)
  have hb'_base : (b'.value.mul a.unit.factor).crossEq b.toBase := by
    refine Exact.crossEq_trans ?_ hb'base
      (Quantity.toBase_den_pos hb'den
        (hfo.1.symm ▸ hfden) (hfo.2.symm ▸ haoden))
    show (b'.value.mul a.unit.factor).crossEq
      ((b'.value.mul b'.unit.factor).add b'.unit.offset)
    rw [hfo.1, hfo.2, hoff]
    exact Exact.crossEq_symm
      (Steward.Measure.exact_add_zero_cross _)
  exact Exact.crossEq_add ha_base hb'_base

/-- Addition commutes at base value, same positive regime:
    both orders land on the same base magnitude even though
    the printed result units differ (left unit wins). -/
theorem addQ_comm_toBase {a b q₁ q₂ : Quantity}
    (h₁ : addQ a b = some q₁) (h₂ : addQ b a = some q₂)
    (hoffa : a.unit.offset = Exact.zero)
    (hoffb : b.unit.offset = Exact.zero)
    (hfanum : 0 < a.unit.factor.num)
    (hfbnum : 0 < b.unit.factor.num)
    (hfaden : 0 < a.unit.factor.den)
    (hfbden : 0 < b.unit.factor.den)
    (havden : 0 < a.value.den) (hbvden : 0 < b.value.den)
    (haoden : 0 < a.unit.offset.den)
    (hboden : 0 < b.unit.offset.den) :
    q₁.toBase.crossEq q₂.toBase := by
  have e₁ := addQ_toBase_crossEq h₁ hoffa hfanum hfaden havden
    hbvden hfbden hboden haoden
  have e₂ := addQ_toBase_crossEq h₂ hoffb hfbnum hfbden hbvden
    havden hfaden haoden hboden
  refine Exact.crossEq_trans e₁ ?_
    (Exact.add_den_pos
      (Quantity.toBase_den_pos havden hfaden haoden)
      (Quantity.toBase_den_pos hbvden hfbden hboden))
  refine Exact.crossEq_trans (Exact.add_comm_cross _ _)
    (Exact.crossEq_symm e₂)
    (Exact.add_den_pos
      (Quantity.toBase_den_pos hbvden hfbden hboden)
      (Quantity.toBase_den_pos havden hfaden haoden))

theorem subQ_none_of_neither {a b : Quantity}
    (h₁ : ¬ Addable a b) (h₂ : ¬ AffinePair a b) :
    subQ a b = none := by
  unfold subQ; rw [if_neg h₁, if_neg h₂]

/-- Mixed affine/linear subtraction refuses in this tranche,
    both directions printed. -/
theorem subQ_mixed_affine_refused {a b : Quantity}
    (h : (a.unit.kind = .affine ∧ b.unit.kind = .linear)
      ∨ (a.unit.kind = .linear ∧ b.unit.kind = .affine)) :
    subQ a b = none := by
  apply subQ_none_of_neither
  · intro hadd
    rcases h with ⟨h₁, -⟩ | ⟨-, h₂⟩
    · rcases hadd.2.2.1 with h' | h' <;> rw [h₁] at h' <;> cases h'
    · rcases hadd.2.2.2.1 with h' | h' <;> rw [h₂] at h' <;> cases h'
  · intro haff
    rcases h with ⟨-, h₂⟩ | ⟨h₁, -⟩
    · have h3 := haff.2.2.2; rw [h₂] at h3; cases h3
    · have h3 := haff.2.2.1; rw [h₁] at h3; cases h3

/-- Affine subtraction lands in the declared linear
    difference unit, value the base difference scaled by the
    left factor: point minus point is a difference, never a
    point. -/
theorem subQ_affine_difference {a b : Quantity}
    (h : AffinePair a b) :
    subQ a b = some ⟨(a.toBase.sub b.toBase).div a.unit.factor,
      differenceUnit a.unit⟩ := by
  unfold subQ
  rw [if_neg (by
    intro hadd
    rcases hadd.2.2.1 with h' | h' <;> rw [h.2.2.1] at h' <;>
      cases h'), if_pos h]

theorem differenceUnit_linear (u : ParsedUnit) :
    (differenceUnit u).kind = .linear
      ∧ (differenceUnit u).offset = Exact.zero
      ∧ (differenceUnit u).dim = u.dim
      ∧ (differenceUnit u).annotation = u.annotation
      ∧ (differenceUnit u).factor = u.factor :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- The affine difference's base value is the base difference
    itself (positive factor regime): no offset survives. -/
theorem subQ_affine_toBase_crossEq {a b q : Quantity}
    (h : AffinePair a b) (hq : subQ a b = some q)
    (hfnum : 0 < a.unit.factor.num)
    (hfden : 0 < a.unit.factor.den)
    (havden : 0 < a.value.den) (hbvden : 0 < b.value.den)
    (hbfden : 0 < b.unit.factor.den)
    (haoden : 0 < a.unit.offset.den)
    (hboden : 0 < b.unit.offset.den) :
    q.toBase.crossEq (a.toBase.sub b.toBase) := by
  rw [subQ_affine_difference h] at hq
  cases hq
  show ((((a.toBase.sub b.toBase).div a.unit.factor).mul
      a.unit.factor).add Exact.zero).crossEq
    (a.toBase.sub b.toBase)
  have hdiffden : 0 < (a.toBase.sub b.toBase).den :=
    Exact.sub_den_pos
      (Quantity.toBase_den_pos havden hfden haoden)
      (Quantity.toBase_den_pos hbvden hbfden hboden)
  refine Exact.crossEq_trans
    (Steward.Measure.exact_add_zero_cross _) ?_
    (Exact.mul_den_pos
      (Exact.div_den_pos hdiffden (Int.ne_of_gt hfnum)) hfden)
  exact Exact.div_mul_cancel_cross _ hfnum

/-- Linear subtraction characterization, twin of `addQ`. -/
theorem subQ_linear_some_iff {a b q : Quantity}
    (hadd : Addable a b) :
    subQ a b = some q ↔
      ∃ b', convert b a.unit = some b'
        ∧ q = ⟨a.value.sub b'.value, a.unit⟩ := by
  unfold subQ
  rw [if_pos hadd]
  constructor
  · intro h
    cases hc : convert b a.unit with
    | none => simp [hc] at h
    | some b' =>
      rw [hc] at h
      cases h
      exact ⟨b', rfl, rfl⟩
  · rintro ⟨b', hb', rfl⟩
    simp [hb']

/-- Subtracting a quantity from itself (linear/equivalent) is
    zero in its own unit, value-wise. -/
theorem subQ_self_value_crossEq {a q : Quantity}
    (hadd : Addable a a) (h : subQ a a = some q) :
    q.value.crossEq Exact.zero ∧ q.unit = a.unit := by
  obtain ⟨b', hb', rfl⟩ := (subQ_linear_some_iff hadd).mp h
  have hconv : convert a a.unit = some a :=
    Steward.Measure.convert_same_convertible a
      (match hadd.2.2.1 with
       | Or.inl h => Or.inl h
       | Or.inr h => Or.inr (Or.inr h))
  rw [hconv] at hb'
  cases hb'
  exact ⟨Exact.sub_self_cross a.value, rfl⟩

/-! ## Scalar action -/

/-- Multiply a linear/equivalent quantity by an exact scalar.
    Affine points and fenced kinds refuse: twice 20 Cel is not
    a temperature here. -/
def scalarMul (k : Exact) (q : Quantity) : Option Quantity :=
  if q.unit.kind = .linear ∨ q.unit.kind = .equivalent then
    some ⟨k.mul q.value, q.unit⟩
  else none

/-- Divide a linear/equivalent quantity by an exact scalar.
    Zero scalar refuses; affine/fenced kinds refuse. -/
def scalarDiv (q : Quantity) (k : Exact) : Option Quantity :=
  if k.num = 0 then none
  else if q.unit.kind = .linear ∨ q.unit.kind = .equivalent then
    some ⟨q.value.div k, q.unit⟩
  else none

theorem scalarMul_affine_refused {k : Exact} {q : Quantity}
    (h : q.unit.kind = .affine) : scalarMul k q = none := by
  unfold scalarMul
  rw [if_neg (by
    rintro (h' | h') <;> rw [h] at h' <;> cases h')]

theorem scalarMul_fenced_refused {k : Exact} {q : Quantity}
    (h : q.unit.kind = .logarithmic ∨ q.unit.kind = .arbitrary
      ∨ q.unit.kind = .special) :
    scalarMul k q = none := by
  unfold scalarMul
  rw [if_neg (by
    rintro (h' | h')
    · rcases h with h | h | h <;> rw [h] at h' <;> cases h'
    · rcases h with h | h | h <;> rw [h] at h' <;> cases h')]

theorem scalarDiv_zero_refused (q : Quantity) {k : Exact}
    (h : k.num = 0) : scalarDiv q k = none := by
  unfold scalarDiv; rw [if_pos h]

theorem scalarMul_some {k : Exact} {q : Quantity}
    (h : q.unit.kind = .linear ∨ q.unit.kind = .equivalent) :
    scalarMul k q = some ⟨k.mul q.value, q.unit⟩ := by
  unfold scalarMul; rw [if_pos h]

theorem scalarDiv_some {q : Quantity} {k : Exact}
    (hk : k.num ≠ 0)
    (h : q.unit.kind = .linear ∨ q.unit.kind = .equivalent) :
    scalarDiv q k = some ⟨q.value.div k, q.unit⟩ := by
  unfold scalarDiv; rw [if_neg hk, if_pos h]

/-- Scalar identity and zero, value-wise in the same unit. -/
theorem scalarMul_one_value {q r : Quantity}
    (h : scalarMul Exact.one q = some r) :
    r.value.crossEq q.value ∧ r.unit = q.unit := by
  unfold scalarMul at h
  split at h
  · cases h
    exact ⟨Exact.one_mul_cross q.value, rfl⟩
  · cases h

theorem scalarMul_zero_value {q r : Quantity}
    (h : scalarMul Exact.zero q = some r) :
    r.value.crossEq Exact.zero ∧ r.unit = q.unit := by
  unfold scalarMul at h
  split at h
  · cases h
    exact ⟨Exact.zero_mul_cross q.value, rfl⟩
  · cases h

/-- Scalar multiplication associates, value-wise. -/
theorem scalarMul_assoc_value {k₁ k₂ : Exact} {q r₁ r₂ : Quantity}
    (h₁ : scalarMul k₂ q = some r₁)
    (h₂ : scalarMul k₁ r₁ = some r₂) :
    r₂.value.crossEq ((k₁.mul k₂).mul q.value)
      ∧ r₂.unit = q.unit := by
  unfold scalarMul at h₁ h₂
  split at h₁
  · rename_i hk
    cases h₁
    split at h₂
    · cases h₂
      exact ⟨Exact.crossEq_symm (Exact.mul_assoc_cross k₁ k₂ q.value), rfl⟩
    · rename_i hnot
      exact absurd hk hnot
  · cases h₁

/-- Scalar division undoes scalar multiplication (positive
    scalar regime, as `Exact` cancellation requires). -/
theorem scalarDiv_mul_cancel_value {k : Exact} {q r₁ r₂ : Quantity}
    (hk : 0 < k.num) (hkden : 0 < k.den) (hqden : 0 < q.value.den)
    (h₁ : scalarMul k q = some r₁)
    (h₂ : scalarDiv r₁ k = some r₂) :
    r₂.value.crossEq q.value ∧ r₂.unit = q.unit := by
  unfold scalarMul at h₁
  split at h₁
  · cases h₁
    rw [scalarDiv_some (Int.ne_of_gt hk) (by assumption)] at h₂
    cases h₂
    exact ⟨by
      show ((k.mul q.value).div k).crossEq q.value
      refine Exact.crossEq_trans
        (Exact.crossEq_div_of_pos (Exact.mul_comm_cross k q.value)
          (Exact.crossEq_refl k) hk hk) ?_
        (Exact.div_den_pos
          (Exact.mul_den_pos hqden hkden) (Int.ne_of_gt hk))
      exact Exact.mul_div_cancel_cross q.value hk, rfl⟩
  · cases h₁

/-! ## Intervals: containment, subset, addition, width -/

/-- Exact order, unfolded once for the laws below. -/
theorem exactLe_iff {a b : Exact} :
    a.le b = true ↔ a.num * (b.den : Int) ≤ b.num * (a.den : Int) := by
  simp [Exact.le]

theorem exactLe_refl (a : Exact) : a.le a = true := by
  rw [exactLe_iff]; exact Int.le_refl _

/-- Order transitivity in the positive-denominator regime:
    the middle denominator is what is cancelled. -/
theorem exactLe_trans {a b c : Exact}
    (h₁ : a.le b = true) (h₂ : b.le c = true)
    (hbden : 0 < b.den) : a.le c = true := by
  rw [exactLe_iff] at h₁ h₂ ⊢
  have h₁' := Int.mul_le_mul_of_nonneg_right h₁
    (Int.ofNat_nonneg c.den)
  have h₂' := Int.mul_le_mul_of_nonneg_right h₂
    (Int.ofNat_nonneg a.den)
  have key : (a.num * (c.den : Int)) * (b.den : Int)
      ≤ (c.num * (a.den : Int)) * (b.den : Int) := by
    have e₁ : (a.num * (c.den : Int)) * (b.den : Int)
        = (a.num * (b.den : Int)) * (c.den : Int) := by ac_rfl
    have e₂ : (c.num * (a.den : Int)) * (b.den : Int)
        = (c.num * (b.den : Int)) * (a.den : Int) := by ac_rfl
    rw [e₁, e₂]
    refine Int.le_trans h₁' ?_
    have hmid : (b.num * (c.den : Int)) * (a.den : Int)
        = (b.num * (a.den : Int)) * (c.den : Int) := by ac_rfl
    rw [hmid] at h₂'
    exact h₂'
  exact Int.le_of_mul_le_mul_right key (by omega)

/-- Order is preserved by exact addition, no positivity
    needed beyond denominators being natural. -/
theorem exactLe_add {a b c d : Exact}
    (h₁ : a.le b = true) (h₂ : c.le d = true) :
    (a.add c).le (b.add d) = true := by
  rw [exactLe_iff] at h₁ h₂ ⊢
  have h₁' := Int.mul_le_mul_of_nonneg_right h₁
    (Int.ofNat_nonneg (c.den * d.den))
  have h₂' := Int.mul_le_mul_of_nonneg_right h₂
    (Int.ofNat_nonneg (a.den * b.den))
  simp only [Exact.add, Int.ofNat_mul] at *
  have e₁ : (a.num * (c.den : Int) + c.num * (a.den : Int))
        * ((b.den : Int) * (d.den : Int))
      = (a.num * (b.den : Int)) * ((c.den : Int) * (d.den : Int))
        + (c.num * (d.den : Int)) * ((a.den : Int) * (b.den : Int)) := by
    simp only [Int.add_mul, Int.mul_add]; ac_rfl
  have e₂ : (b.num * (d.den : Int) + d.num * (b.den : Int))
        * ((a.den : Int) * (c.den : Int))
      = (b.num * (a.den : Int)) * ((c.den : Int) * (d.den : Int))
        + (d.num * (c.den : Int)) * ((a.den : Int) * (b.den : Int)) := by
    simp only [Int.add_mul, Int.mul_add]; ac_rfl
  rw [e₁, e₂]
  exact Int.add_le_add h₁' h₂'

theorem exactLe_neg {a b : Exact} (h : a.le b = true) :
    b.neg.le a.neg = true := by
  rw [exactLe_iff] at h ⊢
  simp only [Exact.neg, Int.neg_mul, Int.mul_neg]
  omega

/-- Interval addition: endpointwise. -/
def intervalAdd (i j : Interval) : Interval :=
  ⟨i.low.add j.low, i.high.add j.high⟩

/-- Interval negation: endpoints swap and negate. -/
def intervalNeg (i : Interval) : Interval :=
  ⟨i.high.neg, i.low.neg⟩

/-- Interval subtraction via negation. -/
def intervalSub (i j : Interval) : Interval :=
  intervalAdd i (intervalNeg j)

/-- Subset, Bool-decided: outer low below inner low and
    inner high below outer high. -/
def intervalSubset (i j : Interval) : Bool :=
  j.low.le i.low && i.high.le j.high

theorem intervalSubset_refl (i : Interval) :
    intervalSubset i i = true := by
  simp [intervalSubset, exactLe_refl]

theorem intervalSubset_trans {i j k : Interval}
    (h₁ : intervalSubset i j = true)
    (h₂ : intervalSubset j k = true)
    (hjlow : 0 < j.low.den) (hjhigh : 0 < j.high.den) :
    intervalSubset i k = true := by
  simp only [intervalSubset, Bool.and_eq_true] at h₁ h₂ ⊢
  exact ⟨exactLe_trans h₂.1 h₁.1 hjlow,
    exactLe_trans h₁.2 h₂.2 hjhigh⟩

/-- A subset's members are the outer interval's members. -/
theorem intervalSubset_contains {i j : Interval} {v : Exact}
    (hsub : intervalSubset i j = true)
    (hv : i.contains v = true)
    (hilow : 0 < i.low.den) (hihigh : 0 < i.high.den) :
    j.contains v = true := by
  simp only [intervalSubset, Bool.and_eq_true] at hsub
  simp only [Interval.contains, Bool.and_eq_true] at hv ⊢
  exact ⟨exactLe_trans hsub.1 hv.1 hilow,
    exactLe_trans hv.2 hsub.2 hihigh⟩

/-- Endpoints are contained when the interval is well-formed
    (low below high): containment reflexivity at the ends. -/
theorem interval_contains_endpoints {i : Interval}
    (h : i.low.le i.high = true) :
    i.contains i.low = true ∧ i.contains i.high = true := by
  simp only [Interval.contains, Bool.and_eq_true]
  exact ⟨⟨exactLe_refl i.low, h⟩, ⟨h, exactLe_refl i.high⟩⟩

/-- Addition preserves containment: members add into the
    sum interval. -/
theorem intervalAdd_contains {i j : Interval} {x y : Exact}
    (hx : i.contains x = true) (hy : j.contains y = true) :
    (intervalAdd i j).contains (x.add y) = true := by
  simp only [Interval.contains, Bool.and_eq_true] at hx hy ⊢
  exact ⟨exactLe_add hx.1 hy.1, exactLe_add hx.2 hy.2⟩

theorem intervalNeg_contains {i : Interval} {x : Exact}
    (hx : i.contains x = true) :
    (intervalNeg i).contains x.neg = true := by
  simp only [Interval.contains, Bool.and_eq_true] at hx ⊢
  exact ⟨exactLe_neg hx.2, exactLe_neg hx.1⟩

/-- Subtraction preserves containment, via negation. -/
theorem intervalSub_contains {i j : Interval} {x y : Exact}
    (hx : i.contains x = true) (hy : j.contains y = true) :
    (intervalSub i j).contains (x.sub y) = true :=
  intervalAdd_contains hx (intervalNeg_contains hy)

/-- Width adds under interval addition, value-wise. -/
theorem intervalAdd_width_crossEq (i j : Interval) :
    (intervalAdd i j).width.crossEq (i.width.add j.width) := by
  obtain ⟨il, ih⟩ := i
  obtain ⟨jl, jh⟩ := j
  obtain ⟨iln, ild⟩ := il
  obtain ⟨ihn, ihd⟩ := ih
  obtain ⟨jln, jld⟩ := jl
  obtain ⟨jhn, jhd⟩ := jh
  simp only [intervalAdd, Interval.width, Exact.crossEq, Exact.sub,
    Exact.neg, Exact.add, Int.ofNat_mul, Int.add_mul, Int.mul_add,
    Int.neg_mul, Int.mul_neg, Int.neg_add]
  ac_rfl

/-- Width of a well-formed interval is nonnegative. -/
theorem interval_width_nonneg {i : Interval}
    (h : i.low.le i.high = true) :
    Exact.zero.le i.width = true := by
  rw [exactLe_iff] at h ⊢
  simp only [Interval.width, Exact.sub, Exact.neg, Exact.add,
    Exact.zero, Int.ofNat_one, Int.mul_one, Int.zero_mul,
    Int.add_zero, Int.neg_mul]
  omega

/-- Interval addition commutes endpointwise, value-wise
    (endpoint pairs are not syntactically equal, crossEq is
    the declared equality). -/
theorem intervalAdd_comm_crossEq (i j : Interval) :
    (intervalAdd i j).low.crossEq (intervalAdd j i).low
      ∧ (intervalAdd i j).high.crossEq (intervalAdd j i).high :=
  ⟨Exact.add_comm_cross i.low j.low,
    Exact.add_comm_cross i.high j.high⟩

/-! ## Canonical conversion commutation -/

/-- Converting through a canonically-agreeing target is the
    identity, so it commutes with any further conversion:
    convert-then-convert equals convert directly. Reuses
    `Measure.convert_canonical_self`; canonical alone is not
    enough, factor and offset must agree too. -/
theorem convert_canonical_commutes {q : Quantity}
    {target s : ParsedUnit}
    (hann : q.unit.annotation = target.annotation)
    (hdim : q.unit.dim = target.dim)
    (hqk : q.unit.kind ≠ .logarithmic
      ∧ q.unit.kind ≠ .arbitrary ∧ q.unit.kind ≠ .special)
    (htk : target.kind ≠ .logarithmic
      ∧ target.kind ≠ .arbitrary ∧ target.kind ≠ .special)
    (hequiv : (q.unit.kind = .equivalent
        ∨ target.kind = .equivalent) →
      q.unit.kind = .equivalent ∧ target.kind = .equivalent
        ∧ q.unit.family = target.family)
    (hcanon : target.canonical = q.unit.canonical)
    (hfactor : target.factor = q.unit.factor)
    (hoffset : target.offset = q.unit.offset) :
    (convert q target).bind (fun q' => convert q' s)
      = convert q s := by
  rw [Steward.Measure.convert_canonical_self hann hdim hqk htk
    hequiv hcanon hfactor hoffset]
  rfl

/-- Canonical form is a fixed point of canonicalization:
    canonicalize-then-canonicalize equals canonicalize.
    Reuses the unconditional idempotence theorem. -/
theorem canonicalFormPure_commutes_self {expr c : String}
    (h : Steward.UCUMCanonical.canonicalFormPure expr = some c) :
    Steward.UCUMCanonical.canonicalFormPure c = some c :=
  Steward.UCUMCanonical.canonicalFormPure_idempotent h

/-! ## DosingMath general laws

Quantity multiply/divide reuse `DosingMath.mulTyped` /
`divTyped`; these are their laws, stated generally. -/

/-- A successful unit combination: grains were equal and are
    preserved, dimension is the DimVec product, annotation is
    the left one, and the factor is the product of factors. -/
theorem combineUnit_some {u v w :
      Steward.UCUM.UnitExpr Steward.FHIRUCUM.ClinicalGrain}
    (h : combineUnit u v = some w) :
    u.grain = v.grain ∧ w.grain = u.grain
      ∧ w.dim = u.dim.mul v.dim
      ∧ w.annotation = u.annotation
      ∧ ∃ f₁ f₂, u.scale.factor? = some f₁
          ∧ v.scale.factor? = some f₂
          ∧ w.scale.factor? = some (f₁.mul f₂) := by
  unfold combineUnit at h
  cases hf₁ : u.scale.factor? with
  | none => simp [hf₁] at h
  | some f₁ =>
    cases hf₂ : v.scale.factor? with
    | none => simp [hf₁, hf₂] at h
    | some f₂ =>
      simp only [hf₁, hf₂] at h
      split at h
      · rename_i hgrain
        cases h
        refine ⟨hgrain, rfl, rfl, rfl, f₁, f₂, rfl, rfl, ?_⟩
        split <;> rfl
      · cases h

theorem combineUnit_none_of_grain_mismatch {u v :
      Steward.UCUM.UnitExpr Steward.FHIRUCUM.ClinicalGrain}
    (h : u.grain ≠ v.grain) : combineUnit u v = none := by
  unfold combineUnit
  cases hf₁ : u.scale.factor? with
  | none => rfl
  | some f₁ =>
    cases hf₂ : v.scale.factor? with
    | none => rfl
    | some f₂ => simp [hf₁, hf₂, h]

/-- Fenced scale kinds (affine/logarithmic/arbitrary, whose
    `factor?` is `none`) never combine, either side. -/
theorem combineUnit_none_of_fenced {u v :
      Steward.UCUM.UnitExpr Steward.FHIRUCUM.ClinicalGrain}
    (h : u.scale.factor? = none ∨ v.scale.factor? = none) :
    combineUnit u v = none := by
  unfold combineUnit
  rcases h with h | h <;> simp [h]

/-- A successful unit division: grains equal and preserved,
    dimension is the DimVec quotient, divisor factor nonzero,
    factor is the quotient of factors. -/
theorem divideUnit_some {u v w :
      Steward.UCUM.UnitExpr Steward.FHIRUCUM.ClinicalGrain}
    (h : divideUnit u v = some w) :
    u.grain = v.grain ∧ w.grain = u.grain
      ∧ w.dim = u.dim.div v.dim
      ∧ w.annotation = u.annotation
      ∧ ∃ f₁ f₂, u.scale.factor? = some f₁
          ∧ v.scale.factor? = some f₂
          ∧ f₂.num ≠ 0
          ∧ w.scale.factor? = some (f₁.div f₂) := by
  unfold divideUnit at h
  cases hf₁ : u.scale.factor? with
  | none => simp [hf₁] at h
  | some f₁ =>
    cases hf₂ : v.scale.factor? with
    | none => simp [hf₁, hf₂] at h
    | some f₂ =>
      simp only [hf₁, hf₂] at h
      split at h
      · rename_i hcond
        cases h
        simp only [Bool.and_eq_true, decide_eq_true_eq] at hcond
        obtain ⟨hgrain, hf₂num⟩ := hcond
        refine ⟨hgrain, rfl, rfl, rfl, f₁, f₂, rfl, rfl,
          hf₂num, ?_⟩
        split <;> rfl
      · cases h

/-- Division by a zero-factor unit refuses at the unit level,
    before any quantity value is consulted. -/
theorem divideUnit_none_of_zero_factor {u v :
      Steward.UCUM.UnitExpr Steward.FHIRUCUM.ClinicalGrain}
    {f₂ : Exact} (hf₂ : v.scale.factor? = some f₂)
    (h : f₂.num = 0) : divideUnit u v = none := by
  unfold divideUnit
  cases hf₁ : u.scale.factor? with
  | none => rfl
  | some f₁ => simp [hf₁, hf₂, h]

theorem mulTyped_some {a b t : Steward.FHIRUCUM.TypedQuantity}
    (h : mulTyped a b = some t) :
    ∃ w, combineUnit a.1 b.1 = some w
      ∧ t = ⟨w, ⟨a.2.value.mul b.2.value⟩⟩ := by
  unfold mulTyped at h
  cases hc : combineUnit a.1 b.1 with
  | none => simp [hc] at h
  | some w =>
    rw [hc] at h
    cases h
    exact ⟨w, rfl, rfl⟩

theorem mulTyped_none_of_combine_none
    {a b : Steward.FHIRUCUM.TypedQuantity}
    (h : combineUnit a.1 b.1 = none) : mulTyped a b = none := by
  unfold mulTyped; rw [h]; rfl

/-- Division by a zero quantity refuses, whatever the units. -/
theorem divTyped_zero_refused {a b : Steward.FHIRUCUM.TypedQuantity}
    (h : b.2.value.num = 0) : divTyped a b = none := by
  unfold divTyped; rw [if_pos h]

theorem divTyped_some {a b t : Steward.FHIRUCUM.TypedQuantity}
    (h : divTyped a b = some t) :
    b.2.value.num ≠ 0
      ∧ ∃ w, divideUnit a.1 b.1 = some w
          ∧ t = ⟨w, ⟨a.2.value.div b.2.value⟩⟩ := by
  unfold divTyped at h
  split at h
  · cases h
  · rename_i hbnum
    refine ⟨hbnum, ?_⟩
    cases hc : divideUnit a.1 b.1 with
    | none => simp [hc] at h
    | some w =>
      rw [hc] at h
      cases h
      exact ⟨w, rfl, rfl⟩

/-- Failure propagation: if the rate×mass multiplication
    fails (grain, fence), the cancellation fails. No target
    conversion can resurrect it. -/
theorem cancelMass_none_of_mul_none
    {rate mass : Steward.FHIRUCUM.TypedQuantity}
    {target : String}
    (h : mulTyped rate mass = none) :
    cancelMass rate mass target = none := by
  unfold cancelMass; rw [h]; rfl

/-- Failure propagation: an unparseable target code fails the
    cancellation whatever the multiplication did. -/
theorem cancelMass_none_of_target_unparseable
    {rate mass : Steward.FHIRUCUM.TypedQuantity}
    {target : String}
    (h : Steward.FHIRUCUM.parseClinical target = none) :
    cancelMass rate mass target = none := by
  unfold cancelMass
  cases mulTyped rate mass with
  | none => rfl
  | some t =>
    show convertToCode t target = none
    unfold convertToCode
    rw [h]
    rfl

/-- A successful cancellation factors through a successful
    multiplication and a successful target conversion: no
    step is skipped or repaired. -/
theorem cancelMass_some {rate mass t :
      Steward.FHIRUCUM.TypedQuantity} {target : String}
    (h : cancelMass rate mass target = some t) :
    ∃ m, mulTyped rate mass = some m
      ∧ convertToCode m target = some t := by
  unfold cancelMass at h
  cases hm : mulTyped rate mass with
  | none => simp [hm] at h
  | some m =>
    simp only [hm, Option.bind_some] at h
    exact ⟨m, rfl, h⟩

theorem concentrationRate_none_of_mul_none
    {conc volRate : Steward.FHIRUCUM.TypedQuantity}
    {target : String}
    (h : mulTyped conc volRate = none) :
    concentrationRate conc volRate target = none := by
  unfold concentrationRate; rw [h]; rfl

/-! ## Kernel examples -/

/-- 500 mg + 1 g = 1500 mg, result in the left unit. -/
theorem addQ_mg_g_example :
    ((((quantity ⟨500, 1⟩ "mg").bind (fun a =>
      (quantity ⟨1, 1⟩ "g").bind (fun b => addQ a b))).map
        Quantity.value).getD Exact.zero).crossEq ⟨1500, 1⟩ := by
  decide

/-- Affine addition refused, kernel-decided: 20 Cel + 10 Cel. -/
theorem addQ_cel_refused_example :
    ((quantity ⟨20, 1⟩ "Cel").bind (fun a =>
      (quantity ⟨10, 1⟩ "Cel").bind (fun b => addQ a b))).isNone
      = true := by decide

/-- 30 Cel − 20 Cel = 10 in the declared linear difference
    unit, kind linear, never a Cel point. -/
theorem subQ_cel_difference_example :
    ((((quantity ⟨30, 1⟩ "Cel").bind (fun a =>
      (quantity ⟨20, 1⟩ "Cel").bind (fun b => subQ a b))).map
        Quantity.value).getD Exact.zero).crossEq ⟨10, 1⟩
    ∧ (((quantity ⟨30, 1⟩ "Cel").bind (fun a =>
      (quantity ⟨20, 1⟩ "Cel").bind (fun b => subQ a b))).map
        (fun q => (q.unit.kind, q.unit.canonical)))
      = some (UnitKind.linear, "Cel-difference") := by
  refine ⟨by decide, by decide⟩

/-- 1 g − 500 mg = 1/2 g. -/
theorem subQ_g_mg_example :
    ((((quantity ⟨1, 1⟩ "g").bind (fun a =>
      (quantity ⟨500, 1⟩ "mg").bind (fun b => subQ a b))).map
        Quantity.value).getD Exact.zero).crossEq ⟨1, 2⟩ := by
  decide

/-- Grain-mismatched addition refused: creatinine-annotated
    mass does not add to plain mass. -/
theorem addQ_annotation_refused_example :
    ((quantity ⟨1, 1⟩ "mg{creatinine}").bind (fun a =>
      (quantity ⟨1, 1⟩ "mg").bind (fun b => addQ a b))).isNone
      = true := by decide

/-- Scalar action examples, and its fences. -/
theorem scalar_examples :
    ((((quantity ⟨500, 1⟩ "mg").bind
        (scalarMul ⟨3, 1⟩)).map Quantity.value).getD
        Exact.zero).crossEq ⟨1500, 1⟩
    ∧ ((((quantity ⟨1500, 1⟩ "mg").bind
        (fun q => scalarDiv q ⟨3, 1⟩)).map
        Quantity.value).getD Exact.zero).crossEq ⟨500, 1⟩
    ∧ ((quantity ⟨20, 1⟩ "Cel").bind
        (scalarMul ⟨2, 1⟩)).isNone = true
    ∧ ((quantity ⟨500, 1⟩ "mg").bind
        (fun q => scalarDiv q Exact.zero)).isNone = true := by
  refine ⟨by decide, by decide, by decide, by decide⟩

/-- Interval addition example: [90,100] + [1,2] = [91,102],
    width 11, and 95 + 3/2 lands inside. -/
theorem interval_add_example :
    ((intervalAdd ⟨⟨90, 1⟩, ⟨100, 1⟩⟩ ⟨⟨1, 1⟩, ⟨2, 1⟩⟩).width).crossEq ⟨11, 1⟩
    ∧ (intervalAdd ⟨⟨90, 1⟩, ⟨100, 1⟩⟩
        ⟨⟨1, 1⟩, ⟨2, 1⟩⟩).contains ((⟨95, 1⟩ : Exact).add ⟨3, 2⟩) = true
    ∧ intervalSubset ⟨⟨92, 1⟩, ⟨99, 1⟩⟩
        ⟨⟨90, 1⟩, ⟨100, 1⟩⟩ = true := by
  refine ⟨by decide, by decide, by decide⟩

/-- Canonicalize-then-convert agrees with convert-then-
    canonicalize on mg/dL: canonical form is a fixed point,
    and converting 1 mg/dL to its canonical spelling and
    back is the identity value. -/
theorem canonical_convert_example :
    Steward.UCUMCanonical.canonicalFormPure "mg/dL"
        = some "1/100.kg.m-3"
    ∧ Steward.UCUMCanonical.canonicalFormPure "1/100.kg.m-3"
        = some "1/100.kg.m-3"
    ∧ ((Steward.Measure.convertValue ⟨1, 1⟩ "mg/dL"
        "1/100.kg.m-3").getD Exact.zero).crossEq ⟨1, 1⟩
    ∧ ((Steward.Measure.convertValue ⟨1, 1⟩ "1/100.kg.m-3"
        "mg/dL").getD Exact.zero).crossEq ⟨1, 1⟩ := by
  refine ⟨by decide, by decide, by decide, by decide⟩

end Steward.Algebra
