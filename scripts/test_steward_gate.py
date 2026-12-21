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

    def test_exit_2_schema_outranks(self):
        beats = gate.make_measure_receipt(
            source_pin=PIN, spec_version="UCUM-2.3-subset",
            grain="physical", in_mag=72, in_unit="{beats}/min",
            out_mag=72, out_unit="/min")
        bad = dict(self.measure(), extraField=1)
        result = gate.verify_receipts([beats, bad], BIN)
        self.assertEqual(result["exit_code"], 2, result)


if __name__ == "__main__":
    unittest.main()
