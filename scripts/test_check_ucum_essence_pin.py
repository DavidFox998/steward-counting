#!/usr/bin/env python3
"""Tests for check_ucum_essence_pin. Synthetic bytes only: no essence
content, bundled or otherwise, appears in any fixture."""
import hashlib
import os
import tempfile
import unittest

import check_ucum_essence_pin as checker

SYNTHETIC = (b'<?xml version="1.0"?>\n'
             b'<root xmlns="http://unitsofmeasure.org/ucum-essence" '
             b'version="9.9" revision="N/A" revision-date="2099-01-01">'
             b'</root>\n')


class EssencePinCheckTest(unittest.TestCase):
    def setUp(self):
        fd, self.path = tempfile.mkstemp(suffix=".xml")
        with os.fdopen(fd, "wb") as fh:
            fh.write(SYNTHETIC)
        self.url = "file://" + self.path
        self.sha = hashlib.sha256(SYNTHETIC).hexdigest()

    def tearDown(self):
        os.unlink(self.path)

    def run_check(self, **overrides):
        kwargs = dict(url=self.url, expected_sha256=self.sha,
                      expected_bytes=len(SYNTHETIC),
                      expected_version="9.9",
                      expected_revision_date="2099-01-01")
        kwargs.update(overrides)
        return checker.check(**kwargs)

    def test_match_exits_0(self):
        code, receipt = self.run_check()
        self.assertEqual(code, 0)
        self.assertEqual(receipt["status"], "match")
        self.assertEqual(receipt["claimLabel"], "Measured")
        self.assertFalse(receipt["tableStored"])
        self.assertEqual(receipt["fetched"]["sha256"], self.sha)

    def test_hash_drift_exits_1(self):
        code, receipt = self.run_check(expected_sha256="0" * 64)
        self.assertEqual(code, 1)
        self.assertEqual(receipt["status"], "drift")
        self.assertIn("response", receipt)

    def test_byte_count_drift_exits_1(self):
        code, receipt = self.run_check(expected_bytes=len(SYNTHETIC) + 1)
        self.assertEqual(code, 1)
        self.assertEqual(receipt["status"], "drift")

    def test_version_drift_exits_1(self):
        code, receipt = self.run_check(expected_version="2.3")
        self.assertEqual(code, 1)
        self.assertEqual(receipt["fetched"]["version"], "9.9")

    def test_fetch_failure_exits_2(self):
        code, receipt = self.run_check(
            url="file:///nonexistent/ucum-essence.xml")
        self.assertEqual(code, 2)
        self.assertEqual(receipt["status"], "fetch-failure")
        self.assertNotIn("fetched", receipt)

    def test_root_attrs_parse(self):
        attrs = checker.parse_root_attrs(SYNTHETIC)
        self.assertEqual(attrs["version"], "9.9")
        self.assertEqual(attrs["revision-date"], "2099-01-01")
        self.assertEqual(checker.parse_root_attrs(b"no root here"), {})

    def test_pin_constants_declared(self):
        self.assertEqual(len(checker.PIN_SHA256), 64)
        self.assertEqual(checker.PIN_BYTES, 84949)
        self.assertEqual(checker.PIN_VERSION, "2.3")
        self.assertEqual(checker.PIN_REVISION_DATE, "2026-12-08")


if __name__ == "__main__":
    unittest.main()
