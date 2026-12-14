#!/usr/bin/env python3
"""Verb stems in the Psalter (David order 2026-12-13 23:17 PST).

DECLARATION (fixed before counting):
Source: WLC 4.20 Ps.xml via OSHB morphhb, freeze SHA-256
  f8ca52eb40aff5bbcc69f5d9a4e6a668d93a5756d616e233986fa6602abec334
  (same freeze as Acrostics/Liturgy/DivineNames/Vocabulary/Numbers).
  WLC text public domain; OSHB morphology CC BY 4.0.
Unit: main-text <w> element; words inside <note> (ketiv/qere variants)
  excluded, ketiv stands (per Seams reconciliation 2026-12-13).
  Superscription in verse 1 included. A token counts once per verb
  morph segment it carries (segment grain, as Vocabulary/Numbers);
  inseparable prefixes are their own segments and never verbs.
  Segment spelling: first segment carries language letter (HVq...),
  later segments omit it (HC/Vqq3ms) -- a verb segment is HV<stem>
  in first position or V<stem> thereafter; counting HV only would
  miss every prefixed verb (caught in build, 2026-12-13).
Primary panel: the seven major stems by OSHB morph stem letter --
  q Qal, N Niphal, p Piel, P Pual, h Hiphil, H Hophal, t Hithpael.
Secondary panel (never merged): rare stems as tagged --
  o Polel, O Polal, r Hithpolel, m Poel, M Poal, Q Qal-passive,
  l Pilpel, j Pealal, f Hithpalpel, v Hishtaphel, z Hithpoel.
  Any other stem letter found is reported, not silently dropped.
Form panel (secondary, never merged): conjugation letter of every
  primary+rare verb segment -- p perfect, q sequential perfect,
  i imperfect, w sequential imperfect, v imperative, r participle,
  s passive participle, a infinitive absolute, c infinitive
  construct, h cohortative, j jussive.
Books: I 1-41, II 42-72, III 73-89, IV 90-106, V 107-150.
Sense not adjudicated: stem is the morphology's tag, not a claim
  about voice in any given verse (Qal can be passive in sense, etc.).
Prover limit: Lean proves relations over extracted tables, not extraction.
"""
import collections, hashlib, json, sys
import xml.etree.ElementTree as ET
from pathlib import Path

PRIMARY = [("q", "Qal"), ("N", "Niphal"), ("p", "Piel"), ("P", "Pual"),
           ("h", "Hiphil"), ("H", "Hophal"), ("t", "Hithpael")]
RARE = {"o": "Polel", "O": "Polal", "r": "Hithpolel", "m": "Poel",
        "M": "Poal", "Q": "Qal-passive", "l": "Pilpel", "j": "Pealal",
        "f": "Hithpalpel", "v": "Hishtaphel", "z": "Hithpoel"}
FORMS = {"p": "perfect", "q": "sequential perfect", "i": "imperfect",
         "w": "sequential imperfect", "v": "imperative",
         "r": "participle", "s": "passive participle",
         "a": "infinitive absolute", "c": "infinitive construct",
         "h": "cohortative", "j": "jussive"}
BOOKS = [(1, 41), (42, 72), (73, 89), (90, 106), (107, 150)]
PKEYS = [k for k, _ in PRIMARY]

def book(p):
    return next(i for i, (a, b) in enumerate(BOOKS) if a <= p <= b)

def main(src):
    data = Path(src).read_bytes()
    sha = hashlib.sha256(data).hexdigest()
    assert sha == "f8ca52eb40aff5bbcc69f5d9a4e6a668d93a5756d616e233986fa6602abec334", sha
    root = ET.fromstring(data)
    parent = {c: p for p in root.iter() for c in p}
    def in_note(e):
        while e in parent:
            e = parent[e]
            if e.tag.endswith("}note"):
                return True
        return False
    per_psalm = {p: collections.Counter() for p in range(1, 151)}
    rare_psalm = {p: collections.Counter() for p in range(1, 151)}
    rare_locations = collections.defaultdict(list)
    forms = collections.Counter()
    unknown = collections.Counter()
    tokens = 0
    verb_segments = 0
    for v in root.iter():
        if not v.tag.endswith("}verse"):
            continue
        ref = v.get("osisID")  # Ps.<psalm>.<verse>
        psalm = int(ref.split(".")[1])
        for w in v.iter():
            if not w.tag.endswith("}w") or in_note(w):
                continue
            tokens += 1
            for seg in (w.get("morph") or "").split("/"):
                # verb segment: HV<stem><form> first, V<stem><form> later
                if len(seg) >= 4 and seg[:2] == "HV":
                    stem, form = seg[2], seg[3]
                elif len(seg) >= 3 and seg[0] == "V":
                    stem, form = seg[1], seg[2]
                else:
                    continue
                if True:
                    verb_segments += 1
                    forms[form] += 1
                    if stem in PKEYS:
                        per_psalm[psalm][stem] += 1
                    elif stem in RARE:
                        rare_psalm[psalm][stem] += 1
                        rare_locations[stem].append(ref)
                    else:
                        unknown[stem] += 1
    per_book = [[sum(per_psalm[p][k] for p in range(a, b + 1)) for k in PKEYS]
                for a, b in BOOKS]
    rare_book = {k: [sum(rare_psalm[p][k] for p in range(a, b + 1))
                     for a, b in BOOKS] for k in RARE}
    out = {
        "freeze_sha256": sha, "tokens": tokens,
        "verb_segments": verb_segments,
        "primary_stems": [name for _, name in PRIMARY],
        "per_book": per_book,
        "totals": [sum(row[i] for row in per_book) for i in range(7)],
        "book_verb_totals": [sum(row) for row in per_book],
        "per_psalm": {str(p): [per_psalm[p][k] for k in PKEYS]
                      for p in range(1, 151)},
        "rare": {RARE[k]: {"code": k, "per_book": rare_book[k],
                           "total": sum(rare_book[k]),
                           "locations": rare_locations[k]} for k in RARE},
        "rare_total": sum(sum(v) for v in rare_book.values()),
        "forms": {FORMS.get(k, k): forms[k] for k in sorted(forms)},
        "unknown_stem_letters": dict(unknown),
    }
    print(json.dumps(out, indent=1, ensure_ascii=False))
    return out

if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "Ps.xml")
