/-
  Steward.Batch — JSONL receipt validation for the CLI gate.

  Schemas: steward-measure-v1, steward-time-v1, steward-geo-v1,
  steward-geo-shift-v1 (declared datum socket),
  steward-geojson-v1, steward-cf-v1, steward-cf-time-v1,
  steward-pipeline-v1 and steward-pipeline-v2 (hash-chained;
  chain state threads
  through the batch stream). Strict throughout: exact key
  sets, no duplicates, no unknown fields, no coercions, exact
  rational magnitude strings ("95/1", never floats), canonical
  sha256 pins, claimLabel locked to Measured.

  Verdict tiers map to CLI exit codes: pass 0, semantic failure
  1 (grain/datum mismatch, fenced unit, wrong conversion,
  Measured relabelled Proved, unknown named frame/calendar/
  mapping, invalid timestamp/epoch content), schema/parse
  error 2 (malformed JSON, duplicate/unknown keys, wrong field
  types, non-canonical pin, bad magnitude spelling, unparseable
  unit/datum/elevation-unit spelling, empty declared name,
  empty batch). Schema errors outrank semantic failures both
  across a batch and within one line: every checker validates
  shape before semantics, so a malformed payload must not
  masquerade as a clean refusal (pre-audit, a Proved label or
  unknown CRS masked nested schema errors on the same line).
  Runtime validation is Measured, never Proved.

  Batch/adapter honesty audit 2026-12-22 (declared denominator:
  the 8 batch schemas below; full ledger in
  docs/BATCH-ADAPTER-HONESTY-2026-12-22.md). Headline fixes:
  annotation grain is checked on BOTH sides of a measure
  conversion ({beats}/min -> /min passed before, because
  Measure.convertValue was annotation-blind and only the input
  grain was checked (fence moved into Measure.convert
  itself 2026-12-22, conformance corpus)); specVersion is locked to the subset this
  gate implements; steward-time-v1 verifies strict ISO
  timestamps and the exact civil delta (any delta and garbage
  timestamps passed, valid negative offsets refused, before);
  CF spellings are exact and epochs calendar-aware; an empty
  batch is a schema error, never a vacuous pass. Printed
  limits: pins are canonical spellings naming pinned bytes —
  the gate does not fetch or verify pin contents; pointCount
  and feature identity are asserted under the source pin, not
  recounted from geometry the receipt does not carry; bare
  MSL is accepted as a declared datum label, its station/epoch
  ambiguity named in Steward.Geo, not resolved here; exact
  Pipeline v2 (2026-12-22) adds the ninth schema,
  steward-pipeline-v2: timestamped samples, multi-parent
  windowAggregate over carried samples, socket-verified
  nonzero timescaleShift; ledger
  docs/PIPELINE-V2-2026-12-22.md. Exact
  magnitudes admit several exact spellings (95, 95/1, 190/2)
  compared by cross-multiplication — canonical spelling is
  required of pins, not magnitudes.
-/
import Steward.Measure
import Steward.ReceiptJson
import Steward.Geo
import Steward.Adapter.GeoJSON
import Steward.Adapter.CF
import Steward.Pipeline
import Steward.UCUM
import Steward.FHIRUCUM

namespace Steward.Batch

open Steward.Measure
open Steward.ReceiptJson (Json)

inductive LineVerdict where
  | pass
  | semanticFail (reason : String)
  | schemaError (reason : String)
deriving DecidableEq, Repr

structure Stats where
  linesRead : Nat := 0
  evaluated : Nat := 0
  passed : Nat := 0
  semanticFails : Nat := 0
  schemaErrors : Nat := 0
deriving DecidableEq, Repr

def Stats.exitCode (s : Stats) : UInt32 :=
  if s.schemaErrors > 0 then 2
  else if s.semanticFails > 0 then 1
  else if s.evaluated == 0 then 2
  else 0

def Stats.record (s : Stats) (v : LineVerdict) : Stats :=
  match v with
  | .pass =>
      { s with evaluated := s.evaluated + 1,
               passed := s.passed + 1 }
  | .semanticFail _ =>
      { s with evaluated := s.evaluated + 1,
               semanticFails := s.semanticFails + 1 }
  | .schemaError _ =>
      { s with evaluated := s.evaluated + 1,
               schemaErrors := s.schemaErrors + 1 }

theorem exit_code_schema_outranks_semantic (s : Stats)
    (h1 : s.schemaErrors > 0) : s.exitCode = 2 := by
  simp [Stats.exitCode, h1]

theorem exit_code_semantic (s : Stats)
    (h1 : s.schemaErrors = 0) (h2 : s.semanticFails > 0) :
    s.exitCode = 1 := by
  simp [Stats.exitCode, h1, h2]

/-- An empty batch evaluated nothing: schema error, never a
    vacuous PASS. -/
theorem exit_code_empty_batch : ({} : Stats).exitCode = 2 := by
  decide

/-! ## Strict field access -/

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

/-- Exact magnitude spelling, shared with Pipeline via
    `Measure.Exact.parse`: one spelling rule for all schemas. -/
def parseExact (s : String) : Option Exact := Exact.parse s

private def pinOk (fields : List (String × Json))
    (name : String) : Bool :=
  (strField name fields).any ReceiptJson.canonicalSourcePin

/-- claimLabel schema phase: only the two spellings the gate
    can judge are well-formed; anything else is a schema error
    checked before semantics. -/
private def labelSchemaOk (fields : List (String × Json)) : Bool :=
  match strField "claimLabel" fields with
  | some "Measured" => true
  | some "Proved" => true
  | _ => false

/-- claimLabel semantic phase, run only after every schema
    check on the line has passed: Proved is the relabelling
    automatic fail. -/
private def labelSemantic (fields : List (String × Json)) :
    Option LineVerdict :=
  if strField "claimLabel" fields == some "Proved" then
    some (.semanticFail
      "claimLabel Proved: runtime validation is Measured, never relabelled")
  else none

def countedAnnotations : List String :=
  ["beats", "cells", "verses", "letters", "tokens", "psu"]

/-! ## steward-measure-v1 -/

private def checkMeasure (fields : List (String × Json)) :
    LineVerdict :=
  if !exactKeys ["schema", "claimLabel", "sourcePin",
      "specVersion", "grain", "input", "output"] fields then
    .schemaError "steward-measure-v1: exact key set required"
  else if !pinOk fields "sourcePin" then
    .schemaError "sourcePin not canonical sha256:<64 lowercase hex>"
  else if !labelSchemaOk fields then
    .schemaError "claimLabel must be \"Measured\""
  else match objField "input" fields, objField "output" fields,
        strField "grain" fields, strField "specVersion" fields with
    | some inp, some out, some grain, some spec =>
      if !exactKeys ["magnitude", "unit"] inp ||
          !exactKeys ["magnitude", "unit"] out then
        .schemaError "input/output: exact {magnitude, unit} required"
      else if spec.isEmpty || grain.isEmpty then
        .schemaError "specVersion and grain must be declared"
      else match strField "magnitude" inp, strField "unit" inp,
          strField "magnitude" out, strField "unit" out with
      | some inMag, some inUnit, some outMag, some outUnit =>
        match parseExact inMag, parseExact outMag,
            parseUnit inUnit, parseUnit outUnit with
        | some iv, some ov, some iu, some ou =>
          match labelSemantic fields with
          | some v => v
          | none =>
            if spec != "UCUM-2.3-subset" then
              .semanticFail
                s!"specVersion {spec} not implemented by this gate (UCUM-2.3-subset); a receipt must not claim a spec the gate did not apply"
            else
              -- Annotation grain on BOTH sides: every nonempty
              -- annotation is its own grain, and conversion
              -- neither erases, creates, nor swaps it.
              -- Measure.convertValue was annotation-blind, so
              -- this fence is the gate's, printed.
              let inGrain :=
                if iu.annotation.isEmpty then "physical"
                else iu.annotation
              let outGrain :=
                if ou.annotation.isEmpty then "physical"
                else ou.annotation
              if grain != inGrain || grain != outGrain then
                .semanticFail
                  s!"grain mismatch: declared {grain}, input annotation requires {inGrain}, output annotation requires {outGrain}"
              else match convertValue iv inUnit outUnit with
                | none =>
                    .semanticFail
                      s!"conversion refused: {inUnit} -> {outUnit} (dimension, grain or fence)"
                | some got =>
                    if got.crossEq ov then .pass
                    else .semanticFail
                      s!"conversion value mismatch: {inMag} {inUnit} is not {outMag} {outUnit}"
        | _, _, _, _ =>
            .schemaError
              "magnitude must be exact rational string and units must parse in declared subset"
      | _, _, _, _ => .schemaError "input/output fields must be strings"
    | _, _, _, _ =>
        .schemaError "input/output objects and grain/specVersion strings required"

/-! ## steward-time-v1 -/

/-- Timescale/grain pairs steward-time-v1 carries. MJD is an
    epoch/day count whose underlying scale is undeclared and
    CF_MODEL synthetic calendars belong to steward-cf-time-v1;
    neither is an ISO timestamp frame. -/
private def timeGrainOk (timescale grain : String) : Bool :=
  match timescale, grain with
  | "TAI", "si_second" => true
  | "UTC", "si_second" => true
  | "GPS", "si_second" => true
  | "ISO8601_CALENDAR", "calendar_civil" => true
  | _, _ => false

private def checkTime (fields : List (String × Json)) :
    LineVerdict :=
  if !exactKeys ["schema", "claimLabel", "sourcePin",
      "leapTablePin", "timescale", "grain", "input", "output",
      "deltaSeconds"] fields then
    .schemaError "steward-time-v1: exact key set required"
  else if !pinOk fields "sourcePin" ||
      !pinOk fields "leapTablePin" then
    .schemaError "sourcePin/leapTablePin not canonical"
  else if !labelSchemaOk fields then
    .schemaError "claimLabel must be \"Measured\""
  else match strField "timescale" fields, strField "grain" fields,
        strField "deltaSeconds" fields,
        objField "input" fields, objField "output" fields with
    | some ts, some grain, some delta, some inp, some out =>
      if !exactKeys ["timestamp"] inp ||
          !exactKeys ["timestamp"] out then
        .schemaError "input/output: exact {timestamp} required"
      else match strField "timestamp" inp,
          strField "timestamp" out, parseExact delta with
      | some tin, some tout, some deltaV =>
        match labelSemantic fields with
        | some v => v
        | none =>
          if !timeGrainOk ts grain then
            .semanticFail
              s!"timescale/grain {ts}/{grain} not carried by steward-time-v1 (TAI/UTC/GPS si_second, ISO8601_CALENDAR calendar_civil; MJD underlying scale undeclared, CF_MODEL belongs to steward-cf-time-v1)"
          else match Adapter.CF.isoTimestampSeconds? tin,
              Adapter.CF.isoTimestampSeconds? tout with
          | some startSecs, some endSecs =>
              -- Exact civil elapsed. For UTC across a leap
              -- insertion the SI elapsed differs; the leap
              -- table is pinned, not bundled, so that
              -- correction is a declared socket limit.
              if (endSecs.sub startSecs).crossEq deltaV then .pass
              else .semanticFail
                s!"deltaSeconds {delta} is not the exact civil elapsed between the timestamps"
          | _, _ =>
              .semanticFail
                "timestamps must be strict ISO YYYY-MM-DDTHH:MM:SS[.fraction] with explicit Z or +/-HH:MM offset and a valid Gregorian date/time"
      | _, _, _ =>
          .schemaError "timestamps strings and deltaSeconds exact rational required"
    | _, _, _, _, _ => .schemaError "steward-time-v1 field types"

/-! ## steward-geo-v1 -/

private def checkGeo (fields : List (String × Json)) :
    LineVerdict :=
  if !exactKeys ["schema", "claimLabel", "sourcePin",
      "datumTransformPin", "horizontalCrs", "coordinates",
      "input", "output"] fields then
    .schemaError "steward-geo-v1: exact key set required"
  else if !pinOk fields "sourcePin" ||
      !pinOk fields "datumTransformPin" then
    .schemaError "sourcePin/datumTransformPin not canonical"
  else if !labelSchemaOk fields then
    .schemaError "claimLabel must be \"Measured\""
  else match strField "horizontalCrs" fields,
        objField "coordinates" fields,
        objField "input" fields, objField "output" fields with
    | some crs, some coords, some inp, some out =>
      if !exactKeys ["latDeg", "lonDeg"] coords ||
          !exactKeys ["magnitude", "unit", "verticalDatum"] inp ||
          !exactKeys ["magnitude", "unit", "verticalDatum"] out then
        .schemaError "coordinates/input/output exact key sets required"
      else match strField "latDeg" coords, strField "lonDeg" coords,
          strField "magnitude" inp, strField "unit" inp,
          strField "verticalDatum" inp,
          strField "magnitude" out, strField "unit" out,
          strField "verticalDatum" out with
      | some lat, some lon, some inMag, some inUnit, some inDatum,
          some outMag, some outUnit, some outDatum =>
        match parseExact lat, parseExact lon, parseExact inMag,
            parseExact outMag,
            Geo.VerticalDatum.parse? inDatum,
            Geo.VerticalDatum.parse? outDatum,
            Geo.LengthUnit.parse? inUnit,
            Geo.LengthUnit.parse? outUnit with
        | some la, some lo, some iv, some ov,
            some id, some od, some iu, some ou =>
          match labelSemantic fields with
          | some v => v
          | none =>
            match Geo.HorizontalCrs.parse? crs with
            | none => .semanticFail s!"unknown horizontal CRS {crs}"
            | some crsParsed =>
              if !(Geo.verifyCoord { crs := crsParsed, latDeg := la, lonDeg := lo }).isOk then
                .semanticFail "coordinates out of bounds"
              else if id != od then
                .semanticFail
                  s!"vertical datum mismatch {inDatum} vs {outDatum}: a transform pin names a socket, batch conversion across datums is refused"
              else if (Geo.Elevation.convertUnit { magnitude := iv, unit := iu, datum := id } ou).magnitude.crossEq ov then .pass
              else .semanticFail "elevation conversion value mismatch"
        | _, _, _, _, _, _, _, _ =>
            .schemaError
              "exact magnitudes, declared datum and elevation unit required"
      | _, _, _, _, _, _, _, _ =>
          .schemaError "steward-geo-v1 fields must be strings"
    | _, _, _, _ => .schemaError "steward-geo-v1 field types"

/-! ## steward-geo-shift-v1 -/

/-- Datum shift receipt: the socket is declared in the line
    itself (declarer + applicability + canonical transform pin
    + exact offset), and `Steward.Geo.shiftDatum` verifies
    frame and arithmetic. A pin alone, without declarer, is
    refused: steward-geo-v1 cross-datum lines still fail.
    Whitespace-only declarer/applicability names nobody and
    refuses (`Geo.declaredText`). -/
private def checkGeoShift (fields : List (String × Json)) :
    LineVerdict :=
  if !exactKeys ["schema", "claimLabel", "sourcePin",
      "transformPin", "declarer", "applicability",
      "offsetMeters", "input", "output"] fields then
    .schemaError "steward-geo-shift-v1: exact key set required"
  else if !pinOk fields "sourcePin" ||
      !pinOk fields "transformPin" then
    .schemaError "sourcePin/transformPin not canonical"
  else if !labelSchemaOk fields then
    .schemaError "claimLabel must be \"Measured\""
  else match strField "transformPin" fields,
        strField "declarer" fields,
        strField "applicability" fields,
        strField "offsetMeters" fields,
        objField "input" fields, objField "output" fields with
    | some pin, some declarer, some applicability, some offset,
        some inp, some out =>
      if !exactKeys ["magnitude", "unit", "verticalDatum"] inp ||
          !exactKeys ["magnitude", "unit", "verticalDatum"] out then
        .schemaError "input/output exact key sets required"
      else match strField "magnitude" inp, strField "unit" inp,
          strField "verticalDatum" inp,
          strField "magnitude" out, strField "unit" out,
          strField "verticalDatum" out with
      | some inMag, some inUnit, some inDatum,
          some outMag, some outUnit, some outDatum =>
        match parseExact inMag, parseExact outMag,
            parseExact offset,
            Geo.VerticalDatum.parse? inDatum,
            Geo.VerticalDatum.parse? outDatum,
            Geo.LengthUnit.parse? inUnit,
            Geo.LengthUnit.parse? outUnit with
        | some iv, some ov, some off, some id, some od,
            some iu, some ou =>
          match labelSemantic fields with
          | some v => v
          | none =>
            let socket : Geo.DatumShiftSocket :=
              { fromDatum := id, toDatum := od, offsetMeters := off, transformPin := pin, declarer := declarer, applicability := applicability }
            match Geo.shiftDatum socket
                { magnitude := iv, unit := iu, datum := id } with
            | .error e => .semanticFail e.describe
            | .ok (shifted, _receipt) =>
              if shifted.datum == od &&
                  shifted.magnitude.crossEq
                    (ov.mul ou.toMetersFactor) then .pass
              else .semanticFail
                "datum shift output value mismatch"
        | _, _, _, _, _, _, _ =>
            .schemaError
              "exact magnitudes/offset, declared datum and elevation unit required"
      | _, _, _, _, _, _ =>
          .schemaError "steward-geo-shift-v1 fields must be strings"
    | _, _, _, _, _, _ =>
        .schemaError "steward-geo-shift-v1 field types"

/-! ## steward-geojson-v1 -/

private def checkGeoJson (fields : List (String × Json)) :
    LineVerdict :=
  if !exactKeys ["schema", "claimLabel", "featureId",
      "sourcePin", "horizontalCrs", "pointCount",
      "elevation"] fields then
    .schemaError "steward-geojson-v1: exact key set required"
  else if !pinOk fields "sourcePin" then
    .schemaError "sourcePin not canonical"
  else if !labelSchemaOk fields then
    .schemaError "claimLabel must be \"Measured\""
  else match strField "featureId" fields,
        strField "horizontalCrs" fields,
        field "pointCount" fields, field "elevation" fields with
    | some fid, some crs, some (.number raw), some elev =>
      if fid.isEmpty then .schemaError "featureId must be declared"
      else if raw.isEmpty ||
          !(raw.toList.all (fun c => '0' ≤ c && c ≤ '9')) ||
          raw == "0" then
        .schemaError "pointCount must be a positive integer"
      else match elev with
        | .null =>
          match labelSemantic fields with
          | some v => v
          | none =>
            if crs != "EPSG:4326" then
              .semanticFail
                s!"GeoJSON horizontal CRS is EPSG:4326 (RFC 7946), not {crs}"
            else .pass
        | .object ef =>
          if !exactKeys ["magnitude", "unit", "verticalDatum",
              "meters"] ef then
            .schemaError
              "elevation: exact {magnitude, unit, verticalDatum, meters} required"
          else match strField "magnitude" ef, strField "unit" ef,
              strField "verticalDatum" ef, strField "meters" ef with
          | some mag, some unit, some datum, some meters =>
            match parseExact mag, parseExact meters,
                Geo.LengthUnit.parse? unit,
                Geo.VerticalDatum.parse? datum with
            | some mv, some metersV, some u, some _ =>
              match labelSemantic fields with
              | some v => v
              | none =>
                if crs != "EPSG:4326" then
                  .semanticFail
                    s!"GeoJSON horizontal CRS is EPSG:4326 (RFC 7946), not {crs}"
                else if (mv.mul u.toMetersFactor).crossEq metersV then
                  .pass
                else .semanticFail
                  "elevation meters value mismatch"
            | _, _, _, _ =>
                .schemaError
                  "exact magnitudes, declared datum and elevation unit required"
          | _, _, _, _ =>
              .schemaError "elevation fields must be strings"
        | _ => .schemaError "elevation must be null or object"
    | _, _, _, _ => .schemaError "steward-geojson-v1 field types"

/-! ## steward-cf-v1 -/

private def checkCf (fields : List (String × Json)) :
    LineVerdict :=
  if !exactKeys ["schema", "claimLabel", "varName", "sourcePin",
      "udunitsRaw", "ucumCode", "grain", "scaleKind"] fields then
    .schemaError "steward-cf-v1: exact key set required"
  else if !pinOk fields "sourcePin" then
    .schemaError "sourcePin not canonical"
  else if !labelSchemaOk fields then
    .schemaError "claimLabel must be \"Measured\""
  else match strField "varName" fields, strField "sourcePin" fields,
        strField "udunitsRaw" fields, strField "ucumCode" fields,
        strField "grain" fields, strField "scaleKind" fields with
    | some varName, some pin, some raw, some code, some grain,
        some kind =>
      if varName.isEmpty then
        .schemaError "varName must be declared"
      else match labelSemantic fields with
      | some v => v
      | none =>
        match Adapter.CF.verifyVariable varName pin raw with
        | .error e => .semanticFail e.describe
        | .ok r =>
          if r.udunitsRaw == raw && r.ucumCode == code &&
              r.grain == grain && r.scaleKind.code == kind then .pass
          else .semanticFail
            s!"CF mapping mismatch: {raw} maps to {r.ucumCode}/{r.grain}/{r.scaleKind.code}, not {code}/{grain}/{kind}"
    | _, _, _, _, _, _ => .schemaError "steward-cf-v1 fields must be strings"


/-! ## steward-cf-time-v1 -/

private def checkCfTime (fields : List (String × Json)) :
    LineVerdict :=
  if !exactKeys ["schema", "claimLabel", "varName", "sourcePin",
      "units", "calendar", "stepUnit", "epoch",
      "calendarGrain"] fields then
    .schemaError "steward-cf-time-v1: exact key set required"
  else if !pinOk fields "sourcePin" then
    .schemaError "sourcePin not canonical"
  else if !labelSchemaOk fields then
    .schemaError "claimLabel must be \"Measured\""
  else match strField "varName" fields, strField "units" fields,
        strField "calendar" fields, strField "stepUnit" fields,
        strField "epoch" fields,
        strField "calendarGrain" fields with
    | some varName, some units, some calendar, some step, some epoch,
        some grain =>
      if varName.isEmpty then
        .schemaError "varName must be declared"
      else match labelSemantic fields with
      | some v => v
      | none =>
        match Adapter.CF.parseCfTimeAxis units calendar with
        | .error e => .semanticFail e.describe
        | .ok ax =>
          if ax.stepUnit.ucumCode == step && ax.epochIso == epoch &&
              ax.calendarGrain.code == grain then .pass
          else .semanticFail
            s!"CF time axis mismatch: parses to {ax.stepUnit.ucumCode}/{ax.epochIso}/{ax.calendarGrain.code}, not {step}/{epoch}/{grain}"
    | _, _, _, _, _, _ =>
        .schemaError "steward-cf-time-v1 fields must be strings"

private def pipelineVerdict (v : Pipeline.Verdict) :
    LineVerdict :=
  match v with
  | .pass => .pass
  | .semanticFail reason => .semanticFail reason
  | .schemaError reason => .schemaError reason

/-- Validate one JSONL line against the pipeline chain state.
    Non-pipeline schemas ignore and preserve the state;
    pipeline nodes enter it only by passing, so parent linkage
    is verified across lines in stream order. Blank lines are
    skipped by the CLI stream, not here. -/
def checkLineState (state : Pipeline.ChainState)
    (line : String) : LineVerdict × Pipeline.ChainState :=
  match ReceiptJson.parse line with
  | none => (.schemaError "malformed JSON", state)
  | some (.object fields) =>
    match strField "schema" fields with
    | some "steward-measure-v1" => (checkMeasure fields, state)
    | some "steward-time-v1" => (checkTime fields, state)
    | some "steward-geo-v1" => (checkGeo fields, state)
    | some "steward-geo-shift-v1" => (checkGeoShift fields, state)
    | some "steward-geojson-v1" => (checkGeoJson fields, state)
    | some "steward-cf-v1" => (checkCf fields, state)
    | some "steward-cf-time-v1" => (checkCfTime fields, state)
    | some "steward-pipeline-v1" =>
        let (v, state') := Pipeline.checkNode state fields
        (pipelineVerdict v, state')
    | some "steward-pipeline-v2" =>
        let (v, state') := Pipeline.checkNodeV2 state fields
        (pipelineVerdict v, state')
    | some other =>
        (.schemaError s!"unknown schema {other}", state)
    | none => (.schemaError "schema field required", state)
  | some _ =>
      (.schemaError "receipt must be a JSON object", state)

/-- Validate one JSONL line with an empty chain state: a
    pipeline transform node without its parent in stream
    fails linkage, printed. -/
def checkLine (line : String) : LineVerdict :=
  (checkLineState {} line).1

/-- Helper so failure theorems state refusal without spelling
    the whole diagnostic. -/
def LineVerdict.isOk : LineVerdict → Bool
  | .pass => true
  | _ => false

-- Long JSON literals: kernel decide needs the depth.
set_option maxRecDepth 16384

theorem batch_measure_pass :
    checkLine "{\"schema\":\"steward-measure-v1\",\"claimLabel\":\"Measured\",\"sourcePin\":\"sha256:0000000000000000000000000000000000000000000000000000000000000000\",\"specVersion\":\"UCUM-2.3-subset\",\"grain\":\"physical\",\"input\":{\"magnitude\":\"95/1\",\"unit\":\"mg/dL\"},\"output\":{\"magnitude\":\"19/20\",\"unit\":\"g/L\"}}" = .pass := by decide

theorem batch_beats_grain_refused :
    checkLine "{\"schema\":\"steward-measure-v1\",\"claimLabel\":\"Measured\",\"sourcePin\":\"sha256:0000000000000000000000000000000000000000000000000000000000000000\",\"specVersion\":\"UCUM-2.3-subset\",\"grain\":\"physical\",\"input\":{\"magnitude\":\"72/1\",\"unit\":\"{beats}/min\"},\"output\":{\"magnitude\":\"72/1\",\"unit\":\"/min\"}}" =
      .semanticFail
        "grain mismatch: declared physical, input annotation requires beats, output annotation requires physical" := by
  decide

theorem batch_relabel_semantic_fail :
    checkLine "{\"schema\":\"steward-cf-v1\",\"claimLabel\":\"Proved\",\"varName\":\"x\",\"sourcePin\":\"sha256:0000000000000000000000000000000000000000000000000000000000000000\",\"udunitsRaw\":\"m\",\"ucumCode\":\"m\",\"grain\":\"physical\",\"scaleKind\":\"linear\"}" =
      .semanticFail
        "claimLabel Proved: runtime validation is Measured, never relabelled" := by
  decide

theorem batch_unknown_key_schema_error :
    checkLine "{\"schema\":\"steward-cf-v1\",\"claimLabel\":\"Measured\",\"varName\":\"x\",\"sourcePin\":\"sha256:0000000000000000000000000000000000000000000000000000000000000000\",\"udunitsRaw\":\"m\",\"ucumCode\":\"m\",\"grain\":\"physical\",\"scaleKind\":\"linear\",\"extra\":1}" =
      .schemaError "steward-cf-v1: exact key set required" := by
  decide

theorem batch_geojson_pass :
    checkLine "{\"schema\":\"steward-geojson-v1\",\"claimLabel\":\"Measured\",\"featureId\":\"gauge-1\",\"sourcePin\":\"sha256:0000000000000000000000000000000000000000000000000000000000000000\",\"horizontalCrs\":\"EPSG:4326\",\"pointCount\":1,\"elevation\":{\"magnitude\":\"1245/100\",\"unit\":\"[ft_i]\",\"verticalDatum\":\"MLLW\",\"meters\":\"474345/125000\"}}" = .pass := by decide

theorem batch_cf_pass :
    checkLine "{\"schema\":\"steward-cf-v1\",\"claimLabel\":\"Measured\",\"varName\":\"salinity\",\"sourcePin\":\"sha256:0000000000000000000000000000000000000000000000000000000000000000\",\"udunitsRaw\":\"psu\",\"ucumCode\":\"{psu}\",\"grain\":\"salinity\",\"scaleKind\":\"linear\"}" = .pass := by decide

theorem batch_datum_mismatch_semantic_fail :
    (checkLine "{\"schema\":\"steward-geo-v1\",\"claimLabel\":\"Measured\",\"sourcePin\":\"sha256:0000000000000000000000000000000000000000000000000000000000000000\",\"datumTransformPin\":\"sha256:0000000000000000000000000000000000000000000000000000000000000000\",\"horizontalCrs\":\"NAD83\",\"coordinates\":{\"latDeg\":\"469047/10000\",\"lonDeg\":\"-1241052/10000\"},\"input\":{\"magnitude\":\"1/1\",\"unit\":\"m\",\"verticalDatum\":\"MLLW\"},\"output\":{\"magnitude\":\"1/1\",\"unit\":\"m\",\"verticalDatum\":\"NAVD88\"}}").isOk = false := by decide

theorem batch_geo_shift_pass :
    checkLine "{\"schema\":\"steward-geo-shift-v1\",\"claimLabel\":\"Measured\",\"sourcePin\":\"sha256:0000000000000000000000000000000000000000000000000000000000000000\",\"transformPin\":\"sha256:dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd\",\"declarer\":\"synthetic fixture\",\"applicability\":\"synthetic fixture; not a real station\",\"offsetMeters\":\"-118262/100000\",\"input\":{\"magnitude\":\"1245/100\",\"unit\":\"[ft_i]\",\"verticalDatum\":\"MLLW\"},\"output\":{\"magnitude\":\"130607/50000\",\"unit\":\"m\",\"verticalDatum\":\"NAVD88\"}}" = .pass := by decide

theorem batch_geo_shift_no_declarer_refused :
    (checkLine "{\"schema\":\"steward-geo-shift-v1\",\"claimLabel\":\"Measured\",\"sourcePin\":\"sha256:0000000000000000000000000000000000000000000000000000000000000000\",\"transformPin\":\"sha256:dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd\",\"declarer\":\"\",\"applicability\":\"synthetic fixture\",\"offsetMeters\":\"-118262/100000\",\"input\":{\"magnitude\":\"1245/100\",\"unit\":\"[ft_i]\",\"verticalDatum\":\"MLLW\"},\"output\":{\"magnitude\":\"130607/50000\",\"unit\":\"m\",\"verticalDatum\":\"NAVD88\"}}").isOk = false := by decide

theorem batch_geo_shift_wrong_offset_refused :
    (checkLine "{\"schema\":\"steward-geo-shift-v1\",\"claimLabel\":\"Measured\",\"sourcePin\":\"sha256:0000000000000000000000000000000000000000000000000000000000000000\",\"transformPin\":\"sha256:dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd\",\"declarer\":\"synthetic fixture\",\"applicability\":\"synthetic fixture\",\"offsetMeters\":\"0/1\",\"input\":{\"magnitude\":\"1245/100\",\"unit\":\"[ft_i]\",\"verticalDatum\":\"MLLW\"},\"output\":{\"magnitude\":\"130607/50000\",\"unit\":\"m\",\"verticalDatum\":\"NAVD88\"}}").isOk = false := by decide

/-! ## Batch/adapter honesty receipts (2026-12-22)

    Each theorem is a line the pre-audit gate passed, refused
    wrongly, or judged at the wrong exit tier. Measured by
    kernel decide on the exact JSONL spelling. -/

theorem batch_beats_erasure_refused :
    (checkLine "{\"schema\":\"steward-measure-v1\",\"claimLabel\":\"Measured\",\"sourcePin\":\"sha256:0000000000000000000000000000000000000000000000000000000000000000\",\"specVersion\":\"UCUM-2.3-subset\",\"grain\":\"beats\",\"input\":{\"magnitude\":\"72/1\",\"unit\":\"{beats}/min\"},\"output\":{\"magnitude\":\"72/1\",\"unit\":\"/min\"}}").isOk = false := by
  decide

theorem batch_beats_creation_refused :
    (checkLine "{\"schema\":\"steward-measure-v1\",\"claimLabel\":\"Measured\",\"sourcePin\":\"sha256:0000000000000000000000000000000000000000000000000000000000000000\",\"specVersion\":\"UCUM-2.3-subset\",\"grain\":\"physical\",\"input\":{\"magnitude\":\"72/1\",\"unit\":\"/min\"},\"output\":{\"magnitude\":\"72/1\",\"unit\":\"{beats}/min\"}}").isOk = false := by
  decide

theorem batch_beats_cells_swap_refused :
    (checkLine "{\"schema\":\"steward-measure-v1\",\"claimLabel\":\"Measured\",\"sourcePin\":\"sha256:0000000000000000000000000000000000000000000000000000000000000000\",\"specVersion\":\"UCUM-2.3-subset\",\"grain\":\"beats\",\"input\":{\"magnitude\":\"72/1\",\"unit\":\"{beats}/min\"},\"output\":{\"magnitude\":\"72/1\",\"unit\":\"{cells}/min\"}}").isOk = false := by
  decide

theorem batch_unknown_annotation_own_grain_pass :
    checkLine "{\"schema\":\"steward-measure-v1\",\"claimLabel\":\"Measured\",\"sourcePin\":\"sha256:0000000000000000000000000000000000000000000000000000000000000000\",\"specVersion\":\"UCUM-2.3-subset\",\"grain\":\"creatinine\",\"input\":{\"magnitude\":\"72/1\",\"unit\":\"{creatinine}/min\"},\"output\":{\"magnitude\":\"6/5\",\"unit\":\"{creatinine}/s\"}}" = .pass := by
  decide

theorem batch_fake_spec_refused :
    (checkLine "{\"schema\":\"steward-measure-v1\",\"claimLabel\":\"Measured\",\"sourcePin\":\"sha256:0000000000000000000000000000000000000000000000000000000000000000\",\"specVersion\":\"UCUM-9.9-fake\",\"grain\":\"physical\",\"input\":{\"magnitude\":\"95/1\",\"unit\":\"mg/dL\"},\"output\":{\"magnitude\":\"19/20\",\"unit\":\"g/L\"}}").isOk = false := by
  decide

/-- Schema outranks semantic within one line: a Proved label
    no longer masks an unknown nested key. -/
theorem batch_schema_outranks_label_same_line :
    checkLine "{\"schema\":\"steward-measure-v1\",\"claimLabel\":\"Proved\",\"sourcePin\":\"sha256:0000000000000000000000000000000000000000000000000000000000000000\",\"specVersion\":\"UCUM-2.3-subset\",\"grain\":\"physical\",\"input\":{\"magnitude\":\"95/1\",\"unit\":\"mg/dL\",\"extra\":1},\"output\":{\"magnitude\":\"19/20\",\"unit\":\"g/L\"}}" =
      .schemaError "input/output: exact {magnitude, unit} required" := by
  decide

theorem batch_duplicate_key_schema_error :
    (checkLine "{\"schema\":\"steward-cf-v1\",\"schema\":\"steward-cf-v1\",\"claimLabel\":\"Measured\",\"varName\":\"x\",\"sourcePin\":\"sha256:0000000000000000000000000000000000000000000000000000000000000000\",\"udunitsRaw\":\"m\",\"ucumCode\":\"m\",\"grain\":\"physical\",\"scaleKind\":\"linear\"}").isOk = false := by
  decide

theorem batch_time_pass_negative_offset :
    checkLine "{\"schema\":\"steward-time-v1\",\"claimLabel\":\"Measured\",\"sourcePin\":\"sha256:0000000000000000000000000000000000000000000000000000000000000000\",\"leapTablePin\":\"sha256:0000000000000000000000000000000000000000000000000000000000000000\",\"timescale\":\"UTC\",\"grain\":\"si_second\",\"input\":{\"timestamp\":\"2026-01-01T00:00:00-05:00\"},\"output\":{\"timestamp\":\"2026-01-01T01:00:00-05:00\"},\"deltaSeconds\":\"3600/1\"}" = .pass := by
  decide

theorem batch_time_wrong_delta_refused :
    (checkLine "{\"schema\":\"steward-time-v1\",\"claimLabel\":\"Measured\",\"sourcePin\":\"sha256:0000000000000000000000000000000000000000000000000000000000000000\",\"leapTablePin\":\"sha256:0000000000000000000000000000000000000000000000000000000000000000\",\"timescale\":\"UTC\",\"grain\":\"si_second\",\"input\":{\"timestamp\":\"2026-01-01T00:00:00Z\"},\"output\":{\"timestamp\":\"2026-01-01T01:00:00Z\"},\"deltaSeconds\":\"999/1\"}").isOk = false := by
  decide

theorem batch_time_garbage_timestamp_refused :
    (checkLine "{\"schema\":\"steward-time-v1\",\"claimLabel\":\"Measured\",\"sourcePin\":\"sha256:0000000000000000000000000000000000000000000000000000000000000000\",\"leapTablePin\":\"sha256:0000000000000000000000000000000000000000000000000000000000000000\",\"timescale\":\"UTC\",\"grain\":\"si_second\",\"input\":{\"timestamp\":\"2026-13-45+\"},\"output\":{\"timestamp\":\"2026-99-99T99:99:99+garbage\"},\"deltaSeconds\":\"3600/1\"}").isOk = false := by
  decide

theorem batch_time_mjd_refused :
    (checkLine "{\"schema\":\"steward-time-v1\",\"claimLabel\":\"Measured\",\"sourcePin\":\"sha256:0000000000000000000000000000000000000000000000000000000000000000\",\"leapTablePin\":\"sha256:0000000000000000000000000000000000000000000000000000000000000000\",\"timescale\":\"MJD\",\"grain\":\"si_second\",\"input\":{\"timestamp\":\"2026-01-01T00:00:00Z\"},\"output\":{\"timestamp\":\"2026-01-01T01:00:00Z\"},\"deltaSeconds\":\"3600/1\"}").isOk = false := by
  decide

theorem batch_cf_pa_pass :
    checkLine "{\"schema\":\"steward-cf-v1\",\"claimLabel\":\"Measured\",\"varName\":\"pressure\",\"sourcePin\":\"sha256:0000000000000000000000000000000000000000000000000000000000000000\",\"udunitsRaw\":\"Pa\",\"ucumCode\":\"Pa\",\"grain\":\"physical\",\"scaleKind\":\"linear\"}" = .pass := by
  decide

theorem batch_cf_normalized_spelling_refused :
    (checkLine "{\"schema\":\"steward-cf-v1\",\"claimLabel\":\"Measured\",\"varName\":\"s\",\"sourcePin\":\"sha256:0000000000000000000000000000000000000000000000000000000000000000\",\"udunitsRaw\":\" PSU \",\"ucumCode\":\"{psu}\",\"grain\":\"salinity\",\"scaleKind\":\"linear\"}").isOk = false := by
  decide

theorem batch_cf_empty_varname_schema_error :
    (checkLine "{\"schema\":\"steward-cf-v1\",\"claimLabel\":\"Measured\",\"varName\":\"\",\"sourcePin\":\"sha256:0000000000000000000000000000000000000000000000000000000000000000\",\"udunitsRaw\":\"psu\",\"ucumCode\":\"{psu}\",\"grain\":\"salinity\",\"scaleKind\":\"linear\"}").isOk = false := by
  decide

theorem batch_cf_time_garbage_epoch_refused :
    (checkLine "{\"schema\":\"steward-cf-time-v1\",\"claimLabel\":\"Measured\",\"varName\":\"t\",\"sourcePin\":\"sha256:0000000000000000000000000000000000000000000000000000000000000000\",\"units\":\"hours since 1970-13-45garbage\",\"calendar\":\"standard\",\"stepUnit\":\"h\",\"epoch\":\"1970-13-45garbage\",\"calendarGrain\":\"real_world_gregorian\"}").isOk = false := by
  decide

theorem batch_cf_time_360_feb30_pass :
    checkLine "{\"schema\":\"steward-cf-time-v1\",\"claimLabel\":\"Measured\",\"varName\":\"t\",\"sourcePin\":\"sha256:0000000000000000000000000000000000000000000000000000000000000000\",\"units\":\"days since 2000-02-30\",\"calendar\":\"360_day\",\"stepUnit\":\"d\",\"epoch\":\"2000-02-30\",\"calendarGrain\":\"synthetic_360_day\"}" = .pass := by
  decide

/-- Annotation-grain sync receipt: every batch counted
    annotation is a non-physical grain in both grain maps,
    and an unknown annotation is its own counted grain in
    both (batch gate now agrees: nonempty annotation =
    its own grain, never physical fallback). -/
theorem annotation_grain_sync :
    countedAnnotations =
      ["beats", "cells", "verses", "letters", "tokens", "psu"]
    ∧ countedAnnotations.all (fun a =>
        Steward.UCUM.grainOfAnnotation a ≠ Steward.UCUM.MeasureGrain.physical
        && Steward.FHIRUCUM.grainOfAnnotation a ≠ Steward.FHIRUCUM.ClinicalGrain.physical)
    ∧ Steward.UCUM.grainOfAnnotation "creatinine" =
        Steward.UCUM.MeasureGrain.counted "creatinine"
    ∧ Steward.FHIRUCUM.grainOfAnnotation "creatinine" =
        Steward.FHIRUCUM.ClinicalGrain.counted "creatinine" := by
  refine ⟨rfl, by decide, rfl, rfl⟩

end Steward.Batch
