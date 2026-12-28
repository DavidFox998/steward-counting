/-
  Steward.PiFactor — symbolic pi layer (ruling B, locked 2026-12-27).

  Factor represented as exact rational × pi^k, k ∈ [-2, 2] integer.
  No rounding of pi anywhere. No collapse of pi to a rational.
  Conversion to pure rational only when pi exponents cancel exactly.

  Morningstar pin: DavidFox998/morningstar-project 627fd716,
  OperaNumerorum_MasterEquations.pdf SHA-256
  20989a1a7c3fe2e2e3740318fd50ab9ddd8e92b9acebbdff95b37ed25a9dcc77
  (alpha_0 = 299 + pi/10, p.2 M1; pi/10 continued fraction p.2 M3).
  Ambiguity printed: no file literally listed "for Clay"; repo
  described "476 equations, CLAY-sealed." Declaration locked,
  not certainty this is the Clay file.

  Scope: pi-chain 7 clear internally ([pi], deg, Oe, Gb, Lmb,
  [cml_i], circ); sph stays fenced on sr grain. Grain-distinct
  fences, scorer faults, m[Hg] untouched. Rational convertValue
  unchanged, so previous 213 belt passes cannot regress here;
  internal exactness printed beside external frozen scorer.
-/
import Steward.Measure

namespace Steward.PiFactor

open Steward.Measure

/-- Exact rational × pi^k, k bounded to [-2, 2] by declaration. -/
structure PiFactor where
  coeff : Exact
  k : Int
deriving DecidableEq, Repr

def PiFactor.inScope (f : PiFactor) : Bool :=
  -2 ≤ f.k && f.k ≤ 2

def PiFactor.mul (a b : PiFactor) : Option PiFactor :=
  let r : PiFactor := ⟨a.coeff.mul b.coeff, a.k + b.k⟩
  if r.inScope then some r else none

def PiFactor.div (a b : PiFactor) : Option PiFactor :=
  let r : PiFactor := ⟨a.coeff.div b.coeff, a.k - b.k⟩
  if r.inScope then some r else none

/-- Pure rational only when pi exponent cancels exactly. -/
def PiFactor.toRational (f : PiFactor) : Option Exact :=
  if f.k = 0 then some f.coeff else none

structure PiUnit where
  code : String
  /-- Essence definition target, verbatim shape. -/
  target : String
  factor : PiFactor
deriving Repr

/-- The 7 pi-chain units clearing internally. Factors are to
    the essence target with pi carried symbolically:
    deg = (1/180) pi rad; Oe = 250 pi^-1 A/m;
    Gb = (5/2) pi^-1 A; Lmb = 10000 pi^-1 cd/m2;
    [cml_i] = (1/4) pi [mil_i]2; circ = 2 pi rad. -/
def piTable : List PiUnit := [
  ⟨"[pi]", "1", ⟨⟨1, 1⟩, 1⟩⟩,
  ⟨"deg", "rad", ⟨⟨1, 180⟩, 1⟩⟩,
  ⟨"Oe", "A/m", ⟨⟨250, 1⟩, -1⟩⟩,
  ⟨"Gb", "A", ⟨⟨5, 2⟩, -1⟩⟩,
  ⟨"Lmb", "cd/m2", ⟨⟨10000, 1⟩, -1⟩⟩,
  ⟨"[cml_i]", "[mil_i]2", ⟨⟨1, 4⟩, 1⟩⟩,
  ⟨"circ", "rad", ⟨⟨2, 1⟩, 1⟩⟩
]

/-- sph = 4 pi sr: pi part exact, sr grain fence stands. -/
def sphFenced : Bool :=
  (piTable.find? (fun u => u.code = "sph")).isNone

def lookupPi (code : String) : Option PiUnit :=
  piTable.find? (fun u => u.code = code)

theorem pi_table_seven : piTable.length = 7 := by decide

theorem pi_table_in_scope :
    piTable.all (fun u => u.factor.inScope) = true := by decide

theorem sph_stays_fenced : sphFenced = true := by decide

theorem deg_factor_exact :
    (lookupPi "deg").map (fun u => (u.factor.coeff, u.factor.k))
      = some (⟨1, 180⟩, 1) := by decide

theorem pi_no_rational_collapse :
    PiFactor.toRational ⟨⟨1, 1⟩, 1⟩ = none := by decide

theorem pi_cancel_to_rational :
    (PiFactor.div ⟨⟨1, 180⟩, 1⟩ ⟨⟨1, 1⟩, 1⟩).bind
      PiFactor.toRational = some ⟨1, 180⟩ := by decide

theorem pi_k_bound_refused :
    PiFactor.mul ⟨⟨1, 1⟩, 2⟩ ⟨⟨1, 1⟩, 1⟩ = none := by decide

theorem circ_over_deg_exact :
    (PiFactor.div ⟨⟨2, 1⟩, 1⟩ ⟨⟨1, 180⟩, 1⟩).bind
      PiFactor.toRational = some ⟨360, 1⟩ := by decide

/-- Rational layer untouched: pi units still refuse rational
    conversion, so belt-3 external scorer is unchanged. -/
theorem rational_layer_unchanged :
    convertValue ⟨1, 1⟩ "[pi]" "1" = none := by decide

end Steward.PiFactor
