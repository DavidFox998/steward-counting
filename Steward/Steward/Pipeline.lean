/-
  Steward.Pipeline — cross-domain compositional verification DAG.

  Roadmap Step 7. A ContextLock binds timescale + duration grain
  + leap-table pin, horizontal CRS + vertical datum + datum pin,
  and UCUM code + unit grain into one indivisible frame: records
  combine, difference, or window only under identical locks, and
  every transformation step is a content-addressed node in an
  append-only chain (steward-pipeline-v1 JSONL, verified by
  `steward-receipt validate-batch`).

  Reconciled against house types, not pasted verbatim:
  - magnitudes are Measure.Exact, never Rat/float;
  - claim labels are Core.ClaimLabel, joined by contamination
    rank (proved < declared < cited < measured), so any
    Measured ancestor keeps the pipeline Measured forever;
  - a unitConvert factor is derived from Steward.Measure's UCUM
    conversion, never caller-asserted: the receipt's parameter
    must equal the derived factor or the node fails;
  - a datumShift is a caller-declared offset socket: the bridge
    pin names the transform, Steward does not bundle datum
    grids and does not claim the offset is geodetically true —
    it verifies the arithmetic and the frame change exactly;
  - windowAggregate and nonzero timescaleShift are refused in
    schema v1, printed: v1 carries no sample set and no
    timestamp field, so there is nothing to verify them
    against. Schema v2 (below) carries timestamped samples:
    a window node's parents are exactly the sample nodes, in
    order, under one identical ContextLock and one root pin,
    and the fold is recomputed; a timescaleShift carries the
    leap-second socket entries, declarer, source and pin, and
    the same-instant relabelling (TAI/UTC/GPS only) is
    verified through Steward.Time, never caller-asserted.
    Pins name bytes, not contents: the gate verifies the
    arithmetic against the carried socket entries and that
    the pin is canonical and consistently named; it does not
    fetch the pinned table or claim its entries are the true
    IERS table. No leap table is bundled.

  Zero dependencies, no axiom, no sorry, no native_decide.
  Runtime chain validation is Measured, never Proved: the
  receiptHash recomputation runs Steward.Sha256 by evaluation.
-/
import Steward.Core
import Steward.Measure
import Steward.ReceiptJson
import Steward.Sha256
import Steward.Geo
import Steward.Time

namespace Steward.Pipeline

open Steward.Measure
open Steward.ReceiptJson (Json)

/-! ## Claim-label join (contamination is monotone) -/

/-- Contamination rank: empirical data contaminates most, then
    external citation, then declared sockets; proved is clean. -/
def claimRank : ClaimLabel → Nat
  | .proved => 0
  | .declared => 1
  | .cited => 2
  | .measured => 3

/-- Join two claim labels: the more contaminated wins. -/
def claimJoin (a b : ClaimLabel) : ClaimLabel :=
  if claimRank a ≥ claimRank b then a else b

theorem claim_join_measured (c : ClaimLabel) :
    claimJoin c .measured = .measured := by
  cases c <;> decide

theorem claim_join_never_proved_of_measured (c : ClaimLabel) :
    claimJoin c .measured ≠ .proved := by
  rw [claim_join_measured]; decide

theorem claim_join_comm (a b : ClaimLabel) :
    claimJoin a b = claimJoin b a := by
  cases a <;> cases b <;> decide

theorem claim_join_idem (c : ClaimLabel) :
    claimJoin c c = c := by cases c <;> decide

/-! ## ContextLock: the indivisible frame -/

structure ContextLock where
  timescale : String
  durationGrain : String
  leapTablePin : String
  horizontalCrs : String
  verticalDatum : String
  datumPin : String
  ucumCode : String
  unitGrain : String
deriving DecidableEq, Repr

def allowedTimescales : List String :=
  ["TAI", "UTC", "GPS", "MJD", "ISO8601_CALENDAR", "CF_MODEL"]

def allowedDurationGrains : List String :=
  ["si_second", "calendar_civil", "synthetic_360_day",
   "synthetic_365_noleap", "synthetic_366_all_leap"]

def allowedHorizontalCrs : List String :=
  ["EPSG:4326", "EPSG:4269", "EPSG:4267", "EPSG:4258",
   "NAD83", "WGS84", "NAD27", "ETRS89"]

/-- Grain a UCUM code carries: its annotation if it has one
    ({beats}/min is beats grain, {psu} is psu grain), else
    physical. The lock must declare exactly this grain, so an
    annotation can never be erased at the frame boundary. -/
def grainOfUnit (code : String) : Option String :=
  (parseUnit code).map (fun u =>
    if u.annotation.isEmpty then "physical" else u.annotation)

/-- Timescale/duration-grain compatibility: calendar durations
    are not SI seconds, synthetic CF calendars are not real
    time, and neither mixes with TAI/UTC/GPS/MJD. -/
def timescaleGrainOk (timescale durationGrain : String) : Bool :=
  match timescale, durationGrain with
  | "ISO8601_CALENDAR", "calendar_civil" => true
  | "CF_MODEL", "synthetic_360_day" => true
  | "CF_MODEL", "synthetic_365_noleap" => true
  | "CF_MODEL", "synthetic_366_all_leap" => true
  | "TAI", "si_second" => true
  | "UTC", "si_second" => true
  | "GPS", "si_second" => true
  | "MJD", "si_second" => true
  | _, _ => false

/-- A lock is well-formed only when every field is declared,
    both pins are canonical, the datum and CRS are in the
    declared sets, the UCUM code parses in the subset, and the
    declared grain is the grain the code actually carries. -/
def ContextLock.valid (lock : ContextLock) : Bool :=
  allowedTimescales.contains lock.timescale &&
  allowedDurationGrains.contains lock.durationGrain &&
  timescaleGrainOk lock.timescale lock.durationGrain &&
  ReceiptJson.canonicalSourcePin lock.leapTablePin &&
  (Geo.HorizontalCrs.parse? lock.horizontalCrs).isSome &&
  (Geo.VerticalDatum.parse? lock.verticalDatum).isSome &&
  ReceiptJson.canonicalSourcePin lock.datumPin &&
  grainOfUnit lock.ucumCode == some lock.unitGrain

/-! ## Samples, steps, nodes -/

structure LockedSample where
  magnitude : Exact
  lock : ContextLock
  claim : ClaimLabel
  sourcePin : String
deriving DecidableEq, Repr

inductive StepOp where
  | ingest
  | unitConvert (targetUcum : String)
  | datumShift (targetDatum : String) (offsetMeters : Exact)
      (bridgePin : String)
  | timescaleShift (targetTimescale : String)
      (bridgePin : String)
  | windowAggregate (opName : String)
deriving DecidableEq, Repr

inductive PipelineFailure where
  | invalidLock (field : String)
  | contextMismatch (field expected actual : String)
  | conversionRefused (fromCode toCode : String)
  | emptyWindow
  | heterogeneousWindow
  | heterogeneousSource
  | invalidTimestamp (reason : String)
  | nonIncreasingWindow
  | unsupportedInV1 (opName reason : String)
deriving DecidableEq, Repr

def PipelineFailure.describe : PipelineFailure → String
  | .invalidLock f => s!"ContextLock invalid at {f}"
  | .contextMismatch f e a =>
      s!"context mismatch {f}: expected {e}, actual {a}"
  | .conversionRefused a b =>
      s!"UCUM conversion refused {a} -> {b} (dimension, grain or fence)"
  | .emptyWindow => "window fold over zero samples"
  | .heterogeneousWindow =>
      "window samples do not all carry the target ContextLock"
  | .heterogeneousSource =>
      "window samples do not share one sourcePin; provenance would be lost"
  | .invalidTimestamp reason =>
      s!"timestamp invalid or outside declared coverage: {reason}"
  | .nonIncreasingWindow =>
      "window sample timestamps are not strictly increasing"
  | .unsupportedInV1 op reason =>
      s!"{op} refused in steward-pipeline-v1: {reason}"

structure PipelineNode where
  nodeId : String
  parentHashes : List String
  op : StepOp
  inputLock : ContextLock
  outputLock : ContextLock
  claimLabel : ClaimLabel
  receiptHash : String
deriving DecidableEq, Repr

/-- Two nodes compose only when the frame lock is identical
    across the seam and the parent hash is linked. -/
structure Composable (n₁ n₂ : PipelineNode) where
  lock_match : n₁.outputLock = n₂.inputLock
  parent_linked : n₁.receiptHash ∈ n₂.parentHashes

/-- Law 1: frame-lock preservation across a composed chain —
    no silent datum, timescale, or grain drift at any seam. -/
theorem compose_preserves_locks {n₁ n₂ n₃ : PipelineNode}
    (c₁₂ : Composable n₁ n₂) (c₂₃ : Composable n₂ n₃) :
    n₁.outputLock = n₂.inputLock ∧
    n₂.outputLock = n₃.inputLock :=
  ⟨c₁₂.lock_match, c₂₃.lock_match⟩

/-- The lock a unit conversion produces: only the UCUM code
    and its derived grain change; time, CRS, and datum frames
    are untouched by construction. -/
def unitConvertLock (lock : ContextLock) (targetUcum : String) :
    Option ContextLock :=
  (grainOfUnit targetUcum).map (fun grain =>
    { lock with ucumCode := targetUcum, unitGrain := grain })

/-- Execute a unit conversion. The factor is derived from
    Steward.Measure, never supplied by the caller: a caller
    who wants a different factor wants a different unit. -/
def stepUnitConvert (s : LockedSample) (targetUcum : String) :
    Except PipelineFailure LockedSample :=
  if !s.lock.valid then .error (.invalidLock "input")
  else if grainOfUnit targetUcum != some s.lock.unitGrain then
    -- Annotation grain is preserved: {beats}/min never converts
    -- to /min, /min never gains {beats}, beats never becomes
    -- cells. Measure.convertValue alone was annotation-blind
    -- (fenced in Measure.convert 2026-12-22).
    .error (.conversionRefused s.lock.ucumCode targetUcum)
  else match unitConvertLock s.lock targetUcum,
      convertValue s.magnitude s.lock.ucumCode targetUcum with
    | some outLock, some converted =>
        if outLock.valid then
          .ok { magnitude := converted, lock := outLock,
                claim := claimJoin s.claim .measured,
                sourcePin := s.sourcePin }
        else .error (.invalidLock "output")
    | _, _ => .error (.conversionRefused s.lock.ucumCode targetUcum)

/-- Execute a vertical datum shift through a declared offset
    socket. The bridge pin becomes the output datum pin: the
    receipt names exactly which transform was trusted. Only
    metre magnitudes shift; convert units first. -/
def stepDatumShift (s : LockedSample) (targetDatum : String)
    (offsetMeters : Exact) (bridgePin : String) :
    Except PipelineFailure LockedSample :=
  if !s.lock.valid then .error (.invalidLock "input")
  else if s.lock.ucumCode != "m" then
    .error (.contextMismatch "ucumCode" "m" s.lock.ucumCode)
  else if (Geo.VerticalDatum.parse? targetDatum).isNone then
    .error (.contextMismatch "verticalDatum"
      "declared datum" targetDatum)
  else if !ReceiptJson.canonicalSourcePin bridgePin then
    .error (.invalidLock "bridgePin")
  else
    let outLock := { s.lock with
      verticalDatum := targetDatum, datumPin := bridgePin }
    if outLock.valid then
      .ok { magnitude := s.magnitude.add offsetMeters,
            lock := outLock,
            claim := claimJoin s.claim .measured,
            sourcePin := s.sourcePin }
    else .error (.invalidLock "output")

/-- Datum shift through a full `Steward.Geo` socket: declarer
    and applicability are required, not just a pin, and the
    kernel verifies frame and arithmetic. The bridge pin
    becomes the output datum pin. -/
def stepDatumShiftSocket (s : LockedSample)
    (socket : Geo.DatumShiftSocket) :
    Except PipelineFailure LockedSample :=
  if !s.lock.valid then .error (.invalidLock "input")
  else if s.lock.ucumCode != "m" then
    .error (.contextMismatch "ucumCode" "m" s.lock.ucumCode)
  else match Geo.VerticalDatum.parse? s.lock.verticalDatum with
    | none => .error (.invalidLock "verticalDatum")
    | some datum =>
      match Geo.shiftDatum socket
          { magnitude := s.magnitude, unit := .meter, datum := datum } with
      | .error e => .error (.contextMismatch "datumShift"
          "complete declared socket" e.describe)
      | .ok (shifted, _receipt) =>
        let outLock := { s.lock with
          verticalDatum := socket.toDatum.code,
          datumPin := socket.transformPin }
        if outLock.valid then
          .ok { magnitude := shifted.magnitude, lock := outLock,
                claim := claimJoin s.claim .measured,
                sourcePin := s.sourcePin }
        else .error (.invalidLock "output")

theorem datum_shift_socket_requires_declarer :
    (stepDatumShiftSocket
      { magnitude := ⟨1, 1⟩, lock := { timescale := "UTC", durationGrain := "si_second", leapTablePin := "sha256:bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb", horizontalCrs := "NAD83", verticalDatum := "MLLW", datumPin := "sha256:cccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc", ucumCode := "m", unitGrain := "physical" }, claim := .measured, sourcePin := "sha256:aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa" }
      { Geo.syntheticMllwNavd88Socket with declarer := "" }).isOk
      = false := by decide

/-- Windowed aggregation guard: fold only under one identical
    lock and one source pin. A mid-window datum shift, calendar
    change, or grain change refuses the whole window. -/
def windowFoldSum (targetLock : ContextLock)
    (samples : List LockedSample) :
    Except PipelineFailure LockedSample :=
  match samples with
  | [] => .error .emptyWindow
  | first :: rest =>
      if !(samples.all (fun s => decide (s.lock = targetLock))) then
        .error .heterogeneousWindow
      else if !(samples.all
          (fun s => decide (s.sourcePin = first.sourcePin))) then
        .error .heterogeneousSource
      else
        .ok {
          magnitude := samples.foldl
            (fun acc s => acc.add s.magnitude) Exact.zero
          lock := targetLock
          claim := rest.foldl
            (fun acc s => claimJoin acc s.claim) first.claim
          sourcePin := first.sourcePin }

/-- Law 2: a successful window fold proves every sample in the
    window carried the target lock identically. -/
theorem windowFold_requires_uniform_lock
    {targetLock : ContextLock} {samples : List LockedSample}
    {out : LockedSample}
    (h_ok : windowFoldSum targetLock samples = .ok out) :
    out.lock = targetLock ∧
    ∀ s ∈ samples, s.lock = targetLock := by
  cases samples with
  | nil => simp [windowFoldSum] at h_ok
  | cons first rest =>
      simp only [windowFoldSum] at h_ok
      split at h_ok
      · contradiction
      · rename_i h_lock
        split at h_ok
        · contradiction
        · rename_i h_src
          have h_all : ∀ s ∈ (first :: rest),
              s.lock = targetLock := by
            intro s hs
            have h_all_true :
                (first :: rest).all
                  (fun s => decide (s.lock = targetLock)) =
                  true := by
              cases h2 : (first :: rest).all
                  (fun s => decide (s.lock = targetLock)) with
              | false => simp [h2] at h_lock
              | true => rfl
            have h : decide (s.lock = targetLock) = true :=
              List.all_eq_true.mp h_all_true s hs
            exact of_decide_eq_true h
          injection h_ok with h_eq_out
          subst h_eq_out
          exact ⟨rfl, h_all⟩


/-! ## Timestamped samples (schema v2 kernel)

    A timestamp is an MJD day plus exact second-of-day in the
    lock's timescale reading. Second-of-day in [86400, 86401)
    is a UTC leap second and is meaningful only when a carried
    leap socket proves the offset steps up at the next
    midnight (Steward.Time.validUtcReading); everywhere else
    the ordinary range [0, 86400) is required, so a leap label
    can never be smuggled through ingest or a window. -/

structure Timestamp where
  mjdDay : Int
  secondOfDay : Exact
deriving DecidableEq, Repr

/-- Label coordinate: day * 86400 + second-of-day, exact. For
    UTC this is label seconds, not elapsed SI seconds across a
    leap insertion; the socket conversion decides instants. -/
def Timestamp.labelSeconds (t : Timestamp) : Exact :=
  (Exact.ofInt (t.mjdDay * 86400)).add t.secondOfDay

def Timestamp.validOrdinary (t : Timestamp) : Bool :=
  Exact.zero.le t.secondOfDay &&
  !(⟨86400, 1⟩ : Exact).le t.secondOfDay

/-- Widest range any v2 timestamp may spell; the leap band is
    then admitted only by socket verification. -/
def Timestamp.validSpelling (t : Timestamp) : Bool :=
  Exact.zero.le t.secondOfDay &&
  !(⟨86401, 1⟩ : Exact).le t.secondOfDay

def Timestamp.sameReading (a b : Timestamp) : Bool :=
  a.mjdDay == b.mjdDay && a.secondOfDay.crossEq b.secondOfDay

structure TimestampedSample where
  magnitude : Exact
  timestamp : Timestamp
  lock : ContextLock
  claim : ClaimLabel
  sourcePin : String
deriving DecidableEq, Repr

private def strictlyIncreasingLabels :
    List TimestampedSample → Bool
  | a :: b :: rest =>
      (a.timestamp.labelSeconds.le b.timestamp.labelSeconds &&
        !(b.timestamp.labelSeconds.le
          a.timestamp.labelSeconds)) &&
      strictlyIncreasingLabels (b :: rest)
  | _ => true

/-- Window fold over carried timestamped samples: one
    identical ContextLock, one source pin, ordinary
    timestamps strictly increasing, exact sum. The output
    carries the last sample's timestamp (window end). A
    mid-window datum/calendar/grain change refuses the whole
    window; nothing is folded under a borrowed label. -/
def windowFoldTimestamped (targetLock : ContextLock)
    (samples : List TimestampedSample) :
    Except PipelineFailure TimestampedSample :=
  match samples with
  | [] => .error .emptyWindow
  | first :: rest =>
      if !(samples.all (fun s => decide (s.lock = targetLock))) then
        .error .heterogeneousWindow
      else if !(samples.all
          (fun s => decide (s.sourcePin = first.sourcePin))) then
        .error .heterogeneousSource
      else if !(samples.all
          (fun s => s.timestamp.validOrdinary)) then
        .error (.invalidTimestamp
          "window samples require ordinary second-of-day in [0, 86400); a leap label needs a socket-verified timescaleShift")
      else if !strictlyIncreasingLabels samples then
        .error .nonIncreasingWindow
      else
        .ok {
          magnitude := samples.foldl
            (fun acc s => acc.add s.magnitude) Exact.zero
          timestamp :=
            ((rest.getLast?.map
              TimestampedSample.timestamp).getD
              first.timestamp)
          lock := targetLock
          claim := rest.foldl
            (fun acc s => claimJoin acc s.claim) first.claim
          sourcePin := first.sourcePin }

/-- Law 2b: a successful timestamped window fold proves every
    carried sample carried the target lock identically. -/
theorem windowFoldTimestamped_requires_uniform_lock
    {targetLock : ContextLock}
    {samples : List TimestampedSample}
    {out : TimestampedSample}
    (h_ok : windowFoldTimestamped targetLock samples = .ok out) :
    out.lock = targetLock ∧
    ∀ s ∈ samples, s.lock = targetLock := by
  cases samples with
  | nil => simp [windowFoldTimestamped] at h_ok
  | cons first rest =>
      simp only [windowFoldTimestamped] at h_ok
      split at h_ok
      · contradiction
      · rename_i h_lock
        split at h_ok
        · contradiction
        · split at h_ok
          · contradiction
          · split at h_ok
            · contradiction
            · have h_all : ∀ s ∈ (first :: rest),
                  s.lock = targetLock := by
                intro s hs
                have h_all_true :
                    (first :: rest).all
                      (fun s => decide (s.lock = targetLock)) =
                      true := by
                  cases h2 : (first :: rest).all
                      (fun s => decide (s.lock = targetLock)) with
                  | false => simp [h2] at h_lock
                  | true => rfl
                have h : decide (s.lock = targetLock) = true :=
                  List.all_eq_true.mp h_all_true s hs
                exact of_decide_eq_true h
              injection h_ok with h_eq_out
              subst h_eq_out
              exact ⟨rfl, h_all⟩

/-- Reading coordinate of one instant in TAI label seconds,
    through the carried socket for UTC. TAI/GPS differ by the
    exact 19 s of Steward.Time; MJD (underlying scale
    undeclared), ISO8601_CALENDAR and CF_MODEL refuse: their
    labels are not SI-second instants to relabel. -/
def timestampToTaiSeconds (sock : Time.LeapSecondSocket)
    (timescale : String) (t : Timestamp) : Option Exact :=
  match timescale with
  | "TAI" =>
      if t.validOrdinary then some t.labelSeconds else none
  | "GPS" =>
      if t.validOrdinary then
        some (t.labelSeconds.add ⟨19, 1⟩)
      else none
  | "UTC" =>
      (Time.utcToTai (some sock)
        ⟨t.mjdDay, t.secondOfDay⟩).map Time.Instant.seconds
  | _ => none

private def decomposeLabelSeconds (label : Exact) : Timestamp :=
  let day := label.num / ((label.den : Int) * 86400)
  ⟨day, label.sub (Exact.ofInt (day * 86400))⟩

/-- The reading of a TAI instant in the target timescale,
    through the carried socket for UTC (leap label included
    when the socket proves it). -/
def taiSecondsToTimestamp (sock : Time.LeapSecondSocket)
    (timescale : String) (tai : Exact) : Option Timestamp :=
  match timescale with
  | "TAI" => some (decomposeLabelSeconds tai)
  | "GPS" => some (decomposeLabelSeconds (tai.sub ⟨19, 1⟩))
  | "UTC" =>
      (Time.taiToUtc (some sock) ⟨tai⟩).map
        (fun r => ⟨r.mjdDay, r.secondOfDay⟩)
  | _ => none

/-- Nonzero timescaleShift, socket-verified: same instant,
    different TAI/UTC/GPS reading. The bridge pin must be the
    socket's own source pin and becomes the output leapTablePin;
    an incomplete socket (non-canonical pin, unnamed declarer
    or source, empty/unsorted/non-unit-step entries) refuses
    exactly like an absent one. Magnitude and every other
    frame field are untouched. -/
def stepTimescaleShift (s : TimestampedSample)
    (targetTimescale bridgePin : String)
    (sock : Time.LeapSecondSocket) :
    Except PipelineFailure TimestampedSample :=
  if !s.lock.valid then .error (.invalidLock "input")
  else if !["TAI", "UTC", "GPS"].contains s.lock.timescale ||
      !["TAI", "UTC", "GPS"].contains targetTimescale then
    .error (.invalidTimestamp
      "timescaleShift is TAI/UTC/GPS only; MJD underlying scale is undeclared and calendar/CF labels are not SI instants")
  else if targetTimescale == s.lock.timescale then
    .error (.invalidTimestamp
      "timescaleShift must change the timescale")
  else if !sock.complete || bridgePin != sock.sourcePin then
    .error (.invalidLock
      "leapSocket incomplete or bridgePin is not the socket sourcePin")
  else match timestampToTaiSeconds sock s.lock.timescale
        s.timestamp with
    | none =>
        .error (.invalidTimestamp
          "input timestamp invalid or outside leap socket coverage")
    | some tai =>
      match taiSecondsToTimestamp sock targetTimescale tai with
      | none =>
          .error (.invalidTimestamp
            "output reading outside leap socket coverage")
      | some outTs =>
        let outLock := { s.lock with
          timescale := targetTimescale,
          leapTablePin := bridgePin }
        if outLock.valid then
          .ok ({ s with
            timestamp := outTs, lock := outLock,
            claim := claimJoin s.claim .measured })
        else .error (.invalidLock "output")

private def v2FixtureLock (timescale : String) : ContextLock :=
  { timescale := timescale, durationGrain := "si_second",
    leapTablePin :=
      "sha256:bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb",
    horizontalCrs := "NAD83", verticalDatum := "MLLW",
    datumPin :=
      "sha256:cccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc",
    ucumCode := "m", unitGrain := "physical" }

private def v2FixtureSample (magnitude : Exact)
    (day : Int) (sod : Exact) : TimestampedSample :=
  { magnitude := magnitude, timestamp := ⟨day, sod⟩,
    lock := v2FixtureLock "UTC", claim := .measured,
    sourcePin :=
      "sha256:aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa" }

theorem window_fold_timestamped_sum :
    (match windowFoldTimestamped (v2FixtureLock "UTC")
        [v2FixtureSample ⟨3, 2⟩ 42000 ⟨0, 1⟩,
         v2FixtureSample ⟨5, 2⟩ 42000 ⟨3600, 1⟩] with
     | .ok out =>
         out.magnitude.crossEq ⟨4, 1⟩ &&
         out.timestamp.sameReading ⟨42000, ⟨3600, 1⟩⟩ &&
         decide (out.claim = .measured)
     | .error _ => false) = true := by decide

theorem window_fold_timestamped_refusals :
    (windowFoldTimestamped (v2FixtureLock "UTC") []).isOk
      = false ∧
    (windowFoldTimestamped (v2FixtureLock "UTC")
      [v2FixtureSample ⟨1, 1⟩ 42000 ⟨3600, 1⟩,
       v2FixtureSample ⟨1, 1⟩ 42000 ⟨3600, 1⟩]).isOk
      = false ∧
    (windowFoldTimestamped (v2FixtureLock "UTC")
      [v2FixtureSample ⟨1, 1⟩ 42000 ⟨0, 1⟩,
       { v2FixtureSample ⟨1, 1⟩ 42000 ⟨60, 1⟩ with
         lock := { v2FixtureLock "UTC" with
           verticalDatum := "NAVD88" } }]).isOk
      = false ∧
    (windowFoldTimestamped (v2FixtureLock "UTC")
      [v2FixtureSample ⟨1, 1⟩ 41999 ⟨86400, 1⟩]).isOk
      = false := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide

/-- UTC midnight at the synthetic socket's step reads +11 s
    in TAI; the leap second itself converts through the
    socket; an incomplete socket refuses. Synthetic fixture
    only — no IERS table is bundled or claimed. -/
theorem timescale_shift_socket_verified :
    (match stepTimescaleShift
        (v2FixtureSample ⟨1, 1⟩ 42000 ⟨0, 1⟩) "TAI"
        Time.syntheticLeapSocket.sourcePin
        Time.syntheticLeapSocket with
     | .ok out =>
         out.timestamp.sameReading ⟨42000, ⟨11, 1⟩⟩ &&
         out.lock.timescale == "TAI" &&
         out.lock.leapTablePin ==
           Time.syntheticLeapSocket.sourcePin
     | .error _ => false) = true ∧
    (match stepTimescaleShift
        (v2FixtureSample ⟨1, 1⟩ 41999 ⟨86400, 1⟩) "TAI"
        Time.syntheticLeapSocket.sourcePin
        Time.syntheticLeapSocket with
     | .ok out =>
         out.timestamp.sameReading ⟨42000, ⟨10, 1⟩⟩
     | .error _ => false) = true ∧
    (stepTimescaleShift
      (v2FixtureSample ⟨1, 1⟩ 42000 ⟨0, 1⟩) "TAI"
      Time.syntheticLeapSocket.sourcePin
      { Time.syntheticLeapSocket with declaredBy := "" }).isOk
      = false ∧
    (stepTimescaleShift
      { v2FixtureSample ⟨1, 1⟩ 42000 ⟨0, 1⟩ with
        lock := v2FixtureLock "MJD" } "TAI"
      Time.syntheticLeapSocket.sourcePin
      Time.syntheticLeapSocket).isOk
      = false := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide


/-- Law 3: claim-label monotonicity — any step touching
    empirical data can never produce Proved. -/
theorem pipeline_claim_monotone (c : ClaimLabel) :
    claimJoin c .measured ≠ .proved :=
  claim_join_never_proved_of_measured c

set_option maxRecDepth 16384 in
/-- Coastal example, kernel-decided: 12.45 [ft_i] at MLLW
    converts to metres by the exact UCUM factor, then shifts
    to NAVD88 through a declared offset socket. The offset is
    a synthetic fixture, labelled as such; no VDatum grid is
    bundled or claimed. -/
theorem westport_tide_pipeline_check :
    let lock : ContextLock := {
      timescale := "UTC", durationGrain := "si_second",
      leapTablePin :=
        "sha256:bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb",
      horizontalCrs := "NAD83", verticalDatum := "MLLW",
      datumPin :=
        "sha256:cccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc",
      ucumCode := "[ft_i]", unitGrain := "physical" }
    let raw : LockedSample := {
      magnitude := ⟨1245, 100⟩, lock := lock,
      claim := .measured,
      sourcePin :=
        "sha256:aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa" }
    (match (do
      let s1 ← stepUnitConvert raw "m"
      let s2 ← stepDatumShift s1 "NAVD88" ⟨-118262, 100000⟩
        "sha256:dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd"
      return s2) with
    | .ok s2 =>
        s2.magnitude.num * 100000 ==
          261214 * (s2.magnitude.den : Int) &&
        s2.lock.verticalDatum == "NAVD88" &&
        decide (s2.claim = .measured)
    | .error _ => false) = true := by
  decide

theorem beats_unit_convert_erasure_refused :
    (stepUnitConvert
      ⟨⟨72, 1⟩,
        ⟨"UTC", "si_second",
          "sha256:bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb",
          "NAD83", "MLLW",
          "sha256:cccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc",
          "{beats}/min", "beats"⟩,
        .measured,
        "sha256:aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"⟩
      "/min").isOk = false := by decide

theorem beats_lock_grain_is_beats :
    grainOfUnit "{beats}/min" = some "beats" ∧
    grainOfUnit "/min" = some "physical" := by decide

/-! ## steward-pipeline-v1 schema and hash-chain validation

    One JSON object per line, exact key sets throughout:
    {schema, nodeId, parentHashes, claimLabel, op, input,
    output, receiptHash}; op = {kind, parameter, bridgePin};
    input/output = {magnitude, lock}; lock = the eight
    ContextLock fields. Magnitudes and parameters are exact
    rational strings. receiptHash is the canonical SHA-256 of
    the node object without the receiptHash field (compact,
    key-sorted, ASCII-escaped — byte-identical to the Python
    gate). Verdict tiers: hash mismatch, malformed schema,
    duplicate/unknown keys, non-canonical pins are schema
    errors (exit 2); broken parent linkage, frame drift,
    wrong arithmetic, and Measured relabelled Proved are
    semantic failures (exit 1). -/

inductive Verdict where
  | pass
  | semanticFail (reason : String)
  | schemaError (reason : String)
deriving DecidableEq, Repr

/-- A verified node remembered for parent linkage. State is
    the chain so far; a node enters it only by passing. -/
structure SeenNode where
  receiptHash : String
  nodeId : String
  rootPin : String
  outputMagnitude : Exact
  outputLock : ContextLock
  /-- 1 for steward-pipeline-v1, 2 for steward-pipeline-v2.
      A v1 node carries no timestamp and can never parent a
      v2 node, nor the reverse: versions do not silently
      upgrade at a seam. -/
  schemaVersion : Nat := 1
  outputTimestamp : Option Timestamp := none
deriving DecidableEq, Repr

structure ChainState where
  seen : List SeenNode := []
deriving Repr

private def exactKeys (expected : List String)
    (fields : List (String × Json)) : Bool :=
  fields.length == expected.length &&
  expected.all (fun key =>
    (fields.map Prod.fst).count key == 1)

private def field (name : String)
    (fields : List (String × Json)) : Option Json :=
  (fields.find? (fun e => e.1 == name)).map Prod.snd

private def asString : Json → Option String
  | .string s => some s
  | _ => none

private def strField (name : String)
    (fields : List (String × Json)) : Option String :=
  (field name fields).bind asString

private def objField (name : String)
    (fields : List (String × Json)) :
    Option (List (String × Json)) :=
  match field name fields with
  | some (.object fs) => some fs
  | _ => none

private def lockOfJson (fields : List (String × Json)) :
    Option ContextLock :=
  if !exactKeys ["timescale", "durationGrain", "leapTablePin",
      "horizontalCrs", "verticalDatum", "datumPin", "ucumCode",
      "unitGrain"] fields then none
  else do
    let timescale ← strField "timescale" fields
    let durationGrain ← strField "durationGrain" fields
    let leapTablePin ← strField "leapTablePin" fields
    let horizontalCrs ← strField "horizontalCrs" fields
    let verticalDatum ← strField "verticalDatum" fields
    let datumPin ← strField "datumPin" fields
    let ucumCode ← strField "ucumCode" fields
    let unitGrain ← strField "unitGrain" fields
    return (⟨timescale, durationGrain, leapTablePin,
      horizontalCrs, verticalDatum, datumPin, ucumCode,
      unitGrain⟩ : ContextLock)

private def sampleOfJson (fields : List (String × Json)) :
    Option (Exact × ContextLock) :=
  if !exactKeys ["magnitude", "lock"] fields then none
  else do
    let mag ← (strField "magnitude" fields).bind Exact.parse
    let lock ← (objField "lock" fields).bind lockOfJson
    return (mag, lock)

/-- Recompute a node's receiptHash over the canonical encoding
    of the node object without the receiptHash field. -/
def nodeHash (fields : List (String × Json)) : String :=
  Sha256.sourcePin
    (ReceiptJson.canonicalEncode
      (.object (fields.filter
        (fun e => e.1 != "receiptHash")))).toUTF8

private def sameFrameExceptUnit (a b : ContextLock) : Bool :=
  a.timescale == b.timescale &&
  a.durationGrain == b.durationGrain &&
  a.leapTablePin == b.leapTablePin &&
  a.horizontalCrs == b.horizontalCrs &&
  a.verticalDatum == b.verticalDatum &&
  a.datumPin == b.datumPin

private def sameFrameExceptDatum (a b : ContextLock) : Bool :=
  a.timescale == b.timescale &&
  a.durationGrain == b.durationGrain &&
  a.leapTablePin == b.leapTablePin &&
  a.horizontalCrs == b.horizontalCrs &&
  a.ucumCode == b.ucumCode &&
  a.unitGrain == b.unitGrain

private def sameFrameExceptTimescale (a b : ContextLock) : Bool :=
  a.durationGrain == b.durationGrain &&
  a.horizontalCrs == b.horizontalCrs &&
  a.verticalDatum == b.verticalDatum &&
  a.datumPin == b.datumPin &&
  a.ucumCode == b.ucumCode &&
  a.unitGrain == b.unitGrain

/-- Validate one steward-pipeline-v1 node against the chain
    state. On pass the node joins the state; on any failure
    the state is unchanged, so a broken node cannot parent
    later nodes into legitimacy. -/
def checkNode (state : ChainState)
    (fields : List (String × Json)) :
    Verdict × ChainState :=
  let fail (v : Verdict) : Verdict × ChainState := (v, state)
  if !exactKeys ["schema", "nodeId", "parentHashes",
      "claimLabel", "op", "input", "output",
      "receiptHash"] fields then
    fail (.schemaError
      "steward-pipeline-v1: exact key set required")
  else match strField "nodeId" fields,
      field "parentHashes" fields,
      strField "claimLabel" fields,
      objField "op" fields,
      objField "input" fields, objField "output" fields,
      strField "receiptHash" fields with
  | some nodeId, some (.array parentJson), some label,
      some op, some inp, some out, some receiptHash =>
    match parentJson.mapM asString with
    | none =>
        fail (.schemaError "parentHashes must be pin strings")
    | some parents =>
    if nodeId.isEmpty then
      fail (.schemaError "nodeId must be declared")
    else if !ReceiptJson.canonicalSourcePin receiptHash ||
        !(parents.all ReceiptJson.canonicalSourcePin) then
      fail (.schemaError
        "parentHashes/receiptHash not canonical sha256 pins")
    else if nodeHash fields != receiptHash then
      fail (.schemaError
        "receiptHash mismatch: canonical payload hash does not recompute (tamper or non-canonical encoding)")
    -- Schema phase before semantic phase (2026-12-22 honesty
    -- audit): op shape, field types, exact magnitudes, bridge
    -- pin spelling and op-kind spelling are judged before the
    -- Proved relabel and duplicate-node semantic failures, so
    -- exit 2 is never masked by exit 1 on the same line.
    else if !exactKeys ["kind", "parameter", "bridgePin"] op then
      fail (.schemaError
        "op: exact {kind, parameter, bridgePin} required")
    else match strField "kind" op,
        (strField "parameter" op).bind Exact.parse,
        strField "bridgePin" op,
        sampleOfJson inp, sampleOfJson out with
    | some kind, some parameter, some bridgePin,
        some (inMag, inLock), some (outMag, outLock) =>
      if !ReceiptJson.canonicalSourcePin bridgePin then
        fail (.schemaError "bridgePin not canonical")
      else if !["ingest", "unitConvert", "datumShift",
          "timescaleShift", "windowAggregate"].contains kind then
        fail (.schemaError s!"unknown pipeline op kind {kind}")
      else if label != "Measured" && label != "Proved" then
        fail (.schemaError "claimLabel must be \"Measured\"")
      else if label == "Proved" then
        fail (.semanticFail
          "claimLabel Proved: pipeline data is Measured, never relabelled")
      else if state.seen.any (fun n =>
          n.receiptHash == receiptHash || n.nodeId == nodeId) then
        fail (.semanticFail
          s!"duplicate nodeId or receiptHash {nodeId}")
      else if !inLock.valid || !outLock.valid then
        fail (.semanticFail
          "ContextLock invalid: declared timescale/grain/CRS/datum, canonical pins, parseable UCUM code and matching grain required")
      else
        let record (rootPin : String) :
            Verdict × ChainState :=
          (.pass, { seen := state.seen ++ [{
            receiptHash := receiptHash, nodeId := nodeId,
            rootPin := rootPin,
            outputMagnitude := outMag,
            outputLock := outLock }] })
        match kind with
        | "ingest" =>
            match parents with
            | [sourcePin] =>
                if bridgePin != sourcePin then
                  fail (.semanticFail
                    "ingest bridgePin must be the source pin")
                else if !(parameter.crossEq Exact.one) ||
                    !(inMag.crossEq outMag) ||
                    inLock != outLock then
                  fail (.semanticFail
                    "ingest must pass magnitude and lock through unchanged")
                else record sourcePin
            | _ =>
                fail (.semanticFail
                  "ingest requires exactly one parent: the source pin")
        | "windowAggregate" =>
            fail (.semanticFail
              "windowAggregate refused in steward-pipeline-v1: v1 carries no sample set to verify the fold against (windowFoldSum is the kernel guard; schema v2 carries samples)")
        | _ =>
            match parents with
            | [parentHash] =>
                match state.seen.find?
                    (fun n => n.receiptHash == parentHash) with
                | none =>
                    fail (.semanticFail
                      "parent hash not seen earlier in stream: broken DAG link")
                | some parent =>
                  if !(parent.outputMagnitude.crossEq inMag) ||
                      parent.outputLock != inLock then
                    fail (.semanticFail
                      "frame drift at seam: input magnitude/lock differ from parent output")
                  else match kind with
                  | "unitConvert" =>
                      if bridgePin != parent.rootPin then
                        fail (.semanticFail
                          "unitConvert bridgePin must be the chain root source pin")
                      else if inLock.unitGrain != outLock.unitGrain then
                        -- Measure.convertValue was annotation-blind;
                        -- the chain gate fences grain erasure /
                        -- creation / swap here (2026-12-22).
                        fail (.semanticFail
                          s!"unitConvert cannot change unit grain {inLock.unitGrain} -> {outLock.unitGrain}: annotation grain is preserved, never erased")
                      else if !sameFrameExceptUnit
                          inLock outLock then
                        fail (.semanticFail
                          "unitConvert may change only ucumCode/unitGrain")
                      else match convertValue Exact.one
                          inLock.ucumCode outLock.ucumCode,
                          convertValue inMag inLock.ucumCode
                            outLock.ucumCode with
                      | some factor, some converted =>
                          if !(parameter.crossEq factor) then
                            fail (.semanticFail
                              "unitConvert parameter is not the derived UCUM factor")
                          else if !(converted.crossEq outMag) then
                            fail (.semanticFail
                              "unitConvert output magnitude mismatch")
                          else record parent.rootPin
                      | _, _ =>
                          fail (.semanticFail
                            s!"UCUM conversion refused {inLock.ucumCode} -> {outLock.ucumCode}")
                  | "datumShift" =>
                      if bridgePin != outLock.datumPin then
                        fail (.semanticFail
                          "datumShift bridgePin must become the output datumPin")
                      else if !sameFrameExceptDatum
                          inLock outLock then
                        fail (.semanticFail
                          "datumShift may change only verticalDatum/datumPin")
                      else if inLock.ucumCode != "m" then
                        fail (.semanticFail
                          "datumShift offset is metres: convert to m first")
                      else if inLock.verticalDatum ==
                          outLock.verticalDatum then
                        fail (.semanticFail
                          "datumShift must change the vertical datum")
                      else if !((inMag.add parameter).crossEq
                          outMag) then
                        fail (.semanticFail
                          "datumShift output magnitude mismatch")
                      else record parent.rootPin
                  | "timescaleShift" =>
                      if !(parameter.crossEq Exact.zero) then
                        fail (.semanticFail
                          "nonzero timescaleShift refused in steward-pipeline-v1: v1 carries no timestamp to shift (schema v2 carries timestamps)")
                      else if bridgePin != outLock.leapTablePin then
                        fail (.semanticFail
                          "timescaleShift bridgePin must become the output leapTablePin")
                      else if !sameFrameExceptTimescale
                          inLock outLock then
                        fail (.semanticFail
                          "timescaleShift may change only timescale/leapTablePin")
                      else if !(inMag.crossEq outMag) then
                        fail (.semanticFail
                          "timescaleShift must not change magnitude")
                      else record parent.rootPin
                  | other =>
                      fail (.schemaError
                        s!"unknown pipeline op kind {other}")
            | _ =>
                fail (.semanticFail
                  "transform node requires exactly one parent hash in v1")
    | _, _, _, _, _ =>
        fail (.schemaError
          "op/input/output field types or exact magnitude spelling")
  | _, _, _, _, _, _, _ =>
      fail (.schemaError "steward-pipeline-v1 field types")


/-! ## steward-pipeline-v2 schema and hash-chain validation

    One JSON object per line, exact key sets throughout:
    {schema, nodeId, parentHashes, claimLabel, op, input,
    output, samples, leapSocket, receiptHash};
    op = {kind, parameter, bridgePin};
    input/output/sample = {magnitude, timestamp, lock};
    timestamp = {mjdDay, secondOfDay} with mjdDay a canonical
    integer string and secondOfDay an exact rational string;
    leapSocket is null, or {entries, sourcePin, declaredBy,
    source} with entries [{effectiveMjdDay, taiMinusUtc}]
    canonical integer strings. samples is [] and leapSocket
    null except: windowAggregate carries its sample set and
    its parents are exactly those sample nodes, in order
    (multi-parent join, declared here: one identical lock,
    one root pin, strictly increasing ordinary timestamps,
    exact sum, parameter = sample count, input = first
    sample, output = sum at the last sample's timestamp);
    timescaleShift carries the leap socket and parameter is
    the derived label delta (output label seconds minus
    input label seconds) of the same instant relabelled
    TAI/UTC/GPS through that socket. receiptHash is the same
    canonical SHA-256 as v1. Verdict tiers as v1: schema
    shape (exact keys, types, spellings, hash) is exit 2 and
    is judged before every semantic failure on the line;
    broken/duplicate/multi-parent linkage, frame drift,
    heterogeneous window, wrong fold, wrong label delta,
    incomplete socket and Proved relabel are exit 1. A failed
    node never enters chain state. -/

private def parseIntString (s : String) : Option Int :=
  let digitsValue (ds : List Char) : Nat :=
    ds.foldl (fun n c => n * 10 + (c.toNat - '0'.toNat)) 0
  let canonical (ds : List Char) : Bool :=
    !ds.isEmpty &&
    ds.all (fun c => '0' ≤ c && c ≤ '9') &&
    (ds.length == 1 || ds.head? != some '0')
  match s.toList with
  | '-' :: ds =>
      if canonical ds && digitsValue ds != 0 then
        some (-(digitsValue ds : Int))
      else none
  | ds =>
      if canonical ds then some (digitsValue ds : Int)
      else none

private def timestampOfJson (fields : List (String × Json)) :
    Option Timestamp :=
  if !exactKeys ["mjdDay", "secondOfDay"] fields then none
  else do
    let day ← (strField "mjdDay" fields).bind parseIntString
    let sod ← (strField "secondOfDay" fields).bind Exact.parse
    return ⟨day, sod⟩

private def sampleV2OfJson (fields : List (String × Json)) :
    Option (Exact × Timestamp × ContextLock) :=
  if !exactKeys ["magnitude", "timestamp", "lock"] fields then
    none
  else do
    let mag ← (strField "magnitude" fields).bind Exact.parse
    let ts ← (objField "timestamp" fields).bind timestampOfJson
    let lock ← (objField "lock" fields).bind lockOfJson
    return (mag, ts, lock)

private def samplesOfJson :
    List Json → Option (List (Exact × Timestamp × ContextLock))
  | [] => some []
  | .object fs :: rest => do
      let s ← sampleV2OfJson fs
      let ss ← samplesOfJson rest
      return s :: ss
  | _ :: _ => none

private def leapEntryOfJson (fields : List (String × Json)) :
    Option Time.LeapEntry :=
  if !exactKeys ["effectiveMjdDay", "taiMinusUtc"] fields then
    none
  else do
    let day ← (strField "effectiveMjdDay" fields).bind
      parseIntString
    let offset ← (strField "taiMinusUtc" fields).bind
      parseIntString
    return ⟨day, offset⟩

private def leapEntriesOfJson :
    List Json → Option (List Time.LeapEntry)
  | [] => some []
  | .object fs :: rest => do
      let e ← leapEntryOfJson fs
      let es ← leapEntriesOfJson rest
      return e :: es
  | _ :: _ => none

/-- null ↦ no socket; object ↦ carried socket; anything else
    is a schema error (outer none). -/
private def leapSocketOfJson :
    Json → Option (Option Time.LeapSecondSocket)
  | .null => some none
  | .object fields =>
      if !exactKeys ["entries", "sourcePin", "declaredBy",
          "source"] fields then none
      else match field "entries" fields,
          strField "sourcePin" fields,
          strField "declaredBy" fields,
          strField "source" fields with
        | some (.array entryJson), some pin, some declarer,
            some source =>
            (leapEntriesOfJson entryJson).map
              (fun entries =>
                some ⟨entries, pin, declarer, source⟩)
        | _, _, _, _ => none
  | _ => none

private def parentsDistinct (parents : List String) : Bool :=
  parents.all (fun p => parents.count p == 1)

private def lookupParents (state : ChainState) :
    List String → Option (List SeenNode)
  | [] => some []
  | h :: rest => do
      let n ← state.seen.find? (fun n => n.receiptHash == h)
      let ns ← lookupParents state rest
      return n :: ns

/-- Validate one steward-pipeline-v2 node against the chain
    state shared with v1. On pass the node joins the state;
    on any failure the state is unchanged. -/
def checkNodeV2 (state : ChainState)
    (fields : List (String × Json)) :
    Verdict × ChainState :=
  let fail (v : Verdict) : Verdict × ChainState := (v, state)
  if !exactKeys ["schema", "nodeId", "parentHashes",
      "claimLabel", "op", "input", "output", "samples",
      "leapSocket", "receiptHash"] fields then
    fail (.schemaError
      "steward-pipeline-v2: exact key set required")
  else match strField "nodeId" fields,
      field "parentHashes" fields,
      strField "claimLabel" fields,
      objField "op" fields,
      objField "input" fields, objField "output" fields,
      field "samples" fields, field "leapSocket" fields,
      strField "receiptHash" fields with
  | some nodeId, some (.array parentJson), some label,
      some op, some inp, some out, some (.array sampleJson),
      some leapJson, some receiptHash =>
    match parentJson.mapM asString with
    | none =>
        fail (.schemaError "parentHashes must be pin strings")
    | some parents =>
    if nodeId.isEmpty then
      fail (.schemaError "nodeId must be declared")
    else if !ReceiptJson.canonicalSourcePin receiptHash ||
        !(parents.all ReceiptJson.canonicalSourcePin) then
      fail (.schemaError
        "parentHashes/receiptHash not canonical sha256 pins")
    else if nodeHash fields != receiptHash then
      fail (.schemaError
        "receiptHash mismatch: canonical payload hash does not recompute (tamper or non-canonical encoding)")
    -- Schema phase before semantic phase, as v1: every shape
    -- on the line (op, samples, leap socket, timestamps) is
    -- judged before Proved/duplicate/linkage, so exit 2 is
    -- never masked by exit 1 on the same line.
    else if !exactKeys ["kind", "parameter", "bridgePin"] op then
      fail (.schemaError
        "op: exact {kind, parameter, bridgePin} required")
    else match strField "kind" op,
        (strField "parameter" op).bind Exact.parse,
        strField "bridgePin" op,
        sampleV2OfJson inp, sampleV2OfJson out,
        samplesOfJson sampleJson, leapSocketOfJson leapJson with
    | some kind, some parameter, some bridgePin,
        some (inMag, inTs, inLock), some (outMag, outTs, outLock),
        some samples, some leapSocket =>
      if !ReceiptJson.canonicalSourcePin bridgePin then
        fail (.schemaError "bridgePin not canonical")
      else if !["ingest", "unitConvert", "datumShift",
          "timescaleShift", "windowAggregate"].contains kind then
        fail (.schemaError s!"unknown pipeline op kind {kind}")
      else if label != "Measured" && label != "Proved" then
        fail (.schemaError "claimLabel must be \"Measured\"")
      else if label == "Proved" then
        fail (.semanticFail
          "claimLabel Proved: pipeline data is Measured, never relabelled")
      else if state.seen.any (fun n =>
          n.receiptHash == receiptHash || n.nodeId == nodeId) then
        fail (.semanticFail
          s!"duplicate nodeId or receiptHash {nodeId}")
      else if !inLock.valid || !outLock.valid then
        fail (.semanticFail
          "ContextLock invalid: declared timescale/grain/CRS/datum, canonical pins, parseable UCUM code and matching grain required")
      else if !inTs.validSpelling || !outTs.validSpelling ||
          !(samples.all (fun s => s.2.1.validSpelling)) then
        fail (.semanticFail
          "timestamp second-of-day outside [0, 86401): no reading spells that")
      else
        let record (rootPin : String) :
            Verdict × ChainState :=
          (.pass, { seen := state.seen ++ [{
            receiptHash := receiptHash, nodeId := nodeId,
            rootPin := rootPin,
            outputMagnitude := outMag,
            outputLock := outLock,
            schemaVersion := 2,
            outputTimestamp := some outTs }] })
        match kind with
        | "ingest" =>
            match parents with
            | [sourcePin] =>
                if !samples.isEmpty || leapSocket.isSome then
                  fail (.semanticFail
                    "ingest carries no samples and no leapSocket")
                else if !inTs.validOrdinary then
                  fail (.semanticFail
                    "ingest timestamp must be ordinary [0, 86400); a leap label needs a socket-verified timescaleShift")
                else if bridgePin != sourcePin then
                  fail (.semanticFail
                    "ingest bridgePin must be the source pin")
                else if !(parameter.crossEq Exact.one) ||
                    !(inMag.crossEq outMag) ||
                    !inTs.sameReading outTs ||
                    inLock != outLock then
                  fail (.semanticFail
                    "ingest must pass magnitude, timestamp and lock through unchanged")
                else record sourcePin
            | _ =>
                fail (.semanticFail
                  "ingest requires exactly one parent: the source pin")
        | "windowAggregate" =>
            if leapSocket.isSome then
              fail (.semanticFail
                "windowAggregate carries samples, not a leapSocket")
            else if parents.isEmpty || samples.isEmpty then
              fail (.semanticFail
                "windowAggregate over zero samples: empty window refused")
            else if !parentsDistinct parents then
              fail (.semanticFail
                "windowAggregate parents must be distinct sample nodes; a sample counted twice is not a window")
            else if parents.length != samples.length then
              fail (.semanticFail
                "windowAggregate parents must be exactly the carried sample nodes, in order")
            else match lookupParents state parents with
            | none =>
                fail (.semanticFail
                  "parent hash not seen earlier in stream: broken DAG link")
            | some parentNodes =>
              if !(parentNodes.all
                  (fun n => n.schemaVersion == 2)) then
                fail (.semanticFail
                  "windowAggregate parents must be steward-pipeline-v2 nodes carrying timestamps")
              else if !(parentNodes.all (fun n =>
                  n.rootPin == ((parentNodes.head?.map SeenNode.rootPin).getD ""))) then
                fail (.semanticFail
                  "window samples do not share one root source pin; provenance would be lost")
              else if bridgePin != ((parentNodes.head?.map SeenNode.rootPin).getD "") then
                fail (.semanticFail
                  "windowAggregate bridgePin must be the common root source pin")
              else if !((parentNodes.zip samples).all
                  (fun (n, s) =>
                    n.outputMagnitude.crossEq s.1 &&
                    (match n.outputTimestamp with
                     | some ts => ts.sameReading s.2.1
                     | none => false) &&
                    n.outputLock == s.2.2)) then
                fail (.semanticFail
                  "carried sample differs from its parent node output: samples are the parents, in order, not a second unverified copy")
              else if !(samples.all
                  (fun s => s.2.2 == inLock)) ||
                  inLock != outLock then
                fail (.semanticFail
                  "window samples do not all carry one identical ContextLock")
              else if !(samples.all
                  (fun s => s.2.1.validOrdinary)) then
                fail (.semanticFail
                  "window samples require ordinary timestamps [0, 86400); a leap label needs a socket-verified timescaleShift")
              else
                let stamped : List TimestampedSample :=
                  samples.map (fun s =>
                    { magnitude := s.1, timestamp := s.2.1,
                      lock := s.2.2, claim := .measured,
                      sourcePin := bridgePin })
                match windowFoldTimestamped inLock stamped with
                | .error e =>
                    fail (.semanticFail e.describe)
                | .ok folded =>
                  if !(parameter.crossEq
                      (Exact.ofNat samples.length)) then
                    fail (.semanticFail
                      "windowAggregate parameter must be the exact sample count")
                  else if !(inMag.crossEq ((samples.head?.map Prod.fst).getD Exact.zero)) ||
                      !inTs.sameReading ((samples.head?.map (fun s => s.2.1)).getD ⟨0, Exact.zero⟩) then
                    fail (.semanticFail
                      "windowAggregate input must be the first carried sample")
                  else if !(folded.magnitude.crossEq outMag) ||
                      !folded.timestamp.sameReading outTs then
                    fail (.semanticFail
                      "windowAggregate output is not the recomputed fold (exact sum at last sample timestamp)")
                  else record bridgePin
        | _ =>
            match parents with
            | [parentHash] =>
                match state.seen.find?
                    (fun n => n.receiptHash == parentHash) with
                | none =>
                    fail (.semanticFail
                      "parent hash not seen earlier in stream: broken DAG link")
                | some parent =>
                  if parent.schemaVersion != 2 then
                    fail (.semanticFail
                      "parent is steward-pipeline-v1 and carries no timestamp; v2 nodes parent only v2 nodes")
                  else if !samples.isEmpty then
                    fail (.semanticFail
                      "only windowAggregate carries samples")
                  else if !(parent.outputMagnitude.crossEq inMag) ||
                      parent.outputLock != inLock ||
                      !(match parent.outputTimestamp with
                        | some ts => ts.sameReading inTs
                        | none => false) then
                    fail (.semanticFail
                      "frame drift at seam: input magnitude/timestamp/lock differ from parent output")
                  else match kind with
                  | "unitConvert" =>
                      if leapSocket.isSome then
                        fail (.semanticFail
                          "unitConvert carries no leapSocket")
                      else if !outTs.sameReading inTs then
                        fail (.semanticFail
                          "unitConvert must not change the timestamp")
                      else if bridgePin != parent.rootPin then
                        fail (.semanticFail
                          "unitConvert bridgePin must be the chain root source pin")
                      else if inLock.unitGrain != outLock.unitGrain then
                        fail (.semanticFail
                          s!"unitConvert cannot change unit grain {inLock.unitGrain} -> {outLock.unitGrain}: annotation grain is preserved, never erased")
                      else if !sameFrameExceptUnit
                          inLock outLock then
                        fail (.semanticFail
                          "unitConvert may change only ucumCode/unitGrain")
                      else match convertValue Exact.one
                          inLock.ucumCode outLock.ucumCode,
                          convertValue inMag inLock.ucumCode
                            outLock.ucumCode with
                      | some factor, some converted =>
                          if !(parameter.crossEq factor) then
                            fail (.semanticFail
                              "unitConvert parameter is not the derived UCUM factor")
                          else if !(converted.crossEq outMag) then
                            fail (.semanticFail
                              "unitConvert output magnitude mismatch")
                          else record parent.rootPin
                      | _, _ =>
                          fail (.semanticFail
                            s!"UCUM conversion refused {inLock.ucumCode} -> {outLock.ucumCode}")
                  | "datumShift" =>
                      if leapSocket.isSome then
                        fail (.semanticFail
                          "datumShift carries no leapSocket")
                      else if !outTs.sameReading inTs then
                        fail (.semanticFail
                          "datumShift must not change the timestamp")
                      else if bridgePin != outLock.datumPin then
                        fail (.semanticFail
                          "datumShift bridgePin must become the output datumPin")
                      else if !sameFrameExceptDatum
                          inLock outLock then
                        fail (.semanticFail
                          "datumShift may change only verticalDatum/datumPin")
                      else if inLock.ucumCode != "m" then
                        fail (.semanticFail
                          "datumShift offset is metres: convert to m first")
                      else if inLock.verticalDatum ==
                          outLock.verticalDatum then
                        fail (.semanticFail
                          "datumShift must change the vertical datum")
                      else if !((inMag.add parameter).crossEq
                          outMag) then
                        fail (.semanticFail
                          "datumShift output magnitude mismatch")
                      else record parent.rootPin
                  | "timescaleShift" =>
                      match leapSocket with
                      | none =>
                          fail (.semanticFail
                            "timescaleShift requires the carried leapSocket (entries, sourcePin, declaredBy, source); a pin alone verifies nothing")
                      | some sock =>
                        if !sock.complete then
                          fail (.semanticFail
                            "leapSocket incomplete: canonical sourcePin, declaredBy, source, nonempty sorted entries stepping by one second required")
                        else if bridgePin != sock.sourcePin ||
                            bridgePin != outLock.leapTablePin then
                          fail (.semanticFail
                            "timescaleShift bridgePin must be the leapSocket sourcePin and become the output leapTablePin")
                        else if !sameFrameExceptTimescale
                            inLock outLock then
                          fail (.semanticFail
                            "timescaleShift may change only timescale/leapTablePin")
                        else if inLock.timescale ==
                            outLock.timescale then
                          fail (.semanticFail
                            "timescaleShift must change the timescale")
                        else if !(inMag.crossEq outMag) then
                          fail (.semanticFail
                            "timescaleShift must not change magnitude")
                        else match timestampToTaiSeconds sock
                              inLock.timescale inTs with
                        | none =>
                            fail (.semanticFail
                              "timescaleShift input timestamp invalid, outside leap socket coverage, or not TAI/UTC/GPS")
                        | some tai =>
                          match taiSecondsToTimestamp sock
                              outLock.timescale tai with
                          | none =>
                              fail (.semanticFail
                                "timescaleShift output reading outside leap socket coverage or not TAI/UTC/GPS")
                          | some derived =>
                            if !derived.sameReading outTs then
                              fail (.semanticFail
                                "timescaleShift output timestamp is not the same instant relabelled through the carried leap socket")
                            else if !(parameter.crossEq
                                (outTs.labelSeconds.sub
                                  inTs.labelSeconds)) then
                              fail (.semanticFail
                                "timescaleShift parameter is not the derived label delta")
                            else record parent.rootPin
                  | other =>
                      fail (.schemaError
                        s!"unknown pipeline op kind {other}")
            | _ =>
                fail (.semanticFail
                  "transform node requires exactly one parent hash; multi-parent join is windowAggregate only")
    | _, _, _, _, _, _, _ =>
        fail (.schemaError
          "op/input/output/samples/leapSocket field types or exact magnitude/timestamp spelling")
  | _, _, _, _, _, _, _, _, _ =>
      fail (.schemaError "steward-pipeline-v2 field types")


end Steward.Pipeline
