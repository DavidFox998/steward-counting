/-
  Steward.Time — timescales and ISO 8601 durations, grain-separated.

  Roadmap Step 1 (2026-12-21), post-v0.2.0 and unminted: this module
  is not covered by the v0.2.0 DOI until a later version is minted
  on David's word. Measured, never relabelled Proved.

  Declared grains, stated before any verdict:

  * `calendar_civil` durations carry ISO 8601 date components
    (years, months, weeks, days, and any civil time-of-day
    components declared with them). A civil month is not a fixed
    number of seconds and a civil day is not 86400 SI seconds
    across leap seconds or civil clock changes, so civil
    durations are never silently coerced to elapsed seconds.
    Conversion requires a declared anchor (date, timescale,
    month-end rule, and for UTC a pinned leap-second socket):
    see `civilToElapsed`.
  * `si_second` durations are fixed elapsed SI seconds, carried
    as `Steward.Measure.Exact` rationals. No floats anywhere.

  Grain rule for parsing (declared subset): a duration with any
  date component (`P...Y/M/W/D`, with or without a `T` part) is
  `calendar_civil` whole — its time components are not split off
  and converted separately. A time-only duration (`PT...H/M/S`)
  is `si_second` elapsed. Hence `P1D` and `PT86400S` are
  different grains and refuse to add, while `P1M` (one civil
  month) and `PT1M` (sixty elapsed seconds) never meet.

  Timescales are types, not strings: `Instant .tai`, `.utc`,
  `.gps`, `.mjd` are different types. The coordinate is exact SI
  seconds from the MJD epoch midnight (1858-11-17) in that
  scale's own reading; for UTC it is label seconds, so the leap
  second itself is carried by `UtcReading` (second-of-day in
  [86400, 86401) on a leap day), never by colliding with the
  next midnight. TAI and GPS are continuous and differ by
  exactly 19 s at every instant (GPS epoch 1980-01-06, when
  TAI-UTC was 19 s), so TAI<->GPS conversion is total and exact.
  UTC<->TAI conversion refuses without a caller-supplied,
  hash-pinned leap-second socket: the IERS table is not bundled
  in this package, and no offset is guessed. MJD is an epoch and
  day count, not a physical timescale: an MJD reading inherits
  the scale it was taken in, so civil-to-elapsed conversion
  anchored in `.mjd` refuses until the underlying scale is
  declared (anchor in `.tai`/`.gps`/`.utc` instead).

  Calendar arithmetic reuses `Steward.Arabic` Julian Day Numbers
  (Gregorian <-> JDN, tabular Hijri fences unchanged):
  MJD day = JDN - 2400001 for a civil date. Observational and
  religious calendar dates belong to their authorities; this
  module does civil arithmetic only and claims nothing about
  observance. ISO 8601 subset implemented here is an independent
  implementation of the duration grammar fragment declared
  below; the standard's text is not reproduced.

  House discipline: declaration before counting; failures
  printed; no axiom, no sorry, no native_decide. The kernel
  decides.
-/
import Steward.Measure
import Steward.Arabic
import Steward.Sha256

namespace Steward.Time

open Steward.Measure (Exact)
open Steward.Arabic (GregorianDate gregorianToJDN jdnToGregorian)

/-! ## Duration grains -/

/-- The two duration grains. They do not convert into each
    other without a declared anchor socket. -/
inductive DurationGrain where
  | calendarCivil
  | siSecond
deriving DecidableEq, Repr

/-- Roadmap grain names, as printed in receipts. -/
def DurationGrain.name : DurationGrain → String
  | .calendarCivil => "calendar_civil"
  | .siSecond => "si_second"

/-- Unify with `Steward.Core.Grain`: inclusion/exclusion stated. -/
def DurationGrain.toGrain : DurationGrain → Steward.Grain
  | .calendarCivil =>
      ⟨"calendar_civil duration",
       "ISO 8601 date components (Y/M/W/D) with any declared civil time components",
       "fixed elapsed SI seconds; conversion needs a declared anchor"⟩
  | .siSecond =>
      ⟨"si_second duration",
       "fixed elapsed SI seconds as exact rationals (time-only ISO 8601)",
       "calendar months/years/days; civil clock labels"⟩

theorem duration_grain_names :
    DurationGrain.calendarCivil.name = "calendar_civil" ∧
    DurationGrain.siSecond.name = "si_second" ∧
    DurationGrain.calendarCivil ≠ DurationGrain.siSecond := by
  refine ⟨rfl, rfl, ?_⟩
  decide

/-! ## Civil components and grain-indexed durations

Civil components are kept as declared: `P1Y12M` is not folded to
`P2Y`, and civil addition does not carry-normalize, because what
a month or a day amounts to depends on the anchor it is applied
at. Normalization without an anchor would be a silent coercion. -/

structure CivilComponents where
  years : Int
  months : Int
  weeks : Int
  days : Int
  hours : Int
  minutes : Int
  seconds : Exact
deriving DecidableEq, Repr

def CivilComponents.zero : CivilComponents :=
  ⟨0, 0, 0, 0, 0, 0, Exact.zero⟩

def CivilComponents.add (a b : CivilComponents) : CivilComponents :=
  ⟨a.years + b.years, a.months + b.months, a.weeks + b.weeks,
   a.days + b.days, a.hours + b.hours, a.minutes + b.minutes,
   a.seconds.add b.seconds⟩

def CivilComponents.neg (a : CivilComponents) : CivilComponents :=
  ⟨-a.years, -a.months, -a.weeks, -a.days, -a.hours, -a.minutes,
   a.seconds.neg⟩

/-- A duration carrying its grain in the type. There is no
    constructor that puts civil components in the `si_second`
    grain or elapsed seconds in the `calendar_civil` grain. -/
inductive Duration : DurationGrain → Type where
  | civil (c : CivilComponents) : Duration .calendarCivil
  | elapsed (seconds : Exact) : Duration .siSecond
deriving Repr

/-- Addition is same-grain only, by typing: `Duration.add` of a
    civil and an elapsed duration does not elaborate. -/
def Duration.add {g : DurationGrain} :
    Duration g → Duration g → Duration g
  | .civil a, .civil b => .civil (a.add b)
  | .elapsed a, .elapsed b => .elapsed (a.add b)

/-- A parsed duration whose grain is known only at run time.
    `addParsed` is where a grain mismatch is refused in the
    kernel, printed as `none`, never coerced. -/
inductive ParsedDuration where
  | civil (c : CivilComponents)
  | elapsed (seconds : Exact)
deriving DecidableEq, Repr

def ParsedDuration.grain : ParsedDuration → DurationGrain
  | .civil _ => .calendarCivil
  | .elapsed _ => .siSecond

def addParsed : ParsedDuration → ParsedDuration →
    Option ParsedDuration
  | .civil a, .civil b => some (.civil (a.add b))
  | .elapsed a, .elapsed b => some (.elapsed (a.add b))
  | _, _ => none

/-- Exit proof, grain half: a civil duration and an elapsed
    duration refuse to add, in either order, for all values. -/
theorem duration_grain_mismatch_refused
    (c : CivilComponents) (s : Exact) :
    addParsed (.civil c) (.elapsed s) = none ∧
    addParsed (.elapsed s) (.civil c) = none :=
  ⟨rfl, rfl⟩

theorem addParsed_same_grain (a b : CivilComponents)
    (x y : Exact) :
    addParsed (.civil a) (.civil b) = some (.civil (a.add b)) ∧
    addParsed (.elapsed x) (.elapsed y) =
      some (.elapsed (x.add y)) :=
  ⟨rfl, rfl⟩

/-! ## ISO 8601 duration parsing (declared subset)

Grammar: optional sign, `P`, then date components in order
`nY nM nW nD`, optionally `T` then time components in order
`nH nM nS`. `nW` (week form) stands alone. A decimal fraction
(dot only) is allowed on seconds only. Component signs,
alternative formats, comma fractions, and out-of-order or
repeated components are outside the subset and parse to `none`
— a printed failure, not a guess. -/

private def takeDigits : List Char → List Char × List Char
  | c :: rest =>
      if '0' ≤ c && c ≤ '9' then
        let (ds, rest') := takeDigits rest
        (c :: ds, rest')
      else ([], c :: rest)
  | [] => ([], [])

private def digitsValue (ds : List Char) : Nat :=
  ds.foldl (fun n c => n * 10 + (c.toNat - '0'.toNat)) 0

private structure ParseAcc where
  years : Int := 0
  months : Int := 0
  weeks : Int := 0
  days : Int := 0
  hours : Int := 0
  minutes : Int := 0
  seconds : Exact := Exact.zero
  seenDate : Bool := false
  seenWeek : Bool := false
  seenTimeMarker : Bool := false
  seenTime : Bool := false
  componentCount : Nat := 0
  lastStage : Int := -1

/-- Stage order Y=0 M=1 W=2 D=3 H=4 M=5 S=6; components must
    strictly increase, which refuses repeats and reordering. -/
private def parseComponents :
    Nat → List Char → Bool → ParseAcc → Option ParseAcc
  | 0, _, _, _ => none
  | _ + 1, [], _, acc => some acc
  | fuel + 1, 'T' :: rest, inTime, acc =>
      if inTime || acc.seenWeek then none
      else parseComponents fuel rest true
        { acc with seenTimeMarker := true, lastStage := 3 }
  | fuel + 1, chars, inTime, acc =>
      let (ds, rest1) := takeDigits chars
      if ds.isEmpty then none
      else
        let whole := digitsValue ds
        let (fracDigits, rest2, hasFrac) :=
          match rest1 with
          | '.' :: r =>
              let (fs, r') := takeDigits r
              (fs, r', true)
          | _ => ([], rest1, false)
        if hasFrac && fracDigits.isEmpty then none
        else
          match rest2 with
          | [] => none
          | designator :: rest3 =>
            let stage : Option Int :=
              match inTime, designator with
              | false, 'Y' => some 0
              | false, 'M' => some 1
              | false, 'W' => some 2
              | false, 'D' => some 3
              | true, 'H' => some 4
              | true, 'M' => some 5
              | true, 'S' => some 6
              | _, _ => none
            if acc.seenWeek then none
            else match stage with
            | none => none
            | some st =>
              if st ≤ acc.lastStage then none
              else if hasFrac && designator ≠ 'S' then none
              else if designator = 'W' && acc.componentCount ≠ 0
                then none
              else
                let n : Int := (whole : Int)
                let secValue : Exact :=
                  if hasFrac then
                    let scale := 10 ^ fracDigits.length
                    ⟨(whole * scale + digitsValue fracDigits : Nat),
                     scale⟩
                  else Exact.ofNat whole
                let acc' : ParseAcc :=
                  match inTime, designator with
                  | false, 'Y' =>
                      { acc with years := n, seenDate := true }
                  | false, 'M' =>
                      { acc with months := n, seenDate := true }
                  | false, 'W' =>
                      { acc with weeks := n, seenDate := true,
                                 seenWeek := true }
                  | false, 'D' =>
                      { acc with days := n, seenDate := true }
                  | true, 'H' =>
                      { acc with hours := n, seenTime := true }
                  | true, 'M' =>
                      { acc with minutes := n, seenTime := true }
                  | _, _ =>
                      { acc with seconds := secValue,
                                 seenTime := true }
                parseComponents fuel rest3 inTime
                  { acc' with
                    componentCount := acc.componentCount + 1,
                    lastStage := st }

/-- Parse an ISO 8601 duration in the declared subset. Any date
    component makes the whole duration `calendar_civil`; a
    time-only duration is `si_second` elapsed, folded to exact
    seconds. The sign applies to every component. -/
def parseDuration (s : String) : Option ParsedDuration :=
  let (sign, body) : Int × List Char :=
    match s.toList with
    | '-' :: 'P' :: rest => (-1, rest)
    | '+' :: 'P' :: rest => (1, rest)
    | 'P' :: rest => (1, rest)
    | chars => (0, chars)
  if sign = 0 then none
  else
    match parseComponents (body.length + 1) body false {} with
    | none => none
    | some acc =>
      if acc.componentCount = 0 then none
      else if acc.seenTimeMarker && !acc.seenTime then none
      else if acc.seenDate then
        some (.civil
          ⟨sign * acc.years, sign * acc.months, sign * acc.weeks,
           sign * acc.days, sign * acc.hours, sign * acc.minutes,
           acc.seconds.mul (Exact.ofInt sign)⟩)
      else
        some (.elapsed
          ((Exact.ofInt
              (sign * (acc.hours * 3600 + acc.minutes * 60))).add
            (acc.seconds.mul (Exact.ofInt sign))))

/-- Exit proof, parse half: `P1D` is civil, `PT86400S` is
    elapsed, `P1M` is a civil month while `PT1M` is sixty
    elapsed seconds, and the civil/elapsed pair refuses to add
    straight from the parser. -/
theorem parse_grain_separation :
    (parseDuration "P1D").map ParsedDuration.grain =
      some .calendarCivil ∧
    (parseDuration "PT86400S").map ParsedDuration.grain =
      some .siSecond ∧
    parseDuration "P1M" =
      some (.civil ⟨0, 1, 0, 0, 0, 0, Exact.zero⟩) ∧
    parseDuration "PT1M" = some (.elapsed ⟨60, 1⟩) ∧
    (match parseDuration "P1D", parseDuration "PT86400S" with
     | some a, some b => addParsed a b
     | _, _ => some (.elapsed Exact.zero)) = none := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> decide

theorem parse_examples :
    parseDuration "P1Y2M3DT4H5M6.5S" =
      some (.civil ⟨1, 2, 0, 3, 4, 5, ⟨65, 10⟩⟩) ∧
    parseDuration "PT1H30M" = some (.elapsed ⟨5400, 1⟩) ∧
    parseDuration "-P2W" =
      some (.civil ⟨0, 0, -2, 0, 0, 0, Exact.zero⟩) ∧
    parseDuration "P1Y12M" =
      some (.civil ⟨1, 12, 0, 0, 0, 0, Exact.zero⟩) ∧
    parseDuration "PT0.5S" = some (.elapsed ⟨5, 10⟩) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> decide

/-- Failures printed: outside-subset spellings are `none`. -/
theorem parse_failures_printed :
    parseDuration "P" = none ∧
    parseDuration "PT" = none ∧
    parseDuration "P1DT" = none ∧
    parseDuration "P1X" = none ∧
    parseDuration "P1D2Y" = none ∧
    parseDuration "P1W2D" = none ∧
    parseDuration "PT1.5H" = none ∧
    parseDuration "PT1,5S" = none ∧
    parseDuration "1D" = none ∧
    parseDuration "" = none := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide

/-! ## Rendering (declared subset)

Canonical rendering: civil components as declared (nonzero,
in order), elapsed as total seconds. Seconds render only when
the exact value has a decimal expansion with at most six
fraction digits (microsecond grain); otherwise `none`, printed
rather than rounded. Mixed-sign civil components render to
`none` for the same reason. -/

private def renderNatPadded (width : Nat) (n : Nat) : String :=
  let s := toString n
  String.mk (List.replicate (width - s.length) '0') ++ s

private def renderExactDecimalAux :
    Nat → Exact → Option String
  | 0, _ => none
  | fuel + 1, e =>
      let k := 6 - fuel
      let scale : Int := 10 ^ k
      if e.den = 0 then none
      else if (e.num * scale) % (e.den : Int) = 0 then
        let scaled := (e.num * scale) / (e.den : Int)
        let sign := if scaled < 0 then "-" else ""
        let mag := scaled.natAbs
        let whole := mag / (10 ^ k)
        let frac := mag % (10 ^ k)
        if k = 0 then some (sign ++ toString whole)
        else
          some (sign ++ toString whole ++ "." ++
            renderNatPadded k frac)
      else renderExactDecimalAux fuel e

def renderExactDecimal (e : Exact) : Option String :=
  renderExactDecimalAux 7 e

private def component (value : Int) (designator : String) :
    String :=
  if value = 0 then "" else toString value.natAbs ++ designator

def toIso : ParsedDuration → Option String
  | .elapsed seconds =>
      (renderExactDecimal seconds).map
        (fun s => match s.toList with
                  | '-' :: rest => "-PT" ++ String.mk rest ++ "S"
                  | _ => "PT" ++ s ++ "S")
  | .civil c =>
      let fields := [c.years, c.months, c.weeks, c.days,
                     c.hours, c.minutes]
      let secSignOk :=
        (fields.all (· ≥ 0) && c.seconds.num ≥ 0) ||
        (fields.all (· ≤ 0) && c.seconds.num ≤ 0)
      if !secSignOk then none
      else
        match renderExactDecimal c.seconds with
        | none => none
        | some secStr =>
          let negative :=
            fields.any (· < 0) || c.seconds.num < 0
          let datePart :=
            component c.years "Y" ++ component c.months "M" ++
            component c.weeks "W" ++ component c.days "D"
          let secPart :=
            if c.seconds.num = 0 then ""
            else (match secStr.toList with
                  | '-' :: rest => String.mk rest
                  | _ => secStr) ++ "S"
          let timePart :=
            component c.hours "H" ++ component c.minutes "M" ++
            secPart
          let body :=
            if datePart.isEmpty && timePart.isEmpty then "P0D"
            else "P" ++ datePart ++
              (if timePart.isEmpty then "" else "T" ++ timePart)
          some (if negative then "-" ++ body else body)

/-- Render/parse round-trips on the declared subset, both
    grains, failures beside passes (mixed sign, non-decimal
    seconds refuse to render rather than round). -/
theorem duration_render_roundtrip :
    (toIso (.civil ⟨1, 2, 0, 3, 4, 5, ⟨65, 10⟩⟩)).bind
        parseDuration =
      some (.civil ⟨1, 2, 0, 3, 4, 5, ⟨65, 10⟩⟩) ∧
    (toIso (.elapsed ⟨5400, 1⟩)).bind parseDuration =
      some (.elapsed ⟨5400, 1⟩) ∧
    (toIso (.elapsed ⟨5, 10⟩)).bind parseDuration =
      some (.elapsed ⟨5, 10⟩) ∧
    toIso (.civil ⟨1, -1, 0, 0, 0, 0, Exact.zero⟩) = none ∧
    toIso (.elapsed ⟨1, 3⟩) = none := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> decide

/-! ## Timescales and instants -/

/-- Timescale types. MJD is an epoch/day-count reading whose
    underlying scale must be declared by the caller; it is a
    separate type so it cannot be silently read as UTC. -/
inductive Timescale where
  | tai
  | utc
  | gps
  | mjd
deriving DecidableEq, Repr

def Timescale.name : Timescale → String
  | .tai => "TAI"
  | .utc => "UTC"
  | .gps => "GPS"
  | .mjd => "MJD"

/-- An instant in a named timescale. `seconds` is the exact
    reading coordinate: SI seconds from MJD epoch midnight
    (1858-11-17T00:00) in that scale's own reading. For UTC
    this is label seconds; a leap second is represented by
    `UtcReading`, not by this coordinate. -/
structure Instant (scale : Timescale) where
  seconds : Exact
deriving DecidableEq, Repr

/-- Epoch anchor dates, as reading labels in each scale:
    TAI 1958-01-01, UTC (leap-second era) 1972-01-01,
    GPS 1980-01-06, MJD 1858-11-17. -/
def epochDate : Timescale → GregorianDate
  | .tai => ⟨1958, 1, 1⟩
  | .utc => ⟨1972, 1, 1⟩
  | .gps => ⟨1980, 1, 6⟩
  | .mjd => ⟨1858, 11, 17⟩

/-- MJD day number of a civil Gregorian date, via Arabic JDN:
    MJD = JDN - 2400001 at civil midnight. -/
def mjdDayOfGregorian (d : GregorianDate) : Int :=
  gregorianToJDN d - 2400001

def gregorianOfMjdDay (n : Int) : GregorianDate :=
  jdnToGregorian (n + 2400001)

def epochMjdDay (scale : Timescale) : Int :=
  mjdDayOfGregorian (epochDate scale)

def epochInstant (scale : Timescale) : Instant scale :=
  ⟨Exact.ofInt (epochMjdDay scale * 86400)⟩

/-- Epoch anchors decided in-kernel through JDN. -/
theorem epoch_anchors :
    epochMjdDay .mjd = 0 ∧
    epochMjdDay .tai = 36204 ∧
    epochMjdDay .utc = 41317 ∧
    epochMjdDay .gps = 44244 ∧
    mjdDayOfGregorian ⟨2000, 1, 1⟩ = 51544 ∧
    mjdDayOfGregorian ⟨2026, 12, 21⟩ = 61395 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide

/-- MJD day <-> Gregorian civil date round-trips (examples;
    the general JDN round-trip is Arabic's declared grain). -/
theorem mjd_gregorian_roundtrip :
    gregorianOfMjdDay (mjdDayOfGregorian ⟨2026, 12, 21⟩) =
      ⟨2026, 12, 21⟩ ∧
    gregorianOfMjdDay (mjdDayOfGregorian ⟨1858, 11, 17⟩) =
      ⟨1858, 11, 17⟩ ∧
    mjdDayOfGregorian (gregorianOfMjdDay 44244) = 44244 ∧
    gregorianOfMjdDay 44244 = ⟨1980, 1, 6⟩ := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide

/-- Exact MJD day count of an instant's reading coordinate.
    The scale travels with the receipt: this rescaling does
    not declare what scale the MJD reading is in. -/
def mjdDaysOfInstant {scale : Timescale}
    (i : Instant scale) : Exact :=
  i.seconds.div ⟨86400, 1⟩

def instantOfMjdDays (days : Exact) : Instant .mjd :=
  ⟨days.mul ⟨86400, 1⟩⟩

theorem mjd_days_roundtrip (days : Exact) :
    (mjdDaysOfInstant (instantOfMjdDays days)).crossEq days := by
  simp [mjdDaysOfInstant, instantOfMjdDays, Exact.div, Exact.mul,
    Exact.inv, Exact.crossEq]
  ac_rfl

/-- Add fixed elapsed seconds to an instant. A civil duration
    cannot be added here: it has the wrong grain type, and
    `civilToElapsed` is the anchored route. -/
def Instant.addElapsed {scale : Timescale}
    (i : Instant scale) (d : Duration .siSecond) :
    Instant scale :=
  match d with
  | .elapsed s => ⟨i.seconds.add s⟩

/-! ## TAI <-> GPS: exact 19 s, total

GPS time is continuous, steered to TAI with a fixed 19 s
offset (GPS epoch 1980-01-06T00:00 UTC, when TAI-UTC was
19 s). No leap table is involved in either direction. -/

def taiMinusGps : Exact := ⟨19, 1⟩

def gpsToTai (i : Instant .gps) : Instant .tai :=
  ⟨i.seconds.add taiMinusGps⟩

def taiToGps (i : Instant .tai) : Instant .gps :=
  ⟨i.seconds.sub taiMinusGps⟩

/-- Exit proof: TAI - GPS = 19 s exactly, for every instant. -/
theorem tai_gps_offset_19 (x : Exact) :
    ((gpsToTai ⟨x⟩).seconds.sub x).crossEq ⟨19, 1⟩ ∧
    (x.sub (taiToGps ⟨x⟩).seconds).crossEq ⟨19, 1⟩ := by
  constructor <;>
    simp [gpsToTai, taiToGps, taiMinusGps, Exact.sub, Exact.add,
      Exact.neg, Exact.crossEq] <;>
    simp only [Int.add_mul, Int.neg_mul, ← Int.mul_assoc] <;>
    omega

theorem tai_gps_roundtrip (x : Exact) :
    (taiToGps (gpsToTai ⟨x⟩)).seconds.crossEq x ∧
    (gpsToTai (taiToGps ⟨x⟩)).seconds.crossEq x := by
  constructor <;>
    simp [gpsToTai, taiToGps, taiMinusGps, Exact.sub, Exact.add,
      Exact.neg, Exact.crossEq] <;>
    simp only [Int.add_mul, Int.neg_mul, ← Int.mul_assoc] <;>
    omega

/-- At GPS epoch midnight, the TAI reading is 19 s later on
    the same civil date label. -/
theorem gps_epoch_tai_reading :
    (gpsToTai (epochInstant .gps)).seconds.crossEq
      (Exact.ofInt (44244 * 86400 + 19)) := by decide

/-! ## Leap-second socket: caller-supplied, hash-pinned

No leap-second table is bundled. A socket carries the caller's
entries (effective UTC MJD day, TAI-UTC seconds from that day's
UTC midnight), the canonical `sha256:<64 hex>` pin of the exact
source bytes the entries were taken from (verified with
`Steward.Sha256` by the caller), who declared it, and the
source named. Conversion refuses — `none`, printed — when the
socket is absent, incomplete, malformed, or does not cover the
day asked about. -/

structure LeapEntry where
  effectiveMjdDay : Int
  taiMinusUtc : Int
deriving DecidableEq, Repr

structure LeapSecondSocket where
  entries : List LeapEntry
  sourcePin : String
  declaredBy : String
  source : String
deriving Repr

private def entriesSorted : List LeapEntry → Bool
  | a :: b :: rest =>
      a.effectiveMjdDay < b.effectiveMjdDay &&
        entriesSorted (b :: rest)
  | _ => true

/-- Successive offsets step by exactly one second (insertion
    or, hypothetically, removal); a larger jump is a malformed
    table, refused rather than repaired. -/
private def entriesStepByOne : List LeapEntry → Bool
  | a :: b :: rest =>
      (b.taiMinusUtc - a.taiMinusUtc = 1 ||
        b.taiMinusUtc - a.taiMinusUtc = -1) &&
        entriesStepByOne (b :: rest)
  | _ => true

/-- Canonical pin spelling `sha256:<64 lowercase hex>`, checked
    on the char list: `String.startsWith` does not reduce in
    the kernel, and conformance examples are kernel-decided
    (same reason as Measure's prefix table). Same spelling as
    `Steward.ReceiptJson.canonicalSourcePin`. -/
def canonicalLeapPin (pin : String) : Bool :=
  match pin.toList with
  | 's' :: 'h' :: 'a' :: '2' :: '5' :: '6' :: ':' :: rest =>
      rest.length = 64 &&
      rest.all (fun c =>
        ('0' ≤ c && c ≤ '9') || ('a' ≤ c && c ≤ 'f'))
  | _ => false

def LeapSecondSocket.complete (sock : LeapSecondSocket) : Bool :=
  canonicalLeapPin sock.sourcePin &&
  !sock.declaredBy.isEmpty && !sock.source.isEmpty &&
  !sock.entries.isEmpty && entriesSorted sock.entries &&
  entriesStepByOne sock.entries

/-- TAI-UTC offset in force on a UTC MJD day, per the socket;
    `none` before the first entry (outside coverage). -/
def LeapSecondSocket.offsetAt (sock : LeapSecondSocket)
    (day : Int) : Option Int :=
  sock.entries.foldl
    (fun acc e =>
      if e.effectiveMjdDay ≤ day then some e.taiMinusUtc else acc)
    none

/-- A UTC reading: civil MJD day plus exact second-of-day.
    Second-of-day in [86400, 86401) is the leap second, valid
    only when the socket shows the offset stepping up at the
    next midnight. -/
structure UtcReading where
  mjdDay : Int
  secondOfDay : Exact
deriving DecidableEq, Repr

private def exactLt (a b : Exact) : Bool :=
  a.le b && !(b.le a)

def validUtcReading (sock : LeapSecondSocket)
    (r : UtcReading) : Bool :=
  match sock.offsetAt r.mjdDay with
  | none => false
  | some offset =>
      Exact.zero.le r.secondOfDay &&
      (exactLt r.secondOfDay ⟨86400, 1⟩ ||
        (exactLt r.secondOfDay ⟨86401, 1⟩ &&
          sock.offsetAt (r.mjdDay + 1) = some (offset + 1)))

/-- UTC reading to TAI instant, through the pinned socket
    only. Without a socket, or with an incomplete one, or
    outside its coverage: refusal, printed as `none`. -/
def utcToTai (sock : Option LeapSecondSocket)
    (r : UtcReading) : Option (Instant .tai) :=
  match sock with
  | none => none
  | some sock =>
      if !sock.complete then none
      else
        match sock.offsetAt r.mjdDay with
        | none => none
        | some offset =>
            if validUtcReading sock r then
              some ⟨(Exact.ofInt
                (r.mjdDay * 86400 + offset)).add r.secondOfDay⟩
            else none

private def floorDayOfExact (e : Exact) : Int :=
  e.num / ((e.den : Int) * 86400)

/-- TAI instant to UTC reading, through the pinned socket
    only. Candidates are generated per socket entry (plus the
    leap-second candidate before each upward step) and each is
    verified by converting back; the first that round-trips
    wins, and if none does the answer is refusal. -/
def taiToUtc (sock : Option LeapSecondSocket)
    (i : Instant .tai) : Option UtcReading :=
  match sock with
  | none => none
  | some sock =>
      if !sock.complete then none
      else
        let normal : List UtcReading :=
          sock.entries.map (fun e =>
            let utcCoord :=
              i.seconds.sub (Exact.ofInt e.taiMinusUtc)
            let day := floorDayOfExact utcCoord
            ⟨day, utcCoord.sub (Exact.ofInt (day * 86400))⟩)
        let leap : List UtcReading :=
          sock.entries.filterMap (fun e =>
            let day := e.effectiveMjdDay - 1
            let sod := i.seconds.sub
              (Exact.ofInt (day * 86400 + (e.taiMinusUtc - 1)))
            if exactLt ⟨86400, 1⟩ sod || sod.crossEq ⟨86400, 1⟩
            then some ⟨day, sod⟩ else none)
        (normal ++ leap).find? (fun r =>
          match utcToTai (some sock) r with
          | some t => t.seconds.crossEq i.seconds
          | none => false)

/-- Exit proof, refusal half: UTC conversion without a pinned
    leap table refuses, for every reading and instant. -/
theorem utc_without_socket_refused (r : UtcReading)
    (i : Instant .tai) :
    utcToTai none r = none ∧ taiToUtc none i = none :=
  ⟨rfl, rfl⟩

/-! ## Synthetic leap socket fixture

Invented test data, labelled as such: two entries stepping at
MJD 42000, a zero pin, `example.invalid` source. It is not the
IERS table and must not be used to convert real UTC readings;
it exists so the socket mechanics are kernel-decided, exactly
like the synthetic clinical range. -/

def syntheticLeapSocket : LeapSecondSocket :=
  ⟨[⟨41317, 10⟩, ⟨42000, 11⟩],
   "sha256:" ++
     "0000000000000000000000000000000000000000000000000000000000000000",
   "Steward test suite",
   "https://example.invalid/leap-seconds (synthetic fixture, not IERS)"⟩

theorem synthetic_socket_complete :
    syntheticLeapSocket.complete = true := by decide

/-- Exit proof, conversion half: with the pinned socket, UTC
    converts exactly, the leap second itself converts and
    round-trips, and outside coverage still refuses. -/
theorem utc_with_pinned_socket :
    (utcToTai (some syntheticLeapSocket) ⟨42000, Exact.zero⟩).map
        Instant.seconds =
      some (Exact.ofInt (42000 * 86400 + 11)) ∧
    (utcToTai (some syntheticLeapSocket)
        ⟨41999, ⟨86400, 1⟩⟩).map Instant.seconds =
      some (Exact.ofInt (41999 * 86400 + 86400 + 10)) ∧
    taiToUtc (some syntheticLeapSocket)
        ⟨Exact.ofInt (41999 * 86400 + 86400 + 10)⟩ =
      some ⟨41999, ⟨86400, 1⟩⟩ ∧
    taiToUtc (some syntheticLeapSocket)
        ⟨Exact.ofInt (42000 * 86400 + 11)⟩ =
      some ⟨42000, Exact.zero⟩ ∧
    utcToTai (some syntheticLeapSocket) ⟨41316, Exact.zero⟩ =
      none ∧
    utcToTai (some syntheticLeapSocket) ⟨42000, ⟨86400, 1⟩⟩ =
      none := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide

/-- An incomplete socket (non-canonical pin, unnamed declarer)
    refuses exactly like an absent one. -/
theorem utc_incomplete_socket_refused :
    utcToTai (some { syntheticLeapSocket with
      sourcePin := "sha256:not-a-pin" }) ⟨42000, Exact.zero⟩ =
      none ∧
    taiToUtc (some { syntheticLeapSocket with
      declaredBy := "" })
        ⟨Exact.ofInt (42000 * 86400 + 11)⟩ = none ∧
    utcToTai (some { syntheticLeapSocket with
      entries := [⟨41317, 10⟩, ⟨42000, 12⟩] })
        ⟨42000, Exact.zero⟩ = none := by
  refine ⟨?_, ?_, ?_⟩ <;> decide

/-! ## Civil date arithmetic and anchored conversion -/

/-- What adding a civil month does at month end is a declared
    rule, never a silent default: clamp to the last day, or
    refuse. -/
inductive MonthEndRule where
  | clamp
  | refuse
deriving DecidableEq, Repr

def gregorianLeapYear (year : Int) : Bool :=
  year % 4 = 0 && (year % 100 ≠ 0 || year % 400 = 0)

def gregorianMonthLength (year : Int) (month : Nat) : Nat :=
  match month with
  | 1 | 3 | 5 | 7 | 8 | 10 | 12 => 31
  | 4 | 6 | 9 | 11 => 30
  | 2 => if gregorianLeapYear year then 29 else 28
  | _ => 0

def gregorianValid (d : GregorianDate) : Bool :=
  1 ≤ d.month && d.month ≤ 12 && 1 ≤ d.day &&
    d.day ≤ gregorianMonthLength d.year d.month

/-- Add the date part of a civil duration to a Gregorian civil
    date: years/months first under the declared month-end rule,
    then weeks/days through JDN. A civil duration with time
    components refuses here — a date is not a date-time, and
    the time part is not dropped silently. -/
def addCivilToDate (rule : MonthEndRule) (d : GregorianDate)
    (c : CivilComponents) : Option GregorianDate :=
  if !gregorianValid d then none
  else if c.hours ≠ 0 || c.minutes ≠ 0 || c.seconds.num ≠ 0
    then none
  else
    let totalMonths :=
      d.year * 12 + ((d.month : Int) - 1) +
        c.years * 12 + c.months
    let year' := totalMonths / 12
    let month' := (totalMonths % 12).toNat + 1
    let monthLen := gregorianMonthLength year' month'
    let day' : Option Nat :=
      if d.day ≤ monthLen then some d.day
      else
        match rule with
        | .clamp => some monthLen
        | .refuse => none
    day'.map (fun day =>
      jdnToGregorian
        (gregorianToJDN ⟨year', month', day⟩ +
          c.weeks * 7 + c.days))

theorem civil_month_end_clamp_refuse :
    addCivilToDate .clamp ⟨2026, 1, 31⟩
        ⟨0, 1, 0, 0, 0, 0, Exact.zero⟩ = some ⟨2026, 2, 28⟩ ∧
    addCivilToDate .refuse ⟨2026, 1, 31⟩
        ⟨0, 1, 0, 0, 0, 0, Exact.zero⟩ = none ∧
    addCivilToDate .clamp ⟨2024, 2, 29⟩
        ⟨1, 0, 0, 0, 0, 0, Exact.zero⟩ = some ⟨2025, 2, 28⟩ ∧
    addCivilToDate .clamp ⟨2026, 12, 21⟩
        ⟨0, 0, 1, 1, 0, 0, Exact.zero⟩ = some ⟨2026, 12, 29⟩ ∧
    addCivilToDate .clamp ⟨2026, 12, 21⟩
        ⟨0, 0, 0, 1, 1, 0, Exact.zero⟩ = none := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> decide

/-- The anchor socket that alone licenses civil -> elapsed
    conversion: the date the civil duration is applied at, the
    timescale the elapsed seconds are counted in, the declared
    month-end rule, and for UTC the pinned leap socket. -/
structure CivilAnchor where
  date : GregorianDate
  timescale : Timescale
  monthEnd : MonthEndRule
  leapSocket : Option LeapSecondSocket

/-- Civil duration to exact elapsed SI seconds, only through a
    declared anchor. TAI/GPS anchors count label days at 86400
    SI seconds (continuous scales). A UTC anchor additionally
    counts leap seconds inserted between anchor and result,
    from the pinned socket, and refuses without one. An MJD
    anchor refuses: MJD's underlying scale is undeclared. -/
def civilToElapsed (anchor : CivilAnchor)
    (c : CivilComponents) : Option Exact :=
  let datePart : CivilComponents :=
    { c with hours := 0, minutes := 0, seconds := Exact.zero }
  match addCivilToDate anchor.monthEnd anchor.date datePart with
  | none => none
  | some result =>
      let labelSeconds : Int :=
        (mjdDayOfGregorian result - mjdDayOfGregorian anchor.date)
          * 86400 + c.hours * 3600 + c.minutes * 60
      let base : Exact :=
        (Exact.ofInt labelSeconds).add c.seconds
      match anchor.timescale with
      | .tai => some base
      | .gps => some base
      | .mjd => none
      | .utc =>
          match anchor.leapSocket with
          | none => none
          | some sock =>
              if !sock.complete then none
              else
                match sock.offsetAt
                    (mjdDayOfGregorian anchor.date),
                  sock.offsetAt (mjdDayOfGregorian result) with
                | some before, some after =>
                    some (base.add
                      (Exact.ofInt (after - before)))
                | _, _ => none

/-- Anchored, `P1D` is 86400 elapsed seconds in TAI; across a
    (synthetic) leap insertion it is 86401 in UTC. Unanchored,
    the grains simply do not meet — see
    `duration_grain_mismatch_refused`. -/
theorem civil_to_elapsed_anchor :
    civilToElapsed ⟨⟨2026, 12, 21⟩, .tai, .clamp, none⟩
        ⟨0, 0, 0, 1, 0, 0, Exact.zero⟩ = some ⟨86400, 1⟩ ∧
    civilToElapsed ⟨⟨2026, 1, 31⟩, .tai, .clamp, none⟩
        ⟨0, 1, 0, 0, 0, 0, Exact.zero⟩ = some ⟨2419200, 1⟩ ∧
    civilToElapsed
        ⟨⟨1973, 11, 13⟩, .utc, .clamp,
          some syntheticLeapSocket⟩
        ⟨0, 0, 0, 1, 0, 0, Exact.zero⟩ = some ⟨86401, 1⟩ := by
  refine ⟨?_, ?_, ?_⟩ <;> decide

theorem civil_to_elapsed_refusals :
    civilToElapsed ⟨⟨2026, 12, 21⟩, .utc, .clamp, none⟩
        ⟨0, 0, 0, 1, 0, 0, Exact.zero⟩ = none ∧
    civilToElapsed ⟨⟨2026, 12, 21⟩, .mjd, .clamp, none⟩
        ⟨0, 0, 0, 1, 0, 0, Exact.zero⟩ = none ∧
    civilToElapsed ⟨⟨2026, 1, 31⟩, .tai, .refuse, none⟩
        ⟨0, 1, 0, 0, 0, 0, Exact.zero⟩ = none := by
  refine ⟨?_, ?_, ?_⟩ <;> decide

/-! ## Receipts -/

/-- Fences printed beside every Time receipt, never instead
    of the result. -/
def timeFences : List String :=
  ["calendar_civil durations are not fixed elapsed seconds; conversion needs a declared anchor",
   "UTC conversion needs a caller-supplied hash-pinned leap-second socket; no IERS table is bundled",
   "MJD is an epoch/day count; its underlying timescale must be declared by the caller",
   "observational and religious calendar dates belong to their authorities; civil arithmetic only",
   "synthetic leap socket fixture is invented test data, not for real UTC conversion"]

structure TimeReceipt where
  statement : String
  grain : Steward.Grain
  timescale : String
  label : Steward.ClaimLabel
  failures : List String
deriving Repr

def receiptOf (statement : String) (grain : DurationGrain)
    (scale : Timescale) : TimeReceipt :=
  ⟨statement, grain.toGrain, scale.name, .measured, timeFences⟩

/-- Measured, never relabelled Proved. -/
theorem receipt_measured (statement : String)
    (grain : DurationGrain) (scale : Timescale) :
    (receiptOf statement grain scale).label = .measured ∧
    (receiptOf statement grain scale).failures = timeFences :=
  ⟨rfl, rfl⟩

end Steward.Time
