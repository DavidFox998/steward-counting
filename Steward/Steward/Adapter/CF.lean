/-
  Steward.Adapter.CF — CF Conventions (NetCDF/Zarr) adapter.

  Header-driven only: caller supplies variable metadata; no
  netCDF/GDAL tables bundled. Calendar grains are separated so
  synthetic model time (360_day, 365_day/noleap, 366_day) can
  never be differenced against observational Gregorian axes.
  UDUNITS spellings map through a declared table into UCUM codes
  that must themselves parse in Steward.Measure (theorem below);
  ambiguous strings are refused printed, never guessed.

  Reconciliations against the pasted skeleton: magnitudes are
  Measure.Exact; `1e-3` is NOT mapped to {psu} — a dimensionless
  1e-3 is not necessarily practical salinity, and guessing it
  would erase exactly the grain this adapter protects; epoch
  strings must carry an ISO date prefix, not merely be nonempty;
  source pins must be canonical. Zero dependencies, no axiom.
-/
import Steward.Measure
import Steward.ReceiptJson

namespace Steward.Adapter.CF

open Steward.Measure


/-- Char-list trim/lower: String.trim/toLower/splitOn do not
    reduce in the kernel, and conformance examples are
    kernel-decided (house rule, cf. Measure prefix table). -/
def trimOnly (raw : String) : String :=
  let isSpace (c : Char) : Bool :=
    c == ' ' || c == '\t' || c == '\n' || c == '\r'
  String.mk ((raw.toList.dropWhile isSpace).reverse.dropWhile
    isSpace).reverse

def lowerTrim (raw : String) : String :=
  trimOnly (String.mk (raw.toList.map Char.toLower))

inductive CalendarGrain where
  | realWorldGregorian
  | syntheticNoLeap
  | synthetic360Day
  | syntheticAllLeap
deriving DecidableEq, Repr

def CalendarGrain.parse? (raw : String) : Option CalendarGrain :=
  match lowerTrim raw with
  | "standard" | "gregorian" | "proleptic_gregorian" =>
      some .realWorldGregorian
  | "365_day" | "noleap" => some .syntheticNoLeap
  | "360_day" => some .synthetic360Day
  | "366_day" | "all_leap" => some .syntheticAllLeap
  | _ => none

def CalendarGrain.code : CalendarGrain → String
  | .realWorldGregorian => "real_world_gregorian"
  | .syntheticNoLeap => "synthetic_365_noleap"
  | .synthetic360Day => "synthetic_360_day"
  | .syntheticAllLeap => "synthetic_366_all_leap"

inductive CfTimeUnit where
  | second
  | minute
  | hour
  | day
deriving DecidableEq, Repr

def CfTimeUnit.parse? (raw : String) : Option CfTimeUnit :=
  match lowerTrim raw with
  | "seconds" | "second" | "sec" | "s" => some .second
  | "minutes" | "minute" | "min" => some .minute
  | "hours" | "hour" | "hr" | "h" => some .hour
  | "days" | "day" | "d" => some .day
  | _ => none

def CfTimeUnit.toSecondsFactor : CfTimeUnit → Exact
  | .second => Exact.one
  | .minute => ⟨60, 1⟩
  | .hour => ⟨3600, 1⟩
  | .day => ⟨86400, 1⟩

def CfTimeUnit.ucumCode : CfTimeUnit → String
  | .second => "s"
  | .minute => "min"
  | .hour => "h"
  | .day => "d"

structure CfTimeAxis where
  stepUnit : CfTimeUnit
  epochIso : String
  calendarGrain : CalendarGrain
deriving DecidableEq, Repr

inductive CfScaleKind where
  | linear
  | affine
deriving DecidableEq, Repr

def CfScaleKind.code : CfScaleKind → String
  | .linear => "linear"
  | .affine => "affine"

structure UdunitsMapping where
  udunitsCode : String
  ucumCode : String
  grain : String
  scaleKind : CfScaleKind
deriving DecidableEq, Repr

/-- Declared UDUNITS→UCUM subset. `psu` keeps its salinity grain;
    bare `1e-3` is deliberately absent (ambiguous dimensionless). -/
def udunitsTable : List UdunitsMapping := [
  { udunitsCode := "m", ucumCode := "m", grain := "physical", scaleKind := .linear },
  { udunitsCode := "m s-1", ucumCode := "m/s", grain := "physical", scaleKind := .linear },
  { udunitsCode := "m/s", ucumCode := "m/s", grain := "physical", scaleKind := .linear },
  { udunitsCode := "m s-2", ucumCode := "m/s2", grain := "physical", scaleKind := .linear },
  { udunitsCode := "Pa", ucumCode := "Pa", grain := "physical", scaleKind := .linear },
  { udunitsCode := "hPa", ucumCode := "hPa", grain := "physical", scaleKind := .linear },
  { udunitsCode := "kg m-3", ucumCode := "kg/m3", grain := "physical", scaleKind := .linear },
  { udunitsCode := "W m-2", ucumCode := "W/m2", grain := "physical", scaleKind := .linear },
  { udunitsCode := "degrees_north", ucumCode := "deg", grain := "physical", scaleKind := .linear },
  { udunitsCode := "degrees_east", ucumCode := "deg", grain := "physical", scaleKind := .linear },
  { udunitsCode := "degree_Celsius", ucumCode := "Cel", grain := "physical", scaleKind := .affine },
  { udunitsCode := "degC", ucumCode := "Cel", grain := "physical", scaleKind := .affine },
  { udunitsCode := "K", ucumCode := "K", grain := "physical", scaleKind := .linear },
  { udunitsCode := "psu", ucumCode := "{psu}", grain := "salinity", scaleKind := .linear }
]

def lookupUdunits? (raw : String) : Option UdunitsMapping :=
  udunitsTable.find? (fun m => m.udunitsCode == lowerTrim raw)

inductive Failure where
  | malformedTimeAxis (rawUnits : String)
  | unsupportedTimeUnit (unitToken : String)
  | malformedEpoch (epoch : String)
  | unknownCalendar (rawCalendar : String)
  | calendarGrainMismatch (leftCal rightCal : CalendarGrain)
  | unmappedUdunits (rawUnits : String)
  | invalidSourcePin (varName : String)
deriving DecidableEq, Repr

def Failure.describe : Failure → String
  | .malformedTimeAxis s =>
      s!"CF time units '{s}' must match '<unit> since <epoch>'"
  | .unsupportedTimeUnit u =>
      s!"CF time step unit '{u}' outside declared subset (seconds, minutes, hours, days)"
  | .malformedEpoch e =>
      s!"CF epoch '{e}' lacks an ISO YYYY-MM-DD date prefix"
  | .unknownCalendar c =>
      s!"unrecognized CF calendar '{c}' (standard, proleptic_gregorian, 365_day/noleap, 360_day, 366_day/all_leap)"
  | .calendarGrainMismatch c1 c2 =>
      s!"cannot difference CF axes across calendar grains ({c1.code} vs {c2.code})"
  | .unmappedUdunits u =>
      s!"UDUNITS string '{u}' outside declared CF->UCUM subset; refused, not guessed"
  | .invalidSourcePin v =>
      s!"variable '{v}' sourcePin is not canonical sha256:<64 lowercase hex>"

/-- Split on the first " since " delimiter, char-list based so
    kernel examples decide. -/
def splitOnSince (s : String) : Option (String × String) :=
  let delim : List Char := [' ', 's', 'i', 'n', 'c', 'e', ' ']
  let rec go : List Char → List Char → Option (String × String)
    | [], _ => none
    | cs@(_ :: rest), acc =>
        if delim.isPrefixOf cs then
          some (String.mk acc.reverse,
            String.mk (cs.drop delim.length))
        else go rest (cs.head! :: acc)
  match go s.toList [] with
  | some (u, e) => some (lowerTrim u, trimOnly e)
  | none => none

/-- ISO date prefix YYYY-MM-DD with digits and dashes in place. -/
def hasIsoDatePrefix (s : String) : Bool :=
  let cs := s.toList
  cs.length ≥ 10 &&
  (cs.get? 4 == some '-') && (cs.get? 7 == some '-') &&
  [0, 1, 2, 3, 5, 6, 8, 9].all
    (fun i => (cs.get? i).any (fun c => '0' ≤ c && c ≤ '9'))

def parseCfTimeAxis (unitsAttr calendarAttr : String) :
    Except Failure CfTimeAxis := do
  let cal ← match CalendarGrain.parse? calendarAttr with
    | some c => .ok c
    | none => .error (.unknownCalendar calendarAttr)
  let (uStr, epochStr) ← match splitOnSince unitsAttr with
    | some pair => .ok pair
    | none => .error (.malformedTimeAxis unitsAttr)
  if !hasIsoDatePrefix epochStr then
    .error (.malformedEpoch epochStr)
  let stepUnit ← match CfTimeUnit.parse? uStr with
    | some u => .ok u
    | none => .error (.unsupportedTimeUnit uStr)
  return { stepUnit := stepUnit, epochIso := epochStr,
           calendarGrain := cal }

structure AlignedCfCalendars (ax₁ ax₂ : CfTimeAxis) where
  same_grain : ax₁.calendarGrain = ax₂.calendarGrain

def checkCalendarAlignment (ax₁ ax₂ : CfTimeAxis) :
    Except Failure (AlignedCfCalendars ax₁ ax₂) :=
  if h : ax₁.calendarGrain = ax₂.calendarGrain then
    .ok { same_grain := h }
  else .error (.calendarGrainMismatch ax₁.calendarGrain
    ax₂.calendarGrain)

structure VariableReceipt where
  schema : String := "steward-cf-v1"
  label : ClaimLabel := .measured
  varName : String
  sourcePin : String
  udunitsRaw : String
  ucumCode : String
  grain : String
  scaleKind : CfScaleKind
deriving Repr

def verifyVariable (varName sourcePin udunitsAttr : String) :
    Except Failure VariableReceipt := do
  if !ReceiptJson.canonicalSourcePin sourcePin then
    .error (.invalidSourcePin varName)
  match lookupUdunits? udunitsAttr with
  | none => .error (.unmappedUdunits udunitsAttr)
  | some m =>
      .ok { varName := varName, sourcePin := sourcePin,
            udunitsRaw := m.udunitsCode, ucumCode := m.ucumCode,
            grain := m.grain, scaleKind := m.scaleKind }

private def fixturePin : String :=
  "sha256:0000000000000000000000000000000000000000000000000000000000000000"

theorem parse_noaa_time_axis :
    (parseCfTimeAxis "hours since 1970-01-01T00:00:00Z"
        "proleptic_gregorian").toOption =
      some (⟨.hour, "1970-01-01T00:00:00Z",
        .realWorldGregorian⟩ : CfTimeAxis) := by decide

theorem calendar_360day_fenced_from_gregorian :
    (checkCalendarAlignment
      { stepUnit := .hour, epochIso := "2026-01-01T00:00:00Z",
        calendarGrain := .realWorldGregorian }
      { stepUnit := .day, epochIso := "2026-01-01T00:00:00Z",
        calendarGrain := .synthetic360Day }).isOk = false := by
  decide

theorem ambiguous_udunits_refused :
    (verifyVariable "z_coord" fixturePin "sigma").isOk = false := by
  decide

/-- Bare 1e-3 is not salinity until declared so. -/
theorem bare_1e3_not_psu :
    (verifyVariable "sea_water_salinity" fixturePin "1e-3").isOk
      = false := by decide

theorem salinity_grain_isolated :
    (verifyVariable "sea_water_salinity" fixturePin "psu").toOption.map
        (fun r => (r.ucumCode, r.grain)) =
      some ("{psu}", "salinity") := by decide

theorem malformed_epoch_refused :
    (parseCfTimeAxis "hours since epoch" "standard").isOk
      = false := by decide

/-- Every declared mapping lands on a UCUM code the subset
    parser actually admits — the bridge cannot emit a code
    Steward itself would refuse. -/
theorem cf_mappings_parse_ucum :
    udunitsTable.all (fun m => (parseUnit m.ucumCode).isSome)
      = true := by decide

end Steward.Adapter.CF
