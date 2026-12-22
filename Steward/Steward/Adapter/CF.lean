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
  strings must be valid dates in their own calendar grain;
  source pins must be canonical. Zero dependencies, no axiom.

  Batch/adapter honesty audit 2026-12-22: UDUNITS, calendar and
  time-unit spellings are exact declared spellings, never
  lower-cased or trimmed into acceptance. The previous
  lower-casing lookup made every mixed-case table row (`Pa`,
  `hPa`, `W m-2`, `degree_Celsius`, `degC`, `K`) unreachable
  while accepting ` PSU `; `cf_table_rows_reachable` now pins
  every row. Epochs are validated calendar-aware: 360_day
  February has 30 days and no month has 31, noleap has no
  Feb 29, all_leap always does, Gregorian follows its leap
  rule. A date prefix alone (`1970-13-45garbage`) no longer
  passes. Measured, never Proved.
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
  match raw with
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
  match raw with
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
  udunitsTable.find? (fun m => m.udunitsCode == raw)

inductive Failure where
  | malformedTimeAxis (rawUnits : String)
  | unsupportedTimeUnit (unitToken : String)
  | malformedEpoch (epoch : String)
  | unknownCalendar (rawCalendar : String)
  | calendarGrainMismatch (leftCal rightCal : CalendarGrain)
  | unmappedUdunits (rawUnits : String)
  | invalidSourcePin (varName : String)
  | emptyVarName
deriving DecidableEq, Repr

def Failure.describe : Failure → String
  | .malformedTimeAxis s =>
      s!"CF time units '{s}' must match '<unit> since <epoch>'"
  | .unsupportedTimeUnit u =>
      s!"CF time step unit '{u}' outside declared subset (seconds, minutes, hours, days)"
  | .malformedEpoch e =>
      s!"CF epoch '{e}' is not a valid date/time in its calendar grain"
  | .unknownCalendar c =>
      s!"unrecognized CF calendar '{c}' (standard, proleptic_gregorian, 365_day/noleap, 360_day, 366_day/all_leap)"
  | .calendarGrainMismatch c1 c2 =>
      s!"cannot difference CF axes across calendar grains ({c1.code} vs {c2.code})"
  | .unmappedUdunits u =>
      s!"UDUNITS string '{u}' outside declared CF->UCUM subset; refused, not guessed"
  | .invalidSourcePin v =>
      s!"variable '{v}' sourcePin is not canonical sha256:<64 lowercase hex>"
  | .emptyVarName =>
      "CF variable name must be declared nonempty"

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
  | some (u, e) => some (u, e)
  | none => none

/-- ISO date prefix YYYY-MM-DD with digits and dashes in place. -/
def hasIsoDatePrefix (s : String) : Bool :=
  let cs := s.toList
  cs.length ≥ 10 &&
  (cs.get? 4 == some '-') && (cs.get? 7 == some '-') &&
  [0, 1, 2, 3, 5, 6, 8, 9].all
    (fun i => (cs.get? i).any (fun c => '0' ≤ c && c ≤ '9'))

/-! ## Calendar-aware epoch and ISO timestamp validation

    Char-list parsers so conformance examples kernel-decide.
    `hasIsoDatePrefix` above is retained as a weak prefix check
    for compatibility; no gate path uses it any more. -/

private def digitVal? (c : Char) : Option Nat :=
  if '0' ≤ c && c ≤ '9' then some (c.toNat - 48) else none

private def parseFixedNat : Nat → List Char →
    Option (Nat × List Char)
  | 0, cs => some (0, cs)
  | n + 1, c :: rest => do
      let d ← digitVal? c
      let (v, rest') ← parseFixedNat n rest
      return (d * 10 ^ n + v, rest')
  | _ + 1, [] => none

/-- Days in a month under a calendar grain. Synthetic calendars
    are not Gregorian with a different label: their month
    lengths are part of the grain. -/
def daysInMonth (cal : CalendarGrain) (year month : Nat) : Nat :=
  match cal, month with
  | .synthetic360Day, _ => 30
  | .syntheticNoLeap, 2 => 28
  | .syntheticAllLeap, 2 => 29
  | .realWorldGregorian, 2 =>
      if (year % 4 == 0 && year % 100 != 0) || year % 400 == 0
      then 29 else 28
  | _, 1 => 31
  | _, 3 => 31
  | _, 4 => 30
  | _, 5 => 31
  | _, 6 => 30
  | _, 7 => 31
  | _, 8 => 31
  | _, 9 => 30
  | _, 10 => 31
  | _, 11 => 30
  | _, 12 => 31
  | _, _ => 0

def validDate (cal : CalendarGrain) (year month day : Nat) : Bool :=
  1 ≤ month && month ≤ 12 && 1 ≤ day &&
  day ≤ daysInMonth cal year month

private def parseDateParts (cs : List Char) :
    Option (Nat × Nat × Nat × List Char) := do
  let (year, cs) ← parseFixedNat 4 cs
  let cs ← match cs with | '-' :: rest => some rest | _ => none
  let (month, cs) ← parseFixedNat 2 cs
  let cs ← match cs with | '-' :: rest => some rest | _ => none
  let (day, cs) ← parseFixedNat 2 cs
  return (year, month, day, cs)

private def parseTimeParts (cs : List Char) :
    Option (Nat × Nat × Nat × List Char) := do
  let (hour, cs) ← parseFixedNat 2 cs
  let cs ← match cs with | ':' :: rest => some rest | _ => none
  let (minute, cs) ← parseFixedNat 2 cs
  let cs ← match cs with | ':' :: rest => some rest | _ => none
  let (second, cs) ← parseFixedNat 2 cs
  if hour < 24 && minute < 60 && second < 60 then
    return (hour, minute, second, cs)
  else none

/-- Optional `.digits` fraction as an exact rational. -/
private def parseFraction (cs : List Char) :
    Option (Exact × List Char) :=
  match cs with
  | '.' :: rest =>
      let digits := rest.takeWhile (fun c => '0' ≤ c && c ≤ '9')
      if digits.isEmpty then none
      else
        let num : Nat := digits.foldl
          (fun acc c => acc * 10 + (c.toNat - 48)) 0
        some (⟨(num : Int), 10 ^ digits.length⟩,
          rest.drop digits.length)
  | _ => some (Exact.zero, cs)

/-- Offset designator `Z` or `±HH:MM` as signed seconds east. -/
private def parseOffset (cs : List Char) :
    Option (Int × List Char) :=
  match cs with
  | 'Z' :: rest => some (0, rest)
  | sign :: rest =>
      if sign == '+' || sign == '-' then do
        let (hour, rest) ← parseFixedNat 2 rest
        let rest ← match rest with
          | ':' :: r => some r | _ => none
        let (minute, rest) ← parseFixedNat 2 rest
        if hour < 24 && minute < 60 then
          let secs : Int := (hour * 3600 + minute * 60 : Nat)
          return (if sign == '-' then -secs else secs, rest)
        else none
      else none
  | [] => none

/-- A CF epoch is a valid date in its calendar grain, optionally
    with `T`/space time, fraction, and offset. Nothing may trail
    it: `1970-01-01garbage` and `1970-13-45` refuse. -/
def validCfEpoch (cal : CalendarGrain) (epoch : String) : Bool :=
  match parseDateParts epoch.toList with
  | none => false
  | some (year, month, day, rest) =>
      validDate cal year month day &&
      match rest with
      | [] => true
      | sep :: timeChars =>
          (sep == 'T' || sep == ' ') &&
          match parseTimeParts timeChars with
          | none => false
          | some (_, _, _, afterTime) =>
              match parseFraction afterTime with
              | none => false
              | some (_, afterFrac) =>
                  afterFrac.isEmpty ||
                  (match parseOffset afterFrac with
                   | some (_, []) => true
                   | _ => false)

/-- Days from civil date (Hinnant's algorithm), proleptic
    Gregorian, exact integer arithmetic. -/
private def daysFromCivil (year : Int) (month day : Nat) : Int :=
  let y := if month ≤ 2 then year - 1 else year
  let era := y / 400
  let yoe := y - era * 400
  let mp : Int := ((month + 9) % 12 : Nat)
  let doy := (153 * mp + 2) / 5 + (day : Int) - 1
  let doe := yoe * 365 + yoe / 4 - yoe / 100 + doy
  era * 146097 + doe - 719468

/-- Strict ISO timestamp for steward-time-v1:
    `YYYY-MM-DDTHH:MM:SS[.fraction](Z|±HH:MM)`, a valid
    Gregorian date/time (leap second :60 refused — no leap
    table is bundled to verify it), returning exact civil
    seconds since 1970-01-01T00:00:00Z. Negative offsets are
    valid frames and parse; garbage suffixes refuse. -/
def isoTimestampSeconds? (s : String) : Option Exact := do
  let (year, month, day, rest) ← parseDateParts s.toList
  if !validDate .realWorldGregorian year month day then none else
  let timeChars ← match rest with
    | 'T' :: r => some r | _ => none
  let (hour, minute, second, afterTime) ← parseTimeParts timeChars
  let (fraction, afterFrac) ← parseFraction afterTime
  let (offset, afterOffset) ← parseOffset afterFrac
  if !afterOffset.isEmpty then none else
  let days := daysFromCivil (year : Int) month day
  let secs : Int := days * 86400 + (hour * 3600 + minute * 60 +
    second : Nat) - offset
  return (⟨secs, 1⟩ : Exact).add fraction

def parseCfTimeAxis (unitsAttr calendarAttr : String) :
    Except Failure CfTimeAxis := do
  let cal ← match CalendarGrain.parse? calendarAttr with
    | some c => .ok c
    | none => .error (.unknownCalendar calendarAttr)
  let (uStr, epochStr) ← match splitOnSince unitsAttr with
    | some pair => .ok pair
    | none => .error (.malformedTimeAxis unitsAttr)
  if !validCfEpoch cal epochStr then
    .error (.malformedEpoch epochStr)
  let stepUnit ← match CfTimeUnit.parse? uStr with
    | some u => .ok u
    | none => .error (.unsupportedTimeUnit uStr)
  return { stepUnit := stepUnit, epochIso := epochStr,
           calendarGrain := cal }

structure AlignedCfCalendars (ax₁ ax₂ : CfTimeAxis) where
  same_grain : ax₁.calendarGrain = ax₂.calendarGrain

/-- Calendar-grain alignment only: step unit and epoch may
    still differ, and differencing axes needs those declared
    too. This witness never claims the axes are commensurate
    beyond their grain. -/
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
  if varName.isEmpty then
    .error .emptyVarName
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

theorem cf_table_rows_reachable :
    udunitsTable.all (fun m => lookupUdunits? m.udunitsCode = some m)
      = true := by decide

theorem cf_mixed_case_rows_reachable :
    (verifyVariable "pressure" fixturePin "Pa").isOk = true ∧
    (verifyVariable "t" fixturePin "degree_Celsius").isOk = true ∧
    (verifyVariable "p" fixturePin "pa").isOk = false ∧
    (verifyVariable "s" fixturePin " PSU ").isOk = false := by
  decide

theorem cf_epoch_calendar_aware :
    validCfEpoch .synthetic360Day "2000-02-30" = true ∧
    validCfEpoch .synthetic360Day "2000-01-31" = false ∧
    validCfEpoch .syntheticNoLeap "2001-02-29" = false ∧
    validCfEpoch .syntheticAllLeap "2001-02-29" = true ∧
    validCfEpoch .realWorldGregorian "2000-02-29" = true ∧
    validCfEpoch .realWorldGregorian "1900-02-29" = false ∧
    validCfEpoch .realWorldGregorian "1970-13-45garbage" = false := by
  decide

theorem cf_calendar_spelling_exact :
    (parseCfTimeAxis "hours since 1970-01-01" "STANDARD").isOk
      = false ∧
    (parseCfTimeAxis "Hours since 1970-01-01" "standard").isOk
      = false := by decide

theorem iso_timestamp_strict :
    isoTimestampSeconds? "1970-01-01T00:00:00Z" =
      some ⟨0, 1⟩ ∧
    isoTimestampSeconds? "1970-01-01T01:00:00+01:00" =
      some ⟨0, 1⟩ ∧
    isoTimestampSeconds? "1969-12-31T19:00:00-05:00" =
      some ⟨0, 1⟩ ∧
    isoTimestampSeconds? "2026-13-45T99:99:99+garbage" = none ∧
    isoTimestampSeconds? "2026-01-01T00:00:60Z" = none ∧
    isoTimestampSeconds? "2026-01-01+" = none := by decide

end Steward.Adapter.CF
