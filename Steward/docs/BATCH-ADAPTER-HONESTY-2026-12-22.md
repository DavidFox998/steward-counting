# Batch-schema / adapter honesty audit — 2026-12-22

Phase 1 of David's 2026-12-22 ruling (batch/adapter honesty
first, Pipeline v2 second). Accuracy hold stands: no mint, no
public post, no distribution; Talitha's independent gate is
still open. Everything below is Measured, never Proved.
Base verified before work: steward-counting main `42d4c958`,
axiom audit 320.

## Declared grain and denominator

Unit of audit: one receipt/extraction path. Denominator: the
8 batch schemas (`steward-measure-v1`, `steward-time-v1`,
`steward-geo-v1`, `steward-geo-shift-v1`, `steward-geojson-v1`,
`steward-cf-v1`, `steward-cf-time-v1`, `steward-pipeline-v1`
as a batch path only — Pipeline v2 is Phase 2 and was not
built), the 2 Lean adapters (GeoJSON, CF), and the Python
bridge (`scripts/steward_gate.py` builders, extractors,
serializer, verifier). Each gap was measured first against
the base binary / base Python, then fixed, then re-measured:
28 new kernel-decided theorems in the axiom audit (320 → 348,
no sorryAx), Python suite 23 → 36 tests (integration against
the real binary included), probe matrix re-run with every
verdict flipped as declared.

## Exit-tier classification (declared)

- Exit 2, schema: malformed JSON, duplicate/unknown/missing
  keys at any nesting level, wrong field types (float/bool
  where a string/integer belongs), non-canonical pins, bad
  exact-magnitude spelling, unparseable unit/datum/
  elevation-unit spelling, empty declared names, unknown
  pipeline op kind, receiptHash mismatch, empty batch.
- Exit 1, semantic: well-formed receipt whose declared frame
  or value is refused — grain/datum/calendar mismatch, cross-
  datum conversion, fenced or wrong conversion, unknown named
  CRS/timescale/calendar/UDUNITS mapping, invalid timestamp
  or epoch content, wrong delta/meters/offset arithmetic,
  claimLabel relabelled Proved.
- Precedence: schema before semantic within a line as well as
  across the batch. Before this audit a Proved label, unknown
  CRS, or wrong GeoJSON CRS masked nested schema errors on
  the same line (exit 1 hiding exit 2).

## Gaps measured at base, and fixes

### Grain erasure (the headline)

`Measure.convertValue` is annotation-blind, and the batch
measure checker verified the declared grain against the
input annotation only. All three passed at base, all refuse
now (semantic, both annotations named):

- `72 {beats}/min -> 72 /min` declared grain `beats` (erasure)
- `72 /min -> 72 {beats}/min` declared `physical` (creation)
- `72 {beats}/min -> 72 {cells}/min` declared `beats` (swap)

Unknown annotations remain their own grain on both sides
(`{creatinine}/min -> {creatinine}/s` passes, grain
`creatinine`). The same fence now guards Pipeline
`stepUnitConvert` and the `steward-pipeline-v1` unitConvert
node, and the Python chain builder. Printed limit:
`Measure.convertValue` alone is still annotation-blind;
grain-indexed conversion lives in `Steward.UCUM` /
`Steward.FHIRUCUM`, and the batch/pipeline gates fence the
receipt paths. A receipt claiming `specVersion` other than
`UCUM-2.3-subset` also passed at base; it refuses now — the
gate must not claim a spec it did not apply.

### steward-time-v1 verified nothing about time

At base: any `deltaSeconds` passed, garbage timestamps
(`2026-13-45+`, `2026-99-99T99:99:99+garbage`) passed, valid
negative offsets refused, `MJD` with ISO timestamps passed,
and the Python builder silently normalised offsets to UTC
and accepted `CF_MODEL`/`MJD` combinations the Lean gate
refused. Now: strict `YYYY-MM-DDTHH:MM:SS[.fraction]` with
explicit `Z` or `±HH:MM`, valid Gregorian date/time, exact
civil elapsed checked against `deltaSeconds`, timescale/
grain pairs limited to TAI/UTC/GPS `si_second` and
ISO8601_CALENDAR `calendar_civil` (MJD's underlying scale is
undeclared; CF_MODEL belongs to `steward-cf-time-v1`), Python
preserves offset spelling and verifies the delta. Printed
limits: leap second `:60` refuses (no leap table bundled to
verify it); for UTC across a leap insertion the SI elapsed
differs from the civil elapsed verified here — the leap
table is pinned, not bundled, so that correction is a
declared socket, not a gate claim.

### CF adapter: unreachable rows, normalised spellings, prefix epochs

The UDUNITS lookup lower-cased the input and compared against
mixed-case table rows, so `Pa`, `hPa`, `W m-2`,
`degree_Celsius`, `degC`, `K` could never match (Python
emitted `Pa` receipts the Lean gate refused), while
`" PSU "` passed by silent normalisation. Calendar and
time-unit names were likewise case-folded, `varName` could be
empty, and epochs needed only a date prefix
(`1970-13-45garbage` passed). Now: exact declared spellings
everywhere, every table row pinned reachable by theorem,
empty `varName` is a schema error, and epochs are valid
dates in their own calendar grain (360_day Feb 30 passes,
Jan 31 refuses; noleap Feb 29 refuses; all_leap Feb 29
passes; Gregorian leap rule). Bare `1e-3` still refuses: it
is not psu until declared so. `checkCalendarAlignment`
witnesses calendar grain only — step unit and epoch may
still differ, now printed on the definition.

### GeoJSON adapter/extractor: defaults and dropped data

At base the Python extractor defaulted a missing
`elevationUnit` to `"m"`, invented feature ids
(`feature-0`), accepted empty collections as vacuous success,
ignored junk coordinate elements and unknown geometry types,
dropped position z (with only a datum present, the receipt
carried no trace of it), crashed on bool/NaN elevation and
NaN coordinates, and parsed files with last-wins duplicate
keys and binary-float spellings. The Lean adapter ignored an
empty featureId, a legacy CRS name without its flag, and a
non-canonical bridge pin. Now: no defaults (elevation needs
elevation + elevationUnit + verticalDatum; orphan unit/datum
refuses), declared nonempty unique feature ids, declared
geometry subset with structural coordinate validation
(Polygon rings closed, LineStrings ≥ 2 positions, junk
refused), z/depth/bbox refused printed because schema v1
cannot carry them (depth is not elevation; RFC 7946 z is
ellipsoid metres, a different frame), failures instead of
crashes, and file parsing with Decimal spellings, duplicate
-key refusal, and NaN/Infinity refusal. Legacy `crs` remains
refused even with a bridge pin: a pin names a transform, it
does not perform one.

### Geo / geo-shift

Cross-datum `steward-geo-v1` conversion was already refused
and stays refused; a datum shift still requires the full
declared socket. Whitespace-only declarer/applicability
(`"  "`) named nobody and passed; it refuses now in
`Geo.DatumShiftSocket.complete` and the Python builder.
Python geo receipts now refuse elevation units outside the
declared subset at build time, and DMS helpers refuse float/
bool degrees and minutes (a float degree was silently exact-
converted before).

### Python bridge shape discipline

Pin validation used `re.match` with `$`, so a pin with a
trailing newline validated; it is a full match now.
`exact_str` accepted Fraction's lenient grammar (whitespace,
underscores, `1e-3`); exact spellings only, Decimal admitted
as exact. `serialize_jsonl` emitted `NaN` and bools as JSON;
float/bool/non-string-key values refuse in serialization and
in `compute_node_hash`. `verify_receipts([])` was a vacuous
pass and a missing binary crashed; both are exit 2 printed.
An empty or blank-line-only batch is exit 2 in the Lean gate
too (`Stats.exitCode`), never PASS with zero evaluated.

## Printed limits (not fixed, by design or Phase 2)

- Pins are canonical spellings naming pinned bytes; the gate
  does not fetch or verify pin contents. `pointCount`,
  feature identity, and foreign GeoJSON members / extra CF
  attributes are asserted under the source pin, not
  recounted from data the receipt does not carry.
- Bare `MSL` is accepted as a declared datum label; its
  station/epoch ambiguity is named in `Steward.Geo`, not
  resolved by the gate. Same-datum geo receipts carry a
  `datumTransformPin` the gate checks only for canonical
  spelling.
- Exact magnitudes admit several exact spellings (`95`,
  `95/1`, `190/2`) compared by cross-multiplication;
  canonical spelling is required of pins, not magnitudes.
- `RawFeature` defaults are caller declarations: omitting
  `hasLegacyCrs` declares its absence, and the Lean adapter
  cannot see source bytes the caller did not declare.
- Batch streaming bounds (line length, chain-state memory,
  duplicate detection across restarts) remain equipment-list
  items; a single line is judged whole.
- Pipeline v2 (timestamped samples, windowAggregate sample
  sets, multi-parent joins, signed receipts) is Phase 2,
  unbuilt; v1 refusals stay printed until it lands.

## Verification

- `lake build Steward steward-receipt` clean (75/75).
- `lake env lean Audit.lean`: 348 theorems, no sorryAx;
  standard axioms only (propext / Classical.choice /
  Quot.sound where the proof route uses them).
- Python: 36 tests OK with `STEWARD_RECEIPT_BIN` set
  (integration exit 0/1/2 against the real binary).
- No axiom, sorry, native_decide, bundled essence/
  terminology/clinical tables, or float-as-truth introduced.
