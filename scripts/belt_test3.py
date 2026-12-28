#!/usr/bin/env python3
"""Belt test 3: UCUM essence atoms -> essence definition target,
Steward convertValue vs ucum-lhc. See ../PREREGISTRATION.md (frozen
before the run; SHA-256 in ../PREREGISTRATION.sha256).

Usage:
  belt_test3.py extract ESSENCE_XML pairs.json
  belt_test3.py emit-lean pairs.json BeltTest3.lean   (all 313 pairs)
  belt_test3.py score pairs.json lhc.json lean_out.txt results.tsv
Essence XML is read from its pinned local path, never copied here.
"""
import json, re, sys
import xml.etree.ElementTree as ET

NS = "{http://unitsofmeasure.org/ucum-essence}"

def extract(xml_path, out):
    root = ET.parse(xml_path).getroot()
    assert root.get("version") == "2.3", root.attrib
    pairs = []
    for u in root:
        if u.tag != NS + "unit":
            continue
        v = u.find(NS + "value")
        assert v is not None and v.get("Unit"), u.get("Code")
        pairs.append({
            "from": u.get("Code"), "to": v.get("Unit"),
            "essence_value": v.get("value"),
            "isSpecial": u.get("isSpecial") == "yes",
            "isArbitrary": u.get("isArbitrary") == "yes",
            "isMetric": u.get("isMetric") == "yes",
        })
    codes = [p["from"] for p in pairs]
    assert len(pairs) == 313 and len(set(codes)) == 313, len(pairs)
    json.dump({"pairs": pairs}, open(out, "w"), indent=1)
    print("extracted", len(pairs), "unique atom pairs")

def lean_str(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'

def emit_lean(pairs_path, out):
    pairs = json.load(open(pairs_path))["pairs"]
    lines = ["import Steward.Measure", "open Steward.Measure",
             "def pairs : List (String × String) := ["]
    lines += [f"  ({lean_str(p['from'])}, {lean_str(p['to'])}),"
              for p in pairs]
    lines.append("]")
    lines.append("#eval pairs.map (fun p => (p.1, p.2, "
                 "(convertValue ⟨1, 1⟩ p.1 p.2).map "
                 "(fun e => (e.num, e.den))))")
    open(out, "w").write("\n".join(lines) + "\n")
    print("lean pairs", len(pairs))

def parse_lean(text):
    # rows: ("A", "B", some (n, d)) or ("A", "B", none)
    row = re.compile(r'\("((?:[^"\\]|\\.)*)", "((?:[^"\\]|\\.)*)", '
                     r'(?:some \((-?\d+), (-?\d+)\)|(none))\)')
    out = {}
    for m in row.finditer(text):
        a = m.group(1).replace('\\"', '"').replace("\\\\", "\\")
        out[a] = None if m.group(5) else (int(m.group(3)), int(m.group(4)))
    return out

def score(pairs_path, lhc_path, lean_path, tsv_out):
    pairs = json.load(open(pairs_path))["pairs"]
    lhc = {r["from"]: r for r in json.load(open(lhc_path))}
    lean = parse_lean(open(lean_path).read())
    assert len(lean) == len(pairs), (len(lean), len(pairs))
    rows, admitted, agree = [], 0, 0
    for p in pairs:
        r, s = lhc[p["from"]], lean[p["from"]]
        if r["status"] != "succeeded":
            verdict = "LHC-REFUSED"
        else:
            admitted += 1
            if s is None:
                verdict = "REFUSED"
            else:
                n, d = s
                ok = (n == 0) if r["toVal"] == 0 else \
                    abs(n / d - r["toVal"]) <= 1e-6 * abs(r["toVal"])
                verdict = "AGREE" if ok else "FACTOR"
                agree += ok
        rows.append({**p, "lhc_status": r["status"],
                     "lhc_toVal": r["toVal"],
                     "steward": None if s is None else f"{s[0]}/{s[1]}",
                     "verdict": verdict})
    with open(tsv_out, "w") as f:
        f.write("from\tto\tessence_value\tisSpecial\tisArbitrary\t"
                "isMetric\tlhc_status\tlhc_toVal\tsteward\tverdict\n")
        for r in rows:
            f.write("\t".join(str(r[k]) for k in
                    ["from", "to", "essence_value", "isSpecial",
                     "isArbitrary", "isMetric", "lhc_status",
                     "lhc_toVal", "steward", "verdict"]) + "\n")
    print(f"admitted {admitted} agree {agree} "
          f"rate {agree/admitted:.4f} "
          f"{'PASS' if agree/admitted >= 0.90 else 'FAIL'}")
    for v in ["REFUSED", "FACTOR", "LHC-REFUSED"]:
        sel = [r for r in rows if r["verdict"] == v]
        print(f"\n{v} {len(sel)}")
        for r in sel:
            print(f"  {r['from']} -> {r['to']}  lhc={r['lhc_toVal']} "
                  f"steward={r['steward']} "
                  f"special={r['isSpecial']} arb={r['isArbitrary']}")
    for flag in ["isSpecial", "isArbitrary", "isMetric"]:
        for val in [True, False]:
            sel = [r for r in rows if r[flag] == val
                   and r["verdict"] != "LHC-REFUSED"]
            if sel:
                a = sum(r["verdict"] == "AGREE" for r in sel)
                print(f"{flag}={val}: {a}/{len(sel)}")

if __name__ == "__main__":
    cmd, args = sys.argv[1], sys.argv[2:]
    {"extract": extract, "emit-lean": emit_lean,
     "score": score}[cmd](*args)
