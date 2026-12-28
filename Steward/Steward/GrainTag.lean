/-
  Steward.GrainTag — named grain-tag layer, dose family first
  (David ruling, 2026-12-27). Family-by-family; dose only.

  Declaration printed before building:
    Gy  | absorbed-dose   | canonical Gy (J/kg absorbed)   | 1
    RAD | absorbed-dose   | canonical Gy (J/kg absorbed)   | 1/100
    Sv  | dose-equivalent | canonical Sv (J/kg equivalent) | 1
    REM | dose-equivalent | canonical Sv (J/kg equivalent) | 1/100
  Essence definitions: Gy = 1 J/kg, Sv = 1 J/kg,
  RAD = 100 erg/g (= 1/100 J/kg), REM = 1 RAD in magnitude
  with the dose-equivalent tag, so REM -> RAD conversion is
  refused by name, never collapsed. Factors verified in
  current Measure code: equiv "RAD" "Gy" at 1/100 and
  equiv "REM" "Sv" at 1/100, Gy/Sv distinct equiv families
  on the same J/kg dimension ⟨2, 0, -2, 0, 0, 0, 0⟩.

  Closure checked before building: exactly these four dose
  atoms in the 313 essence definition pairs; no fifth
  dependent defines through Gy/Sv/RAD/REM (the only target
  naming a dose unit is REM -> RAD itself), and the Measure
  Gy/Sv equiv families contain exactly these four. A fifth
  dependent would have stopped the build, printed untreated.

  Within a tag, conversion is exact rational and the tag is
  carried in the output. Across tags, conversion is refused
  with the reason printed by name: absorbed and equivalent
  dose share J/kg but do not convert. No other grain unit
  is touched: angle/light (sr, lm, sph, lx) and singletons
  (Bq, osm, [car_Au], bit) stay fenced exactly as before.
  Rational `convertValue` is unchanged, so the external
  frozen scorer (which collapses grain) is unchanged by
  construction, pi-pattern declared; the four dose essence
  rows clear in this tagged layer internally.
-/
import Steward.Measure
import Steward.PiFactor

namespace Steward.GrainTag

open Steward.Measure

/-- The two dose sub-grains on the shared J/kg dimension. -/
inductive DoseTag where
  | absorbed
  | equivalent
deriving DecidableEq, BEq, Repr

/-- Tag name as printed in output and refusal reasons. -/
def DoseTag.name : DoseTag → String
  | .absorbed => "absorbed-dose"
  | .equivalent => "dose-equivalent"

structure DoseUnit where
  code : String
  tag : DoseTag
  /-- Canonical unit of the tag: Gy absorbed, Sv equivalent. -/
  canonical : String
  /-- Exact factor to the canonical unit. -/
  factor : Exact
  /-- Essence definition target, verbatim shape. -/
  essenceTarget : String
deriving Repr

/-- The dose family, exactly four units, tags named. -/
def doseTable : List DoseUnit := [
  ⟨"Gy", .absorbed, "Gy", ⟨1, 1⟩, "J/kg"⟩,
  ⟨"RAD", .absorbed, "Gy", ⟨1, 100⟩, "erg/g"⟩,
  ⟨"Sv", .equivalent, "Sv", ⟨1, 1⟩, "J/kg"⟩,
  ⟨"REM", .equivalent, "Sv", ⟨1, 100⟩, "RAD"⟩
]

def lookupDose (code : String) : Option DoseUnit :=
  doseTable.find? (fun u => u.code = code)

/-- Conversion outcome: the tag is carried in the output on
    success; refusal prints the reason by name. The tag is
    never dropped and never collapsed across sub-grains. -/
inductive DoseResult where
  | converted (value : Exact) (tag : DoseTag) (unit : String)
  | refused (reason : String)
deriving DecidableEq, Repr

def DoseResult.tag : DoseResult → Option DoseTag
  | .converted _ t _ => some t
  | .refused _ => none

/-- Named grain-tag conversion, dose family only. Within-tag
    exact rational; across-tag refused with both tags named;
    a non-dose code refused as outside this family. -/
def convertDose (value : Exact) (fromCode toCode : String) :
    DoseResult :=
  match lookupDose fromCode, lookupDose toCode with
  | none, _ =>
      .refused ("grain fence: " ++ fromCode ++
        " is not a dose grain unit (dose family only: " ++
        "Gy, RAD absorbed-dose; Sv, REM dose-equivalent)")
  | _, none =>
      .refused ("grain fence: " ++ toCode ++
        " is not a dose grain unit (dose family only: " ++
        "Gy, RAD absorbed-dose; Sv, REM dose-equivalent)")
  | some u, some v =>
      if u.tag = v.tag then
        .converted ((value.mul u.factor).div v.factor) u.tag v.code
      else
        .refused ("grain fence: " ++ u.code ++ " is " ++
          u.tag.name ++ ", " ++ v.code ++ " is " ++ v.tag.name ++
          "; absorbed and equivalent dose share J/kg but " ++
          "do not convert, tag never collapsed")

/-- Tagged canonical representation: exact value in J/kg with
    the dose tag carried beside it. This is the form in
    which the four essence rows clear internally: Gy and Sv
    both 1 J/kg, distinguished only by the named tag. -/
def toCanonical (value : Exact) (code : String) :
    Option (Exact × DoseTag × String) :=
  (lookupDose code).map
    (fun u => (value.mul u.factor, u.tag, "J/kg"))

theorem dose_table_four : doseTable.length = 4 := by decide

theorem dose_tags_named :
    (lookupDose "Gy").map (fun u => u.tag.name) =
        some "absorbed-dose" ∧
    (lookupDose "RAD").map (fun u => u.tag.name) =
        some "absorbed-dose" ∧
    (lookupDose "Sv").map (fun u => u.tag.name) =
        some "dose-equivalent" ∧
    (lookupDose "REM").map (fun u => u.tag.name) =
        some "dose-equivalent" := by
  refine ⟨by decide, by decide, by decide, by decide⟩

theorem dose_factors_exact :
    (lookupDose "Gy").map DoseUnit.factor = some ⟨1, 1⟩ ∧
    (lookupDose "RAD").map DoseUnit.factor = some ⟨1, 100⟩ ∧
    (lookupDose "Sv").map DoseUnit.factor = some ⟨1, 1⟩ ∧
    (lookupDose "REM").map DoseUnit.factor = some ⟨1, 100⟩ := by
  refine ⟨by decide, by decide, by decide, by decide⟩

/-- Within-tag exact rational conversion, tag carried out. -/
theorem within_tag_exact :
    convertDose ⟨1, 1⟩ "RAD" "Gy" =
        .converted ⟨1, 100⟩ .absorbed "Gy" ∧
    convertDose ⟨1, 1⟩ "Gy" "RAD" =
        .converted ⟨100, 1⟩ .absorbed "RAD" ∧
    convertDose ⟨1, 1⟩ "REM" "Sv" =
        .converted ⟨1, 100⟩ .equivalent "Sv" ∧
    convertDose ⟨1, 1⟩ "Sv" "REM" =
        .converted ⟨100, 1⟩ .equivalent "REM" := by
  refine ⟨by decide, by decide, by decide, by decide⟩

/-- Across-tag refused, reason printed by name, never
    collapsed: Gy↔Sv and RAD↔REM in both directions. -/
theorem across_tag_refused_named :
    convertDose ⟨1, 1⟩ "Gy" "Sv" = .refused
      ("grain fence: Gy is absorbed-dose, Sv is " ++
       "dose-equivalent; absorbed and equivalent dose " ++
       "share J/kg but do not convert, tag never collapsed") ∧
    convertDose ⟨1, 1⟩ "Sv" "Gy" = .refused
      ("grain fence: Sv is dose-equivalent, Gy is " ++
       "absorbed-dose; absorbed and equivalent dose " ++
       "share J/kg but do not convert, tag never collapsed") ∧
    convertDose ⟨1, 1⟩ "RAD" "REM" = .refused
      ("grain fence: RAD is absorbed-dose, REM is " ++
       "dose-equivalent; absorbed and equivalent dose " ++
       "share J/kg but do not convert, tag never collapsed") ∧
    convertDose ⟨1, 1⟩ "REM" "RAD" = .refused
      ("grain fence: REM is dose-equivalent, RAD is " ++
       "absorbed-dose; absorbed and equivalent dose " ++
       "share J/kg but do not convert, tag never collapsed") := by
  refine ⟨by decide, by decide, by decide, by decide⟩

/-- Every ordered pair of the family: converted exactly when
    the tags agree, and a converted result always carries
    the source tag. No pair collapses across tags. -/
def tagPreservedCheck : Bool :=
  (doseTable.foldr
    (fun u acc => doseTable.map (fun v => (u, v)) ++ acc) []).all
    (fun p => match convertDose ⟨1, 1⟩ p.1.code p.2.code with
      | .converted _ t _ => t == p.1.tag && p.1.tag == p.2.tag
      | .refused _ => p.1.tag != p.2.tag)

theorem tags_preserved_all_pairs : tagPreservedCheck = true := by
  decide

/-- Essence rows exact in the tagged layer: Gy = 1 J/kg
    absorbed, Sv = 1 J/kg equivalent, RAD = 1/100 J/kg
    absorbed (essence 100 erg/g), REM = 1/100 J/kg
    equivalent (essence 1 RAD magnitude, tag differs). -/
theorem essence_rows_exact_tagged :
    toCanonical ⟨1, 1⟩ "Gy" = some (⟨1, 1⟩, .absorbed, "J/kg") ∧
    toCanonical ⟨1, 1⟩ "Sv" =
        some (⟨1, 1⟩, .equivalent, "J/kg") ∧
    toCanonical ⟨1, 1⟩ "RAD" =
        some (⟨1, 100⟩, .absorbed, "J/kg") ∧
    toCanonical ⟨1, 1⟩ "REM" =
        some (⟨1, 100⟩, .equivalent, "J/kg") := by
  refine ⟨by decide, by decide, by decide, by decide⟩

/-- RAD essence magnitude checked against the rational
    layer: 100 erg/g is exactly 1/100 J/kg there. -/
theorem rad_essence_magnitude :
    Exact.crossEq
      ((convertValue ⟨100, 1⟩ "erg/g" "J/kg").getD Exact.zero)
      ⟨1, 100⟩ := by decide

/-- Rational layer untouched: the four dose essence rows
    still refuse plain `convertValue`, so the external
    frozen scorer is unchanged by construction. -/
theorem rational_layer_unchanged_dose :
    convertValue ⟨1, 1⟩ "Gy" "J/kg" = none ∧
    convertValue ⟨1, 1⟩ "Sv" "J/kg" = none ∧
    convertValue ⟨1, 1⟩ "RAD" "erg/g" = none ∧
    convertValue ⟨1, 1⟩ "REM" "RAD" = none ∧
    convertValue ⟨1, 1⟩ "Gy" "Sv" = none := by
  refine ⟨by decide, by decide, by decide, by decide, by decide⟩

/-- No other grain unit moved: angle/light and singleton
    fences refuse exactly as before, lx factor unchanged. -/
theorem other_grain_fences_untouched :
    convertValue ⟨1, 1⟩ "sr" "rad2" = none ∧
    convertValue ⟨1, 1⟩ "lm" "cd.sr" = none ∧
    convertValue ⟨1, 1⟩ "Bq" "s-1" = none ∧
    convertValue ⟨1, 1⟩ "osm" "mol" = none ∧
    convertValue ⟨1, 1⟩ "bit" "1" = none ∧
    Exact.crossEq
      ((convertValue ⟨1, 1⟩ "ph" "lx").getD Exact.zero)
      ⟨10000, 1⟩ := by
  refine ⟨by decide, by decide, by decide, by decide, by decide,
    by decide⟩

/-- Non-dose codes are refused by name, not treated: the
    next families wait for their own ruling. -/
theorem non_dose_refused_named :
    (convertDose ⟨1, 1⟩ "sr" "Gy").tag = none ∧
    (convertDose ⟨1, 1⟩ "Gy" "Bq").tag = none ∧
    (convertDose ⟨1, 1⟩ "lx" "lm").tag = none := by
  refine ⟨by decide, by decide, by decide⟩

/- Angle/light family (David lock 2026-12-27, after dose).
   sr solid-angle root (the tag itself, never dimensionless 1);
   lm inherits via cd.sr; sph inherits with 4*pi exact.
   lm rational factor/dimension byte-identical in Measure
   (lin "lm" dimJ factor 1 untouched); tag beside it, not
   inside it, protecting lx = lm/m2 sole passing dependent.
   Expected internal 225 -> 228, external 214 unchanged. -/

inductive AngleTag where
  | solidAngle
deriving DecidableEq, BEq, Repr

def AngleTag.name : AngleTag → String
  | .solidAngle => "solid-angle"

structure AngleUnit where
  code : String
  tag : AngleTag
  inheritance : String
  canonical : String
  factor : Steward.PiFactor.PiFactor
  essenceTarget : String
deriving Repr

def angleTable : List AngleUnit := [
  ⟨"sr", .solidAngle, "root", "sr", ⟨⟨1, 1⟩, 0⟩, "rad2"⟩,
  ⟨"lm", .solidAngle, "lm = cd.sr", "cd.sr", ⟨⟨1, 1⟩, 0⟩, "cd.sr"⟩,
  ⟨"sph", .solidAngle, "sph = 4pi.sr", "sr", ⟨⟨4, 1⟩, 1⟩, "[pi].sr"⟩
]

def lookupAngle (code : String) : Option AngleUnit :=
  angleTable.find? (fun u => u.code = code)

/-- Tagged canonical form: exact rational x pi^k value with
    solid-angle tag carried beside it, never dropped. -/
def toCanonicalAngle (value : Exact) (code : String) :
    Option (Steward.PiFactor.PiFactor × AngleTag × String) :=
  (lookupAngle code).bind (fun u =>
    (Steward.PiFactor.PiFactor.mul ⟨value, 0⟩ u.factor).map
      (fun f => (f, u.tag, u.canonical)))

/-- Collapse attempts refused by name. -/
def collapseAngle (fromCode toCode : String) : DoseResult :=
  .refused ("grain fence: " ++ fromCode ++ " is solid-angle, " ++
    toCode ++ " would drop the solid-angle tag; sr is not " ++
    "dimensionless 1 or rad2, lm is not cd alone, tag never collapsed")

theorem angle_table_three : angleTable.length = 3 := by decide

theorem angle_tags_named :
    (lookupAngle "sr").map (fun u => u.tag.name) = some "solid-angle" ∧
    (lookupAngle "lm").map (fun u => u.tag.name) = some "solid-angle" ∧
    (lookupAngle "sph").map (fun u => u.tag.name) = some "solid-angle" := by
  refine ⟨by decide, by decide, by decide⟩

theorem angle_factors_exact :
    (lookupAngle "sr").map (fun u => (u.factor.coeff, u.factor.k)) =
        some (⟨1, 1⟩, 0) ∧
    (lookupAngle "lm").map (fun u => (u.factor.coeff, u.factor.k)) =
        some (⟨1, 1⟩, 0) ∧
    (lookupAngle "sph").map (fun u => (u.factor.coeff, u.factor.k)) =
        some (⟨4, 1⟩, 1) := by
  refine ⟨by decide, by decide, by decide⟩

theorem angle_essence_rows_tagged :
    toCanonicalAngle ⟨1, 1⟩ "sr" =
        some (⟨⟨1, 1⟩, 0⟩, .solidAngle, "sr") ∧
    toCanonicalAngle ⟨1, 1⟩ "lm" =
        some (⟨⟨1, 1⟩, 0⟩, .solidAngle, "cd.sr") ∧
    toCanonicalAngle ⟨1, 1⟩ "sph" =
        some (⟨⟨4, 1⟩, 1⟩, .solidAngle, "sr") := by
  refine ⟨by decide, by decide, by decide⟩

/-- sph pi exactness: 4 pi^1, in scope, no rational collapse. -/
theorem sph_pi_exact :
    Steward.PiFactor.PiFactor.inScope ⟨⟨4, 1⟩, 1⟩ = true ∧
    Steward.PiFactor.PiFactor.toRational ⟨⟨4, 1⟩, 1⟩ = none := by
  refine ⟨by decide, by decide⟩

theorem angle_collapse_refused_named :
    (collapseAngle "sr" "1").tag = none ∧
    (collapseAngle "sr" "rad2").tag = none ∧
    (collapseAngle "lm" "cd").tag = none := by
  refine ⟨by decide, by decide, by decide⟩

/-- lm byte-identical in rational layer; lx protected. -/
theorem lm_byte_identical_lx_protected :
    (lookupExact "lm").map (fun u => (u.dim, u.factor)) =
        some (⟨0, 0, 0, 0, 0, 0, 1⟩, Exact.one) ∧
    Exact.crossEq
      ((convertValue ⟨1, 1⟩ "lx" "lm/m2").getD Exact.zero)
      ⟨1, 1⟩ ∧
    Exact.crossEq
      ((convertValue ⟨1, 1⟩ "ph" "lx").getD Exact.zero)
      ⟨10000, 1⟩ := by
  refine ⟨by decide, by decide, by decide⟩

/-- Rational layer unchanged: external scorer cannot move. -/
theorem rational_layer_unchanged_angle :
    convertValue ⟨1, 1⟩ "sr" "rad2" = none ∧
    convertValue ⟨1, 1⟩ "lm" "cd.sr" = none ∧
    convertValue ⟨1, 1⟩ "sph" "sr" = none ∧
    convertValue ⟨1, 1⟩ "Bq" "s-1" = none ∧
    convertValue ⟨1, 1⟩ "osm" "mol" = none ∧
    convertValue ⟨1, 1⟩ "bit" "1" = none := by
  refine ⟨by decide, by decide, by decide, by decide, by decide,
    by decide⟩

theorem non_angle_refused_named :
    toCanonicalAngle ⟨1, 1⟩ "Bq" = none ∧
    toCanonicalAngle ⟨1, 1⟩ "lx" = none ∧
    toCanonicalAngle ⟨1, 1⟩ "[car_Au]" = none := by
  refine ⟨by decide, by decide, by decide⟩


end Steward.GrainTag
