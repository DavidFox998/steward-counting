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

/-- Collapse attempts refused by name, reason attributed to
    the actual distinction (belt-4 fix 2026-12-27: rad2 is
    plane-angle squared, NOT solid angle; the earlier generic
    reason misattributed it). -/
def collapseAngle (fromCode toCode : String) : DoseResult :=
  if fromCode = "lm" && toCode = "cd" then
    .refused ("grain fence: lm is cd.sr, converting lm->cd " ++
      "would erase the solid-angle tag; lm is not cd alone, " ++
      "tag never collapsed")
  else if fromCode = "cd" && toCode = "lm" then
    .refused ("grain fence: cd has no solid angle, converting " ++
      "cd->lm would invent the solid-angle tag; lm is cd.sr, " ++
      "tag never invented")
  else if fromCode = "rad2" && toCode = "sr" then
    .refused ("grain fence: rad2 is plane-angle squared, not " ++
      "solid angle; sr is solid angle, converting rad2->sr " ++
      "would invent a solid-angle tag and erase the " ++
      "plane-vs-solid distinction")
  else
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



/- Singletons (David lock 2026-12-27, after dose + angle).
   Four SEPARATE sub-declarations, not one class. Each factor
   byte-identical in Measure, tag carried beside it.
   Bq activity (Ci neighbor), osm osmotic-amount (osmol),
   [car_Au] gold-fineness ([car_m] never merge),
   bit information (By). Expected internal 228 -> 232,
   external 214 unchanged, scorer collapses grain. -/

inductive ActivityTag where | activity
deriving DecidableEq, BEq, Repr
inductive OsmoticTag where | osmoticAmount
deriving DecidableEq, BEq, Repr
inductive GoldTag where | goldFineness
deriving DecidableEq, BEq, Repr
inductive InfoTag where | information
deriving DecidableEq, BEq, Repr

def ActivityTag.name : ActivityTag → String | .activity => "activity"
def OsmoticTag.name : OsmoticTag → String
  | .osmoticAmount => "osmotic-amount"
def GoldTag.name : GoldTag → String | .goldFineness => "gold-fineness"
def InfoTag.name : InfoTag → String | .information => "information"

structure TaggedUnit (T : Type) where
  code : String
  tag : T
  canonical : String
  factor : Exact
  essenceTarget : String
deriving Repr

def lookupTagged {T : Type} (table : List (TaggedUnit T))
    (code : String) : Option (TaggedUnit T) :=
  table.find? (fun u => u.code = code)

inductive TaggedResult (T : Type) where
  | converted (value : Exact) (tag : T) (unit : String)
  | refused (reason : String)
deriving DecidableEq, Repr

def TaggedResult.tag {T : Type} : TaggedResult T → Option T
  | .converted _ t _ => some t
  | .refused _ => none

/-- Within one singleton sub-declaration only: exact rational,
    tag carried out; outside codes refused by name. -/
def convertTagged {T : Type} (familyName : String)
    (table : List (TaggedUnit T)) (value : Exact)
    (fromCode toCode : String) : TaggedResult T :=
  match lookupTagged table fromCode, lookupTagged table toCode with
  | some u, some v =>
      .converted ((value.mul u.factor).div v.factor) u.tag v.code
  | _, _ =>
      .refused ("grain fence: " ++ fromCode ++ " -> " ++ toCode ++
        " crosses the " ++ familyName ++
        " tag; collapse refused by name, tag never dropped")

def toCanonicalTagged {T : Type} (table : List (TaggedUnit T))
    (value : Exact) (code : String) :
    Option (Exact × T × String) :=
  (lookupTagged table code).map
    (fun u => (value.mul u.factor, u.tag, u.canonical))

/-- Sub-declaration 1: Bq activity. Ci passing neighbor. -/
def activityTable : List (TaggedUnit ActivityTag) := [
  ⟨"Bq", .activity, "Bq", ⟨1, 1⟩, "s-1"⟩,
  ⟨"Ci", .activity, "Bq", ⟨37000000000, 1⟩, "Bq"⟩
]

/-- Sub-declaration 2: osm osmotic-amount. osmol neighbor. -/
def osmoticTable : List (TaggedUnit OsmoticTag) := [
  ⟨"osm", .osmoticAmount, "osm", ⟨1, 1⟩, "mol"⟩,
  ⟨"osmol", .osmoticAmount, "osm", ⟨1, 1⟩, "osm"⟩
]

/-- Sub-declaration 3: [car_Au] gold-fineness, factor 1/24.
    [car_m] metric carat mass is NOT in this table and must
    never merge: same word carat, different grain. -/
def goldTable : List (TaggedUnit GoldTag) := [
  ⟨"[car_Au]", .goldFineness, "[car_Au]", ⟨1, 24⟩, "/24"⟩
]

/-- Sub-declaration 4: bit information. By neighbor. -/
def infoTable : List (TaggedUnit InfoTag) := [
  ⟨"bit", .information, "bit", ⟨1, 1⟩, "1"⟩,
  ⟨"By", .information, "bit", ⟨8, 1⟩, "bit"⟩
]

theorem singleton_tables_named :
    activityTable.length = 2 ∧ osmoticTable.length = 2 ∧
    goldTable.length = 1 ∧ infoTable.length = 2 ∧
    (lookupTagged activityTable "Bq").map
      (fun u => u.tag.name) = some "activity" ∧
    (lookupTagged osmoticTable "osm").map
      (fun u => u.tag.name) = some "osmotic-amount" ∧
    (lookupTagged goldTable "[car_Au]").map
      (fun u => u.tag.name) = some "gold-fineness" ∧
    (lookupTagged infoTable "bit").map
      (fun u => u.tag.name) = some "information" := by
  refine ⟨by decide, by decide, by decide, by decide, by decide,
    by decide, by decide, by decide⟩

theorem singleton_essence_rows_tagged :
    toCanonicalTagged activityTable ⟨1, 1⟩ "Bq" =
        some (⟨1, 1⟩, .activity, "Bq") ∧
    toCanonicalTagged osmoticTable ⟨1, 1⟩ "osm" =
        some (⟨1, 1⟩, .osmoticAmount, "osm") ∧
    toCanonicalTagged goldTable ⟨1, 1⟩ "[car_Au]" =
        some (⟨1, 24⟩, .goldFineness, "[car_Au]") ∧
    toCanonicalTagged infoTable ⟨1, 1⟩ "bit" =
        some (⟨1, 1⟩, .information, "bit") := by
  refine ⟨by decide, by decide, by decide, by decide⟩

/-- Within-tag exact, neighbors included, tag carried out. -/
theorem singleton_within_tag_exact :
    convertTagged "activity" activityTable ⟨1, 1⟩ "Ci" "Bq" =
        .converted ⟨37000000000, 1⟩ .activity "Bq" ∧
    convertTagged "osmotic-amount" osmoticTable ⟨1, 1⟩
        "osmol" "osm" =
        .converted ⟨1, 1⟩ .osmoticAmount "osm" ∧
    convertTagged "information" infoTable ⟨1, 1⟩ "By" "bit" =
        .converted ⟨8, 1⟩ .information "bit" ∧
    (convertTagged "gold-fineness" goldTable ⟨24, 1⟩
        "[car_Au]" "[car_Au]").tag = some .goldFineness := by
  refine ⟨by decide, by decide, by decide, by decide⟩

/-- Collapse across each tag refused by name. -/
theorem singleton_collapse_refused_named :
    (convertTagged "activity" activityTable ⟨1, 1⟩
      "Bq" "Hz").tag = none ∧
    (convertTagged "osmotic-amount" osmoticTable ⟨1, 1⟩
      "osm" "mol").tag = none ∧
    (convertTagged "gold-fineness" goldTable ⟨1, 1⟩
      "[car_Au]" "[car_m]").tag = none ∧
    (convertTagged "gold-fineness" goldTable ⟨1, 1⟩
      "[car_m]" "[car_Au]").tag = none ∧
    (convertTagged "information" infoTable ⟨1, 1⟩
      "bit" "1").tag = none := by
  refine ⟨by decide, by decide, by decide, by decide, by decide⟩

/-- Passing neighbors byte-identical in rational layer:
    Ci, osmol, By factors/dimensions unchanged; [car_m]
    mass behavior unchanged and never merges with [car_Au]. -/
theorem singleton_neighbors_protected :
    (lookupExact "Ci").map (fun u => (u.dim, u.factor)) =
        some (⟨0, 0, -1, 0, 0, 0, 0⟩, ⟨37000000000, 1⟩) ∧
    (lookupExact "osmol").map (fun u => (u.dim, u.factor)) =
        some (⟨0, 0, 0, 0, 0, 1, 0⟩, Exact.one) ∧
    (lookupExact "By").map (fun u => (u.dim, u.factor)) =
        some (⟨0, 0, 0, 0, 0, 0, 0⟩, ⟨8, 1⟩) ∧
    (lookupExact "[car_m]").map (fun u => (u.dim, u.factor)) =
        some (⟨0, 1, 0, 0, 0, 0, 0⟩, ⟨1, 5000⟩) ∧
    Exact.crossEq
      ((convertValue ⟨1, 1⟩ "Ci" "Bq").getD Exact.zero)
      ⟨37000000000, 1⟩ ∧
    Exact.crossEq
      ((convertValue ⟨1, 1⟩ "osmol" "osm").getD Exact.zero)
      ⟨1, 1⟩ ∧
    Exact.crossEq
      ((convertValue ⟨1, 1⟩ "By" "bit").getD Exact.zero)
      ⟨8, 1⟩ ∧
    convertValue ⟨1, 1⟩ "[car_Au]" "[car_m]" = none ∧
    convertValue ⟨1, 1⟩ "[car_m]" "[car_Au]" = none := by
  refine ⟨by decide, by decide, by decide, by decide, by decide,
    by decide, by decide, by decide, by decide⟩

/-- Rational layer unchanged: external scorer cannot move.
    Scorer-fault units untouched in this layer. -/
theorem rational_layer_unchanged_singletons :
    convertValue ⟨1, 1⟩ "Bq" "s-1" = none ∧
    convertValue ⟨1, 1⟩ "Bq" "Hz" = none ∧
    convertValue ⟨1, 1⟩ "osm" "mol" = none ∧
    convertValue ⟨1, 1⟩ "bit" "1" = none ∧
    toCanonicalTagged activityTable ⟨1, 1⟩ "[k]" = none ∧
    toCanonicalTagged infoTable ⟨1, 1⟩ "ph" = none := by
  refine ⟨by decide, by decide, by decide, by decide, by decide,
    by decide⟩

/- Plain-path angle enforcement (David ruling 2026-12-27,
   belt-4 examination 67/70 -> expected 70/70; belt-3 internal
   232 and external 214 unchanged, lx intact). Plain
   `Measure.convert` consults no grain tag generally; dose and
   singletons are protected by the equivalent-family mechanism,
   NOT by tag enforcement -- mechanism-dependent protection,
   recorded so a future equivalent-family change reopens this.
   lm/cd was the isolated plain-path collapse (both linear
   dimJ); it is now fenced in plain conversion itself. -/

set_option maxRecDepth 10000 in
theorem plain_path_angle_fenced :
    convertValue ⟨1, 1⟩ "lm" "cd" = none ∧
    convertValue ⟨1, 1⟩ "cd" "lm" = none ∧
    convertValue ⟨1, 1⟩ "rad2" "sr" = none ∧
    collapseAngle "lm" "cd" = .refused
      ("grain fence: lm is cd.sr, converting lm->cd " ++
       "would erase the solid-angle tag; lm is not cd alone, " ++
       "tag never collapsed") ∧
    collapseAngle "cd" "lm" = .refused
      ("grain fence: cd has no solid angle, converting " ++
       "cd->lm would invent the solid-angle tag; lm is cd.sr, " ++
       "tag never invented") ∧
    collapseAngle "rad2" "sr" = .refused
      ("grain fence: rad2 is plane-angle squared, not " ++
       "solid angle; sr is solid angle, converting rad2->sr " ++
       "would invent a solid-angle tag and erase the " ++
       "plane-vs-solid distinction") := by
  refine ⟨by decide, by decide, by decide, by decide, by decide,
    by decide⟩

/- lx intact under plain-path enforcement; lm itself and
    lm/m2 composition unmoved. -/
set_option maxRecDepth 10000 in
theorem plain_path_lx_intact :
    Exact.crossEq
      ((convertValue ⟨1, 1⟩ "lx" "lm/m2").getD Exact.zero)
      ⟨1, 1⟩ ∧
    Exact.crossEq
      ((convertValue ⟨1, 1⟩ "lm/m2" "lx").getD Exact.zero)
      ⟨1, 1⟩ ∧
    Exact.crossEq
      ((convertValue ⟨1, 1⟩ "ph" "lx").getD Exact.zero)
      ⟨10000, 1⟩ ∧
    Exact.crossEq
      ((convertValue ⟨1, 1⟩ "lm" "lm").getD Exact.zero)
      ⟨1, 1⟩ := by
  refine ⟨by decide, by decide, by decide, by decide⟩

/- Dose/singleton plain behavior untouched (equivalent-family
    mechanism, not tag enforcement -- see note above). -/
set_option maxRecDepth 10000 in
theorem plain_path_dose_singletons_untouched :
    convertValue ⟨1, 1⟩ "Gy" "Sv" = none ∧
    convertValue ⟨1, 1⟩ "RAD" "REM" = none ∧
    convertValue ⟨1, 1⟩ "Bq" "Hz" = none ∧
    convertValue ⟨1, 1⟩ "osm" "mol" = none ∧
    convertValue ⟨1, 1⟩ "[car_Au]" "[car_m]" = none ∧
    convertValue ⟨1, 1⟩ "bit" "1" = none ∧
    Exact.crossEq
      ((convertValue ⟨1, 1⟩ "Ci" "Bq").getD Exact.zero)
      ⟨37000000000, 1⟩ ∧
    Exact.crossEq
      ((convertValue ⟨1, 1⟩ "By" "bit").getD Exact.zero)
      ⟨8, 1⟩ := by
  refine ⟨by decide, by decide, by decide, by decide, by decide,
    by decide, by decide, by decide⟩

/- Tag-carrying conversion (David lock 2026-12-27, after
   belt-4 raw-path examination falsified pair-fencing:
   hand-built arbitrary ParsedUnit "x" gave lm -> x -> cd).
   Tag derived from canonical form in Measure
   (`grainTagsOfCanonical`): 14 tagged entries, prefixes
   scalar except prefixed [car_Au] fenced unruled,
   compounds algebraic, same-tag cancellation only,
   cross-tag carries both, bare target and lx -> cd/m2
   fenced by name, sanctioned crossings Ci<->Bq, By<->bit,
   osmol<->osm via equivalent-family mechanism untouched,
   hand-built untagged intermediate cannot launder a tag,
   ~308 untagged entries untouched.

   Belt-4 addendum denominator declared before measuring:
   24 rows -- direct raw 2, chain 4, compound 4,
   cancellation/cross-tag 5, sanctioned 3, prefix 3,
   bare 3. Expected belt-3 internal 232/236 and external
   214/236 unchanged, belt-4 70/70 unchanged. Wrong-if:
   false fence in compounds, Ci/By/osmol crossing breaks,
   lx flips, untagged conversion fences, [car_Au] prefix
   silently accepted, ambiguous form treated unruled. -/

/-- Hand-built untagged intermediate, canonical "x",
    luminous dimension: the belt-4 laundering candidate. -/
def untaggedX : ParsedUnit :=
  ⟨"x", "x", "", ⟨0, 0, 0, 0, 0, 0, 1⟩, Exact.one,
    Exact.zero, .linear, ""⟩

/-- Refusal reason by name for a grain tag mismatch:
    erased, invented, or mismatched, tags printed. -/
def grainFenceReason (fromCode toCode : String) : String :=
  let ft := grainTagsOfCanonical fromCode
  let tt := grainTagsOfCanonical toCode
  if ft = tt then
    "grain tags match: " ++ fromCode ++ " -> " ++ toCode
  else if tt.isEmpty then
    "grain fence: " ++ fromCode ++ " carries " ++
      String.intercalate ", " (ft.map (fun p => p.1.name)) ++
      ", converting " ++ fromCode ++ " -> " ++ toCode ++
      " would erase the tag; tag never collapsed"
  else if ft.isEmpty then
    "grain fence: " ++ fromCode ++ " is untagged, converting " ++
      fromCode ++ " -> " ++ toCode ++ " would invent the " ++
      String.intercalate ", " (tt.map (fun p => p.1.name)) ++
      " tag; tag never invented"
  else
    "grain fence: " ++ fromCode ++ " carries " ++
      String.intercalate ", " (ft.map (fun p => p.1.name)) ++
      ", " ++ toCode ++ " carries " ++
      String.intercalate ", " (tt.map (fun p => p.1.name)) ++
      "; tags differ, conversion only to an identical tag set"

set_option maxRecDepth 10000 in
/-- Addendum rows 1-2, direct raw: lm<->cd fenced in raw
    `convert` itself now, not only the plain path. -/
theorem tag_carrying_direct_raw :
    ((quantity ⟨1, 1⟩ "lm").bind
      (fun q => (parseUnit "cd").bind (convert q))).isNone
        = true ∧
    ((quantity ⟨1, 1⟩ "cd").bind
      (fun q => (parseUnit "lm").bind (convert q))).isNone
        = true ∧
    grainFenceReason "lm" "cd" =
      ("grain fence: lm carries solid-angle, converting " ++
       "lm -> cd would erase the tag; tag never collapsed") ∧
    grainFenceReason "cd" "lm" =
      ("grain fence: cd is untagged, converting cd -> lm " ++
       "would invent the solid-angle tag; tag never invented") := by
  refine ⟨by decide, by decide, by decide, by decide⟩

set_option maxRecDepth 10000 in
/-- Addendum rows 3-6, chain: untagged x cannot launder.
    lm -> x erases, x -> lm invents, cd -> x passes
    (both untagged), and the two-step chain is none. -/
theorem tag_carrying_chain_no_launder :
    ((quantity ⟨1, 1⟩ "lm").bind
      (fun q => convert q untaggedX)).isNone = true ∧
    (convert ⟨⟨1, 1⟩, untaggedX⟩
      ((parseUnit "lm").getD untaggedX)).isNone = true ∧
    (convert ⟨⟨1, 1⟩, untaggedX⟩
      ((parseUnit "cd").getD untaggedX)).isSome = true ∧
    (((quantity ⟨1, 1⟩ "lm").bind
        (fun q => convert q untaggedX)).bind
      (fun q => (parseUnit "cd").bind (convert q))).isNone
        = true := by
  refine ⟨by decide, by decide, by decide, by decide⟩

set_option maxRecDepth 10000 in
/-- Addendum rows 7-10, compounds algebraic: lx -> cd/m2
    fenced (lm->cd in compound clothes), lx -> lm/m2
    passes, osmol/kg -> mol/kg fenced, mosm/kg -> osmol/kg
    passes with osmotic tag carried through division. -/
theorem tag_carrying_compounds :
    convertValue ⟨1, 1⟩ "lx" "cd/m2" = none ∧
    Exact.crossEq
      ((convertValue ⟨1, 1⟩ "lx" "lm/m2").getD Exact.zero)
      ⟨1, 1⟩ ∧
    convertValue ⟨1, 1⟩ "osmol/kg" "mol/kg" = none ∧
    Exact.crossEq
      ((convertValue ⟨1000, 1⟩ "mosm/kg" "osmol/kg").getD
        Exact.zero) ⟨1, 1⟩ := by
  refine ⟨by decide, by decide, by decide, by decide⟩

set_option maxRecDepth 10000 in
/-- Addendum rows 11-15, cancellation and cross-tag:
    Gy/Gy untagged ratio converts to 1 and to Sv/Sv;
    Gy/Sv cross-tag never bare; Gy.sr -> Sv.sr dose tags
    differ with angle carried; Gy/Gy tag set empty. -/
theorem tag_carrying_cancellation_cross :
    Exact.crossEq
      ((convertValue ⟨1, 1⟩ "Gy/Gy" "1").getD Exact.zero)
      ⟨1, 1⟩ ∧
    Exact.crossEq
      ((convertValue ⟨1, 1⟩ "Gy/Gy" "Sv/Sv").getD Exact.zero)
      ⟨1, 1⟩ ∧
    convertValue ⟨1, 1⟩ "Gy/Sv" "1" = none ∧
    convertValue ⟨1, 1⟩ "Gy.sr" "Sv.sr" = none ∧
    grainTagsOfCanonical "Gy.Gy-1" = [] ∧
    grainCancelledCanonical "Gy.Gy-1" = true := by
  refine ⟨by decide, by decide, by decide, by decide, by decide,
    by decide⟩

set_option maxRecDepth 10000 in
/-- Addendum rows 16-18, sanctioned crossings named:
    Ci<->Bq, By<->bit, osmol<->osm pass exact, equivalent
    mechanism untouched. -/
theorem tag_carrying_sanctioned_crossings :
    Exact.crossEq
      ((convertValue ⟨1, 1⟩ "Ci" "Bq").getD Exact.zero)
      ⟨37000000000, 1⟩ ∧
    Exact.crossEq
      ((convertValue ⟨1, 1⟩ "By" "bit").getD Exact.zero)
      ⟨8, 1⟩ ∧
    Exact.crossEq
      ((convertValue ⟨1, 1⟩ "osmol" "osm").getD Exact.zero)
      ⟨1, 1⟩ := by
  refine ⟨by decide, by decide, by decide⟩

set_option maxRecDepth 10000 in
/-- Addendum rows 19-21, prefixes scalar except [car_Au]:
    mGy -> Gy passes absorbed; prefixed [car_Au] fenced
    unruled (parse refuses, derived tag distinct);
    msph derives solid-angle in the tag layer only -- essence
    marks sph isMetric="no", so msph parse-refuses (belt-5
    T4.10 expectation correction, ruling amended). -/
theorem tag_carrying_prefixes :
    Exact.crossEq
      ((convertValue ⟨1000, 1⟩ "mGy" "Gy").getD Exact.zero)
      ⟨1, 1⟩ ∧
    convertValue ⟨1, 1⟩ "m[car_Au]" "[car_Au]" = none ∧
    grainTagsOfCanonical "m[car_Au]" =
      [(.goldFinenessPrefixedUnruled, 1)] ∧
    grainTagsOfCanonical "msph" = [(.solidAngle, 1)] ∧
    grainTagsOfCanonical "mRAD" = [(.absorbedDose, 1)] ∧
    grainTagsOfCanonical "mREM" = [(.doseEquivalent, 1)] := by
  refine ⟨by decide, by decide, by decide, by decide, by decide,
    by decide⟩

set_option maxRecDepth 10000 in
/-- Addendum rows 22-24, bare targets fenced by name:
    Bq -> Hz, bit -> 1, osm -> mol erase; untagged
    ordinary conversion m -> cm still passes (no false
    fence), lx/ph neighbors intact. -/
theorem tag_carrying_bare_and_untagged :
    convertValue ⟨1, 1⟩ "Bq" "Hz" = none ∧
    convertValue ⟨1, 1⟩ "bit" "1" = none ∧
    convertValue ⟨1, 1⟩ "osm" "mol" = none ∧
    Exact.crossEq
      ((convertValue ⟨1, 1⟩ "m" "cm").getD Exact.zero)
      ⟨100, 1⟩ ∧
    Exact.crossEq
      ((convertValue ⟨1, 1⟩ "ph" "lx").getD Exact.zero)
      ⟨10000, 1⟩ ∧
    convertValue ⟨1, 1⟩ "[car_Au]" "[car_m]" = none := by
  refine ⟨by decide, by decide, by decide, by decide, by decide,
    by decide⟩

set_option maxRecDepth 10000 in
/-- Belt-5 expectation corrections (David ruling 2026-12-28),
    NO code/behavior change: T1.1 explicit same-tag
    cancellation lm/m2/sr -> cd/m2 was already allowed
    (identical canonical to T1.8; silent lx -> cd/m2 stays
    fenced), and T4.10 msph parse-refuses because essence
    marks sph isMetric="no" (prefixed [car_Au] likewise
    refuses). Movement by correction, not repair. -/
theorem belt5_expectation_corrections :
    Exact.crossEq
      ((convertValue ⟨1, 1⟩ "lm/m2/sr" "cd/m2").getD
        Exact.zero) ⟨1, 1⟩ ∧
    Exact.crossEq
      ((convertValue ⟨1, 1⟩ "lm/sr/m2" "cd/m2").getD
        Exact.zero) ⟨1, 1⟩ ∧
    convertValue ⟨1, 1⟩ "lx" "cd/m2" = none ∧
    (parseUnit "msph").isNone = true ∧
    (parseUnit "m[car_Au]").isNone = true := by
  refine ⟨by decide, by decide, by decide, by decide, by decide⟩

set_option maxRecDepth 10000 in
/-- Belt-5 T6.2/T6.3 code repair (David ruling 2026-12-28):
    partial same-tag cancellation reduces algebraically --
    Gy2/Gy -> Gy and Gy/Gy2 -> /Gy at value 1, family
    reduced to Gy / Gy^-1, absorbed-dose tag exponent
    intact (^1 / ^-1), and the reduced unit still fences
    against the other dose tag (tag not dropped). -/
theorem belt5_partial_cancellation :
    Exact.crossEq
      ((convertValue ⟨1, 1⟩ "Gy2/Gy" "Gy").getD Exact.zero)
      ⟨1, 1⟩ ∧
    Exact.crossEq
      ((convertValue ⟨1, 1⟩ "Gy/Gy2" "/Gy").getD Exact.zero)
      ⟨1, 1⟩ ∧
    ((parseUnit "Gy2/Gy").map ParsedUnit.family) = some "Gy" ∧
    ((parseUnit "Gy/Gy2").map ParsedUnit.family) =
      some "Gy^-1" ∧
    grainTagsOfCanonical "Gy-1.Gy2" = [(.absorbedDose, 1)] ∧
    grainTagsOfCanonical "Gy.Gy-2" = [(.absorbedDose, -1)] ∧
    convertValue ⟨1, 1⟩ "Gy2/Gy" "Sv" = none := by
  refine ⟨by decide, by decide, by decide, by decide, by decide,
    by decide, by decide⟩

end Steward.GrainTag
