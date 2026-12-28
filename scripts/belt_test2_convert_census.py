#!/usr/bin/env python3
"""Belt test 2 (2026-12-27): Steward conversion vs ucum-lhc factors.

Denominator codes: distinct essence-valid (VALID /
DIMENSION-MISMATCH) UCUM-coded codes, union of FHIR R4/R6
published-examples census TSVs (expected 65). Candidate pairs:
all ordered A != B. Scorer: ucum-lhc 8.0.1 convertUnitTo(A,1,B);
admitted iff status == 'succeeded', toVal is the expected factor.
Pairs whose annotation {...} multisets differ are unscored
secondary (essence annotations are comments; scorer silent on
grain), printed separately, never pooled. Steward side:
Measure.convertValue <1,1> A B. Agreement: some <n,d>, d>0,
|n/d - toVal| <= 1e-6*|toVal| (toVal=0 requires n=0).
Frozen wrong-if: PASS iff scored agreement >= 0.90, else FAIL.
Pre-registration SHA-256
83d5c1734bdb3a21d6fcf5431970e7c8bf35d7186973aa973124f9a56ef81664
frozen 2026-12-27 16:52 PST before either side was run.

Usage:
  python3 scripts/belt_test2_convert_census.py --emit-pairs > pairs.json
  node scripts/belt_test2_lhc.js pairs.json lhc.json   # needs @lhncbc/ucum-lhc
  python3 scripts/belt_test2_convert_census.py --emit-lean lhc.json > BeltTest2.lean
  lake env lean BeltTest2.lean > lean_out.txt          # in Steward/ package dir
  python3 scripts/belt_test2_convert_census.py --score lhc.json lean_out.txt
Optional: --census-dir DIR (default <repo>/fhir/census).
"""
import ast
import collections
import json
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
FILES = ["census2.tsv", "r6-census2.tsv"]
VALID = ("VALID", "DIMENSION-MISMATCH")


def load_codes(census_dir):
    codes = {}
    for name in FILES:
        for line in (census_dir / name).read_text().splitlines():
            _path, _dt, code, verdict, _detail = line.split("\t")
            if verdict in VALID:
                codes.setdefault(code, set()).add(verdict)
    return sorted(codes)


def annotations(code):
    return sorted(re.findall(r"\{[^}]*\}", code))


def main(argv):
    census_dir = ROOT / "fhir" / "census"
    if "--census-dir" in argv:
        i = argv.index("--census-dir")
        census_dir = pathlib.Path(argv[i + 1])
        argv = argv[:i] + argv[i + 2:]
    codes = load_codes(census_dir)
    if len(codes) != 65:
        print(f"ABORT: {len(codes)} essence-valid codes, expected 65",
              file=sys.stderr)
        return 1
    if "--emit-pairs" in argv:
        pairs = [[a, b] for a in codes for b in codes if a != b]
        print(json.dumps({"codes": codes, "pairs": pairs}))
        return 0
    if "--emit-lean" in argv:
        lhc = json.loads(pathlib.Path(
            argv[argv.index("--emit-lean") + 1]).read_text())
        admitted = [(r["from"], r["to"]) for r in lhc
                    if r["status"] == "succeeded"]
        print("import Steward.Measure")
        print("open Steward.Measure")
        print("def pairs : List (String × String) := [")
        for a, b in admitted:
            print(f"  ({json.dumps(a)}, {json.dumps(b)}),")
        print("]")
        print("#eval pairs.map (fun p => (p.1, p.2, "
              "(convertValue ⟨1, 1⟩ p.1 p.2).map "
              "(fun e => (e.num, e.den))))")
        return 0
    if "--score" in argv:
        i = argv.index("--score")
        lhc = json.loads(pathlib.Path(argv[i + 1]).read_text())
        text = pathlib.Path(argv[i + 2]).read_text()
        # Lean #eval prints [(a, b, some (n, d)), (a, b, none), ...]
        res = {}
        for a, b, v in ast.literal_eval(
                text.replace("some", "").replace("none", "None")):
            res[(a, b)] = v
        admitted = [r for r in lhc if r["status"] == "succeeded"]
        scored = [r for r in admitted
                  if annotations(r["from"]) == annotations(r["to"])]
        secondary = [r for r in admitted if r not in scored]

        def judge(rows):
            agree, refused, factor = 0, [], []
            for r in rows:
                v = res[(r["from"], r["to"])]
                if v is None:
                    refused.append(r)
                    continue
                n, d = v
                if d <= 0:
                    factor.append((r, v))
                elif r["toVal"] == 0:
                    if n == 0:
                        agree += 1
                    else:
                        factor.append((r, v))
                elif abs(n / d - r["toVal"]) <= 1e-6 * abs(r["toVal"]):
                    agree += 1
                else:
                    factor.append((r, v))
            return agree, refused, factor

        agree, refused, factor = judge(scored)
        total = len(scored)
        print(f"codes {len(codes)} candidate ordered pairs "
              f"{len(codes) * (len(codes) - 1)}")
        print(f"ucum-lhc admitted {len(admitted)}; scored "
              f"(annotation-equal) {total}; secondary "
              f"(annotation-differing) {len(secondary)}")
        print(f"scored agreement {agree}/{total} = "
              f"{100 * agree / total:.2f}%")
        print("PASS" if agree / total >= 0.90 else "FAIL",
              "(frozen line >= 90%)")
        print(f"disagreements: REFUSED {len(refused)}, "
              f"FACTOR {len(factor)}")
        for r in refused:
            print(f"  REFUSED {r['from']} -> {r['to']} "
                  f"(ucum-lhc factor {r['toVal']})")
        for r, v in factor:
            print(f"  FACTOR {r['from']} -> {r['to']} "
                  f"ucum-lhc {r['toVal']} steward {v[0]}/{v[1]}"
                  f" = {v[0] / v[1] if v[1] else 'inf'}")
        s_agree, s_ref, s_fac = judge(secondary)
        print(f"secondary (unscored): agreement {s_agree}/"
              f"{len(secondary)}, REFUSED {len(s_ref)}, "
              f"FACTOR {len(s_fac)}")
        for r in s_ref:
            print(f"  secondary REFUSED {r['from']} -> {r['to']} "
                  f"(ucum-lhc factor {r['toVal']})")
        for r, v in s_fac:
            print(f"  secondary FACTOR {r['from']} -> {r['to']} "
                  f"ucum-lhc {r['toVal']} steward {v}")
        return 0
    print(f"{len(codes)} essence-valid codes")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
