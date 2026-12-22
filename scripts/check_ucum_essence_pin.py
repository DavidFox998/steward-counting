#!/usr/bin/env python3
"""Check the pinned UCUM essence against the official instance.

Fetches ucum-essence.xml, streams it through SHA-256, and compares
hash + byte count + root version/revision-date against the declared
pin (Steward.UCUM.essencePin). The table is never stored, printed,
or transcribed: only hash, byte count, and root metadata leave this
process (UCUM License v1.2: no derivative works; interoperate with
an unmodified official instance).

Exit codes:
  0  match    fetched essence equals the pin
  1  drift    fetched essence differs from the pin (freeze claims,
              re-measure, Talitha gate, David's word before re-pin;
              see Steward/docs/UCUM-ESSENCE-PIN-CADENCE.md)
  2  failure  fetch/parse failure; pin status unknown, not a pass
"""
import argparse
import hashlib
import json
import re
import sys
import urllib.request

PIN_URL = "https://raw.githubusercontent.com/ucum-org/ucum/main/ucum-essence.xml"
PIN_SHA256 = "950c302aa4c2f5cc9409da6f94130874093b934f67af8bcd2a05f1e8c76d0784"
PIN_BYTES = 84949
PIN_VERSION = "2.3"
PIN_REVISION_DATE = "2026-12-08"
HEAD_LIMIT = 8192


def parse_root_attrs(head):
    """Root element attributes from the first bytes, or {}."""
    m = re.search(rb"<root\b[^>]*>", head, re.S)
    if not m:
        return {}
    attrs = {}
    for name, value in re.findall(rb'([\w-]+)="([^"]*)"', m.group(0)):
        attrs[name.decode("utf-8", "replace")] = value.decode("utf-8", "replace")
    return attrs


def fetch_measure(url, timeout=30):
    """Stream url; return (sha256 hex, byte count, root attrs).

    Raises on any fetch failure. Stores nothing.
    """
    req = urllib.request.Request(
        url, headers={"User-Agent": "steward-essence-pin-check/1"})
    digest = hashlib.sha256()
    total = 0
    head = b""
    with urllib.request.urlopen(req, timeout=timeout) as resp:
        while True:
            chunk = resp.read(65536)
            if not chunk:
                break
            if len(head) < HEAD_LIMIT:
                head += chunk[: HEAD_LIMIT - len(head)]
            digest.update(chunk)
            total += len(chunk)
    return digest.hexdigest(), total, parse_root_attrs(head)


def check(url=PIN_URL, expected_sha256=PIN_SHA256, expected_bytes=PIN_BYTES,
          expected_version=PIN_VERSION,
          expected_revision_date=PIN_REVISION_DATE, timeout=30):
    """Return (exit_code, receipt dict)."""
    receipt = {
        "schema": "steward-ucum-essence-pin-check-v1",
        "claimLabel": "Measured",
        "url": url,
        "pin": {
            "sha256": expected_sha256,
            "bytes": expected_bytes,
            "version": expected_version,
            "revisionDate": expected_revision_date,
        },
        "tableStored": False,
    }
    try:
        sha256, total, attrs = fetch_measure(url, timeout=timeout)
    except Exception as exc:  # fetch failure is exit 2, never a pass
        receipt["status"] = "fetch-failure"
        receipt["error"] = "%s: %s" % (type(exc).__name__, exc)
        return 2, receipt
    receipt["fetched"] = {
        "sha256": sha256,
        "bytes": total,
        "version": attrs.get("version"),
        "revisionDate": attrs.get("revision-date"),
    }
    match = (
        sha256 == expected_sha256
        and total == expected_bytes
        and attrs.get("version") == expected_version
        and attrs.get("revision-date") == expected_revision_date
    )
    receipt["status"] = "match" if match else "drift"
    if not match:
        receipt["response"] = (
            "freeze UCUM coverage claims; re-measure denominator and "
            "coverage against the new instance; Talitha independent "
            "gate; re-pin only on David's word. Never silently.")
    return (0 if match else 1), receipt


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--url", default=PIN_URL)
    parser.add_argument("--expected-sha256", default=PIN_SHA256)
    parser.add_argument("--expected-bytes", type=int, default=PIN_BYTES)
    parser.add_argument("--expected-version", default=PIN_VERSION)
    parser.add_argument("--expected-revision-date",
                        default=PIN_REVISION_DATE)
    parser.add_argument("--timeout", type=float, default=30)
    parser.add_argument("--json", action="store_true",
                        help="print the receipt as JSON (default)")
    args = parser.parse_args(argv)
    code, receipt = check(
        url=args.url,
        expected_sha256=args.expected_sha256,
        expected_bytes=args.expected_bytes,
        expected_version=args.expected_version,
        expected_revision_date=args.expected_revision_date,
        timeout=args.timeout,
    )
    print(json.dumps(receipt, indent=2, sort_keys=True))
    return code


if __name__ == "__main__":
    sys.exit(main())
