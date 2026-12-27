/-
  Steward.Env — CF environmental variable grains: declared
  standard_name subset, cell_methods grain, bounds, flag /
  grid-mapping / vertical / ancillary declarations, time
  bounds on CF calendar grains.

  Roadmap Step 5 (2026-12-27, Tranche 4), post-v0.2.0 and
  unminted: this module is not covered by the v0.2.0 DOI
  (10.5281/zenodo.25501297) until a later version is minted on
  David's word. Measured, never relabelled Proved. No climate,
  weather, air-quality, or regulatory claim is made anywhere
  below; this is grain discipline over caller-supplied CF-style
  variable metadata. No data tables are bundled beyond the
  declared subset stated here.

  Declared grains, stated before any verdict:

  * `standard_name` is a DECLARED SUBSET of the CF standard
    name table — four names: `air_temperature`,
    `sea_water_salinity`,
    `mass_concentration_of_pm2p5_ambient_aerosol_particles_in_air`,
    `mole_fraction_of_carbon_dioxide_in_air`. A name outside
    the subset parses to `none`; no completeness claim over
    the CF table is made, and adding a name is a declared
    table change. Each name declares the UCUM codes it may
    carry, and every declared code parses in Steward.Measure
    with the declared annotation grain (proved below):
    air temperature `K` / `Cel` (Cel affine, converted through
    Measure's affine route, never by factor alone); salinity
    `{psu}` — dimensionless in dimension, locked in grain, so
    it never converts to a plain `1`, and bare `1e-3` stays
    refused by the CF adapter; PM2.5 `ug{PM2.5}/m3` /
    `mg{PM2.5}/m3`, the annotation carrying the particle
    grain so it never erases to plain `ug/m3`; carbon dioxide
    mole fraction `umol{CO2}/mol` / `mmol{CO2}/mol`. Bare
    `ppm` does not parse in the declared UCUM subset, and
    `[ppm]` parses annotationless — declaring it here would
    let a CO2 mole fraction convert to a plain dimensionless
    number and erase exactly the grain this module protects,
    so `[ppm]` is deliberately NOT a declared code for any
    standard name (pinned by `ppm_grain_fence`).
  * `cell_methods` is a grain, not a comment: `mean`,
    `maximum`, `minimum`, `point`, `sum` are five distinct
    declared methods. Quantities of different cell methods do
    not add — a daily maximum is never averaged with a daily
    mean into a number wearing either label. The only
    combination of two methods is identity
    (`combineCellMethod`); there is no averaging, weighting,
    or regridding operation in this module.
  * Bounds are exact intervals (`Measure.Interval`) in the
    variable's declared units code. Ordered bounds and
    value-in-bounds are decided by exact cross-multiplication;
    containment and subset laws reuse Steward.Algebra, in the
    positive-denominator regime parsed magnitudes supply.
    Inverted bounds and out-of-bounds values are validation
    issues, printed, never swapped or clamped into validity.
  * `flag_values` / `flag_meanings` are a caller-declared
    socket: values and meanings must arrive together, equal
    length, values distinct, meanings declared text, with
    declarer and canonical pin. An incomplete socket looks
    up nothing. Which flag means what is the declarer's.
  * Grid mapping is a declaration socket: grid-mapping name
    and CRS name as declared text with declarer and pin.
    This module performs NO datum shift, reprojection, or
    coordinate transform of any kind; a declared CRS name is
    a grain label for combination checks (mixed CRS names in
    one bundle are flagged), never a transform.
  * Time bounds ride a CF time axis: the calendar grain fence
    is Steward.Adapter.CF's — bounds on a `360_day` axis do
    not align with bounds on a Gregorian axis, and epochs are
    validated in their own calendar grain. Offsets are exact
    magnitudes in the axis step unit.
  * Vertical coordinates declare `positive = up` or `down`
    and a units code from a declared subset (`m`, `Pa`,
    `hPa`). Up and down do not combine, and no sign-flip
    conversion between them exists here: depth positive-down
    is not altitude with a minus sign until a caller declares
    that relation elsewhere.
  * Ancillary variables are declared by name; a bundle flags
    any ancillary name that is not itself a declared variable
    in the bundle. The ancillary variable's own metadata is
    validated like any other variable's.
  * Env quantities are typed by variable grain —
    `EnvQuantity name cell calendar` — so quantities of
    different standard name, cell method, or calendar grain
    do not elaborate an addition; the runtime form
    (`DynEnvQuantity`) refuses each mismatch with `none`,
    printed. Addition itself is Steward.Algebra's `addQ`:
    affine points (Cel + Cel) still refuse, linear quantities
    convert the right operand into the left unit through
    Measure's grain-checked conversion. Conversion of an env
    quantity goes only to a code declared for its standard
    name, through `Measure.convert`.

  House discipline: declaration before counting; failures
  printed; no axiom, no sorry, no `:= True`, no
  native_decide. The kernel decides.
-/
import Steward.Adapter.CF
import Steward.Measure
import Steward.Algebra

namespace Steward.Env

open Steward.Measure (Exact Quantity ParsedUnit UnitKind Interval
  parseUnit convert quantity)
open Steward.Adapter.CF (CalendarGrain CfTimeAxis CfTimeUnit
  parseCfTimeAxis checkCalendarAlignment validCfEpoch)

/-- A declaration is text, not whitespace (char-list check so
    examples decide in the kernel). -/
def declaredText (t : String) : Bool :=
  t.toList.any (fun ch =>
    ch != ' ' && ch != '\t' && ch != '\n' && ch != '\r')

/-- Distinctness, Bool-decided by kernel-reducible recursion
    (no Batteries `eraseDup` in this zero-dependency package). -/
def nodupBool [BEq α] : List α → Bool
  | [] => true
  | x :: xs => !xs.contains x && nodupBool xs

/-- Map-and-concatenate by kernel-reducible recursion. -/
def concatMap {α β : Type} (f : α → List β) : List α → List β
  | [] => []
  | x :: xs => f x ++ concatMap f xs

private def fixturePin : String :=
  "sha256:0000000000000000000000000000000000000000000000000000000000000000"

/-! ## Standard names: a declared CF subset -/

/-- The four declared standard names. A CF standard name
    outside this subset is not a variable grain here until
    the table is extended by declaration. -/
inductive StandardName where
  | airTemperature
  | seaWaterSalinity
  | massConcentrationOfPm2p5
  | moleFractionOfCarbonDioxide
deriving DecidableEq, Repr

/-- Exact CF `standard_name` spelling. -/
def StandardName.cfName : StandardName → String
  | .airTemperature => "air_temperature"
  | .seaWaterSalinity => "sea_water_salinity"
  | .massConcentrationOfPm2p5 =>
      "mass_concentration_of_pm2p5_ambient_aerosol_particles_in_air"
  | .moleFractionOfCarbonDioxide =>
      "mole_fraction_of_carbon_dioxide_in_air"

/-- The UCUM codes this standard name may carry, declared.
    Every code parses in Steward.Measure (proved below). Note
    what is absent: bare `1e-3` for salinity, plain `ug/m3`
    for PM2.5, and `[ppm]` / `ppm` for CO2 — each would erase
    the grain the standard name exists to declare. -/
def StandardName.allowedCodes : StandardName → List String
  | .airTemperature => ["K", "Cel"]
  | .seaWaterSalinity => ["{psu}"]
  | .massConcentrationOfPm2p5 => ["ug{PM2.5}/m3", "mg{PM2.5}/m3"]
  | .moleFractionOfCarbonDioxide =>
      ["umol{CO2}/mol", "mmol{CO2}/mol"]

/-- The annotation grain every declared code of this name
    must carry. Air temperature is dimension-locked instead
    (temperature dimension, empty annotation; Cel affine). -/
def StandardName.grainAnnotation : StandardName → String
  | .airTemperature => ""
  | .seaWaterSalinity => "psu"
  | .massConcentrationOfPm2p5 => "PM2.5"
  | .moleFractionOfCarbonDioxide => "CO2"

def declaredStandardNames : List StandardName :=
  [.airTemperature, .seaWaterSalinity,
   .massConcentrationOfPm2p5, .moleFractionOfCarbonDioxide]

/-- Parse an exact CF spelling. Case variants, padded, or
    out-of-subset names refuse as `none`, never repaired. -/
def parseStandardName : String → Option StandardName
  | "air_temperature" => some .airTemperature
  | "sea_water_salinity" => some .seaWaterSalinity
  | "mass_concentration_of_pm2p5_ambient_aerosol_particles_in_air" =>
      some .massConcentrationOfPm2p5
  | "mole_fraction_of_carbon_dioxide_in_air" =>
      some .moleFractionOfCarbonDioxide
  | _ => none

/-- Is this code declared for this standard name? Exact
    spelling only; a code that merely parses is not thereby
    allowed (plain `ug/m3` parses and is still refused). -/
def codeAllowed (name : StandardName) (code : String) : Bool :=
  name.allowedCodes.contains code

theorem standard_subset_declared :
    declaredStandardNames.length = 4 ∧
    (declaredStandardNames.map StandardName.cfName).Nodup ∧
    declaredStandardNames.all
      (fun n => parseStandardName n.cfName == some n) = true ∧
    parseStandardName "Air_Temperature" = none ∧
    parseStandardName " air_temperature" = none ∧
    parseStandardName "precipitation_flux" = none := by
  refine ⟨by decide, by decide, by decide, rfl, rfl, rfl⟩

/-- Every declared code parses in the UCUM subset and carries
    exactly its standard name's annotation grain — the table
    cannot declare a code Steward itself would refuse, or one
    whose grain belongs to another variable. -/
theorem declared_codes_parse_grain :
    declaredStandardNames.all (fun n =>
      n.allowedCodes.all (fun c =>
        (parseUnit c).isSome &&
        ((parseUnit c).map ParsedUnit.annotation ==
          some n.grainAnnotation))) = true := by
  decide

/-- The ppm fence, measured: bare `ppm` does not parse in the
    declared UCUM subset at all; `[ppm]` parses but
    annotationless, so it is declared for no standard name —
    a CO2 mole fraction in `[ppm]` could otherwise convert to
    a plain dimensionless number. The declared spelling
    carries the grain: `umol{CO2}/mol`. -/
theorem ppm_grain_fence :
    (parseUnit "ppm").isNone = true ∧
    ((parseUnit "[ppm]").map ParsedUnit.annotation) = some "" ∧
    codeAllowed .moleFractionOfCarbonDioxide "[ppm]" = false ∧
    codeAllowed .moleFractionOfCarbonDioxide "ppm" = false ∧
    codeAllowed .moleFractionOfCarbonDioxide
      "umol{CO2}/mol" = true ∧
    codeAllowed .massConcentrationOfPm2p5 "ug/m3" = false ∧
    codeAllowed .seaWaterSalinity "1e-3" = false ∧
    codeAllowed .airTemperature "Cel" = true := by
  refine ⟨by decide, by decide, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Declared codes do not erase their grains under Measure
    conversion, and the affine route is exact: salinity never
    becomes a plain number, PM2.5 never plain mass
    concentration, CO2 never plain mole fraction, and
    20 Cel is exactly 5863/20 K. -/
theorem env_codes_do_not_erase :
    Steward.Measure.convertValue ⟨35, 1⟩ "{psu}" "1" = none ∧
    Steward.Measure.convertValue ⟨35, 1⟩ "ug{PM2.5}/m3"
        "ug/m3" = none ∧
    Steward.Measure.convertValue ⟨400, 1⟩ "umol{CO2}/mol"
        "1" = none ∧
    ((Steward.Measure.convertValue ⟨20, 1⟩ "Cel" "K").map
        (fun v => decide (v.crossEq ⟨5863, 20⟩))) = some true ∧
    ((parseUnit "Cel").map ParsedUnit.kind) = some .affine ∧
    ((parseUnit "K").map ParsedUnit.kind) = some .linear := by
  refine ⟨by decide, by decide, by decide, by decide, by decide,
    by decide⟩

/-! ## Cell methods: a grain, not a comment -/

/-- The five declared CF cell methods. `mean`, `maximum`,
    `minimum`, `point`, `sum` are distinct grains; a quantity
    carries exactly one. -/
inductive CellMethod where
  | mean
  | maximum
  | minimum
  | point
  | sum
deriving DecidableEq, Repr

def CellMethod.code : CellMethod → String
  | .mean => "mean"
  | .maximum => "maximum"
  | .minimum => "minimum"
  | .point => "point"
  | .sum => "sum"

def declaredCellMethods : List CellMethod :=
  [.mean, .maximum, .minimum, .point, .sum]

/-- Parse an exact CF `cell_methods` method spelling.
    `average`, `Mean`, padded spellings refuse: the declared
    word is `mean`. -/
def parseCellMethod : String → Option CellMethod
  | "mean" => some .mean
  | "maximum" => some .maximum
  | "minimum" => some .minimum
  | "point" => some .point
  | "sum" => some .sum
  | _ => none

theorem cell_methods_distinct :
    declaredCellMethods.length = 5 ∧
    (declaredCellMethods.map CellMethod.code).Nodup ∧
    CellMethod.mean ≠ CellMethod.maximum ∧
    CellMethod.maximum ≠ CellMethod.minimum ∧
    CellMethod.point ≠ CellMethod.sum := by
  refine ⟨by decide, by decide, by decide, by decide, by decide⟩

theorem cell_parse_roundtrip :
    declaredCellMethods.all
        (fun m => parseCellMethod m.code == some m) = true ∧
    parseCellMethod "average" = none ∧
    parseCellMethod "Mean" = none ∧
    parseCellMethod " mean" = none := by
  refine ⟨by decide, rfl, rfl, rfl⟩

/-- The only way two cell methods combine: identity. There is
    no averaging of a maximum with a mean, no weighting, no
    regridding — mismatched methods refuse as `none`. -/
def combineCellMethod (a b : CellMethod) : Option CellMethod :=
  if a = b then some a else none

theorem combine_cell_some_iff {a b c : CellMethod} :
    combineCellMethod a b = some c ↔ a = b ∧ c = a := by
  unfold combineCellMethod
  by_cases h : a = b
  · rw [if_pos h]
    constructor
    · intro hc; exact ⟨h, (Option.some.inj hc).symm⟩
    · intro hc; rw [hc.2]
  · rw [if_neg h]; simp [h]

theorem combine_cell_mismatch_none {a b : CellMethod}
    (h : a ≠ b) : combineCellMethod a b = none := by
  unfold combineCellMethod; rw [if_neg h]

theorem combine_mean_maximum_none :
    combineCellMethod .mean .maximum = none ∧
    combineCellMethod .maximum .mean = none ∧
    combineCellMethod .mean .mean = some .mean := by
  refine ⟨rfl, rfl, rfl⟩

/-! ## Bounds: exact intervals in the declared units

Bounds are `Measure.Interval` endpoints in the variable's
declared units code; the code travels with the variable
receipt, so endpoints are never read unit-free. Containment
and subset reuse Steward.Algebra's laws. -/

/-- Cell / coordinate bounds: an exact interval. -/
abbrev Bounds := Interval

/-- Bounds are ordered: low at or below high, decided
    exactly. Inverted bounds are an issue, never swapped. -/
def boundsOrdered (b : Bounds) : Bool := b.low.le b.high

/-- Is the value inside the bounds, endpoints included,
    decided exactly in the declared units? -/
def valueInBounds (b : Bounds) (v : Exact) : Bool :=
  b.contains v

/-- Bounds subset: inner inside outer, endpointwise. -/
def boundsSubset (inner outer : Bounds) : Bool :=
  Steward.Algebra.intervalSubset inner outer

theorem bounds_subset_refl (b : Bounds) :
    boundsSubset b b = true :=
  Steward.Algebra.intervalSubset_refl b

/-- Containment transitivity: bounds inside bounds inside
    bounds, in the positive-denominator regime. -/
theorem bounds_subset_trans {a b c : Bounds}
    (h₁ : boundsSubset a b = true)
    (h₂ : boundsSubset b c = true)
    (hblow : 0 < b.low.den) (hbhigh : 0 < b.high.den) :
    boundsSubset a c = true :=
  Steward.Algebra.intervalSubset_trans h₁ h₂ hblow hbhigh

theorem bounds_subset_contains {inner outer : Bounds}
    {v : Exact}
    (hsub : boundsSubset inner outer = true)
    (hv : valueInBounds inner v = true)
    (hlow : 0 < inner.low.den) (hhigh : 0 < inner.high.den) :
    valueInBounds outer v = true :=
  Steward.Algebra.intervalSubset_contains hsub hv hlow hhigh

theorem bounds_contains_endpoints {b : Bounds}
    (h : boundsOrdered b = true) :
    valueInBounds b b.low = true ∧
    valueInBounds b b.high = true :=
  Steward.Algebra.interval_contains_endpoints h

/-- A value inside bounds witnesses the bounds ordered
    (positive-denominator regime): inverted bounds contain
    nothing, so containment can never launder them. -/
theorem bounds_ordered_of_contains {b : Bounds} {v : Exact}
    (hv : valueInBounds b v = true) (hvden : 0 < v.den) :
    boundsOrdered b = true := by
  simp only [valueInBounds, Interval.contains,
    Bool.and_eq_true] at hv
  exact Steward.Algebra.exactLe_trans hv.1 hv.2 hvden

theorem bounds_width_nonneg {b : Bounds}
    (h : boundsOrdered b = true) :
    Exact.zero.le b.width = true :=
  Steward.Algebra.interval_width_nonneg h

theorem bounds_example :
    boundsOrdered ⟨⟨250, 1⟩, ⟨320, 1⟩⟩ = true ∧
    valueInBounds ⟨⟨250, 1⟩, ⟨320, 1⟩⟩ ⟨293, 1⟩ = true ∧
    valueInBounds ⟨⟨250, 1⟩, ⟨320, 1⟩⟩ ⟨400, 1⟩ = false ∧
    boundsOrdered ⟨⟨320, 1⟩, ⟨250, 1⟩⟩ = false ∧
    valueInBounds ⟨⟨320, 1⟩, ⟨250, 1⟩⟩ ⟨293, 1⟩ = false ∧
    boundsSubset ⟨⟨260, 1⟩, ⟨310, 1⟩⟩
      ⟨⟨250, 1⟩, ⟨320, 1⟩⟩ = true := by
  refine ⟨by decide, by decide, by decide, by decide, by decide,
    by decide⟩

/-! ## Flag values / meanings: caller-declared socket -/

/-- CF `flag_values` + `flag_meanings` as a caller
    declaration: values and meanings together, declarer and
    canonical pin. Steward checks completeness and looks
    meanings up; what a flag means is the declarer's. -/
structure FlagSocket where
  values : List Int
  meanings : List String
  declarer : String
  pin : String
deriving DecidableEq, Repr

def FlagSocket.complete (s : FlagSocket) : Bool :=
  !s.values.isEmpty &&
  s.values.length == s.meanings.length &&
  nodupBool s.values &&
  s.meanings.all declaredText &&
  declaredText s.declarer &&
  Steward.ReceiptJson.canonicalSourcePin s.pin

/-- Look a flag value's declared meaning up, or `none`: an
    incomplete socket looks up nothing, and an undeclared
    value has no meaning to guess. -/
def FlagSocket.lookupMeaning (s : FlagSocket) (v : Int) :
    Option String :=
  if s.complete then
    List.lookup v (s.values.zip s.meanings)
  else none

theorem flag_incomplete_lookup_none {s : FlagSocket}
    (h : s.complete = false) (v : Int) :
    s.lookupMeaning v = none := by
  unfold FlagSocket.lookupMeaning; rw [if_neg (by simp [h])]

def syntheticFlagSocket : FlagSocket where
  values := [0, 1, 2]
  meanings := ["good", "suspect", "bad"]
  declarer := "synthetic fixture"
  pin := fixturePin

theorem flag_lookup_example :
    syntheticFlagSocket.complete = true ∧
    syntheticFlagSocket.lookupMeaning 0 = some "good" ∧
    syntheticFlagSocket.lookupMeaning 1 = some "suspect" ∧
    syntheticFlagSocket.lookupMeaning 7 = none ∧
    ({ syntheticFlagSocket with meanings := ["good"] } :
        FlagSocket).complete = false ∧
    ({ syntheticFlagSocket with values := [0, 0, 2] } :
        FlagSocket).lookupMeaning 0 = none ∧
    ({ syntheticFlagSocket with pin := "sha256:XYZ" } :
        FlagSocket).complete = false := by
  refine ⟨by decide, by decide, by decide, by decide, by decide,
    by decide, by decide⟩

/-! ## Grid mapping: declaration socket, no datum shift -/

/-- CF `grid_mapping` declaration: grid-mapping name and CRS
    name as declared text, with declarer and pin. This is a
    grain label only — no datum shift, reprojection, or
    coordinate transform exists in this module, and none can
    be performed from a declared name. -/
structure GridMappingSocket where
  gridMappingName : String
  crsName : String
  declarer : String
  pin : String
deriving DecidableEq, Repr

def GridMappingSocket.complete (s : GridMappingSocket) : Bool :=
  declaredText s.gridMappingName &&
  declaredText s.crsName &&
  declaredText s.declarer &&
  Steward.ReceiptJson.canonicalSourcePin s.pin

/-- Two grid mappings combine only when both are complete
    declarations naming the same CRS. Same name, different
    CRS: refused. This checks labels; it transforms nothing. -/
def sameGridMapping (a b : GridMappingSocket) : Bool :=
  a.complete && b.complete && a.crsName == b.crsName

theorem grid_crs_mismatch_refused {a b : GridMappingSocket}
    (h : a.crsName ≠ b.crsName) :
    sameGridMapping a b = false := by
  unfold sameGridMapping
  simp [h]

def syntheticGridMapping : GridMappingSocket where
  gridMappingName := "latitude_longitude"
  crsName := "EPSG:4326"
  declarer := "synthetic fixture"
  pin := fixturePin

theorem grid_mapping_example :
    syntheticGridMapping.complete = true ∧
    sameGridMapping syntheticGridMapping
      syntheticGridMapping = true ∧
    sameGridMapping syntheticGridMapping
      { syntheticGridMapping with crsName := "EPSG:4269" }
      = false ∧
    ({ syntheticGridMapping with crsName := "" } :
        GridMappingSocket).complete = false := by
  refine ⟨by decide, by decide, by decide, by decide⟩

/-! ## Vertical coordinate: positive up/down fence -/

/-- CF vertical `positive` attribute: exactly `up` or `down`.
    There is no third value and no default. -/
inductive VerticalPositive where
  | up
  | down
deriving DecidableEq, Repr

def VerticalPositive.code : VerticalPositive → String
  | .up => "up"
  | .down => "down"

def parseVerticalPositive : String → Option VerticalPositive
  | "up" => some .up
  | "down" => some .down
  | _ => none

/-- Declared vertical units subset. Pressure levels and
    geometric heights are both declared spellings; they do
    not convert into each other here. -/
def declaredVerticalCodes : List String := ["m", "Pa", "hPa"]

/-- A declared vertical coordinate: direction and units
    code, both part of the grain. -/
structure VerticalCoordinate where
  positive : VerticalPositive
  unitsCode : String
deriving DecidableEq, Repr

def VerticalCoordinate.declared (v : VerticalCoordinate) : Bool :=
  declaredVerticalCodes.contains v.unitsCode

/-- Vertical coordinates combine only when direction and
    units agree exactly. Up never combines with down, and no
    sign-flip conversion is offered: depth positive-down is
    not altitude negated until a caller declares that
    relation elsewhere. -/
def combineVertical (a b : VerticalCoordinate) :
    Option VerticalCoordinate :=
  if a = b ∧ a.declared = true then some a else none

theorem vertical_up_down_none {a b : VerticalCoordinate}
    (h : a.positive ≠ b.positive) :
    combineVertical a b = none := by
  unfold combineVertical
  rw [if_neg]
  intro hcon
  exact h (by rw [hcon.1])

theorem vertical_combine_same {a : VerticalCoordinate}
    (h : a.declared = true) :
    combineVertical a a = some a := by
  unfold combineVertical
  rw [if_pos ⟨rfl, h⟩]

theorem vertical_example :
    parseVerticalPositive "up" = some .up ∧
    parseVerticalPositive "down" = some .down ∧
    parseVerticalPositive "Up" = none ∧
    combineVertical ⟨.up, "m"⟩ ⟨.down, "m"⟩ = none ∧
    combineVertical ⟨.up, "m"⟩ ⟨.up, "hPa"⟩ = none ∧
    combineVertical ⟨.down, "m"⟩ ⟨.down, "m"⟩ =
      some ⟨.down, "m"⟩ ∧
    (⟨.up, "furlong"⟩ : VerticalCoordinate).declared
      = false := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-! ## Time bounds on a CF calendar grain -/

/-- Time bounds: exact offsets, in the axis step unit, on a
    declared CF time axis. The calendar grain is the axis's;
    alignment reuses the CF adapter's fence, so `360_day`
    bounds never align with Gregorian bounds. -/
structure TimeBounds where
  axis : CfTimeAxis
  bounds : Bounds
deriving Repr

def TimeBounds.ordered (t : TimeBounds) : Bool :=
  boundsOrdered t.bounds

def TimeBounds.containsOffset (t : TimeBounds) (v : Exact) :
    Bool :=
  valueInBounds t.bounds v

/-- Calendar-grain alignment of two time bounds, through the
    CF adapter: same grain or printed refusal. Step unit and
    epoch may still differ; this witness claims grain only. -/
def checkTimeBoundsAlignment (a b : TimeBounds) :
    Except Steward.Adapter.CF.Failure
      (Steward.Adapter.CF.AlignedCfCalendars a.axis b.axis) :=
  checkCalendarAlignment a.axis b.axis

theorem time_bounds_calendar_mismatch :
    (checkTimeBoundsAlignment
      ⟨⟨.hour, "2026-01-01T00:00:00Z", .realWorldGregorian⟩,
        ⟨⟨0, 1⟩, ⟨24, 1⟩⟩⟩
      ⟨⟨.hour, "2026-01-01T00:00:00Z", .synthetic360Day⟩,
        ⟨⟨0, 1⟩, ⟨24, 1⟩⟩⟩).isOk = false ∧
    (checkTimeBoundsAlignment
      ⟨⟨.hour, "2026-01-01T00:00:00Z", .synthetic360Day⟩,
        ⟨⟨0, 1⟩, ⟨24, 1⟩⟩⟩
      ⟨⟨.day, "2026-01-01T00:00:00Z", .synthetic360Day⟩,
        ⟨⟨0, 1⟩, ⟨1, 1⟩⟩⟩).isOk = true := by
  refine ⟨by decide, by decide⟩

theorem time_bounds_subset_trans {a b c : Bounds}
    (h₁ : boundsSubset a b = true)
    (h₂ : boundsSubset b c = true)
    (hblow : 0 < b.low.den) (hbhigh : 0 < b.high.den) :
    boundsSubset a c = true :=
  bounds_subset_trans h₁ h₂ hblow hbhigh

/-! ## Env quantities typed by variable grain -/

/-- A quantity carrying its variable grain in the type:
    standard name, cell method, calendar grain. Quantities
    of different grains do not elaborate an addition; the
    runtime form below refuses each mismatch printed. The
    units code is carried as data and checked against the
    standard name's declared codes at construction and
    conversion. -/
structure EnvQuantity (name : StandardName) (cell : CellMethod)
    (cal : CalendarGrain) where
  quantity : Quantity
  code : String

/-- Build an env quantity, or `none`: the code must be
    declared for the standard name and parse in Measure. -/
def mkEnvQuantity? (name : StandardName) (cell : CellMethod)
    (cal : CalendarGrain) (value : Exact) (code : String) :
    Option (EnvQuantity name cell cal) :=
  if codeAllowed name code then
    (quantity value code).map (fun q => ⟨q, code⟩)
  else none

theorem mk_env_disallowed_none {name : StandardName}
    {cell : CellMethod} {cal : CalendarGrain}
    {value : Exact} {code : String}
    (h : codeAllowed name code = false) :
    mkEnvQuantity? name cell cal value code = none := by
  unfold mkEnvQuantity?; rw [if_neg (by simp [h])]

/-- Add two env quantities of the same variable grain,
    result in the left units, or `none`. The arithmetic is
    Steward.Algebra's `addQ`: linear quantities convert the
    right operand through Measure's grain-checked conversion
    (ug + mg of PM2.5), affine points refuse (Cel + Cel). -/
def EnvQuantity.add {name : StandardName} {cell : CellMethod}
    {cal : CalendarGrain}
    (a b : EnvQuantity name cell cal) :
    Option (EnvQuantity name cell cal) :=
  (Steward.Algebra.addQ a.quantity b.quantity).map
    (fun q => ⟨q, a.code⟩)

/-- Affine env quantities do not add, whatever their grain:
    a mean air temperature in Cel plus another is a point
    plus a point, refused. Convert to K first — and even
    then the sum is arithmetic, not a climate claim. -/
theorem add_env_affine_refused {name : StandardName}
    {cell : CellMethod} {cal : CalendarGrain}
    {a b : EnvQuantity name cell cal}
    (h : a.quantity.unit.kind = .affine ∨
      b.quantity.unit.kind = .affine) :
    a.add b = none := by
  unfold EnvQuantity.add
  rw [Steward.Algebra.addQ_affine_refused h]
  rfl

/-- Convert an env quantity to another code declared for its
    standard name, through Measure's grain-checked
    conversion, or `none`. A target outside the declared
    codes refuses before conversion is attempted: PM2.5
    never converts to plain `ug/m3` here even though Measure
    would refuse the annotation erasure anyway — the
    standard name's table is the first fence. -/
def EnvQuantity.convertTo {name : StandardName}
    {cell : CellMethod} {cal : CalendarGrain}
    (a : EnvQuantity name cell cal) (targetCode : String) :
    Option (EnvQuantity name cell cal) :=
  if codeAllowed name targetCode then
    (parseUnit targetCode).bind (fun target =>
      (convert a.quantity target).map (fun q => ⟨q, targetCode⟩))
  else none

theorem convert_env_disallowed_none {name : StandardName}
    {cell : CellMethod} {cal : CalendarGrain}
    {a : EnvQuantity name cell cal} {targetCode : String}
    (h : codeAllowed name targetCode = false) :
    a.convertTo targetCode = none := by
  unfold EnvQuantity.convertTo; rw [if_neg (by simp [h])]

/-- Kernel examples: typed addition and conversion inside
    one variable grain each; affine addition refused. -/
theorem env_quantity_examples :
    -- 280 K mean + 10 K mean (Gregorian) = 290 K mean
    ((mkEnvQuantity? .airTemperature .mean .realWorldGregorian
        ⟨280, 1⟩ "K").bind (fun a =>
      (mkEnvQuantity? .airTemperature .mean .realWorldGregorian
        ⟨10, 1⟩ "K").bind (fun b =>
      (a.add b).map (fun q =>
        decide (q.quantity.value.crossEq ⟨290, 1⟩)))))
      = some true ∧
    -- 20 Cel mean converts to exactly 5863/20 K, same grain
    ((mkEnvQuantity? .airTemperature .mean .realWorldGregorian
        ⟨20, 1⟩ "Cel").bind (fun a =>
      (a.convertTo "K").map (fun q =>
        decide (q.quantity.value.crossEq ⟨5863, 20⟩))))
      = some true ∧
    -- Cel + Cel refuses: affine point plus point
    ((mkEnvQuantity? .airTemperature .mean .realWorldGregorian
        ⟨20, 1⟩ "Cel").bind (fun a =>
      (mkEnvQuantity? .airTemperature .mean .realWorldGregorian
        ⟨10, 1⟩ "Cel").bind (fun b =>
      some (a.add b).isNone))) = some true ∧
    -- 35 ug{PM2.5}/m3 mean converts to 35/1000 mg{PM2.5}/m3
    ((mkEnvQuantity? .massConcentrationOfPm2p5 .mean
        .realWorldGregorian ⟨35, 1⟩ "ug{PM2.5}/m3").bind
      (fun a =>
      (a.convertTo "mg{PM2.5}/m3").map (fun q =>
        decide (q.quantity.value.crossEq ⟨35, 1000⟩))))
      = some true ∧
    -- PM2.5 to plain ug/m3: target not declared, refused
    ((mkEnvQuantity? .massConcentrationOfPm2p5 .mean
        .realWorldGregorian ⟨35, 1⟩ "ug{PM2.5}/m3").bind
      (fun a => some (a.convertTo "ug/m3").isNone))
      = some true ∧
    -- salinity point 35 {psu} + 1 {psu} = 36 {psu}
    ((mkEnvQuantity? .seaWaterSalinity .point
        .realWorldGregorian ⟨35, 1⟩ "{psu}").bind (fun a =>
      (mkEnvQuantity? .seaWaterSalinity .point
        .realWorldGregorian ⟨1, 1⟩ "{psu}").bind (fun b =>
      (a.add b).map (fun q =>
        decide (q.quantity.value.crossEq ⟨36, 1⟩)))))
      = some true ∧
    -- CO2 400 umol{CO2}/mol mean = 2/5 mmol{CO2}/mol
    ((mkEnvQuantity? .moleFractionOfCarbonDioxide .mean
        .realWorldGregorian ⟨400, 1⟩ "umol{CO2}/mol").bind
      (fun a =>
      (a.convertTo "mmol{CO2}/mol").map (fun q =>
        decide (q.quantity.value.crossEq ⟨2, 5⟩))))
      = some true ∧
    -- CO2 in [ppm] cannot even be constructed
    (mkEnvQuantity? .moleFractionOfCarbonDioxide .mean
        .realWorldGregorian ⟨400, 1⟩ "[ppm]").isNone
      = true := by
  refine ⟨by decide, by decide, by decide, by decide, by decide,
    by decide, by decide, by decide⟩

/-! ## Runtime env quantities: mismatches refused printed

Where the grain arrives at runtime (a parsed header), the
grain travels as data and each check is explicit: standard
name, cell method, and calendar grain must all match, or
`none` — never averaged, never merged across calendars. -/

structure DynEnvQuantity where
  name : StandardName
  cell : CellMethod
  cal : CalendarGrain
  quantity : Quantity
  code : String

def mkDynEnvQuantity? (name : StandardName) (cell : CellMethod)
    (cal : CalendarGrain) (value : Exact) (code : String) :
    Option DynEnvQuantity :=
  (mkEnvQuantity? name cell cal value code).map
    (fun q => ⟨name, cell, cal, q.quantity, q.code⟩)

/-- Runtime addition: same standard name, same cell method,
    same calendar grain, then Algebra's grain-checked `addQ`.
    Any mismatch is `none`, printed by the caller. -/
def DynEnvQuantity.add (a b : DynEnvQuantity) :
    Option DynEnvQuantity :=
  if a.name = b.name ∧ a.cell = b.cell ∧ a.cal = b.cal then
    (Steward.Algebra.addQ a.quantity b.quantity).map
      (fun q => { a with quantity := q })
  else none

theorem dyn_add_cell_mismatch_none {a b : DynEnvQuantity}
    (h : a.cell ≠ b.cell) : a.add b = none := by
  unfold DynEnvQuantity.add
  rw [if_neg (fun hcon => h hcon.2.1)]

theorem dyn_add_name_mismatch_none {a b : DynEnvQuantity}
    (h : a.name ≠ b.name) : a.add b = none := by
  unfold DynEnvQuantity.add
  rw [if_neg (fun hcon => h hcon.1)]

theorem dyn_add_calendar_mismatch_none {a b : DynEnvQuantity}
    (h : a.cal ≠ b.cal) : a.add b = none := by
  unfold DynEnvQuantity.add
  rw [if_neg (fun hcon => h hcon.2.2)]

theorem dyn_add_examples :
    -- mean + maximum of the same variable: refused, never
    -- averaged into either label
    ((mkDynEnvQuantity? .airTemperature .mean
        .realWorldGregorian ⟨280, 1⟩ "K").bind (fun a =>
      (mkDynEnvQuantity? .airTemperature .maximum
        .realWorldGregorian ⟨300, 1⟩ "K").bind (fun b =>
      some (a.add b).isNone))) = some true ∧
    -- 360_day mean + Gregorian mean: refused across calendars
    ((mkDynEnvQuantity? .airTemperature .mean .synthetic360Day
        ⟨280, 1⟩ "K").bind (fun a =>
      (mkDynEnvQuantity? .airTemperature .mean
        .realWorldGregorian ⟨10, 1⟩ "K").bind (fun b =>
      some (a.add b).isNone))) = some true ∧
    -- salinity + PM2.5: refused across standard names
    ((mkDynEnvQuantity? .seaWaterSalinity .mean
        .realWorldGregorian ⟨35, 1⟩ "{psu}").bind (fun a =>
      (mkDynEnvQuantity? .massConcentrationOfPm2p5 .mean
        .realWorldGregorian ⟨35, 1⟩ "ug{PM2.5}/m3").bind
        (fun b => some (a.add b).isNone))) = some true ∧
    -- same grain runtime addition succeeds: 280 K + 10 K
    ((mkDynEnvQuantity? .airTemperature .mean
        .realWorldGregorian ⟨280, 1⟩ "K").bind (fun a =>
      (mkDynEnvQuantity? .airTemperature .mean
        .realWorldGregorian ⟨10, 1⟩ "K").bind (fun b =>
      (a.add b).map (fun q =>
        decide (q.quantity.value.crossEq ⟨290, 1⟩)))))
      = some true := by
  refine ⟨by decide, by decide, by decide, by decide⟩

/-! ## Variable metadata validation: issues printed

A CF variable header as runtime data. Every field is checked
against the declared grains above; every failure is an issue
string in the receipt, beside the verdict. Nothing is
repaired: inverted bounds stay inverted in the issue list,
an unknown standard name is not guessed into the subset. -/

structure EnvVariable where
  varName : String
  standardNameRaw : String
  unitsCode : String
  cellMethodRaw : String
  calendarRaw : String
  epochIso : String
  timeStepRaw : String
  bounds : Option Bounds
  value : Option Exact
  flagSocket : Option FlagSocket
  gridMapping : Option GridMappingSocket
  vertical : Option VerticalCoordinate
  ancillary : List String
  timeBounds : Option Bounds
deriving Repr

/-- All validation issues of one variable header, printed.
    Value and bounds are read in the declared `unitsCode`;
    time-bounds offsets in the declared time step unit on
    the declared calendar grain. -/
def EnvVariable.issues (v : EnvVariable) : List String :=
  (if declaredText v.varName then []
   else ["variable name must be declared nonempty"]) ++
  (match parseStandardName v.standardNameRaw with
   | none =>
       [s!"standard_name '{v.standardNameRaw}' outside declared subset (air_temperature, sea_water_salinity, mass_concentration_of_pm2p5_ambient_aerosol_particles_in_air, mole_fraction_of_carbon_dioxide_in_air); refused, not guessed"]
   | some name =>
       if codeAllowed name v.unitsCode then []
       else [s!"units '{v.unitsCode}' not declared for standard_name '{v.standardNameRaw}' (declared: {String.intercalate ", " name.allowedCodes})"]) ++
  (match parseCellMethod v.cellMethodRaw with
   | none =>
       [s!"cell_methods '{v.cellMethodRaw}' outside declared subset (mean, maximum, minimum, point, sum)"]
   | some _ => []) ++
  (match CalendarGrain.parse? v.calendarRaw with
   | none =>
       [s!"calendar '{v.calendarRaw}' unrecognized (standard, proleptic_gregorian, 365_day/noleap, 360_day, 366_day/all_leap)"]
   | some cal =>
       if validCfEpoch cal v.epochIso then []
       else [s!"epoch '{v.epochIso}' is not a valid date/time in calendar grain '{v.calendarRaw}'"]) ++
  (match CfTimeUnit.parse? v.timeStepRaw with
   | none =>
       [s!"time step unit '{v.timeStepRaw}' outside declared subset (seconds, minutes, hours, days)"]
   | some _ => []) ++
  (match v.bounds with
   | none => []
   | some b =>
       (if boundsOrdered b then []
        else ["bounds inverted: low exceeds high in declared units; not swapped"]) ++
       (match v.value with
        | none => []
        | some x =>
            if valueInBounds b x then []
            else ["value outside declared bounds in declared units; not clamped"])) ++
  (match v.flagSocket with
   | none => []
   | some s =>
       if s.complete then []
       else ["flag socket incomplete: flag_values/flag_meanings must arrive together, equal length, distinct values, declared meanings, declarer and canonical pin"]) ++
  (match v.gridMapping with
   | none => []
   | some g =>
       if g.complete then []
       else ["grid mapping incomplete: grid-mapping name, CRS name, declarer and canonical pin must all be declared; no datum shift is performed from a name"]) ++
  (match v.vertical with
   | none => []
   | some vert =>
       if vert.declared then []
       else [s!"vertical units '{vert.unitsCode}' outside declared subset (m, Pa, hPa); positive={vert.positive.code} declared, units refused"]) ++
  (if v.ancillary.all declaredText then []
   else ["ancillary variable names must be declared nonempty"]) ++
  (if nodupBool v.ancillary then []
   else ["ancillary variable names must be distinct"]) ++
  (match v.timeBounds with
   | none => []
   | some tb =>
       if boundsOrdered tb then []
       else ["time bounds inverted: low offset exceeds high offset in declared step unit; not swapped"])

def EnvVariable.valid (v : EnvVariable) : Bool :=
  v.issues.isEmpty

/-- Receipt for one variable: schema, Measured label (runtime
    metadata, never Proved), the declared grain spellings as
    supplied, every issue, and the verdict. -/
structure EnvReceipt where
  schema : String := "steward-env-v1"
  label : Steward.ClaimLabel := .measured
  varName : String
  standardNameRaw : String
  unitsCode : String
  cellMethodRaw : String
  calendarRaw : String
  issues : List String
  valid : Bool
deriving Repr

def EnvVariable.receipt (v : EnvVariable) : EnvReceipt where
  varName := v.varName
  standardNameRaw := v.standardNameRaw
  unitsCode := v.unitsCode
  cellMethodRaw := v.cellMethodRaw
  calendarRaw := v.calendarRaw
  issues := v.issues
  valid := v.valid

theorem receipt_label_measured (v : EnvVariable) :
    v.receipt.label = .measured := rfl

theorem receipt_issues_printed (v : EnvVariable) :
    v.receipt.issues = v.issues ∧
    v.receipt.valid = v.issues.isEmpty := ⟨rfl, rfl⟩

def syntheticTasVariable : EnvVariable where
  varName := "tas"
  standardNameRaw := "air_temperature"
  unitsCode := "K"
  cellMethodRaw := "mean"
  calendarRaw := "standard"
  epochIso := "2026-01-01T00:00:00Z"
  timeStepRaw := "hours"
  bounds := some ⟨⟨250, 1⟩, ⟨320, 1⟩⟩
  value := some ⟨293, 1⟩
  flagSocket := some syntheticFlagSocket
  gridMapping := some syntheticGridMapping
  vertical := some ⟨.up, "m"⟩
  ancillary := ["tas_qc"]
  timeBounds := some ⟨⟨0, 1⟩, ⟨24, 1⟩⟩

def syntheticTasQcVariable : EnvVariable where
  varName := "tas_qc"
  standardNameRaw := "air_temperature"
  unitsCode := "K"
  cellMethodRaw := "point"
  calendarRaw := "standard"
  epochIso := "2026-01-01T00:00:00Z"
  timeStepRaw := "hours"
  bounds := none
  value := none
  flagSocket := none
  gridMapping := none
  vertical := none
  ancillary := []
  timeBounds := none

/-- A header failing nearly every fence at once: every
    failure prints, none is repaired. Note the epoch:
    2026-01-31 is a real Gregorian date and still invalid on
    a 360_day axis — the calendar grain decides. -/
def syntheticBadVariable : EnvVariable where
  varName := ""
  standardNameRaw := "precipitation_flux"
  unitsCode := "ppm"
  cellMethodRaw := "average"
  calendarRaw := "360_day"
  epochIso := "2026-01-31"
  timeStepRaw := "fortnights"
  bounds := some ⟨⟨320, 1⟩, ⟨250, 1⟩⟩
  value := some ⟨293, 1⟩
  flagSocket := some
    { syntheticFlagSocket with meanings := ["good"] }
  gridMapping := some
    { syntheticGridMapping with crsName := "" }
  vertical := some ⟨.down, "furlong"⟩
  ancillary := ["", "qc", "qc"]
  timeBounds := some ⟨⟨24, 1⟩, ⟨0, 1⟩⟩

theorem variable_validation_example :
    syntheticTasVariable.valid = true ∧
    syntheticTasVariable.issues = [] ∧
    syntheticTasVariable.receipt.valid = true ∧
    syntheticBadVariable.valid = false ∧
    syntheticBadVariable.issues.length = 13 ∧
    syntheticBadVariable.receipt.issues.length = 13 := by
  refine ⟨by decide, by decide, by decide, by decide, by decide,
    by decide⟩

/-- Units outside the standard name's declared codes are an
    issue even when they parse: CO2 in `[ppm]`, PM2.5 in
    plain `ug/m3`, salinity in bare `1e-3`. -/
theorem variable_units_issue_example :
    ({ syntheticTasVariable with
        standardNameRaw :=
          "mole_fraction_of_carbon_dioxide_in_air",
        unitsCode := "[ppm]" } : EnvVariable).valid = false ∧
    ({ syntheticTasVariable with
        standardNameRaw :=
          "mass_concentration_of_pm2p5_ambient_aerosol_particles_in_air",
        unitsCode := "ug/m3" } : EnvVariable).valid = false ∧
    ({ syntheticTasVariable with
        standardNameRaw := "sea_water_salinity",
        unitsCode := "1e-3" } : EnvVariable).valid = false ∧
    ({ syntheticTasVariable with
        standardNameRaw := "sea_water_salinity",
        unitsCode := "{psu}" } : EnvVariable).valid = true := by
  refine ⟨by decide, by decide, by decide, by decide⟩

/-! ## Bundles: counts, ancillary declaration, mixed CRS -/

structure EnvBundle where
  variables : List EnvVariable

def EnvBundle.validCount (b : EnvBundle) : Nat :=
  (b.variables.filter EnvVariable.valid).length

def EnvBundle.invalidCount (b : EnvBundle) : Nat :=
  b.variables.length - b.validCount

/-- Bundle-level issues: every variable issue prefixed by its
    name, ancillary names not declared as variables in this
    bundle, duplicate variable names, and mixed declared CRS
    names (flagged as a combination fence — no datum shift
    is performed to reconcile them). -/
def EnvBundle.issues (b : EnvBundle) : List String :=
  let names := b.variables.map EnvVariable.varName
  let crsNames := b.variables.filterMap (fun v =>
    v.gridMapping.map GridMappingSocket.crsName)
  (concatMap (fun v =>
    v.issues.map (fun i => s!"{v.varName}: {i}")) b.variables) ++
  (concatMap (fun v =>
    (v.ancillary.filter (fun a => !names.contains a)).map
      (fun a =>
        s!"{v.varName}: ancillary variable '{a}' is not declared in this bundle")) b.variables) ++
  (if nodupBool names then []
   else ["duplicate variable names in bundle"]) ++
  (if crsNames.all (fun c => c == crsNames.headD "") then []
   else ["mixed declared CRS names in bundle; flagged, no datum shift performed"])

structure EnvBundleReceipt where
  schema : String := "steward-env-bundle-v1"
  label : Steward.ClaimLabel := .measured
  validCount : Nat
  invalidCount : Nat
  issues : List String
deriving Repr

def EnvBundle.receipt (b : EnvBundle) : EnvBundleReceipt where
  validCount := b.validCount
  invalidCount := b.invalidCount
  issues := b.issues

theorem bundle_validCount_append (a b : EnvBundle) :
    (⟨a.variables ++ b.variables⟩ : EnvBundle).validCount =
      a.validCount + b.validCount := by
  unfold EnvBundle.validCount
  rw [List.filter_append, List.length_append]

theorem bundle_invalidCount_append (a b : EnvBundle) :
    (⟨a.variables ++ b.variables⟩ : EnvBundle).invalidCount =
      a.invalidCount + b.invalidCount := by
  unfold EnvBundle.invalidCount
  rw [List.length_append, bundle_validCount_append]
  have ha : a.validCount ≤ a.variables.length := by
    unfold EnvBundle.validCount
    exact List.length_filter_le _ _
  have hb : b.validCount ≤ b.variables.length := by
    unfold EnvBundle.validCount
    exact List.length_filter_le _ _
  omega

theorem bundle_receipt_counts (b : EnvBundle) :
    b.receipt.validCount + b.receipt.invalidCount =
      b.variables.length ∧
    b.receipt.label = .measured := by
  have h : b.validCount ≤ b.variables.length := by
    unfold EnvBundle.validCount
    exact List.length_filter_le _ _
  exact ⟨Nat.add_sub_cancel' h, rfl⟩

theorem bundle_ancillary_undeclared_example :
    (⟨[syntheticTasVariable]⟩ : EnvBundle).issues =
      ["tas: ancillary variable 'tas_qc' is not declared in this bundle"] ∧
    (⟨[syntheticTasVariable, syntheticTasQcVariable]⟩ :
        EnvBundle).issues = [] := by
  refine ⟨by decide, by decide⟩

theorem bundle_example :
    (⟨[syntheticTasVariable, syntheticTasQcVariable,
        syntheticBadVariable]⟩ : EnvBundle).validCount = 2 ∧
    (⟨[syntheticTasVariable, syntheticTasQcVariable,
        syntheticBadVariable]⟩ : EnvBundle).invalidCount = 1 ∧
    (⟨[syntheticTasVariable,
        { syntheticTasQcVariable with
            gridMapping := some
              { syntheticGridMapping with
                  crsName := "EPSG:4269" } }]⟩ :
        EnvBundle).issues =
      ["mixed declared CRS names in bundle; flagged, no datum shift performed"] := by
  refine ⟨by decide, by decide, by decide⟩

end Steward.Env
