#!/usr/bin/env python3
"""steward_gate.py — zero-dependency Python bridge for Steward.

Emits strict JSONL receipts (steward-measure-v1, steward-time-v1,
steward-geo-v1, steward-geo-shift-v1, steward-geojson-v1,
 steward-cf-v1,
steward-cf-time-v1, steward-pipeline-v1/v2 hash chains) and validates
them through `steward-receipt validate-batch -` with deterministic
exit codes: 0 pass, 1 semantic failure, 2 schema/parse error.

Discipline, same as the Lean side:
- magnitudes are exact rational strings ("95/1"); floats and
  bools are rejected at entry — pass int, exact str, Fraction,
  or Decimal. GeoJSON files are parsed with Decimal so the
  source decimal spelling is the value counted; a float already
  in memory converts through its shortest decimal spelling
  (Fraction(str(v))), never binary float arithmetic, and the
  source pin binds the exact bytes either way.
- pins are canonical sha256:<64 lowercase hex> (full match;
  a trailing newline is not a pin).
- claimLabel is locked to "Measured": runtime validation is
  never Proved.
- failures are printed/collected beside passes, never dropped:
  extractors return failures explicitly, refuse what schema v1
  cannot carry (GeoJSON z/depth/bbox, empty collections), and
  never invent defaults (no default elevation unit, feature id,
  calendar, or timescale grain). The caller must surface the
  failures list; verify_receipts alone does not know about it.
  Batch/adapter honesty audit: Steward/docs/
  BATCH-ADAPTER-HONESTY-2026-12-22.md.

Standard library only. Apache-2.0.
"""
from __future__ import annotations

from datetime import datetime
from decimal import Decimal
import math
from fractions import Fraction
import hashlib
import json
from pathlib import Path
import re
import subprocess
import sys
from typing import Iterable, Union

ExactInput = Union[int, str, Fraction, Decimal]
SHA256_RE = re.compile(r"sha256:[0-9a-f]{64}")
# Exact magnitude spellings accepted at entry: integer, fraction,
# or finite decimal. No whitespace, underscores, scientific
# notation, nan/inf: spelling is declared, never repaired.
EXACT_STR_RE = re.compile(
    r"-?(?:\d+/\d+|\d+\.\d+|\d+)")
MEASURE_SPEC_VERSION = "UCUM-2.3-subset"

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
    """int/exact-str/Fraction/Decimal -> 'num/den'.

    Floats and bools are forbidden: a float magnitude has
    already lost its decimal spelling, and True is not 1.
    Strings must be an exact spelling (integer, a/b, or finite
    decimal); Fraction's lenient grammar (whitespace,
    underscores, 1e-3) is not accepted silently.
    """
    if isinstance(val, (float, bool)):
        raise TypeError(
            "Floats (and bools) are forbidden in Steward "
            "receipts; pass int, str, Fraction, or Decimal.")
    if isinstance(val, str):
        if not EXACT_STR_RE.fullmatch(val):
            raise ValueError(
                f"magnitude string is not an exact spelling: {val!r}")
        f = Fraction(val)
    elif isinstance(val, Decimal):
        if not val.is_finite():
            raise ValueError(f"non-finite Decimal magnitude: {val!r}")
        f = Fraction(val)
    elif isinstance(val, (int, Fraction)):
        f = Fraction(val)
    else:
        raise TypeError(
            f"magnitude must be int, str, Fraction, or Decimal: "
            f"{type(val).__name__}")
    return f"{f.numerator}/{f.denominator}"


def _require_declared(name, value):
    if not isinstance(value, str) or not value.strip():
        raise ValueError(f"{name} must be a declared nonempty string")
    return value


def sha256_pin(path: Union[str, Path]) -> str:
    digest = hashlib.sha256(Path(path).read_bytes()).hexdigest()
    return f"sha256:{digest}"


def validate_pin_format(pin: str) -> str:
    if not isinstance(pin, str) or not SHA256_RE.fullmatch(pin):
        raise ValueError(
            f"Invalid pin format (sha256:<64 lowercase hex>): {pin!r}")
    return pin


def make_measure_receipt(*, source_pin, spec_version, grain,
                         in_mag, in_unit, out_mag, out_unit):
    # The gate implements exactly one declared subset; a receipt
    # claiming another spec version would be mislabelled, so the
    # builder refuses it here and the Lean gate refuses it there.
    if spec_version != MEASURE_SPEC_VERSION:
        raise ValueError(
            f"spec_version must be {MEASURE_SPEC_VERSION!r}, "
            f"not {spec_version!r}")
    _require_declared("grain", grain)
    _require_declared("in_unit", in_unit)
    _require_declared("out_unit", out_unit)
    return {
        "schema": "steward-measure-v1",
        "claimLabel": "Measured",
        "sourcePin": validate_pin_format(source_pin),
        "specVersion": spec_version,
        "grain": grain,
        "input": {"magnitude": exact_str(in_mag), "unit": in_unit},
        "output": {"magnitude": exact_str(out_mag), "unit": out_unit},
    }


# steward-time-v1 carries ISO timestamps, so its timescale set is
# narrower than a Pipeline ContextLock: MJD is an epoch/day count
# whose underlying scale is undeclared, and CF_MODEL synthetic
# calendars belong to steward-cf-time-v1, not to ISO timestamps.
TIME_V1_GRAINS = {
    "TAI": "si_second",
    "UTC": "si_second",
    "GPS": "si_second",
    "ISO8601_CALENDAR": "calendar_civil",
}
# Strict ISO timestamp: YYYY-MM-DDTHH:MM:SS[.fraction](Z|+HH:MM|-HH:MM).
# Fractional seconds at most microsecond precision here (the Lean
# gate admits any exact fraction); leap second :60 is refused —
# no leap table is bundled to verify it against.
ISO_TIMESTAMP_RE = re.compile(
    r"(\d{4})-(\d{2})-(\d{2})T(\d{2}):(\d{2}):(\d{2})"
    r"(?:\.(\d{1,6}))?(Z|[+-]\d{2}:\d{2})")


def _parse_iso_timestamp(value):
    """Strict ISO timestamp -> aware datetime, or ValueError.

    The spelling is preserved by callers: an offset is a declared
    frame, never silently normalised to UTC.
    """
    if not isinstance(value, str):
        raise ValueError(f"timestamp must be a string: {value!r}")
    m = ISO_TIMESTAMP_RE.fullmatch(value)
    if not m:
        raise ValueError(
            "timestamp must be YYYY-MM-DDTHH:MM:SS[.fraction] "
            f"with explicit Z or +/-HH:MM offset: {value!r}")
    year, month, day, hour, minute, second = (
        int(m.group(i)) for i in range(1, 7))
    if second > 59:
        raise ValueError(
            "leap second :60 refused in steward-time-v1: no leap "
            "table is bundled to verify it")
    offset = m.group(8)
    if offset != "Z":
        off_h, off_m = int(offset[1:3]), int(offset[4:6])
        if off_h > 23 or off_m > 59:
            raise ValueError(f"timestamp offset out of range: {value!r}")
    # datetime validates the Gregorian date/time ranges exactly.
    return datetime.fromisoformat(value.replace("Z", "+00:00"))


def make_time_receipt(*, source_pin, leap_table_pin, timescale,
                      duration_grain, in_timestamp_iso,
                      out_timestamp_iso, delta_seconds):
    if timescale not in TIME_V1_GRAINS:
        raise ValueError(
            f"timescale {timescale!r} not carried by "
            "steward-time-v1 (TAI/UTC/GPS/ISO8601_CALENDAR; MJD "
            "underlying scale undeclared, CF_MODEL belongs to "
            "steward-cf-time-v1)")
    if TIME_V1_GRAINS[timescale] != duration_grain:
        raise ValueError(
            f"timescale {timescale!r} carries grain "
            f"{TIME_V1_GRAINS[timescale]!r}, not {duration_grain!r}: "
            "calendar durations are not SI seconds")
    dt_in = _parse_iso_timestamp(in_timestamp_iso)
    dt_out = _parse_iso_timestamp(out_timestamp_iso)
    # Civil elapsed seconds between the declared readings. For
    # UTC across a leap-second insertion the SI elapsed differs;
    # the leap table is pinned, not bundled, so that correction
    # is a declared socket limit, printed in the honesty doc —
    # the gate verifies this civil delta exactly, nothing more.
    elapsed = dt_out - dt_in
    civil = Fraction(elapsed.days * 86400 + elapsed.seconds) + \
        Fraction(elapsed.microseconds, 1000000)
    if Fraction(exact_str(delta_seconds)) != civil:
        raise ValueError(
            f"delta_seconds {delta_seconds!r} is not the civil "
            f"elapsed {civil} between the timestamps")
    return {
        "schema": "steward-time-v1",
        "claimLabel": "Measured",
        "sourcePin": validate_pin_format(source_pin),
        "leapTablePin": validate_pin_format(leap_table_pin),
        "timescale": timescale,
        "grain": duration_grain,
        "input": {"timestamp": in_timestamp_iso},
        "output": {"timestamp": out_timestamp_iso},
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
    for u in (in_unit, out_unit):
        if u not in ELEVATION_FACTORS:
            raise ValueError(
                f"Undeclared elevation unit {u!r} "
                "(declared subset m, [ft_i], [ft_us])")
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
    _require_declared("declarer", declarer)
    _require_declared("applicability", applicability)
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
    for name, component in (("degrees", degrees),
                            ("minutes", minutes)):
        if isinstance(component, bool) or \
                not isinstance(component, int):
            raise TypeError(
                f"DMS {name} must be an int, not "
                f"{type(component).__name__}: floats/bools are "
                "forbidden at entry")
    sec = Fraction(exact_str(seconds))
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
    x = Fraction(exact_str(value))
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
    x = Fraction(exact_str(value))
    turns = (x + 180) // 360
    return x - 360 * turns


# ------------------------------------------------------------------
# GeoJSON extractor (RFC 7946)
# ------------------------------------------------------------------

# Geometry types schema v1 can count positions for. A
# GeometryCollection carries nested geometries the receipt
# cannot name, so it is refused printed, not flattened silently.
GEOJSON_GEOMETRY_DEPTH = {
    "Point": 0,
    "MultiPoint": 1,
    "LineString": 1,
    "MultiLineString": 2,
    "Polygon": 2,
    "MultiPolygon": 3,
}


def _decimal_fraction(value) -> Fraction:
    """JSON number -> exact Fraction, or ValueError.

    Decimal (from extract_geojson_file) and int are exact as
    spelled. A float already in memory converts through its
    shortest decimal spelling, declared in the module docstring.
    Bool, str, NaN and Infinity are not JSON numbers here.
    """
    if isinstance(value, bool) or \
            not isinstance(value, (int, float, Decimal)):
        raise ValueError(f"coordinate is not a JSON number: {value!r}")
    if isinstance(value, float) and not math.isfinite(value):
        raise ValueError(f"coordinate is not finite: {value!r}")
    if isinstance(value, Decimal) and not value.is_finite():
        raise ValueError(f"coordinate is not finite: {value!r}")
    return Fraction(str(value)) if isinstance(value, float) \
        else Fraction(value)


def _check_position(pos):
    """One position -> (lon, lat) Fractions, or a failure string.

    Schema v1 carries no z: a third element is refused printed
    rather than dropped (RFC 7946 z is metres above the WGS84
    ellipsoid, a different datum frame from any elevation
    property). Extra elements are likewise refused.
    """
    if not isinstance(pos, list) or len(pos) not in (2, 3):
        return f"position is not a [lon, lat] array: {pos!r}"
    if len(pos) == 3:
        return ("position carries a z element, which "
                "steward-geojson-v1 cannot carry; refused, not "
                "dropped (declare an elevation property with "
                "unit and verticalDatum instead)")
    try:
        lon, lat = _decimal_fraction(pos[0]), _decimal_fraction(pos[1])
    except ValueError as exc:
        return str(exc)
    if not (-180 <= lon <= 180 and -90 <= lat <= 90):
        return f"coordinate [{pos[0]}, {pos[1]}] out of bounds"
    return (lon, lat)


def _check_coordinates(geom_type, coords):
    """Validate nested coordinates for a declared geometry type.

    Returns (point_count, failure_or_None). Junk elements,
    empty arrays, unclosed Polygon rings and short LineStrings
    are failures, never skipped.
    """
    depth = GEOJSON_GEOMETRY_DEPTH[geom_type]
    if depth == 0:
        checked = _check_position(coords)
        return (0, checked) if isinstance(checked, str) else (1, None)
    if not isinstance(coords, list) or not coords:
        return 0, f"{geom_type} coordinates must be a nonempty array"
    if geom_type == "LineString" and len(coords) < 2:
        return 0, "LineString carries fewer than two positions"
    total = 0
    for part in coords:
        if depth == 1:
            checked = _check_position(part)
            if isinstance(checked, str):
                return 0, checked
            total += 1
        else:
            # Polygon/MultiLineString parts are rings/lines;
            # MultiPolygon parts are polygons of rings.
            sub_type = "Polygon" if geom_type == "MultiPolygon" \
                else "LineString"
            if geom_type == "Polygon":
                if not isinstance(part, list) or len(part) < 4:
                    return 0, "Polygon ring carries fewer than four positions"
                if part[0] != part[-1]:
                    return 0, "Polygon ring is not closed (first != last position)"
            count, failure = _check_coordinates(sub_type, part)
            if failure:
                return 0, failure
            total += count
    return total, None


def extract_geojson_receipts(document, source_pin):
    """Feature / FeatureCollection -> (receipts, failures).

    Strict extractor, same discipline as the Lean gate: legacy
    `crs` members, missing/duplicate/empty feature ids, unknown
    geometry types, junk coordinates, z elements, depth, bbox,
    unlabelled elevation and unsupported units land in failures
    with the feature named; nothing is silently repaired,
    defaulted, or dropped. Elevation requires all three of
    elevation, elevationUnit (no default "m"), and
    verticalDatum; an orphan unit/datum without elevation is a
    failure, not a dropped lock. Foreign members other than
    crs/bbox are not receipted — the source pin binds the exact
    bytes they came from, printed as a limit in the honesty doc.
    """
    validate_pin_format(source_pin)
    if not isinstance(document, dict):
        return [], [f"not a GeoJSON object: {type(document).__name__}"]
    if document.get("type") == "FeatureCollection":
        features = document.get("features")
        if not isinstance(features, list) or not features:
            return [], ["FeatureCollection carries no features; "
                        "an empty collection is not a vacuous pass"]
    elif document.get("type") == "Feature":
        features = [document]
    else:
        return [], [f"not a GeoJSON Feature/FeatureCollection: "
                    f"{document.get('type')!r}"]
    if "crs" in document:
        return [], ["legacy pre-RFC-7946 'crs' member at collection "
                    "level refused; transform to WGS84 first"]
    if "bbox" in document:
        return [], ["collection 'bbox' is not carried by "
                    "steward-geojson-v1; refused, not dropped"]
    receipts, failures = [], []
    seen_ids = set()
    for i, feat in enumerate(features):
        if not isinstance(feat, dict) or feat.get("type") != "Feature":
            failures.append(f"feature[{i}]: not a GeoJSON Feature object")
            continue
        fid = feat.get("id")
        if not isinstance(fid, str) or not fid.strip():
            failures.append(
                f"feature[{i}]: id must be a declared nonempty "
                "string; no id is invented")
            continue
        if fid in seen_ids:
            failures.append(f"{fid}: duplicate feature id")
            continue
        seen_ids.add(fid)
        props = feat.get("properties")
        if props is None:
            props = {}
        geom = feat.get("geometry")
        if not isinstance(props, dict):
            failures.append(f"{fid}: properties must be an object or null")
            continue
        if not isinstance(geom, dict):
            failures.append(f"{fid}: geometry must be an object")
            continue
        if "crs" in feat or "crs" in geom:
            failures.append(
                f"{fid}: legacy 'crs' member refused; a pin names "
                "a transform, it does not perform one")
            continue
        if "bbox" in feat or "bbox" in geom:
            failures.append(
                f"{fid}: 'bbox' is not carried by "
                "steward-geojson-v1; refused, not dropped")
            continue
        geom_type = geom.get("type")
        if geom_type not in GEOJSON_GEOMETRY_DEPTH:
            failures.append(
                f"{fid}: geometry type {geom_type!r} outside the "
                "declared v1 subset (Point, MultiPoint, "
                "LineString, MultiLineString, Polygon, "
                "MultiPolygon; GeometryCollection refused)")
            continue
        point_count, failure = _check_coordinates(
            geom_type, geom.get("coordinates"))
        if failure:
            failures.append(f"{fid}: {failure}")
            continue
        if "depth" in props:
            failures.append(
                f"{fid}: depth is not elevation; "
                "steward-geojson-v1 carries elevation only, "
                "refused, not sign-flipped or dropped")
            continue
        elevation = None
        if "elevation" in props:
            unit = props.get("elevationUnit")
            datum = props.get("verticalDatum")
            if unit is None or datum is None:
                failures.append(
                    f"{fid}: elevation requires explicit "
                    "elevationUnit and verticalDatum; no unit "
                    "or datum is defaulted")
                continue
            if datum not in ALLOWED_VERTICAL_DATUMS:
                failures.append(f"{fid}: unknown verticalDatum {datum!r}")
                continue
            if unit not in ELEVATION_FACTORS:
                failures.append(
                    f"{fid}: elevation unit {unit!r} outside "
                    "declared subset (m, [ft_i], [ft_us])")
                continue
            try:
                mag = _decimal_fraction(props["elevation"])
            except ValueError as exc:
                failures.append(f"{fid}: elevation {exc}")
                continue
            elevation = {
                "magnitude": exact_str(mag),
                "unit": unit,
                "verticalDatum": datum,
                "meters": exact_str(mag * ELEVATION_FACTORS[unit]),
            }
        elif "elevationUnit" in props or "verticalDatum" in props:
            failures.append(
                f"{fid}: elevationUnit/verticalDatum without an "
                "elevation is an orphan lock; refused, not dropped")
            continue
        receipts.append({
            "schema": "steward-geojson-v1",
            "claimLabel": "Measured",
            "featureId": fid,
            "sourcePin": source_pin,
            "horizontalCrs": "EPSG:4326",
            "pointCount": point_count,
            "elevation": elevation,
        })
    return receipts, failures


def extract_geojson_file(path):
    """Pin is the SHA-256 of the exact file bytes counted.

    Numbers parse as Decimal, so the decimal spelling in the
    file is the value receipted. Duplicate object keys and
    NaN/Infinity constants are failures, never last-wins or
    silently coerced.
    """
    path = Path(path)
    duplicates = []

    def no_duplicates(pairs):
        obj = {}
        for key, value in pairs:
            if key in obj:
                duplicates.append(key)
            obj[key] = value
        return obj

    def no_constants(name):
        raise ValueError(f"non-JSON constant {name} refused")

    try:
        document = json.loads(
            path.read_text(encoding="utf-8"),
            parse_float=Decimal,
            object_pairs_hook=no_duplicates,
            parse_constant=no_constants)
    except (ValueError, UnicodeDecodeError) as exc:
        return [], [f"GeoJSON file does not parse strictly: {exc}"]
    if duplicates:
        return [], [f"duplicate JSON object keys refused: "
                    f"{sorted(set(duplicates))}"]
    return extract_geojson_receipts(document, sha256_pin(path))


# ------------------------------------------------------------------
# CF metadata extractor
# ------------------------------------------------------------------

CF_TIME_UNITS = {
    "seconds": "s", "second": "s", "sec": "s", "s": "s",
    "minutes": "min", "minute": "min", "min": "min",
    "hours": "h", "hour": "h", "hr": "h", "h": "h",
    "days": "d", "day": "d", "d": "d",
}
CF_CALENDAR_GRAINS = {
    "standard": "real_world_gregorian",
    "gregorian": "real_world_gregorian",
    "proleptic_gregorian": "real_world_gregorian",
    "365_day": "synthetic_365_noleap",
    "noleap": "synthetic_365_noleap",
    "360_day": "synthetic_360_day",
    "366_day": "synthetic_366_all_leap",
    "all_leap": "synthetic_366_all_leap",
}
# CF epoch: a calendar date, optionally with a time of day and
# offset. Validity is calendar-aware (360_day February has 30
# days and no month has 31; noleap has no Feb 29; all_leap
# always does) — the same rule the Lean gate applies.
CF_EPOCH_RE = re.compile(
    r"(\d{4})-(\d{2})-(\d{2})"
    r"(?:[T ](\d{2}):(\d{2}):(\d{2})(?:\.\d+)?"
    r"(?:Z|[+-]\d{2}:\d{2})?)?")


def _cf_epoch_valid(epoch, calendar):
    m = CF_EPOCH_RE.fullmatch(epoch) if isinstance(epoch, str) else None
    if not m:
        return False
    year, month, day = (int(m.group(i)) for i in range(1, 4))
    if not 1 <= month <= 12:
        return False
    grain = CF_CALENDAR_GRAINS[calendar]
    if grain == "synthetic_360_day":
        days_in_month = 30
    elif month == 2:
        if grain == "synthetic_365_noleap":
            days_in_month = 28
        elif grain == "synthetic_366_all_leap":
            days_in_month = 29
        else:
            leap = year % 4 == 0 and (year % 100 != 0 or year % 400 == 0)
            days_in_month = 29 if leap else 28
    else:
        days_in_month = [31, 28, 31, 30, 31, 30,
                         31, 31, 30, 31, 30, 31][month - 1]
    if not 1 <= day <= days_in_month:
        return False
    if m.group(4) is not None:
        hour, minute, second = (int(m.group(i)) for i in range(4, 7))
        if hour > 23 or minute > 59 or second > 59:
            return False
    return True


def extract_cf_receipts(metadata, source_pin):
    """CF variable headers -> (receipts, failures).

    metadata: {varName: {"units": ..., "calendar": ...}} as a
    Python loader (xarray/netCDF4) would dump them. Spellings
    are exact: UDUNITS and calendar names are case-sensitive
    declared subsets, never lower-cased, trimmed, or repaired
    ("Pa" maps, "pa"/" PSU " refuse). Time axes
    ("<unit> since <epoch>") validate calendar grain and a
    calendar-aware epoch; other variables map through the
    declared UDUNITS table. Unmapped/ambiguous units fail
    printed. Bare "1e-3" is not salinity until declared so.
    Attributes other than units/calendar (standard_name etc.)
    are not receipted; the source pin binds the header dump.
    """
    validate_pin_format(source_pin)
    if not isinstance(metadata, dict):
        return [], [f"CF metadata must be an object: "
                    f"{type(metadata).__name__}"]
    receipts, failures = [], []
    for var, attrs in metadata.items():
        if not isinstance(var, str) or not var.strip():
            failures.append("CF variable name must be declared nonempty")
            continue
        if not isinstance(attrs, dict):
            failures.append(f"{var}: CF attributes must be an object")
            continue
        units = attrs.get("units")
        if not isinstance(units, str) or not units:
            failures.append(f"{var}: CF units must be a declared string")
            continue
        if " since " in units:
            calendar = attrs.get("calendar")
            unit_part, _, epoch = units.partition(" since ")
            if calendar not in CF_CALENDAR_GRAINS:
                failures.append(
                    f"{var}: unknown CF calendar {calendar!r} "
                    "(exact declared spelling required)")
                continue
            if unit_part not in CF_TIME_UNITS:
                failures.append(
                    f"{var}: unsupported CF time unit {unit_part!r}")
                continue
            if not _cf_epoch_valid(epoch, calendar):
                failures.append(
                    f"{var}: epoch {epoch!r} is not a valid "
                    f"{calendar} calendar date/time")
                continue
            receipts.append({
                "schema": "steward-cf-time-v1",
                "claimLabel": "Measured",
                "varName": var,
                "sourcePin": source_pin,
                "units": units,
                "calendar": calendar,
                "stepUnit": CF_TIME_UNITS[unit_part],
                "epoch": epoch,
                "calendarGrain": CF_CALENDAR_GRAINS[calendar],
            })
            continue
        if "calendar" in attrs:
            failures.append(
                f"{var}: calendar attribute on a non-time "
                "variable is an orphan lock; refused, not dropped")
            continue
        mapping = CF_UDUNITS_TABLE.get(units)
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
            "udunitsRaw": units,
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
    if not isinstance(unsigned_node, dict):
        raise TypeError("hash the unsigned node object")
    if "receiptHash" in unsigned_node:
        raise ValueError("hash the unsigned node, without receiptHash")
    _check_json_value(unsigned_node, "node")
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
            if next_lock["unitGrain"] != curr_lock["unitGrain"]:
                raise ValueError(
                    "unitConvert cannot change unit grain: "
                    f"{curr_lock['unitGrain']!r} -> "
                    f"{next_lock['unitGrain']!r} would erase or "
                    "invent an annotation grain")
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



# ------------------------------------------------------------------
# Pipeline chains v2 (steward-pipeline-v2): timestamped samples,
# multi-parent windowAggregate, socket-verified timescaleShift
# ------------------------------------------------------------------

def _require_int(name, value):
    if isinstance(value, bool) or not isinstance(value, int):
        raise TypeError(f"{name} must be an int, not {type(value).__name__}")
    return value


def make_timestamp(*, mjd_day, second_of_day):
    """Timestamp reading: MJD day + exact second-of-day in the
    lock's timescale. [86400, 86401) spells a UTC leap second;
    only a socket-verified timescaleShift may carry it — ingest
    and window samples require [0, 86400), enforced by the gate
    and by build_window_aggregate_node."""
    _require_int("mjd_day", mjd_day)
    sod = Fraction(exact_str(second_of_day))
    if sod < 0 or sod >= 86401:
        raise ValueError(
            "second_of_day outside [0, 86401): no reading spells that")
    return {"mjdDay": str(mjd_day),
            "secondOfDay": exact_str(sod)}


_INT_STR_RE = re.compile(r"-?(?:0|[1-9]\d*)")


def _parse_int_str(name, value):
    if not isinstance(value, str) or not _INT_STR_RE.fullmatch(value) \
            or value == "-0":
        raise ValueError(f"{name} must be a canonical integer string")
    return int(value)


def _validate_timestamp(ts):
    if not isinstance(ts, dict) or set(ts) != {"mjdDay", "secondOfDay"}:
        raise ValueError(
            "timestamp must have exactly {mjdDay, secondOfDay}")
    return make_timestamp(
        mjd_day=_parse_int_str("mjdDay", ts["mjdDay"]),
        second_of_day=ts["secondOfDay"])


def make_leap_socket(*, entries, source_pin, declared_by, source):
    """Caller-declared leap-second socket, carried in the node:
    entries are (effectiveMjdDay, taiMinusUtc) pairs, strictly
    increasing by day, stepping by exactly one second. No table
    is bundled; the pin names the source bytes, the gate verifies
    arithmetic against these carried entries, not their truth."""
    normalized = []
    for entry in entries:
        if isinstance(entry, dict):
            if set(entry) != {"effectiveMjdDay", "taiMinusUtc"}:
                raise ValueError(
                    "leap entry must have exactly "
                    "{effectiveMjdDay, taiMinusUtc}")
            day = _parse_int_str(
                "effectiveMjdDay", entry["effectiveMjdDay"])
            offset = _parse_int_str(
                "taiMinusUtc", entry["taiMinusUtc"])
        else:
            day, offset = entry
            _require_int("effectiveMjdDay", day)
            _require_int("taiMinusUtc", offset)
        normalized.append({"effectiveMjdDay": str(day),
                           "taiMinusUtc": str(offset)})
    if not normalized:
        raise ValueError("leap socket entries must be nonempty")
    days = [int(e["effectiveMjdDay"]) for e in normalized]
    offsets = [int(e["taiMinusUtc"]) for e in normalized]
    if any(b <= a for a, b in zip(days, days[1:])):
        raise ValueError("leap entries must increase by effective day")
    if any(abs(b - a) != 1 for a, b in zip(offsets, offsets[1:])):
        raise ValueError("leap offsets must step by exactly one second")
    return {
        "entries": normalized,
        "sourcePin": validate_pin_format(source_pin),
        "declaredBy": _require_declared("declared_by", declared_by),
        "source": _require_declared("source", source),
    }


def _validate_leap_socket(sock):
    if not isinstance(sock, dict) or set(sock) != {
            "entries", "sourcePin", "declaredBy", "source"}:
        raise ValueError(
            "leapSocket must have exactly "
            "{entries, sourcePin, declaredBy, source}")
    if not isinstance(sock["entries"], list):
        raise ValueError("leapSocket entries must be a list")
    return make_leap_socket(
        entries=sock["entries"], source_pin=sock["sourcePin"],
        declared_by=sock["declaredBy"], source=sock["source"])


def _timestamp_label(ts):
    return Fraction(int(ts["mjdDay"]) * 86400) + Fraction(
        ts["secondOfDay"])


def _leap_offset_at(entries, day):
    offset = None
    for e in entries:
        if int(e["effectiveMjdDay"]) <= day:
            offset = int(e["taiMinusUtc"])
    return offset


def _timestamp_to_tai(timescale, ts, sock):
    day = int(ts["mjdDay"])
    sod = Fraction(ts["secondOfDay"])
    if timescale == "TAI":
        if sod >= 86400:
            raise ValueError("TAI second-of-day must be ordinary")
        return _timestamp_label(ts)
    if timescale == "GPS":
        if sod >= 86400:
            raise ValueError("GPS second-of-day must be ordinary")
        return _timestamp_label(ts) + 19
    if timescale == "UTC":
        offset = _leap_offset_at(sock["entries"], day)
        if offset is None:
            raise ValueError(
                "UTC timestamp outside leap socket coverage")
        if sod >= 86400 and _leap_offset_at(
                sock["entries"], day + 1) != offset + 1:
            raise ValueError(
                "leap second label not proved by the socket")
        return Fraction(day * 86400 + offset) + sod
    raise ValueError(
        f"timescaleShift is TAI/UTC/GPS only, not {timescale!r}: "
        "MJD underlying scale is undeclared and calendar/CF "
        "labels are not SI instants")


def _decompose_label(label):
    day = label.numerator // (label.denominator * 86400)
    return make_timestamp(
        mjd_day=day, second_of_day=label - day * 86400)


def _tai_to_timestamp(timescale, tai, sock):
    if timescale == "TAI":
        return _decompose_label(tai)
    if timescale == "GPS":
        return _decompose_label(tai - 19)
    if timescale == "UTC":
        candidates = []
        for e in sock["entries"]:
            candidates.append(_decompose_label(
                tai - int(e["taiMinusUtc"])))
            day = int(e["effectiveMjdDay"]) - 1
            sod = tai - (day * 86400 + int(e["taiMinusUtc"]) - 1)
            if 86400 <= sod < 86401:
                candidates.append(make_timestamp(
                    mjd_day=day, second_of_day=sod))
        for cand in candidates:
            try:
                if _timestamp_to_tai("UTC", cand, sock) == tai:
                    return cand
            except ValueError:
                continue
        raise ValueError(
            "TAI instant outside leap socket coverage")
    raise ValueError(
        f"timescaleShift is TAI/UTC/GPS only, not {timescale!r}")


def convert_timestamp(*, from_timescale, to_timescale, timestamp,
                      leap_socket):
    """Same instant, relabelled TAI/UTC/GPS through the carried
    socket. Returns (output_timestamp, parameter) where
    parameter is the derived label delta — computed here and
    recomputed by the Lean gate, never caller-asserted."""
    sock = _validate_leap_socket(leap_socket)
    ts = _validate_timestamp(timestamp)
    if from_timescale == to_timescale:
        raise ValueError("timescaleShift must change the timescale")
    tai = _timestamp_to_tai(from_timescale, ts, sock)
    out = _tai_to_timestamp(to_timescale, tai, sock)
    return out, _timestamp_label(out) - _timestamp_label(ts)


def _pipeline_v2_node(node_id, parents, kind, parameter,
                      bridge_pin, in_mag, in_ts, in_lock,
                      out_mag, out_ts, out_lock,
                      samples=None, leap_socket=None):
    unsigned = {
        "schema": "steward-pipeline-v2",
        "nodeId": node_id,
        "parentHashes": parents,
        "claimLabel": "Measured",
        "op": {"kind": kind,
               "parameter": exact_str(parameter),
               "bridgePin": validate_pin_format(bridge_pin)},
        "input": {"magnitude": exact_str(in_mag),
                  "timestamp": in_ts, "lock": in_lock},
        "output": {"magnitude": exact_str(out_mag),
                   "timestamp": out_ts, "lock": out_lock},
        "samples": samples if samples is not None else [],
        "leapSocket": leap_socket,
    }
    return {**unsigned,
            "receiptHash": compute_node_hash(unsigned)}


def build_pipeline_chain_v2(*, initial_node_id, source_pin,
                            initial_mag, initial_timestamp,
                            initial_lock, steps):
    """Linear steward-pipeline-v2 chain: timestamped ingest,
    then unitConvert / datumShift (timestamp preserved) /
    timescaleShift steps. A timescaleShift step carries
    leap_socket; its output timestamp and parameter are derived
    through the socket (a supplied parameter must equal the
    derived label delta), and bridge_pin defaults to the socket
    sourcePin, which must become the output leapTablePin.
    windowAggregate is multi-parent: build_window_aggregate_node.
    """
    validate_pin_format(source_pin)
    if not initial_node_id:
        raise ValueError("initial_node_id must be declared")
    curr_mag = Fraction(exact_str(initial_mag))
    curr_ts = _validate_timestamp(initial_timestamp)
    if Fraction(curr_ts["secondOfDay"]) >= 86400:
        raise ValueError(
            "ingest timestamp must be ordinary [0, 86400); a leap "
            "label needs a socket-verified timescaleShift")
    curr_lock = _validate_context_lock(initial_lock)
    seen_ids = {initial_node_id}
    ingest = _pipeline_v2_node(
        initial_node_id, [source_pin], "ingest", 1, source_pin,
        curr_mag, curr_ts, curr_lock, curr_mag, curr_ts, curr_lock)
    chain = [ingest]
    prev_hash = ingest["receiptHash"]
    for step in steps:
        op_kind = step["op_kind"]
        node_id = step["node_id"]
        if op_kind not in ALLOWED_STEP_OPS or op_kind == "ingest":
            raise ValueError(f"Invalid step op_kind: {op_kind!r}")
        if op_kind == "windowAggregate":
            raise ValueError(
                "windowAggregate is multi-parent in v2: use "
                "build_window_aggregate_node over the sample nodes")
        if not node_id or node_id in seen_ids:
            raise ValueError(f"Duplicate/empty node_id: {node_id!r}")
        seen_ids.add(node_id)
        next_lock = _validate_context_lock(step["output_lock"])
        leap_socket = None
        next_ts = curr_ts
        if op_kind == "unitConvert":
            parameter = Fraction(exact_str(step["parameter"]))
            bridge_pin = step.get("bridge_pin", source_pin)
            if next_lock["unitGrain"] != curr_lock["unitGrain"]:
                raise ValueError(
                    "unitConvert cannot change unit grain: "
                    f"{curr_lock['unitGrain']!r} -> "
                    f"{next_lock['unitGrain']!r} would erase or "
                    "invent an annotation grain")
            if parameter == 0:
                raise ValueError(
                    "unitConvert scale factor cannot be zero")
            next_mag = curr_mag * parameter
        elif op_kind == "datumShift":
            parameter = Fraction(exact_str(step["parameter"]))
            bridge_pin = step.get("bridge_pin", source_pin)
            next_mag = curr_mag + parameter
        else:  # timescaleShift
            if "leap_socket" not in step:
                raise ValueError(
                    "timescaleShift requires leap_socket: a pin "
                    "alone verifies nothing")
            leap_socket = _validate_leap_socket(step["leap_socket"])
            bridge_pin = step.get(
                "bridge_pin", leap_socket["sourcePin"])
            if bridge_pin != leap_socket["sourcePin"] or \
                    bridge_pin != next_lock["leapTablePin"]:
                raise ValueError(
                    "timescaleShift bridge_pin must be the socket "
                    "sourcePin and the output leapTablePin")
            next_ts, parameter = convert_timestamp(
                from_timescale=curr_lock["timescale"],
                to_timescale=next_lock["timescale"],
                timestamp=curr_ts, leap_socket=leap_socket)
            if "parameter" in step and Fraction(
                    exact_str(step["parameter"])) != parameter:
                raise ValueError(
                    "timescaleShift parameter is derived, not "
                    f"asserted: label delta is {parameter}")
            next_mag = curr_mag
        built = _pipeline_v2_node(
            node_id, [prev_hash], op_kind, parameter, bridge_pin,
            curr_mag, curr_ts, curr_lock,
            next_mag, next_ts, next_lock,
            leap_socket=leap_socket)
        chain.append(built)
        prev_hash = built["receiptHash"]
        curr_mag, curr_ts, curr_lock = next_mag, next_ts, next_lock
    return chain


def build_window_aggregate_node(*, node_id, parent_nodes, root_pin):
    """Multi-parent windowAggregate node: parents are exactly the
    carried sample nodes, in order. Samples are copied from the
    parents' outputs (the gate re-checks the copy against the
    chain), must share one identical ContextLock and strictly
    increasing ordinary timestamps; output is the exact sum at
    the last sample's timestamp, parameter the sample count,
    bridgePin the common root pin. Append after every parent."""
    validate_pin_format(root_pin)
    if not node_id:
        raise ValueError("node_id must be declared")
    parents = list(parent_nodes)
    if not parents:
        raise ValueError("windowAggregate over zero samples refused")
    hashes = []
    samples = []
    for node in parents:
        if not isinstance(node, dict) or \
                node.get("schema") != "steward-pipeline-v2":
            raise ValueError(
                "window parents must be steward-pipeline-v2 nodes")
        hashes.append(validate_pin_format(node["receiptHash"]))
        out = node["output"]
        samples.append({
            "magnitude": exact_str(out["magnitude"]),
            "timestamp": _validate_timestamp(out["timestamp"]),
            "lock": _validate_context_lock(out["lock"]),
        })
    if len(set(hashes)) != len(hashes):
        raise ValueError(
            "window parents must be distinct; a sample counted "
            "twice is not a window")
    lock = samples[0]["lock"]
    if any(s["lock"] != lock for s in samples):
        raise ValueError(
            "window samples do not all carry one identical "
            "ContextLock")
    labels = [_timestamp_label(s["timestamp"]) for s in samples]
    if any(Fraction(s["timestamp"]["secondOfDay"]) >= 86400
           for s in samples):
        raise ValueError(
            "window samples require ordinary timestamps")
    if any(b <= a for a, b in zip(labels, labels[1:])):
        raise ValueError(
            "window sample timestamps must strictly increase")
    total = sum((Fraction(s["magnitude"]) for s in samples),
                Fraction(0))
    return _pipeline_v2_node(
        node_id, hashes, "windowAggregate", len(samples), root_pin,
        Fraction(samples[0]["magnitude"]), samples[0]["timestamp"],
        lock, total, samples[-1]["timestamp"], lock,
        samples=samples)



def _check_json_value(value, path="receipt"):
    """Refuse values strict JSON receipts cannot carry.

    Floats (including NaN/Infinity, which json.dumps would emit
    as invalid JSON), bools, non-string keys, and arbitrary
    objects never enter a receipt line or a receipt hash.
    Integers are the only JSON numbers admitted (pointCount).
    """
    if value is None or isinstance(value, str):
        return
    if isinstance(value, bool) or isinstance(value, float):
        raise TypeError(
            f"{path}: float/bool values are forbidden in "
            "Steward receipts")
    if isinstance(value, int):
        return
    if isinstance(value, list):
        for i, item in enumerate(value):
            _check_json_value(item, f"{path}[{i}]")
        return
    if isinstance(value, dict):
        for key, item in value.items():
            if not isinstance(key, str):
                raise TypeError(f"{path}: object keys must be strings")
            _check_json_value(item, f"{path}.{key}")
        return
    raise TypeError(
        f"{path}: {type(value).__name__} is not a strict JSON value")


def serialize_jsonl(receipts: Iterable[dict]) -> str:
    lines = []
    for receipt in receipts:
        _check_json_value(receipt)
        lines.append(json.dumps(
            receipt, separators=(",", ":"), sort_keys=True,
            allow_nan=False))
    return "\n".join(lines)


def verify_receipts(receipts,
                    bin_path="./.lake/build/bin/steward-receipt"):
    """Stream receipts to `steward-receipt validate-batch -`.

    An empty receipt list is a schema error (exit 2), never a
    vacuous pass; a missing binary is likewise exit 2 printed,
    not a crash.
    """
    receipts = list(receipts)
    if not receipts:
        return {"passed": False, "exit_code": 2, "stdout": "",
                "stderr": "ERROR code=2 reason=empty batch: "
                          "zero receipts evaluated"}
    payload = serialize_jsonl(receipts)
    try:
        proc = subprocess.run(
            [bin_path, "validate-batch", "-"],
            input=payload + "\n",
            text=True, capture_output=True, check=False)
    except OSError as exc:
        return {"passed": False, "exit_code": 2, "stdout": "",
                "stderr": f"ERROR code=2 reason=cannot run "
                          f"{bin_path}: {exc}"}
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
