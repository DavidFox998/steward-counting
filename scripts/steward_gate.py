#!/usr/bin/env python3
"""steward_gate.py — zero-dependency Python bridge for Steward.

Emits strict JSONL receipts (steward-measure-v1, steward-time-v1,
steward-geo-v1, steward-geo-shift-v1, steward-geojson-v1,
 steward-cf-v1,
steward-cf-time-v1, steward-pipeline-v1 hash chains) and validates
them through `steward-receipt validate-batch -` with deterministic
exit codes: 0 pass, 1 semantic failure, 2 schema/parse error.

Discipline, same as the Lean side:
- magnitudes are exact rational strings ("95/1"); floats are
  rejected at entry — pass int, str, or Fraction. GeoJSON
  coordinates arrive as JSON numbers; the extractor converts
  them through their decimal spelling (Fraction(str(v))), never
  through binary float arithmetic, and says so.
- pins are canonical sha256:<64 lowercase hex>.
- claimLabel is locked to "Measured": runtime validation is
  never Proved.
- failures are printed/collected beside passes, never dropped:
  extractors return failures explicitly.

Standard library only. Apache-2.0.
"""
from __future__ import annotations

from datetime import datetime, timezone
from fractions import Fraction
import hashlib
import json
from pathlib import Path
import re
import subprocess
import sys
from typing import Iterable, Union

ExactInput = Union[int, str, Fraction]
SHA256_RE = re.compile(r"^sha256:[0-9a-f]{64}$")

ALLOWED_TIMESCALES = {
    "TAI", "UTC", "GPS", "MJD", "ISO8601_CALENDAR", "CF_MODEL"}
ALLOWED_DURATION_GRAINS = {
    "si_second", "calendar_civil", "synthetic_360_day",
    "synthetic_365_noleap", "synthetic_366_all_leap"}
ALLOWED_VERTICAL_DATUMS = {
    "NAVD88", "NGVD29", "MLLW", "MSL", "MHHW", "WGS84_ELLIPSOID"}
ALLOWED_HORIZONTAL_CRS = {
    "EPSG:4326", "EPSG:4269", "EPSG:4267", "EPSG:4258",
    "WGS84", "NAD83", "NAD27", "ETRS89"}
ELEVATION_FACTORS = {
    "m": Fraction(1),
    "[ft_i]": Fraction(381, 1250),
    "[ft_us]": Fraction(1200, 3937),
}
# Mirror of Steward.Adapter.CF.udunitsTable. The Lean batch gate
# re-checks every mapping; drift here fails validation, printed.
CF_UDUNITS_TABLE = {
    "m": ("m", "physical", "linear"),
    "m s-1": ("m/s", "physical", "linear"),
    "m/s": ("m/s", "physical", "linear"),
    "m s-2": ("m/s2", "physical", "linear"),
    "Pa": ("Pa", "physical", "linear"),
    "hPa": ("hPa", "physical", "linear"),
    "kg m-3": ("kg/m3", "physical", "linear"),
    "W m-2": ("W/m2", "physical", "linear"),
    "degrees_north": ("deg", "physical", "linear"),
    "degrees_east": ("deg", "physical", "linear"),
    "degree_Celsius": ("Cel", "physical", "affine"),
    "degC": ("Cel", "physical", "affine"),
    "K": ("K", "physical", "linear"),
    "psu": ("{psu}", "salinity", "linear"),
}
CF_CALENDARS = {
    "standard", "gregorian", "proleptic_gregorian",
    "365_day", "noleap", "360_day", "366_day", "all_leap",
}


def exact_str(val: ExactInput) -> str:
    """int/str/Fraction -> 'num/den'. Floats are forbidden."""
    if isinstance(val, (float, bool)):
        raise TypeError(
            "Floats (and bools) are forbidden in Steward "
            "receipts; pass int, str, or Fraction.")
    f = Fraction(val)
    return f"{f.numerator}/{f.denominator}"


def sha256_pin(path: Union[str, Path]) -> str:
    digest = hashlib.sha256(Path(path).read_bytes()).hexdigest()
    return f"sha256:{digest}"


def validate_pin_format(pin: str) -> str:
    if not SHA256_RE.match(pin):
        raise ValueError(
            f"Invalid pin format (sha256:<64 lowercase hex>): {pin!r}")
    return pin


def make_measure_receipt(*, source_pin, spec_version, grain,
                         in_mag, in_unit, out_mag, out_unit):
    return {
        "schema": "steward-measure-v1",
        "claimLabel": "Measured",
        "sourcePin": validate_pin_format(source_pin),
        "specVersion": spec_version,
        "grain": grain,
        "input": {"magnitude": exact_str(in_mag), "unit": in_unit},
        "output": {"magnitude": exact_str(out_mag), "unit": out_unit},
    }


def make_time_receipt(*, source_pin, leap_table_pin, timescale,
                      duration_grain, in_timestamp_iso,
                      out_timestamp_iso, delta_seconds):
    if timescale not in ALLOWED_TIMESCALES:
        raise ValueError(f"Unsupported timescale {timescale!r}")
    if duration_grain not in {"si_second", "calendar_civil"}:
        raise ValueError(
            "duration_grain must be 'si_second' or 'calendar_civil'")
    dt_in = datetime.fromisoformat(
        in_timestamp_iso.replace("Z", "+00:00"))
    dt_out = datetime.fromisoformat(
        out_timestamp_iso.replace("Z", "+00:00"))
    if dt_in.tzinfo is None or dt_out.tzinfo is None:
        raise ValueError(
            "ISO-8601 timestamps must carry an explicit offset.")
    fmt = lambda dt: dt.astimezone(timezone.utc).isoformat() \
        .replace("+00:00", "Z")
    return {
        "schema": "steward-time-v1",
        "claimLabel": "Measured",
        "sourcePin": validate_pin_format(source_pin),
        "leapTablePin": validate_pin_format(leap_table_pin),
        "timescale": timescale,
        "grain": duration_grain,
        "input": {"timestamp": fmt(dt_in)},
        "output": {"timestamp": fmt(dt_out)},
        "deltaSeconds": exact_str(delta_seconds),
    }


def make_geo_elevation_receipt(*, source_pin, datum_transform_pin,
                               horizontal_crs, lat_deg, lon_deg,
                               in_elev, in_unit, in_vertical_datum,
                               out_elev, out_unit, out_vertical_datum):
    if horizontal_crs not in ALLOWED_HORIZONTAL_CRS:
        raise ValueError(f"Unsupported horizontal CRS {horizontal_crs!r}")
    for d in (in_vertical_datum, out_vertical_datum):
        if d not in ALLOWED_VERTICAL_DATUMS:
            raise ValueError(f"Undeclared vertical datum {d!r}")
    return {
        "schema": "steward-geo-v1",
        "claimLabel": "Measured",
        "sourcePin": validate_pin_format(source_pin),
        "datumTransformPin": validate_pin_format(datum_transform_pin),
        "horizontalCrs": horizontal_crs,
        "coordinates": {
            "latDeg": exact_str(lat_deg),
            "lonDeg": exact_str(lon_deg),
        },
        "input": {"magnitude": exact_str(in_elev), "unit": in_unit,
                  "verticalDatum": in_vertical_datum},
        "output": {"magnitude": exact_str(out_elev), "unit": out_unit,
                   "verticalDatum": out_vertical_datum},
    }


def make_geo_shift_receipt(*, source_pin, transform_pin, declarer,
                           applicability, offset_meters,
                           in_elev, in_unit, in_vertical_datum,
                           out_elev, out_unit, out_vertical_datum):
    """steward-geo-shift-v1: datum shift through a declared
    socket. Declarer and applicability are mandatory; a pin
    alone does not name who trusted which transform where."""
    if not declarer or not applicability:
        raise ValueError(
            "datum shift socket requires declarer and applicability")
    if in_vertical_datum == out_vertical_datum:
        raise ValueError("datum shift within one datum is not a shift")
    for d in (in_vertical_datum, out_vertical_datum):
        if d not in ALLOWED_VERTICAL_DATUMS:
            raise ValueError(f"Undeclared vertical datum {d!r}")
    for u in (in_unit, out_unit):
        if u not in ELEVATION_FACTORS:
            raise ValueError(f"Undeclared elevation unit {u!r}")
    return {
        "schema": "steward-geo-shift-v1",
        "claimLabel": "Measured",
        "sourcePin": validate_pin_format(source_pin),
        "transformPin": validate_pin_format(transform_pin),
        "declarer": declarer,
        "applicability": applicability,
        "offsetMeters": exact_str(offset_meters),
        "input": {"magnitude": exact_str(in_elev), "unit": in_unit,
                  "verticalDatum": in_vertical_datum},
        "output": {"magnitude": exact_str(out_elev), "unit": out_unit,
                   "verticalDatum": out_vertical_datum},
    }


def dms_to_decimal(degrees, minutes, seconds, hemisphere):
    """Exact DMS -> decimal degrees (Fraction). Hemisphere in
    N/S/E/W; minutes and seconds must be < 60."""
    if hemisphere not in {"N", "S", "E", "W"}:
        raise ValueError(f"hemisphere must be N/S/E/W: {hemisphere!r}")
    if isinstance(seconds, (float, bool)):
        raise TypeError("floats forbidden; pass int, str, or Fraction")
    sec = Fraction(seconds)
    if not (0 <= minutes < 60) or not (0 <= sec < 60):
        raise ValueError("DMS minutes and seconds must be < 60")
    limit = 90 if hemisphere in {"N", "S"} else 180
    if not (0 <= degrees <= limit):
        raise ValueError(f"DMS degrees out of range for {hemisphere}")
    magnitude = Fraction(degrees) + Fraction(minutes, 60) + sec / 3600
    return -magnitude if hemisphere in {"S", "W"} else magnitude


def decimal_to_dms(value, hemisphere):
    """Exact decimal degrees -> (degrees, minutes, seconds).
    Sign must agree with the declared hemisphere."""
    if hemisphere not in {"N", "S", "E", "W"}:
        raise ValueError(f"hemisphere must be N/S/E/W: {hemisphere!r}")
    if isinstance(value, (float, bool)):
        raise TypeError("floats forbidden; pass int, str, or Fraction")
    x = Fraction(value)
    if (hemisphere in {"S", "W"} and x > 0) or \
            (hemisphere in {"N", "E"} and x < 0):
        raise ValueError("decimal sign disagrees with hemisphere")
    a = abs(x)
    deg = a.numerator // a.denominator
    rem_minutes = (a - deg) * 60
    minutes = rem_minutes.numerator // rem_minutes.denominator
    seconds = (rem_minutes - minutes) * 60
    return deg, minutes, seconds


def wrap_longitude(value):
    """Explicit wrap into [-180, 180). Named operation; the
    gate itself refuses unwrapped longitudes."""
    if isinstance(value, (float, bool)):
        raise TypeError("floats forbidden; pass int, str, or Fraction")
    x = Fraction(value)
    turns = (x + 180) // 360
    return x - 360 * turns


# ------------------------------------------------------------------
# GeoJSON extractor (RFC 7946)
# ------------------------------------------------------------------

def _positions(coords):
    """Yield [lon, lat] / [lon, lat, z] positions from nested
    GeoJSON coordinate arrays."""
    if (isinstance(coords, list) and len(coords) >= 2
            and all(isinstance(c, (int, float))
                    and not isinstance(c, bool) for c in coords[:2])):
        yield coords
    elif isinstance(coords, list):
        for part in coords:
            yield from _positions(part)


def _decimal_fraction(value) -> Fraction:
    """JSON number -> Fraction through its decimal spelling.
    Declared conversion: 12.45 means 1245/100, not the binary
    float nearest to it."""
    if isinstance(value, bool) or not isinstance(value, (int, float)):
        raise ValueError(f"coordinate is not a JSON number: {value!r}")
    return Fraction(str(value))


def extract_geojson_receipts(document, source_pin):
    """Feature / FeatureCollection -> (receipts, failures).

    Legacy `crs` members, unlabelled elevation/z, out-of-bounds
    coordinates and unsupported units land in failures with the
    feature id named; nothing is silently repaired or dropped.
    Elevation properties read: elevation (or depth), elevationUnit
    (default "m"), verticalDatum (mandatory with elevation/z).
    """
    validate_pin_format(source_pin)
    if document.get("type") == "FeatureCollection":
        features = document.get("features", [])
    elif document.get("type") == "Feature":
        features = [document]
    else:
        return [], [f"not a GeoJSON Feature/FeatureCollection: "
                    f"{document.get('type')!r}"]
    receipts, failures = [], []
    if "crs" in document:
        failures.append(
            "legacy pre-RFC-7946 'crs' member at collection level "
            "refused; transform to WGS84 first")
        return [], failures
    for i, feat in enumerate(features):
        fid = str(feat.get("id", f"feature-{i}"))
        props = feat.get("properties") or {}
        geom = feat.get("geometry") or {}
        if "crs" in feat or "crs" in geom:
            failures.append(
                f"{fid}: legacy 'crs' member refused; a pin names "
                "a transform, it does not perform one")
            continue
        positions = list(_positions(geom.get("coordinates", [])))
        if not positions:
            failures.append(f"{fid}: zero coordinate positions")
            continue
        bad = None
        has_z = False
        for lon, lat, *rest in positions:
            lo, la = _decimal_fraction(lon), _decimal_fraction(lat)
            if not (-180 <= lo <= 180 and -90 <= la <= 90):
                bad = f"{fid}: coordinate [{lon}, {lat}] out of bounds"
                break
            if rest:
                has_z = True
        if bad:
            failures.append(bad)
            continue
        elevation = None
        raw_elev = props.get("elevation", props.get("depth"))
        datum = props.get("verticalDatum")
        if raw_elev is not None or has_z:
            if datum is None:
                failures.append(
                    f"{fid}: elevation/z without verticalDatum lock")
                continue
            if datum not in ALLOWED_VERTICAL_DATUMS:
                failures.append(f"{fid}: unknown verticalDatum {datum!r}")
                continue
        if raw_elev is not None:
            unit = props.get("elevationUnit", "m")
            if unit not in ELEVATION_FACTORS:
                failures.append(
                    f"{fid}: elevation unit {unit!r} outside "
                    "declared subset (m, [ft_i], [ft_us])")
                continue
            mag = _decimal_fraction(raw_elev)
            elevation = {
                "magnitude": exact_str(mag),
                "unit": unit,
                "verticalDatum": datum,
                "meters": exact_str(mag * ELEVATION_FACTORS[unit]),
            }
        receipts.append({
            "schema": "steward-geojson-v1",
            "claimLabel": "Measured",
            "featureId": fid,
            "sourcePin": source_pin,
            "horizontalCrs": "EPSG:4326",
            "pointCount": len(positions),
            "elevation": elevation,
        })
    return receipts, failures


def extract_geojson_file(path):
    """Pin is the SHA-256 of the exact file bytes counted."""
    path = Path(path)
    document = json.loads(path.read_text(encoding="utf-8"))
    return extract_geojson_receipts(document, sha256_pin(path))


# ------------------------------------------------------------------
# CF metadata extractor
# ------------------------------------------------------------------

def extract_cf_receipts(metadata, source_pin):
    """CF variable headers -> (receipts, failures).

    metadata: {varName: {"units": ..., "calendar": ...}} as a
    Python loader (xarray/netCDF4) would dump them. Time axes
    ("<unit> since <epoch>") validate calendar grain and epoch
    shape; other variables map through the declared UDUNITS
    table. Unmapped/ambiguous units fail printed. Bare "1e-3"
    is not salinity until declared so.
    """
    validate_pin_format(source_pin)
    receipts, failures = [], []
    for var, attrs in metadata.items():
        units = (attrs or {}).get("units", "")
        if " since " in units:
            calendar = (attrs or {}).get("calendar", "")
            unit_part, _, epoch = units.partition(" since ")
            if calendar.strip().lower() not in CF_CALENDARS:
                failures.append(
                    f"{var}: unknown CF calendar {calendar!r}")
                continue
            if unit_part.strip().lower() not in {
                    "seconds", "second", "sec", "s", "minutes",
                    "minute", "min", "hours", "hour", "hr", "h",
                    "days", "day", "d"}:
                failures.append(
                    f"{var}: unsupported CF time unit {unit_part!r}")
                continue
            if not re.match(r"^\d{4}-\d{2}-\d{2}", epoch.strip()):
                failures.append(
                    f"{var}: epoch {epoch!r} lacks ISO date prefix")
                continue
            step = {"seconds": "s", "second": "s", "sec": "s",
                    "s": "s", "minutes": "min", "minute": "min",
                    "min": "min", "hours": "h", "hour": "h",
                    "hr": "h", "h": "h", "days": "d", "day": "d",
                    "d": "d"}[unit_part.strip().lower()]
            grain = {
                "standard": "real_world_gregorian",
                "gregorian": "real_world_gregorian",
                "proleptic_gregorian": "real_world_gregorian",
                "365_day": "synthetic_365_noleap",
                "noleap": "synthetic_365_noleap",
                "360_day": "synthetic_360_day",
                "366_day": "synthetic_366_all_leap",
                "all_leap": "synthetic_366_all_leap",
            }[calendar.strip().lower()]
            receipts.append({
                "schema": "steward-cf-time-v1",
                "claimLabel": "Measured",
                "varName": var,
                "sourcePin": source_pin,
                "units": units,
                "calendar": calendar,
                "stepUnit": step,
                "epoch": epoch.strip(),
                "calendarGrain": grain,
            })
            continue
        mapping = CF_UDUNITS_TABLE.get(units.strip())
        if mapping is None:
            failures.append(
                f"{var}: UDUNITS {units!r} outside declared "
                "CF->UCUM subset; refused, not guessed")
            continue
        code, grain, kind = mapping
        receipts.append({
            "schema": "steward-cf-v1",
            "claimLabel": "Measured",
            "varName": var,
            "sourcePin": source_pin,
            "udunitsRaw": units.strip(),
            "ucumCode": code,
            "grain": grain,
            "scaleKind": kind,
        })
    return receipts, failures



# ------------------------------------------------------------------
# Pipeline chains (steward-pipeline-v1)
# ------------------------------------------------------------------

ALLOWED_STEP_OPS = {
    "ingest", "unitConvert", "datumShift", "timescaleShift",
    "windowAggregate"}
CONTEXT_LOCK_KEYS = {
    "timescale", "durationGrain", "leapTablePin",
    "horizontalCrs", "verticalDatum", "datumPin", "ucumCode",
    "unitGrain"}


def _timescale_grain_ok(timescale, duration_grain):
    if timescale == "ISO8601_CALENDAR":
        return duration_grain == "calendar_civil"
    if timescale == "CF_MODEL":
        return duration_grain.startswith("synthetic_")
    return duration_grain == "si_second"


def make_context_lock(*, timescale, duration_grain,
                      leap_table_pin, horizontal_crs,
                      vertical_datum, datum_pin, ucum_code,
                      unit_grain):
    """Construct an indivisible ContextLock matching
    Steward.Pipeline.ContextLock. The Lean gate re-checks
    every field, including that unit_grain is the grain the
    UCUM code actually carries ({beats}/min is beats)."""
    if timescale not in ALLOWED_TIMESCALES:
        raise ValueError(f"Unsupported timescale: {timescale!r}")
    if duration_grain not in ALLOWED_DURATION_GRAINS:
        raise ValueError(
            f"Unsupported duration grain: {duration_grain!r}")
    if not _timescale_grain_ok(timescale, duration_grain):
        raise ValueError(
            f"Timescale {timescale!r} cannot carry duration "
            f"grain {duration_grain!r}: calendar and synthetic "
            "durations are not SI seconds")
    if horizontal_crs not in ALLOWED_HORIZONTAL_CRS:
        raise ValueError(
            f"Unsupported horizontal CRS: {horizontal_crs!r}")
    if vertical_datum not in ALLOWED_VERTICAL_DATUMS:
        raise ValueError(
            f"Unsupported vertical datum: {vertical_datum!r}")
    if not ucum_code or not unit_grain:
        raise ValueError("ucum_code and unit_grain must be declared")
    return {
        "timescale": timescale,
        "durationGrain": duration_grain,
        "leapTablePin": validate_pin_format(leap_table_pin),
        "horizontalCrs": horizontal_crs,
        "verticalDatum": vertical_datum,
        "datumPin": validate_pin_format(datum_pin),
        "ucumCode": ucum_code,
        "unitGrain": unit_grain,
    }


def _validate_context_lock(lock):
    if not isinstance(lock, dict) or set(lock) != CONTEXT_LOCK_KEYS:
        raise ValueError(
            "ContextLock must have exactly the eight lock fields")
    return make_context_lock(
        timescale=lock["timescale"],
        duration_grain=lock["durationGrain"],
        leap_table_pin=lock["leapTablePin"],
        horizontal_crs=lock["horizontalCrs"],
        vertical_datum=lock["verticalDatum"],
        datum_pin=lock["datumPin"],
        ucum_code=lock["ucumCode"],
        unit_grain=lock["unitGrain"])


def compute_node_hash(unsigned_node):
    """Canonical sha256 pin over key-sorted compact JSON of
    the node without receiptHash. The Lean gate recomputes
    this byte-identically (Steward.ReceiptJson.canonicalEncode
    + Steward.Sha256); a mismatch is exit 2."""
    if "receiptHash" in unsigned_node:
        raise ValueError("hash the unsigned node, without receiptHash")
    canonical = json.dumps(
        unsigned_node, separators=(",", ":"), sort_keys=True)
    digest = hashlib.sha256(canonical.encode("utf-8")).hexdigest()
    return f"sha256:{digest}"


def build_pipeline_chain(*, initial_node_id, source_pin,
                         initial_mag, initial_lock, steps):
    """Construct an append-only, content-addressed
    steward-pipeline-v1 chain: ingest node anchored to
    source_pin, then one node per step, each parented to the
    previous receiptHash.

    Each step dict: node_id, op_kind (unitConvert |
    datumShift | timescaleShift), parameter (exact multiplier
    for unitConvert — the Lean gate checks it against the
    derived UCUM factor; exact offset for datumShift; must be
    zero for timescaleShift in v1), bridge_pin (defaults to
    source_pin; datumShift requires the output datumPin,
    timescaleShift the output leapTablePin), output_lock
    (full target ContextLock).

    windowAggregate is refused here as in the Lean gate:
    schema v1 carries no sample set to verify a fold against.
    Floats and bools are forbidden everywhere.
    """
    validate_pin_format(source_pin)
    if not initial_node_id:
        raise ValueError("initial_node_id must be declared")
    curr_mag = Fraction(exact_str(initial_mag))
    curr_lock = _validate_context_lock(initial_lock)
    seen_ids = {initial_node_id}

    def node(node_id, parents, kind, parameter, bridge_pin,
             in_mag, in_lock, out_mag, out_lock):
        unsigned = {
            "schema": "steward-pipeline-v1",
            "nodeId": node_id,
            "parentHashes": parents,
            "claimLabel": "Measured",
            "op": {"kind": kind,
                   "parameter": exact_str(parameter),
                   "bridgePin": validate_pin_format(bridge_pin)},
            "input": {"magnitude": exact_str(in_mag),
                      "lock": in_lock},
            "output": {"magnitude": exact_str(out_mag),
                       "lock": out_lock},
        }
        return {**unsigned,
                "receiptHash": compute_node_hash(unsigned)}

    ingest = node(initial_node_id, [source_pin], "ingest", 1,
                  source_pin, curr_mag, curr_lock,
                  curr_mag, curr_lock)
    chain = [ingest]
    prev_hash = ingest["receiptHash"]
    for step in steps:
        op_kind = step["op_kind"]
        node_id = step["node_id"]
        if op_kind not in ALLOWED_STEP_OPS or op_kind == "ingest":
            raise ValueError(f"Invalid step op_kind: {op_kind!r}")
        if op_kind == "windowAggregate":
            raise ValueError(
                "windowAggregate refused in steward-pipeline-v1: "
                "v1 carries no sample set to verify the fold "
                "against; use Steward.Pipeline.windowFoldSum "
                "in Lean until schema v2 carries samples")
        if not node_id or node_id in seen_ids:
            raise ValueError(f"Duplicate/empty node_id: {node_id!r}")
        seen_ids.add(node_id)
        parameter = Fraction(exact_str(step["parameter"]))
        bridge_pin = step.get("bridge_pin", source_pin)
        next_lock = _validate_context_lock(step["output_lock"])
        if op_kind == "unitConvert":
            if parameter == 0:
                raise ValueError(
                    "unitConvert scale factor cannot be zero")
            next_mag = curr_mag * parameter
        elif op_kind == "datumShift":
            next_mag = curr_mag + parameter
        else:  # timescaleShift
            if parameter != 0:
                raise ValueError(
                    "Nonzero timescaleShift refused in "
                    "steward-pipeline-v1: v1 carries no "
                    "timestamp to shift; schema v2 carries "
                    "timestamps")
            next_mag = curr_mag
        built = node(node_id, [prev_hash], op_kind, parameter,
                     bridge_pin, curr_mag, curr_lock,
                     next_mag, next_lock)
        chain.append(built)
        prev_hash = built["receiptHash"]
        curr_mag, curr_lock = next_mag, next_lock
    return chain


def serialize_jsonl(receipts: Iterable[dict]) -> str:
    return "\n".join(
        json.dumps(r, separators=(",", ":"), sort_keys=True)
        for r in receipts)


def verify_receipts(receipts,
                    bin_path="./.lake/build/bin/steward-receipt"):
    """Stream receipts to `steward-receipt validate-batch -`."""
    payload = serialize_jsonl(receipts)
    proc = subprocess.run(
        [bin_path, "validate-batch", "-"],
        input=payload + ("\n" if payload else ""),
        text=True, capture_output=True, check=False)
    return {
        "passed": proc.returncode == 0,
        "exit_code": proc.returncode,
        "stdout": proc.stdout.strip(),
        "stderr": proc.stderr.strip(),
    }


if __name__ == "__main__":
    dummy = "sha256:" + "a" * 64
    sample = [
        make_measure_receipt(
            source_pin=dummy, spec_version="UCUM-2.3-subset",
            grain="physical", in_mag=95, in_unit="mg/dL",
            out_mag="19/20", out_unit="g/L"),
    ]
    geojson_receipts, geojson_failures = extract_geojson_receipts({
        "type": "Feature", "id": "gauge-westport-01",
        "geometry": {"type": "Point",
                     "coordinates": [-124.1052, 46.9047]},
        "properties": {"elevation": 12.45,
                       "elevationUnit": "[ft_i]",
                       "verticalDatum": "MLLW"},
    }, dummy)
    cf_receipts, cf_failures = extract_cf_receipts({
        "sea_water_salinity": {"units": "psu"},
        "z_coord": {"units": "sigma"},
    }, dummy)
    lock_ft = make_context_lock(
        timescale="UTC", duration_grain="si_second",
        leap_table_pin="sha256:" + "b" * 64,
        horizontal_crs="NAD83", vertical_datum="MLLW",
        datum_pin="sha256:" + "c" * 64,
        ucum_code="[ft_i]", unit_grain="physical")
    lock_m = {**lock_ft, "ucumCode": "m"}
    vdatum_pin = "sha256:" + "d" * 64
    lock_navd88 = {**lock_m, "verticalDatum": "NAVD88",
                   "datumPin": vdatum_pin}
    chain = build_pipeline_chain(
        initial_node_id="westport-gauge-ingest",
        source_pin=dummy, initial_mag="1245/100",
        initial_lock=lock_ft,
        steps=[
            {"node_id": "step-1-intl-foot-to-meter",
             "op_kind": "unitConvert", "parameter": "381/1250",
             "output_lock": lock_m},
            {"node_id": "step-2-mllw-to-navd88",
             "op_kind": "datumShift",
             "parameter": "-118262/100000",
             "bridge_pin": vdatum_pin,
             "output_lock": lock_navd88},
        ])
    print(serialize_jsonl(
        sample + geojson_receipts + cf_receipts + chain))
    for failure in geojson_failures + cf_failures:
        print(f"# failure: {failure}", file=sys.stderr)
