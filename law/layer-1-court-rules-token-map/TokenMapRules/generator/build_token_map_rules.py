#!/usr/bin/env python3
"""Token map (concordance) of the Washington court rules, Law Steward Layer 1 (census v3): generator.

Usage: python3 -I generator/build_token_map_rules.py <package-root>

Reads the corrected census from census/ (the five input hashes are checked first; a mismatch stops), and writes:
  token-map-rules.json          the map
  TokenMapRules/Data/*.lean     the unit streams and the map as held data (built directly as kernel terms)
  TokenMapRules/Checks/*.lean   the per-segment completeness checks and per-chunk soundness and count checks
  TokenMapRules/Proofs.lean     the compositions and the three statements
Re-running reproduces every output byte for byte.
"""
import hashlib, json, re, sys
from pathlib import Path

PINS = {
    "rules-census.json": "dfa55cd773ca83e9129cc54af459212e039fcb5efc659ddde6a145c9697280a4",
    "rules-body-tokens.json": "f26e8fdc91a18ce1b60732668888bfcdb9ab65c13a612a0798d765177db1c098",
    "rules-apparatus-tokens.json": "7f7fd1ac3148e8e2c28df3a10f2fbc74beb11455fa1e70c640952716cd145c33",
    "rules-book-superior-tokens.json": "2d0b85ab8e96944f7c7a6ecf5e27c4d29969e473e028af185136586f5431c63f",
    "rules-book-district-tokens.json": "80df8091ca88806255c67956a246e0479a8171d8d3dd3020af98c3c80a80b72e",
}
ORDER = ["CrR", "CrRLJ", "ER", "JuCR", "RAP", "RALJ", "IRLJ", "GR",
         "Thurston Superior (combined)", "Thurston Superior (individual PDFs)", "Thurston District (combined)"]
TOTAL = 316403
WB, SEG = 64, 1024            # words per block, words per segment (16 blocks)
OB, OG = 64, 2048             # occurrences per block, per group (32 blocks)
EC1, EC2 = 32, 32             # entries per chunk, chunks per superchunk
DATA_MOD = 60000              # tokens (or occurrences) per data module
CHECK_MOD = 12000             # positions (or occurrences) checked per check module
SOUND_DECIDE = 4096           # occurrences per soundness decision at most

def esc(w): return '"' + w.replace("\\", "\\\\").replace('"', '\\"') + '"'

def load(src):
    for f, h in PINS.items():
        got = hashlib.sha256((src / f).read_bytes()).hexdigest()
        if got != h: sys.exit(f"HASH MISMATCH {f}: {got} != {h}. Stopping.")
    C = json.load(open(src / "rules-census.json"))["books"]
    B = json.load(open(src / "rules-body-tokens.json")); A = json.load(open(src / "rules-apparatus-tokens.json"))
    BK = {"Thurston Superior (combined)": json.load(open(src / "rules-book-superior-tokens.json")),
          "Thurston District (combined)": json.load(open(src / "rules-book-district-tokens.json"))}
    units = []   # (book, label, stream)
    for b in ORDER:
        if b in BK:
            for r in C[b]["rules"]:
                x = BK[b][r]; units.append((b, r, x["title"] + x["body"] + x["hist"] + x["note"]))
        else:
            for r in C[b]:
                x = {"body": B[b][r], **A[b][r]}
                lab = f"{b} {r}" if b in ORDER[:8] else re.match(r"(L[A-Za-z]+ [\d.]+[A-Z]?)", r).group(1)
                for k, ck in [("title", "title_words"), ("body", "body_words"), ("hist", "hist_words"), ("note", "note_words")]:
                    assert len(x[k]) == C[b][r][ck], (b, r, k)
                units.append((b, lab, x["title"] + x["body"] + x["hist"] + x["note"]))
    assert len(units) == 793 and sum(len(s) for _, _, s in units) == TOTAL
    assert len({(b, l) for b, l, _ in units}) == 793
    return units

class Mods:
    def __init__(self, root, prefix, header, limit):
        self.root, self.prefix, self.header, self.limit = root, prefix, header, limit
        self.names, self.cur, self.vol = [], [], 0
    def add(self, lines, vol):
        if self.cur and self.vol + vol > self.limit: self.flush()
        self.cur += lines; self.vol += vol
    def flush(self):
        if not self.cur: return
        n = f"{self.prefix}{len(self.names)}"; self.names.append(n)
        (self.root / f"{n}.lean").write_text(self.header + "\n".join(self.cur) + "\nend TokenMapRules\n", encoding="utf-8")
        self.cur, self.vol = [], 0

def main(root):
    root = Path(root); src = root / "census"
    units = load(src)
    occ = {}
    for ui, (_, _, ws) in enumerate(units):
        for p, t in enumerate(ws, 1): occ.setdefault(t, []).append((ui, p))
    toks = sorted(occ)
    kof = {t: k for k, t in enumerate(toks)}
    jof = {}
    for t in toks:
        for j, up in enumerate(occ[t]): jof[up] = j
    # ---------------- JSON
    lines = ["{",
             ' "corpus": "Washington court rules, Law Steward Layer 1, census v3 (corrected): four books, 793 units",',
             ' "inputs": {' + ", ".join(f'"{f}": "{h}"' for f, h in PINS.items()) + "},",
             ' "stream": "a unit\'s counted words in census order: title words, then body, then history, then notes; '
             'exact text as printed; positions 1-based across the concatenation",',
             ' "book_order": [' + ", ".join(json.dumps(b) for b in ORDER) + "],",
             ' "units": [' + ", ".join(f"[{json.dumps(b)}, {json.dumps(l)}]" for b, l, _ in units) + "],",
             f' "distinct_tokens": {len(toks)},', f' "occurrences": {TOTAL},', ' "index": {']
    for n, t in enumerate(toks):
        pairs = ", ".join(f"[{json.dumps(units[u][0])}, {json.dumps(units[u][1])}, {p}]" for u, p in occ[t])
        lines.append(f"  {json.dumps(t, ensure_ascii=False)}: [{pairs}]" + ("," if n < len(toks) - 1 else ""))
    lines += [" }", "}"]
    (root / "token-map-rules.json").write_text("\n".join(lines) + "\n", encoding="utf-8")
    # ---------------- Lean
    lean = root / "TokenMapRules"
    for d in ["Data", "Checks"]: (lean / d).mkdir(parents=True, exist_ok=True)
    GEN = ("Generated by generator/build_token_map_rules.py from the corrected census (rules-census.json SHA-256 "
           + PINS["rules-census.json"] + "); do not edit by hand.")
    DH = "import TokenMapRules.Core\n\n/-! {doc}\n" + GEN + " -/\n\nnamespace TokenMapRules\n"
    # unit streams: blocks of 64 words, segments of 16 blocks
    wm = Mods(lean / "Data", "Words", DH.format(doc="Unit streams as held: blocks of 64 words, segments of 1,024."), DATA_MOD)
    segs_of = []
    for u, (_, lab, ws) in enumerate(units):
        L = []; segs = []
        for s in range(0, max(1, (len(ws) + SEG - 1) // SEG)):
            sw = ws[s * SEG:(s + 1) * SEG]; bl = []
            for b in range(0, (len(sw) + WB - 1) // WB):
                L.append(f"str_list w{u}_{s}_{b} := [" + ", ".join(esc(w) for w in sw[b * WB:(b + 1) * WB]) + "]")
                bl.append(f"w{u}_{s}_{b}")
            L.append(f"noncomputable def g{u}_{s} : List (List String) := [{', '.join(bl)}]")
            segs.append(f"g{u}_{s}")
        L.append(f"/-- Unit {u}: {units[u][0]}, {lab} ({len(ws)} words). -/\n"
                 f"noncomputable def U{u} : Unit' := [{', '.join(segs)}]")
        segs_of.append(len(segs))
        wm.add(L, len(ws))
    wm.flush()
    out = ["".join(f"import TokenMapRules.Data.{n}\n" for n in wm.names),
           "/-! The 793 units, in census order (book order, then the census order of each book). " + GEN + " -/\n",
           "namespace TokenMapRules\n",
           "noncomputable def UB : List Unit' := [" + ", ".join(f"U{u}" for u in range(len(units))) + "]\n",
           "/-- Each unit's book and census label, in the same order. -/\ndef unitLabels : List (String × String) := [" +
           ", ".join(f"({esc(b)}, {esc(l)})" for b, l, _ in units) + "]\n",
           "end TokenMapRules\n"]
    (lean / "Data" / "Units.lean").write_text("\n".join(out), encoding="utf-8")
    # entries
    em = Mods(lean / "Data", "Occ", DH.format(doc="The map's entries as held: occurrences in blocks of 64, groups of 32 blocks."), DATA_MOD)
    groups_of = []
    for k, t in enumerate(toks):
        o = occ[t]; L = []; gs = []
        for g in range(0, (len(o) + OG - 1) // OG):
            go = o[g * OG:(g + 1) * OG]; bl = []
            for b in range(0, (len(go) + OB - 1) // OB):
                L.append(f"nat_pairs q{k}_{g}_{b} := [" + ", ".join(f"({u}, {p})" for u, p in go[b * OB:(b + 1) * OB]) + "]")
                bl.append(f"q{k}_{g}_{b}")
            L.append(f"noncomputable def qg{k}_{g} : List (List (Nat × Nat)) := [{', '.join(bl)}]")
            gs.append(f"qg{k}_{g}")
        L.append(f"noncomputable def e{k} : Entry := ({esc(t)}, [{', '.join(gs)}])")
        groups_of.append(len(gs))
        em.add(L, len(o))
    em.flush()
    nch = (len(toks) + EC1 - 1) // EC1; nsup = (nch + EC2 - 1) // EC2
    out = ["".join(f"import TokenMapRules.Data.{n}\n" for n in em.names),
           "/-! The map as held: entries in chunks of 32, chunks in superchunks of 32. " + GEN + " -/\n",
           "namespace TokenMapRules\n"]
    for c in range(nch):
        out.append(f"noncomputable def ec{c} : List Entry := [" + ", ".join(f"e{k}" for k in range(c * EC1, min((c + 1) * EC1, len(toks)))) + "]")
    for s in range(nsup):
        out.append(f"noncomputable def es{s} : List (List Entry) := [" + ", ".join(f"ec{c}" for c in range(s * EC2, min((s + 1) * EC2, nch))) + "]")
    out.append("noncomputable def EC : List (List (List Entry)) := [" + ", ".join(f"es{s}" for s in range(nsup)) + "]\n")
    out.append("end TokenMapRules\n")
    (lean / "Data" / "Index.lean").write_text("\n".join(out), encoding="utf-8")
    # completeness certificates
    cm = Mods(lean / "Data", "Cert", DH.format(doc="Completeness certificates: for each position, where its entry and its "
              "occurrence slot sit in the held map, as ((((s·32 + c)·32 + e)·1024 + g)·32 + b)·64 + i."), DATA_MOD)
    def code(t, up):
        k = kof[t]; j = jof[up]
        s, c, e = k // (EC1 * EC2), (k // EC1) % EC2, k % EC1
        g, b, i = j // OG, (j % OG) // OB, j % OB
        assert s < 2 ** 30 and g < 1024
        return ((((s * 32 + c) * 32 + e) * 1024 + g) * 32 + b) * 64 + i
    for u, (_, _, ws) in enumerate(units):
        L = []; ks = []
        for s in range(segs_of[u]):
            sw = ws[s * SEG:(s + 1) * SEG]
            L.append(f"nat_list k{u}_{s} := [" + ", ".join(str(code(t, (u, s * SEG + n + 1))) for n, t in enumerate(sw)) + "]")
            ks.append(f"k{u}_{s}")
        L.append(f"noncomputable def CU{u} : List (List Nat) := [{', '.join(ks)}]")
        cm.add(L, len(ws))
    cm.flush()
    out = ["".join(f"import TokenMapRules.Data.{n}\n" for n in cm.names),
           "/-! The completeness certificates, unit by unit. " + GEN + " -/\n", "namespace TokenMapRules\n",
           "noncomputable def CB : List (List (List Nat)) := [" + ", ".join(f"CU{u}" for u in range(len(units))) + "]\n",
           "end TokenMapRules\n"]
    (lean / "Data" / "Certs.lean").write_text("\n".join(out), encoding="utf-8")
    # ---------------- checks
    CH = ("import TokenMapRules.Data.Units\nimport TokenMapRules.Data.Index\nimport TokenMapRules.Data.Certs\n\n/-! {doc}\n"
          + GEN + " -/\n\nset_option maxRecDepth 20000\n\nnamespace TokenMapRules\n")
    km = Mods(lean / "Checks", "Comp", CH.format(doc="Completeness checks, one decision per segment, and each unit's holding."), CHECK_MOD)
    for u, (_, _, ws) in enumerate(units):
        L = []
        for s in range(segs_of[u]):
            L.append(f"kernel_decide cs{u}_{s} : compRun EC {u} (g{u}_{s}).join k{u}_{s} {1 + SEG * s} = true")
        L.append(f"kernel_decide uok{u} : unitOK U{u} = true")
        term = "rfl"
        for s in reversed(range(segs_of[u])): term = f"andT cs{u}_{s} ({term})"
        L.append(f"kernel_thm cu{u} : (compSegs EC {u} U{u} CU{u} 1 && unitOK U{u}) = true := andT ({term}) uok{u}\n")
        km.add(L, len(ws) + 200)
    km.flush()
    sm = Mods(lean / "Checks", "Sound", CH.format(doc="Soundness checks: per chunk of entries, or per entry, or per group of "
              "a large entry; and each chunk's occurrence count."), CHECK_MOD)
    for c in range(nch):
        ks = list(range(c * EC1, min((c + 1) * EC1, len(toks))))
        vol = sum(len(occ[toks[k]]) for k in ks); L = []
        if vol <= SOUND_DECIDE:
            L.append(f"kernel_decide sc{c} : soundC UB ec{c} = true")
        else:
            terms = []
            for k in ks:
                n = len(occ[toks[k]])
                if n <= SOUND_DECIDE:
                    L.append(f"kernel_decide se{k} : soundGroups UB e{k}.1 e{k}.2 = true")
                else:
                    gt = "rfl"
                    for g in range(groups_of[k]):
                        L.append(f"kernel_decide sg{k}_{g} : soundRun UB {esc(toks[k])} (qg{k}_{g}).join = true")
                    for g in reversed(range(groups_of[k])): gt = f"andT sg{k}_{g} ({gt})"
                    L.append(f"kernel_thm se{k} : soundGroups UB e{k}.1 e{k}.2 = true := {gt}")
                terms.append(f"se{k}")
            t = "rfl"
            for x in reversed(terms): t = f"andT {x} ({t})"
            L.append(f"kernel_thm sc{c} : soundC UB ec{c} = true := {t}")
        L.append(f"kernel_decide oc{c} : occC ec{c} = {vol}\n")
        sm.add(L, vol + 50)
    sm.flush()
    # ---------------- compositions and statements
    cterm = "rfl"
    for u in reversed(range(len(units))): cterm = f"andT cu{u} ({cterm})"
    out = ["".join(f"import TokenMapRules.Checks.{n}\n" for n in km.names + sm.names),
           "/-! The checks composed, and the three statements. " + GEN + " -/\n",
           "set_option maxRecDepth 100000\n\nnamespace TokenMapRules\n",
           "/-- The corpus: the 793 unit streams (title words, body, history, notes, in census order). -/\n"
           "noncomputable def corpus : List (List String) := streams UB\n",
           "/-- The token map: every distinct token with its occurrences (unit, position), units numbered from 0 in census "
           "order, positions from 1. -/\nnoncomputable def tokenMap : List (String × List (Nat × Nat)) := index EC\n",
           f"kernel_thm comp_all : compUnits EC UB CB 0 = true := {cterm}\n"]
    for s in range(nsup):
        t = "rfl"
        for c in reversed(range(s * EC2, min((s + 1) * EC2, nch))): t = f"andT sc{c} ({t})"
        out.append(f"kernel_thm ss{s} : soundS UB es{s} = true := {t}")
    t = "rfl"
    for s in reversed(range(nsup)): t = f"andT ss{s} ({t})"
    out.append(f"kernel_thm sound_all : soundAll UB EC = true := {t}\n")
    sums = []
    for s in range(nsup):
        cs = list(range(s * EC2, min((s + 1) * EC2, nch)))
        tot = sum(len(occ[toks[k]]) for c in cs for k in range(c * EC1, min((c + 1) * EC1, len(toks))))
        rws = ", ".join([f"occS_cons, oc{c}" for c in cs] + ["occS_nil"])
        out.append(f"theorem os{s} : occS es{s} = {tot} := by\n  show occS [{', '.join(f'ec{c}' for c in cs)}] = {tot}\n"
                   f"  rw [{rws}]")
        sums.append(tot)
    assert sum(sums) == TOTAL
    rws = ", ".join([f"occAll_cons, os{s}" for s in range(nsup)] + ["occAll_nil"])
    out.append(f"theorem occ_all : occAll EC = {TOTAL} := by\n  show occAll [{', '.join(f'es{s}' for s in range(nsup))}] = {TOTAL}\n"
               f"  rw [{rws}]\n")
    out.append('''/-- **Soundness.** Every indexed occurrence is the token at that position in that unit's stream. -/
theorem soundness : ∀ e, e ∈ tokenMap → ∀ x, x ∈ e.2 → posAt corpus x.1 x.2 = some e.1 :=
  soundness_of UB EC CB comp_all sound_all

/-- **Completeness.** Every position of every unit's stream is indexed, under its own token. -/
theorem completeness : ∀ (u p : Nat) (t : String), posAt corpus u p = some t →
    ∃ occs, (t, occs) ∈ tokenMap ∧ (u, p) ∈ occs :=
  completeness_of UB EC CB comp_all
''')
    out.append(f'''/-- **Corollary.** The occurrences sum to {TOTAL:,}. -/
theorem occurrence_sum : occTotal tokenMap = {TOTAL} := (occTotal_index EC).trans occ_all
''')
    out.append("end TokenMapRules\n")
    (lean / "Proofs.lean").write_text("\n".join(out), encoding="utf-8")
    order = (["Commands", "Core"] + [f"Data.{n}" for n in wm.names + em.names + cm.names] +
             ["Data.Units", "Data.Index", "Data.Certs"] + [f"Checks.{n}" for n in km.names + sm.names] + ["Proofs"])
    (root / "generator" / "modules.txt").write_text("\n".join(order) + "\n")
    print("ok", len(units), TOTAL, len(toks), "words", len(wm.names), "occ", len(em.names), "cert", len(cm.names),
          "comp", len(km.names), "sound", len(sm.names), "chunks", nch, "super", nsup)

if __name__ == "__main__":
    main(sys.argv[1])
