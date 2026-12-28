#!/usr/bin/env python3
"""Belt test 2026-12-27: Steward UCUM parser vs census verdicts.

Denominator: distinct UCUM-coded codes, union of FHIR R4/R6
published-examples census TSVs. Scorer: census verdict vs UCUM
essence v2.3. Frozen PASS line: distinct agreement >= 67/74.

Usage:
  python3 scripts/belt_test_ucum_census.py --emit-lean > /tmp/BeltTest.lean
  lake env lean /tmp/BeltTest.lean > /tmp/belt_out.txt
  python3 scripts/belt_test_ucum_census.py --score /tmp/belt_out.txt
"""
import ast
import collections
import json
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
CENSUS = ROOT / "fhir" / "census"
FILES = ["census2.tsv", "r6-census2.tsv"]
UCUM = ("VALID", "INVALID", "DIMENSION-MISMATCH")


def load():
    codes, occ = {}, {}
    for name in FILES:
        occ[name] = collections.Counter()
        for line in (CENSUS / name).read_text().splitlines():
            _path, _dt, code, verdict, _detail = line.split("\t")
            if verdict in UCUM:
                codes.setdefault(code, set()).add(verdict)
                occ[name][code] += 1
    return codes, occ


def emit_lean(codes):
    print("import Steward.UCUM")
    print("open Steward.UCUM")
    print("def codes : List String := [")
    for c in sorted(codes):
        print(f"  {json.dumps(c)},")
    print("]")
    print("#eval codes.map (fun c => (c, (parseUnitExpr c).isSome))")


def score(codes, occ, out_path):
    text = pathlib.Path(out_path).read_text()
    res = dict(ast.literal_eval(
        text.replace("true", "True").replace("false", "False")))
    dis = [c for c, v in codes.items()
           if res[c] != ("INVALID" not in v)]
    print(f"distinct agreement {len(codes) - len(dis)}/{len(codes)}"
          f" disagreements {sorted(dis)}")
    print("PASS" if len(codes) - len(dis) >= 67 else "FAIL",
          "(frozen line >= 67/74)")
    for name in FILES:
        tot = sum(occ[name].values())
        agree = sum(n for c, n in occ[name].items()
                    if res[c] == ("INVALID" not in codes[c]))
        print(f"{name} occurrence agreement {agree}/{tot}"
              f" = {100 * agree / tot:.2f}%")


if __name__ == "__main__":
    codes, occ = load()
    if "--emit-lean" in sys.argv:
        emit_lean(codes)
    elif "--score" in sys.argv:
        score(codes, occ, sys.argv[sys.argv.index("--score") + 1])
    else:
        print(f"{len(codes)} distinct UCUM-coded codes")
