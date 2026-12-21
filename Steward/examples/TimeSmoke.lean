/-
  TimeSmoke — Steward.Time smoke suite (roadmap Step 1).

  ISO 8601 durations kernel-checked by grain: date-component
  spellings are `calendar_civil` whole, time-only spellings are
  `si_second` elapsed, and every entry round-trips through the
  canonical rendering. The failure list is part of the suite:
  outside-subset spellings and grain mismatches must fail
  printed (`none`), never parse or convert by guess.
  Run: lake env lean examples/TimeSmoke.lean

  The leap socket used below is the synthetic fixture from
  Steward.Time — invented test data, not the IERS table, and
  not for converting real UTC readings. No axiom, no sorry.
-/
import Steward

open Steward.Time
open Steward.Measure (Exact)

def smokeCheck (entry : String × DurationGrain) : Bool :=
  match parseDuration entry.1 with
  | some d =>
      d.grain = entry.2 &&
      (toIso d).bind parseDuration = some d
  | none => false

/-- Civil spellings: any date component makes the whole
    duration calendar_civil, time part included. -/
def civilCodes : List (String × DurationGrain) := [
  ("P1D", .calendarCivil), ("P1M", .calendarCivil),
  ("P1Y", .calendarCivil), ("P2W", .calendarCivil),
  ("P1Y2M3DT4H5M6.5S", .calendarCivil),
  ("P1Y12M", .calendarCivil), ("-P2W", .calendarCivil),
  ("P0D", .calendarCivil), ("P14D", .calendarCivil),
  ("P1DT12H", .calendarCivil)
]

/-- Elapsed spellings: time-only, fixed SI seconds exact. -/
def elapsedCodes : List (String × DurationGrain) := [
  ("PT86400S", .siSecond), ("PT1M", .siSecond),
  ("PT1H30M", .siSecond), ("PT0.5S", .siSecond),
  ("PT0S", .siSecond), ("-PT90S", .siSecond),
  ("PT24H", .siSecond), ("PT1H1M1S", .siSecond)
]

def smokeCodes : List (String × DurationGrain) :=
  civilCodes ++ elapsedCodes

theorem smoke_count : smokeCodes.length = 18 := by decide
theorem smoke_civil : civilCodes.all smokeCheck = true := by
  decide
theorem smoke_elapsed : elapsedCodes.all smokeCheck = true := by
  decide

/-- The trap the grain exists for: one civil day and 86400
    elapsed seconds refuse to add; one civil month is not
    sixty seconds. -/
theorem smoke_grain_trap :
    (match parseDuration "P1D", parseDuration "PT86400S" with
     | some a, some b => addParsed a b
     | _, _ => some (.elapsed Exact.zero)) = none ∧
    (match parseDuration "P1M", parseDuration "PT1M" with
     | some a, some b => addParsed a b
     | _, _ => some (.elapsed Exact.zero)) = none := by
  constructor <;> decide

/-- Timescale checks: TAI-GPS 19 s exact at GPS epoch; UTC
    refuses without the pinned socket and converts with the
    synthetic one, leap second included. -/
theorem smoke_timescales :
    (gpsToTai (epochInstant .gps)).seconds.crossEq
      (Exact.ofInt (44244 * 86400 + 19)) ∧
    utcToTai none ⟨42000, Exact.zero⟩ = none ∧
    taiToUtc (some syntheticLeapSocket)
        ⟨Exact.ofInt (41999 * 86400 + 86400 + 10)⟩ =
      some ⟨41999, ⟨86400, 1⟩⟩ ∧
    civilToElapsed ⟨⟨2026, 12, 21⟩, .tai, .clamp, none⟩
        ⟨0, 0, 0, 1, 0, 0, Exact.zero⟩ = some ⟨86400, 1⟩ ∧
    civilToElapsed ⟨⟨2026, 12, 21⟩, .utc, .clamp, none⟩
        ⟨0, 0, 0, 1, 0, 0, Exact.zero⟩ = none := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> decide

/-- Failures printed: malformed or outside-subset spellings. -/
def failureCodes : List String := [
  "P", "PT", "P1DT", "P1X", "P1D2Y", "P1W2D", "PT1.5H",
  "PT1,5S", "1D", "", "P1D2D", "PT1S1H", "P-1D"
]

theorem smoke_failures_printed :
    failureCodes.all (fun s => (parseDuration s).isNone) =
      true := by decide

#eval smokeCodes.length
#eval failureCodes.length
#eval parseDuration "P1D"
#eval parseDuration "PT86400S"
#eval utcToTai none ⟨42000, Exact.zero⟩
