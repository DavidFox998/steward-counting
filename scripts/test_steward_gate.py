#!/usr/bin/env python3
"""Tests for steward_gate.py. Stdlib unittest; integration tests
run when STEWARD_RECEIPT_BIN points at a built steward-receipt:

  lake build steward-receipt   (inside Steward/)
  STEWARD_RECEIPT_BIN=Steward/.lake/build/bin/steward-receipt \
    python3 -m unittest scripts.test_steward_gate
"""
import os
import sys
import unittest
from fractions import Fraction
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
import steward_gate as gate

PIN = "sha256:" + "a" * 64
BIN = os.environ.get("STEWARD_RECEIPT_BIN")


class TestExact(unittest.TestCase):
    def test_float_rejected(self):
        with self.assertRaises(TypeError):
            gate.exact_str(1.5)

    def test_bool_rejected(self):
        with self.assertRaises(TypeError):
            gate.exact_str(True)

    def test_fraction_spelling(self):
        self.assertEqual(gate.exact_str(Fraction(19, 20)), "19/20")
        self.assertEqual(gate.exact_str("12.45"), "249/20")


class TestGeoKernelHelpers(unittest.TestCase):
    def test_dms_exact_roundtrip(self):
        v = gate.dms_to_decimal(46, 54, Fraction(1692, 100), "N")
        self.assertEqual(v, Fraction(469047, 10000))
        self.assertEqual(
            gate.decimal_to_dms(Fraction(-1241052, 10000), "W"),
            (124, 6, Fraction(1872, 100)))

    def test_dms_refusals(self):
        with self.assertRaises(ValueError):
            gate.dms_to_decimal(46, 60, 0, "N")
        with self.assertRaises(ValueError):
            gate.decimal_to_dms(Fraction(-46), "N")
        with self.assertRaises(TypeError):
            gate.dms_to_decimal(46, 54, 16.92, "N")

    def test_wrap_longitude_explicit(self):
        self.assertEqual(gate.wrap_longitude(181), Fraction(-179))
        self.assertEqual(gate.wrap_longitude(-181), Fraction(179))
        self.assertEqual(gate.wrap_longitude(540), Fraction(-180))

    def test_geo_shift_receipt_requires_declarer(self):
        with self.assertRaises(ValueError):
            gate.make_geo_shift_receipt(
                source_pin=PIN, transform_pin=PIN, declarer="",
                applicability="synthetic", offset_meters=0,
                in_elev=1, in_unit="m", in_vertical_datum="MLLW",
                out_elev=1, out_unit="m", out_vertical_datum="NAVD88")

    def test_geo_shift_receipt_shape(self):
        r = gate.make_geo_shift_receipt(
            source_pin=PIN, transform_pin="sha256:" + "d" * 64,
            declarer="synthetic fixture",
            applicability="synthetic fixture; not a real station",
            offset_meters=Fraction(-118262, 100000),
            in_elev=Fraction(1245, 100), in_unit="[ft_i]",
            in_vertical_datum="MLLW",
            out_elev=Fraction(130607, 50000), out_unit="m",
            out_vertical_datum="NAVD88")
        self.assertEqual(r["schema"], "steward-geo-shift-v1")
        self.assertEqual(r["claimLabel"], "Measured")


class TestGeoJsonExtractor(unittest.TestCase):
    def test_mllw_gauge(self):
        receipts, failures = gate.extract_geojson_receipts({
            "type": "Feature", "id": "gauge-1",
            "geometry": {"type": "Point",
                         "coordinates": [-124.1052, 46.9047]},
            "properties": {"elevation": 12.45,
                           "elevationUnit": "[ft_i]",
                           "verticalDatum": "MLLW"},
        }, PIN)
        self.assertEqual(failures, [])
        self.assertEqual(receipts[0]["elevation"]["meters"],
                         "94869/25000")

    def test_unlabelled_elevation_fails_printed(self):
        receipts, failures = gate.extract_geojson_receipts({
            "type": "Feature", "id": "gauge-2",
            "geometry": {"type": "Point", "coordinates": [-124, 46]},
            "properties": {"elevation": 12.45},
        }, PIN)
        self.assertEqual(receipts, [])
        self.assertIn("verticalDatum", failures[0])

    def test_legacy_crs_refused(self):
        receipts, failures = gate.extract_geojson_receipts({
            "type": "Feature", "id": "wa-spn",
            "crs": {"type": "name", "properties": {
                "name": "urn:ogc:def:crs:EPSG::2285"}},
            "geometry": {"type": "Point", "coordinates": [-124, 46]},
            "properties": {},
        }, PIN)
        self.assertEqual(receipts, [])
        self.assertIn("legacy", failures[0])


class TestCfExtractor(unittest.TestCase):
    def test_psu_and_sigma(self):
        receipts, failures = gate.extract_cf_receipts({
            "sea_water_salinity": {"units": "psu"},
            "z_coord": {"units": "sigma"},
            "bare": {"units": "1e-3"},
        }, PIN)
        self.assertEqual(len(receipts), 1)
        self.assertEqual(receipts[0]["grain"], "salinity")
        self.assertEqual(len(failures), 2)

    def test_time_axis_grain(self):
        receipts, failures = gate.extract_cf_receipts({
            "time": {"units": "days since 2000-01-01T00:00:00Z",
                     "calendar": "360_day"},
        }, PIN)
        self.assertEqual(failures, [])
        self.assertEqual(receipts[0]["calendarGrain"],
                         "synthetic_360_day")


def westport_chain():
    lock_ft = gate.make_context_lock(
        timescale="UTC", duration_grain="si_second",
        leap_table_pin="sha256:" + "b" * 64,
        horizontal_crs="NAD83", vertical_datum="MLLW",
        datum_pin="sha256:" + "c" * 64,
        ucum_code="[ft_i]", unit_grain="physical")
    lock_m = {**lock_ft, "ucumCode": "m"}
    vdatum = "sha256:" + "d" * 64
    lock_navd88 = {**lock_m, "verticalDatum": "NAVD88",
                   "datumPin": vdatum}
    return gate.build_pipeline_chain(
        initial_node_id="westport-gauge-ingest",
        source_pin=PIN, initial_mag="1245/100",
        initial_lock=lock_ft,
        steps=[
            {"node_id": "step-1-intl-foot-to-meter",
             "op_kind": "unitConvert", "parameter": "381/1250",
             "output_lock": lock_m},
            {"node_id": "step-2-mllw-to-navd88",
             "op_kind": "datumShift",
             "parameter": "-118262/100000",
             "bridge_pin": vdatum,
             "output_lock": lock_navd88},
        ])


class TestPipelineChain(unittest.TestCase):
    def test_chain_shape_and_hashes(self):
        chain = westport_chain()
        self.assertEqual(len(chain), 3)
        self.assertEqual(chain[0]["parentHashes"], [PIN])
        for prev, cur in zip(chain, chain[1:]):
            self.assertEqual(cur["parentHashes"],
                             [prev["receiptHash"]])
            self.assertEqual(cur["input"], prev["output"])
        for n in chain:
            unsigned = {k: v for k, v in n.items()
                        if k != "receiptHash"}
            self.assertEqual(gate.compute_node_hash(unsigned),
                             n["receiptHash"])
            self.assertEqual(n["claimLabel"], "Measured")
        self.assertEqual(chain[2]["output"]["magnitude"],
                         "130607/50000")

    def test_window_and_timescale_refused_v1(self):
        lock = gate.make_context_lock(
            timescale="UTC", duration_grain="si_second",
            leap_table_pin=PIN, horizontal_crs="NAD83",
            vertical_datum="MLLW", datum_pin=PIN,
            ucum_code="m", unit_grain="physical")
        with self.assertRaises(ValueError):
            gate.build_pipeline_chain(
                initial_node_id="i", source_pin=PIN,
                initial_mag=1, initial_lock=lock,
                steps=[{"node_id": "w",
                        "op_kind": "windowAggregate",
                        "parameter": 1, "output_lock": lock}])
        with self.assertRaises(ValueError):
            gate.build_pipeline_chain(
                initial_node_id="i", source_pin=PIN,
                initial_mag=1, initial_lock=lock,
                steps=[{"node_id": "t",
                        "op_kind": "timescaleShift",
                        "parameter": 37, "output_lock": lock}])

    def test_float_and_bad_lock_refused(self):
        lock = gate.make_context_lock(
            timescale="UTC", duration_grain="si_second",
            leap_table_pin=PIN, horizontal_crs="NAD83",
            vertical_datum="MLLW", datum_pin=PIN,
            ucum_code="m", unit_grain="physical")
        with self.assertRaises(TypeError):
            gate.build_pipeline_chain(
                initial_node_id="i", source_pin=PIN,
                initial_mag=12.45, initial_lock=lock, steps=[])
        with self.assertRaises(ValueError):
            gate.make_context_lock(
                timescale="UTC",
                duration_grain="synthetic_360_day",
                leap_table_pin=PIN, horizontal_crs="NAD83",
                vertical_datum="MLLW", datum_pin=PIN,
                ucum_code="m", unit_grain="physical")


@unittest.skipUnless(BIN, "STEWARD_RECEIPT_BIN not set")
class TestBatchExitCodes(unittest.TestCase):
    def measure(self, grain="physical", in_unit="mg/dL",
                out_unit="g/L", out_mag="19/20"):
        return gate.make_measure_receipt(
            source_pin=PIN, spec_version="UCUM-2.3-subset",
            grain=grain, in_mag=95, in_unit=in_unit,
            out_mag=out_mag, out_unit=out_unit)

    def test_exit_0_pass(self):
        geojson, _ = gate.extract_geojson_receipts({
            "type": "Feature", "id": "gauge-1",
            "geometry": {"type": "Point",
                         "coordinates": [-124.1052, 46.9047]},
            "properties": {"elevation": 12.45,
                           "elevationUnit": "[ft_i]",
                           "verticalDatum": "MLLW"},
        }, PIN)
        cf, _ = gate.extract_cf_receipts({
            "sea_water_salinity": {"units": "psu"},
            "time": {"units": "hours since 1970-01-01T00:00:00Z",
                     "calendar": "proleptic_gregorian"},
        }, PIN)
        result = gate.verify_receipts(
            [self.measure()] + geojson + cf, BIN)
        self.assertEqual(result["exit_code"], 0, result)
        self.assertIn("claimLabel=Measured", result["stdout"])

    def test_exit_1_semantic(self):
        beats = gate.make_measure_receipt(
            source_pin=PIN, spec_version="UCUM-2.3-subset",
            grain="physical", in_mag=72, in_unit="{beats}/min",
            out_mag=72, out_unit="/min")
        result = gate.verify_receipts([beats], BIN)
        self.assertEqual(result["exit_code"], 1, result)
        self.assertIn("grain mismatch", result["stderr"])

    def test_pipeline_chain_exit_0(self):
        result = gate.verify_receipts(westport_chain(), BIN)
        self.assertEqual(result["exit_code"], 0, result)
        self.assertIn("claimLabel=Measured", result["stdout"])

    def test_pipeline_tamper_exit_2(self):
        chain = westport_chain()
        chain[1] = dict(chain[1])
        chain[1]["output"] = dict(chain[1]["output"],
                                  magnitude="1/1")
        result = gate.verify_receipts(chain, BIN)
        self.assertEqual(result["exit_code"], 2, result)
        self.assertIn("receiptHash mismatch", result["stderr"])

    def test_pipeline_broken_parent_exit_1(self):
        chain = westport_chain()[1:]
        result = gate.verify_receipts(chain, BIN)
        self.assertEqual(result["exit_code"], 1, result)
        self.assertIn("broken DAG link", result["stderr"])

    def test_pipeline_relabel_exit_1(self):
        chain = westport_chain()
        node = dict(chain[0], claimLabel="Proved")
        unsigned = {k: v for k, v in node.items()
                    if k != "receiptHash"}
        node["receiptHash"] = gate.compute_node_hash(unsigned)
        result = gate.verify_receipts([node], BIN)
        self.assertEqual(result["exit_code"], 1, result)
        self.assertIn("never relabelled", result["stderr"])

    def test_pipeline_grain_erasure_exit_1(self):
        lock = gate.make_context_lock(
            timescale="UTC", duration_grain="si_second",
            leap_table_pin=PIN, horizontal_crs="NAD83",
            vertical_datum="MLLW", datum_pin=PIN,
            ucum_code="{beats}/min", unit_grain="beats")
        erased = {**lock, "ucumCode": "/min",
                  "unitGrain": "physical"}
        with self.assertRaises(ValueError):
            gate.build_pipeline_chain(
                initial_node_id="i", source_pin=PIN,
                initial_mag=72, initial_lock=lock,
                steps=[{"node_id": "s", "op_kind": "unitConvert",
                        "parameter": 1, "output_lock": erased}])
        def node(nid, parents, kind, in_lock, out_lock):
            unsigned = {
                "schema": "steward-pipeline-v1", "nodeId": nid,
                "parentHashes": parents, "claimLabel": "Measured",
                "op": {"kind": kind, "parameter": "1/1",
                       "bridgePin": PIN},
                "input": {"magnitude": "72/1", "lock": in_lock},
                "output": {"magnitude": "72/1", "lock": out_lock}}
            return {**unsigned,
                    "receiptHash": gate.compute_node_hash(unsigned)}
        chain = [node("i", [PIN], "ingest", lock, lock)]
        chain.append(node("s", [chain[0]["receiptHash"]],
                          "unitConvert", lock, erased))
        result = gate.verify_receipts(chain, BIN)
        self.assertEqual(result["exit_code"], 1, result)
        self.assertIn("unit grain", result["stderr"])
        unknown = node("x", ["sha256:" + "b" * 64],
                       "frobnicate", lock, lock)
        result = gate.verify_receipts([unknown], BIN)
        self.assertEqual(result["exit_code"], 2, result)

    def test_exit_2_schema_outranks(self):
        beats = gate.make_measure_receipt(
            source_pin=PIN, spec_version="UCUM-2.3-subset",
            grain="physical", in_mag=72, in_unit="{beats}/min",
            out_mag=72, out_unit="/min")
        bad = dict(self.measure(), extraField=1)
        result = gate.verify_receipts([beats, bad], BIN)
        self.assertEqual(result["exit_code"], 2, result)



class TestBatchAdapterHonesty(unittest.TestCase):
    """2026-12-22 adversarial receipts: each test is a gap the
    pre-audit gate/extractor passed, crashed on, or dropped."""

    def test_pin_fullmatch(self):
        with self.assertRaises(ValueError):
            gate.validate_pin_format(PIN + "\n")
        with self.assertRaises(ValueError):
            gate.validate_pin_format(None)

    def test_exact_str_spelling(self):
        for bad in (" 95", "95 ", "1_000", "1e-3", "nan", "+95", ".5"):
            with self.assertRaises(ValueError, msg=bad):
                gate.exact_str(bad)
        self.assertEqual(gate.exact_str("12.45"), "249/20")
        from decimal import Decimal
        self.assertEqual(gate.exact_str(Decimal("12.45")), "249/20")
        with self.assertRaises(ValueError):
            gate.exact_str(Decimal("NaN"))

    def test_measure_spec_locked(self):
        with self.assertRaises(ValueError):
            gate.make_measure_receipt(
                source_pin=PIN, spec_version="UCUM-9.9-fake",
                grain="physical", in_mag=95, in_unit="mg/dL",
                out_mag="19/20", out_unit="g/L")

    def test_time_delta_and_frame(self):
        base = dict(source_pin=PIN, leap_table_pin=PIN,
                    timescale="UTC", duration_grain="si_second",
                    in_timestamp_iso="2026-01-01T00:00:00-05:00",
                    out_timestamp_iso="2026-01-01T01:00:00-05:00",
                    delta_seconds=3600)
        receipt = gate.make_time_receipt(**base)
        # Offset spelling preserved, never normalised to UTC.
        self.assertTrue(
            receipt["input"]["timestamp"].endswith("-05:00"))
        for override in ({"delta_seconds": 999},
                         {"timescale": "MJD"},
                         {"timescale": "CF_MODEL"},
                         {"duration_grain": "calendar_civil"},
                         {"in_timestamp_iso": "2026-13-01T00:00:00Z"},
                         {"in_timestamp_iso": "2026-01-01T00:00:60Z"},
                         {"in_timestamp_iso": "2026-01-01T00:00:00"}):
            with self.assertRaises(ValueError, msg=str(override)):
                gate.make_time_receipt(**{**base, **override})

    def test_dms_float_bool_components(self):
        with self.assertRaises(TypeError):
            gate.dms_to_decimal(46.5, 0, 0, "N")
        with self.assertRaises(TypeError):
            gate.dms_to_decimal(46, True, 0, "N")
        with self.assertRaises(TypeError):
            gate.dms_to_decimal(46, 54.0, 0, "N")

    def geojson(self, **over):
        doc = {"type": "Feature", "id": "gauge-1",
               "geometry": {"type": "Point",
                            "coordinates": [-124, 46]},
               "properties": {}}
        doc.update(over)
        return gate.extract_geojson_receipts(doc, PIN)

    def test_geojson_no_defaults_no_drops(self):
        cases = [
            # elevation without unit: no default "m"
            {"properties": {"elevation": 12,
                            "verticalDatum": "MLLW"}},
            # z dropped before; now refused
            {"geometry": {"type": "Point",
                          "coordinates": [-124, 46, 999]},
             "properties": {"verticalDatum": "MLLW"}},
            # depth is not elevation
            {"properties": {"depth": 12, "elevationUnit": "m",
                            "verticalDatum": "MLLW"}},
            # orphan datum lock
            {"properties": {"verticalDatum": "MLLW"}},
            # unknown geometry / junk coordinates
            {"geometry": {"type": "Banana",
                          "coordinates": [-124, 46]}},
            {"geometry": {"type": "MultiPoint",
                          "coordinates": [[-124, 46], "junk"]}},
            # unclosed polygon ring
            {"geometry": {"type": "Polygon", "coordinates": [
                [[0, 0], [1, 0], [1, 1], [0, 1]]]}},
            # bool / NaN elevation: failure, not crash
            {"properties": {"elevation": True,
                            "elevationUnit": "m",
                            "verticalDatum": "MLLW"}},
            {"properties": {"elevation": float("nan"),
                            "elevationUnit": "m",
                            "verticalDatum": "MLLW"}},
            {"id": ""},
            {"id": None},
        ]
        for over in cases:
            receipts, failures = self.geojson(**over)
            self.assertEqual(receipts, [], over)
            self.assertTrue(failures, over)

    def test_geojson_empty_collection_not_vacuous(self):
        receipts, failures = gate.extract_geojson_receipts(
            {"type": "FeatureCollection", "features": []}, PIN)
        self.assertEqual(receipts, [])
        self.assertTrue(failures)

    def test_geojson_duplicate_ids(self):
        feat = {"type": "Feature", "id": "dup",
                "geometry": {"type": "Point",
                             "coordinates": [-124, 46]},
                "properties": {}}
        receipts, failures = gate.extract_geojson_receipts(
            {"type": "FeatureCollection",
             "features": [feat, dict(feat)]}, PIN)
        self.assertEqual(len(receipts), 1)
        self.assertIn("duplicate", failures[0])

    def test_geojson_file_decimal_and_duplicate_keys(self):
        import tempfile
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "f.geojson"
            path.write_text(
                '{"type":"Feature","id":"g",'
                '"geometry":{"type":"Point",'
                '"coordinates":[-124.10520000000001,46]},'
                '"properties":{"elevation":12.450000000000001,'
                '"elevationUnit":"m","verticalDatum":"MLLW"}}')
            receipts, failures = gate.extract_geojson_file(path)
            self.assertEqual(failures, [])
            # Source decimal spelling is the value counted.
            self.assertEqual(
                receipts[0]["elevation"]["magnitude"],
                gate.exact_str("12.450000000000001"))
            path.write_text(
                '{"type":"Feature","type":"FeatureCollection",'
                '"features":[]}')
            receipts, failures = gate.extract_geojson_file(path)
            self.assertEqual(receipts, [])
            self.assertIn("duplicate", failures[0])
            path.write_text('{"type":"Feature","id":NaN}')
            receipts, failures = gate.extract_geojson_file(path)
            self.assertEqual(receipts, [])
            self.assertTrue(failures)

    def test_cf_exact_spelling_and_epoch(self):
        receipts, failures = gate.extract_cf_receipts(
            {"p": {"units": "Pa"}, "q": {"units": "pa"},
             "s": {"units": " PSU "}}, PIN)
        self.assertEqual([r["varName"] for r in receipts], ["p"])
        self.assertEqual(len(failures), 2)
        for meta in (
                {"t": {"units": "hours since 1970-13-45",
                       "calendar": "standard"}},
                {"t": {"units": "days since 2000-01-31",
                       "calendar": "360_day"}},
                {"t": {"units": "days since 2001-02-29",
                       "calendar": "noleap"}},
                {"t": {"units": "hours since 1970-01-01",
                       "calendar": "STANDARD"}},
                {"": {"units": "psu"}},
                {"x": {"units": 3}},
                {"x": {"units": "psu", "calendar": "standard"}}):
            receipts, failures = gate.extract_cf_receipts(meta, PIN)
            self.assertEqual(receipts, [], meta)
            self.assertTrue(failures, meta)
        receipts, failures = gate.extract_cf_receipts(
            {"t": {"units": "days since 2000-02-30",
                   "calendar": "360_day"}}, PIN)
        self.assertEqual(failures, [])
        self.assertEqual(receipts[0]["calendarGrain"],
                         "synthetic_360_day")

    def test_serialize_and_hash_refuse_float_bool(self):
        with self.assertRaises(TypeError):
            gate.serialize_jsonl([{"x": float("nan")}])
        with self.assertRaises(TypeError):
            gate.serialize_jsonl([{"x": True}])
        with self.assertRaises(TypeError):
            gate.compute_node_hash({"x": 1.5})

    def test_verify_empty_batch_exit_2(self):
        result = gate.verify_receipts([], BIN or "unused")
        self.assertEqual(result["exit_code"], 2)
        self.assertFalse(result["passed"])



LEAP_PIN = "sha256:" + "e" * 64


def v2_lock(timescale="UTC", leap_pin=None, **over):
    lock = gate.make_context_lock(
        timescale=timescale, duration_grain="si_second",
        leap_table_pin=leap_pin or "sha256:" + "b" * 64,
        horizontal_crs="NAD83", vertical_datum="MLLW",
        datum_pin="sha256:" + "c" * 64,
        ucum_code="m", unit_grain="physical")
    lock.update(over)
    return lock


def v2_socket(**over):
    sock = gate.make_leap_socket(
        entries=[(41317, 10), (42000, 11)], source_pin=LEAP_PIN,
        declared_by="synthetic fixture",
        source="https://example.invalid/leap (synthetic, not IERS)")
    sock.update(over)
    return sock


def v2_ingest(nid, mag, day, sod, lock=None, source=PIN):
    return gate.build_pipeline_chain_v2(
        initial_node_id=nid, source_pin=source, initial_mag=mag,
        initial_timestamp=gate.make_timestamp(
            mjd_day=day, second_of_day=sod),
        initial_lock=lock or v2_lock(), steps=[])[0]


def rehash(node):
    node = dict(node)
    unsigned = {k: v for k, v in node.items()
                if k != "receiptHash"}
    node["receiptHash"] = gate.compute_node_hash(unsigned)
    return node


class TestPipelineV2Helpers(unittest.TestCase):
    def test_timestamp_and_socket_refusals(self):
        with self.assertRaises(ValueError):
            gate.make_timestamp(mjd_day=42000, second_of_day=86401)
        with self.assertRaises(TypeError):
            gate.make_timestamp(mjd_day=42000.0, second_of_day=0)
        with self.assertRaises(TypeError):
            gate.make_timestamp(mjd_day=True, second_of_day=0)
        for entries in ([], [(42000, 11), (41317, 10)],
                        [(41317, 10), (42000, 12)]):
            with self.assertRaises(ValueError):
                gate.make_leap_socket(
                    entries=entries, source_pin=LEAP_PIN,
                    declared_by="x", source="y")
        with self.assertRaises(ValueError):
            gate.make_leap_socket(
                entries=[(41317, 10)], source_pin=LEAP_PIN,
                declared_by="  ", source="y")

    def test_convert_timestamp_derived(self):
        out, param = gate.convert_timestamp(
            from_timescale="UTC", to_timescale="TAI",
            timestamp=gate.make_timestamp(
                mjd_day=42000, second_of_day=0),
            leap_socket=v2_socket())
        self.assertEqual(out, {"mjdDay": "42000",
                               "secondOfDay": "11/1"})
        self.assertEqual(param, Fraction(11))
        out, param = gate.convert_timestamp(
            from_timescale="UTC", to_timescale="TAI",
            timestamp=gate.make_timestamp(
                mjd_day=41999, second_of_day=86400),
            leap_socket=v2_socket())
        self.assertEqual(out["secondOfDay"], "10/1")
        self.assertEqual(param, Fraction(10))
        with self.assertRaises(ValueError):
            gate.convert_timestamp(
                from_timescale="MJD", to_timescale="TAI",
                timestamp=gate.make_timestamp(
                    mjd_day=42000, second_of_day=0),
                leap_socket=v2_socket())
        with self.assertRaises(ValueError):
            gate.convert_timestamp(
                from_timescale="UTC", to_timescale="TAI",
                timestamp=gate.make_timestamp(
                    mjd_day=41000, second_of_day=0),
                leap_socket=v2_socket())

    def test_window_builder_refusals(self):
        a = v2_ingest("a", "3/2", 42000, 0)
        b = v2_ingest("b", "5/2", 42000, 3600)
        w = gate.build_window_aggregate_node(
            node_id="w", parent_nodes=[a, b], root_pin=PIN)
        self.assertEqual(w["parentHashes"],
                         [a["receiptHash"], b["receiptHash"]])
        self.assertEqual(w["output"]["magnitude"], "4/1")
        self.assertEqual(w["op"]["parameter"], "2/1")
        with self.assertRaises(ValueError):
            gate.build_window_aggregate_node(
                node_id="w", parent_nodes=[], root_pin=PIN)
        with self.assertRaises(ValueError):
            gate.build_window_aggregate_node(
                node_id="w", parent_nodes=[a, a], root_pin=PIN)
        with self.assertRaises(ValueError):
            gate.build_window_aggregate_node(
                node_id="w", parent_nodes=[b, a], root_pin=PIN)
        navd = v2_ingest("c", 1, 42000, 7200,
                         lock=v2_lock(verticalDatum="NAVD88"))
        with self.assertRaises(ValueError):
            gate.build_window_aggregate_node(
                node_id="w", parent_nodes=[a, navd], root_pin=PIN)


@unittest.skipUnless(BIN, "STEWARD_RECEIPT_BIN not set")
class TestPipelineV2Binary(unittest.TestCase):
    def verify(self, nodes):
        return gate.verify_receipts(nodes, BIN)

    def window_nodes(self):
        a = v2_ingest("a", "3/2", 42000, 0)
        b = v2_ingest("b", "5/2", 42000, 3600)
        w = gate.build_window_aggregate_node(
            node_id="w", parent_nodes=[a, b], root_pin=PIN)
        return a, b, w

    def timescale_chain(self):
        return gate.build_pipeline_chain_v2(
            initial_node_id="t0", source_pin=PIN, initial_mag=1,
            initial_timestamp=gate.make_timestamp(
                mjd_day=42000, second_of_day=0),
            initial_lock=v2_lock(),
            steps=[
                {"node_id": "t1", "op_kind": "timescaleShift",
                 "leap_socket": v2_socket(),
                 "output_lock": v2_lock("TAI", LEAP_PIN)},
                {"node_id": "t2", "op_kind": "timescaleShift",
                 "leap_socket": v2_socket(),
                 "output_lock": v2_lock("GPS", LEAP_PIN)},
            ])

    def test_window_and_timescale_exit_0(self):
        a, b, w = self.window_nodes()
        result = self.verify([a, b, w])
        self.assertEqual(result["exit_code"], 0, result)
        chain = self.timescale_chain()
        self.assertEqual(chain[1]["op"]["parameter"], "11/1")
        self.assertEqual(chain[2]["op"]["parameter"], "-19/1")
        result = self.verify(chain)
        self.assertEqual(result["exit_code"], 0, result)
        # v1 and v2 chains coexist in one stream.
        result = self.verify(westport_chain() + [a, b, w])
        self.assertEqual(result["exit_code"], 0, result)

    def test_tamper_exit_2_and_schema_outranks(self):
        a, b, w = self.window_nodes()
        bad = dict(w, output=dict(w["output"], magnitude="99/1"))
        result = self.verify([a, b, bad])
        self.assertEqual(result["exit_code"], 2, result)
        self.assertIn("receiptHash mismatch", result["stderr"])
        # Proved (exit 1) plus unknown key (exit 2) on one line: 2.
        bad = rehash(dict(a, claimLabel="Proved", extra=1))
        result = self.verify([bad])
        self.assertEqual(result["exit_code"], 2, result)
        # Malformed sample shape is schema, even with Proved.
        bad = rehash(dict(w, claimLabel="Proved",
                          samples=[{"magnitude": "1/1"}]))
        result = self.verify([a, b, bad])
        self.assertEqual(result["exit_code"], 2, result)

    def test_semantic_refusals_exit_1(self):
        a, b, w = self.window_nodes()
        cases = []
        # Broken parent: window without its sample nodes.
        cases.append(([w], "broken DAG link"))
        # Duplicate node.
        cases.append(([a, a], "duplicate"))
        # Proved relabel.
        cases.append(([rehash(dict(a, claimLabel="Proved"))],
                      "never relabelled"))
        # Wrong fold sum / count, rehashed.
        cases.append(([a, b, rehash(dict(
            w, output=dict(w["output"], magnitude="5/1")))],
            "recomputed fold"))
        cases.append(([a, b, rehash(dict(
            w, op=dict(w["op"], parameter="3/1")))],
            "sample count"))
        # Sample copy differs from parent output.
        samples = [dict(s) for s in w["samples"]]
        samples[0] = dict(samples[0], magnitude="9/1")
        cases.append(([a, b, rehash(dict(w, samples=samples))],
                      "differs from its parent"))
        # Duplicate parent counted twice.
        cases.append(([a, b, rehash(dict(
            w, parentHashes=[a["receiptHash"]] * 2))],
            "distinct"))
        # Empty window.
        cases.append(([a, rehash(dict(
            w, parentHashes=[], samples=[]))], "empty window"))
        for nodes, needle in cases:
            result = self.verify(nodes)
            self.assertEqual(result["exit_code"], 1, (needle, result))
            self.assertIn(needle, result["stderr"], needle)

    def test_heterogeneous_window_exit_1(self):
        a = v2_ingest("a", 1, 42000, 0)
        other_root = v2_ingest(
            "b", 1, 42000, 3600, source="sha256:" + "f" * 64)
        w = gate.build_window_aggregate_node(
            node_id="w", parent_nodes=[a, other_root], root_pin=PIN)
        result = self.verify([a, other_root, w])
        self.assertEqual(result["exit_code"], 1, result)
        self.assertIn("root source pin", result["stderr"])
        navd = v2_ingest("c", 1, 42000, 3600,
                         lock=v2_lock(verticalDatum="NAVD88"))
        # Builder refuses; hand-build to test the gate itself.
        w = gate._pipeline_v2_node(
            "w", [a["receiptHash"], navd["receiptHash"]],
            "windowAggregate", 2, PIN,
            Fraction(1), a["output"]["timestamp"], v2_lock(),
            Fraction(2), navd["output"]["timestamp"], v2_lock(),
            samples=[a["output"], navd["output"]])
        result = self.verify([a, navd, w])
        self.assertEqual(result["exit_code"], 1, result)
        self.assertIn("identical ContextLock", result["stderr"])

    def test_failed_node_does_not_chain(self):
        chain = self.timescale_chain()
        bad = rehash(dict(
            chain[1],
            output=dict(chain[1]["output"],
                        timestamp={"mjdDay": "42000",
                                   "secondOfDay": "12/1"})))
        # t2 parents the original t1 hash, absent from stream.
        result = self.verify([chain[0], bad, chain[2]])
        self.assertEqual(result["exit_code"], 1, result)
        self.assertIn("broken DAG link", result["stderr"])

    def test_timescale_refusals_exit_1(self):
        chain = self.timescale_chain()
        cases = []
        # Wrong label delta, rehashed.
        cases.append((rehash(dict(
            chain[1], op=dict(chain[1]["op"], parameter="37/1"))),
            "label delta"))
        # No socket carried.
        cases.append((rehash(dict(chain[1], leapSocket=None)),
                      "requires the carried leapSocket"))
        # Incomplete socket: unnamed declarer.
        cases.append((rehash(dict(
            chain[1],
            leapSocket=v2_socket(declaredBy=""))),
            "leapSocket incomplete"))
        # Socket pin is not the bridge/output leap pin.
        cases.append((rehash(dict(
            chain[1],
            leapSocket=v2_socket(
                sourcePin="sha256:" + "9" * 64))),
            "bridgePin must be the leapSocket sourcePin"))
        # Entries stepping by two seconds.
        sock = v2_socket()
        sock["entries"] = [
            {"effectiveMjdDay": "41317", "taiMinusUtc": "10"},
            {"effectiveMjdDay": "42000", "taiMinusUtc": "12"}]
        cases.append((rehash(dict(chain[1], leapSocket=sock)),
                      "leapSocket incomplete"))
        for node, needle in cases:
            result = self.verify([chain[0], node])
            self.assertEqual(result["exit_code"], 1, (needle, result))
            self.assertIn(needle, result["stderr"], needle)

    def test_frame_drift_and_grain_erasure_exit_1(self):
        beats = v2_lock(ucumCode="{beats}/min", unitGrain="beats")
        ingest = v2_ingest("i", 72, 42000, 0, lock=beats)
        erased = v2_lock(ucumCode="/min", unitGrain="physical")
        node = gate._pipeline_v2_node(
            "s", [ingest["receiptHash"]], "unitConvert", 1, PIN,
            Fraction(72), ingest["output"]["timestamp"], beats,
            Fraction(72), ingest["output"]["timestamp"], erased)
        result = self.verify([ingest, node])
        self.assertEqual(result["exit_code"], 1, result)
        self.assertIn("unit grain", result["stderr"])
        # Seam drift: input timestamp differs from parent output.
        drift = gate._pipeline_v2_node(
            "s", [ingest["receiptHash"]], "unitConvert", 1, PIN,
            Fraction(72),
            gate.make_timestamp(mjd_day=42000, second_of_day=60),
            beats, Fraction(72),
            gate.make_timestamp(mjd_day=42000, second_of_day=60),
            beats)
        result = self.verify([ingest, drift])
        self.assertEqual(result["exit_code"], 1, result)
        self.assertIn("frame drift", result["stderr"])
        # v1 parent cannot parent a v2 node.
        v1 = westport_chain()
        node = gate._pipeline_v2_node(
            "s", [v1[0]["receiptHash"]], "unitConvert", 1, PIN,
            Fraction(1), gate.make_timestamp(
                mjd_day=42000, second_of_day=0), v2_lock(),
            Fraction(1), gate.make_timestamp(
                mjd_day=42000, second_of_day=0), v2_lock())
        result = self.verify(v1[:1] + [node])
        self.assertEqual(result["exit_code"], 1, result)
        self.assertIn("steward-pipeline-v1", result["stderr"])



if __name__ == "__main__":
    unittest.main()
