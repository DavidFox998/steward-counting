#!/usr/bin/env python3
"""Seeded JSONL / pipeline-chain mutation fuzz for validate-batch.

Denominator declared BEFORE running (2026-12-26):
seed 20261226, N=2000 mutated batches. Each batch = valid
westport pipeline chain (3 nodes) + 1 measure receipt,
mutated by exactly one operator chosen by seeded RNG:
tamper-hash, break-parent, relabel-proved, grain-erase,
duplicate-node, truncate-line, flip-digit, drop-field,
extra-field, swap-lines, blank-line, unicode-inject.
Invariants: exit code in {0,1,2} (no crash/signal);
tamper-hash always exit 2; grain-erase and relabel-proved
never exit 0; failed nodes never chain is covered by
break-parent/duplicate-node never exit 0.
Counts are Measured; failures print operator + batch.
"""
import copy, json, random, subprocess, sys
sys.path.insert(0, "scripts")
import steward_gate as gate

PIN = "sha256:" + "a" * 64
BIN = sys.argv[1] if len(sys.argv) > 1 else \
    "Steward/.lake/build/bin/steward-receipt"
SEED, N = 20261226, 2000
OPS = ["tamper-hash","break-parent","relabel-proved","grain-erase",
       "duplicate-node","truncate-line","flip-digit","drop-field",
       "extra-field","swap-lines","blank-line","unicode-inject"]

def base_batch():
    lock_ft = gate.make_context_lock(
        timescale="UTC", duration_grain="si_second",
        leap_table_pin="sha256:" + "b"*64, horizontal_crs="NAD83",
        vertical_datum="MLLW", datum_pin="sha256:" + "c"*64,
        ucum_code="[ft_i]", unit_grain="physical")
    lock_m = {**lock_ft, "ucumCode": "m"}
    vdatum = "sha256:" + "d"*64
    lock_n = {**lock_m, "verticalDatum": "NAVD88", "datumPin": vdatum}
    chain = gate.build_pipeline_chain(
        initial_node_id="westport-gauge-ingest", source_pin=PIN,
        initial_mag="1245/100", initial_lock=lock_ft,
        steps=[{"node_id":"step-1","op_kind":"unitConvert",
                "parameter":"381/1250","output_lock":lock_m},
               {"node_id":"step-2","op_kind":"datumShift",
                "parameter":"-118262/100000","bridge_pin":vdatum,
                "output_lock":lock_n}])
    measure = gate.make_measure_receipt(
        source_pin=PIN, spec_version="UCUM-2.3-subset",
        grain="beats", in_mag=72, in_unit="{beats}/min",
        out_mag=4320, out_unit="{beats}/h")
    return chain + [measure]

def mutate(lines, op, rng):
    lines = list(lines)
    i = rng.randrange(len(lines))
    if op == "tamper-hash":
        d = json.loads(lines[1]); h = d["receiptHash"]
        d["receiptHash"] = h[:-1] + ("0" if h[-1] != "0" else "1")
        lines[1] = json.dumps(d)
    elif op == "break-parent":
        d = json.loads(lines[2]); d["parentHash"] = "sha256:" + "e"*64
        lines[2] = json.dumps(d)
    elif op == "relabel-proved":
        d = json.loads(lines[i]); d["claimLabel"] = "Proved"
        lines[i] = json.dumps(d)
    elif op == "grain-erase":
        d = json.loads(lines[3]); d["outUnit"] = "/h"; d["grain"] = "physical"
        lines[3] = json.dumps(d)
    elif op == "duplicate-node":
        lines.insert(2, lines[1])
    elif op == "truncate-line":
        lines[i] = lines[i][:rng.randrange(1, len(lines[i]))]
    elif op == "flip-digit":
        s = lines[i]; pos = [j for j,ch in enumerate(s) if ch.isdigit()]
        j = rng.choice(pos); lines[i] = s[:j] + str((int(s[j])+1)%10) + s[j+1:]
    elif op == "drop-field":
        d = json.loads(lines[i]); d.pop(rng.choice(list(d.keys())))
        lines[i] = json.dumps(d)
    elif op == "extra-field":
        d = json.loads(lines[i]); d["extraField"] = "x"
        lines[i] = json.dumps(d)
    elif op == "swap-lines":
        lines[1], lines[2] = lines[2], lines[1]
    elif op == "blank-line":
        lines.insert(i, "")
    elif op == "unicode-inject":
        lines[i] = lines[i][:5] + "µ" + lines[i][5:]
    return lines

def run(lines):
    p = subprocess.run([BIN, "validate-batch", "-"],
                       input="\n".join(lines) + "\n",
                       capture_output=True, text=True, timeout=30)
    return p.returncode

def main():
    base = [json.dumps(r) for r in base_batch()]
    assert run(base) == 0, "baseline batch must exit 0"
    rng = random.Random(SEED)
    from collections import Counter
    exits, failures = Counter(), []
    for n in range(N):
        op = OPS[rng.randrange(len(OPS))]
        lines = mutate(base, op, rng)
        try:
            rc = run(lines)
        except subprocess.TimeoutExpired:
            failures.append((n, op, "timeout")); continue
        exits[(op, rc)] += 1
        if rc not in (0, 1, 2):
            failures.append((n, op, f"crash exit {rc}"))
        elif op == "tamper-hash" and rc != 2:
            failures.append((n, op, f"tamper exit {rc} != 2"))
        elif op in ("grain-erase","relabel-proved","break-parent",
                    "duplicate-node") and rc == 0:
            failures.append((n, op, "should refuse, exit 0"))
    print(f"seed={SEED} N={N} baseline=exit0")
    for op in OPS:
        print(op, {rc: exits[(op,rc)] for rc in (0,1,2) if exits[(op,rc)]})
    print(f"invariant failures: {len(failures)}")
    for f in failures[:20]: print("FAIL", f)
    return 1 if failures else 0

if __name__ == "__main__":
    sys.exit(main())
