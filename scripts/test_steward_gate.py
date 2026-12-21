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

    def test_fraction_spelling(self):
        self.assertEqual(gate.exact_str(Fraction(19, 20)), "19/20")
        self.assertEqual(gate.exact_str("12.45"), "249/20")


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
