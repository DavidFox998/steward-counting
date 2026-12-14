#!/usr/bin/env python3
"""Numbers in the Psalms (David order 2026-12-13 23:00 PST).

DECLARATION (fixed before counting):
Source: WLC 4.20 Ps.xml via OSHB morphhb, freeze SHA-256
  f8ca52eb40aff5bbcc69f5d9a4e6a668d93a5756d616e233986fa6602abec334
  (same freeze as Acrostics/Liturgy/DivineNames/Vocabulary).
  WLC text public domain; OSHB morphology CC BY 4.0.
Unit: main-text <w> element; words inside <note> (ketiv/qere variants)
  excluded. Superscription in verse 1 included (sheminit, "the eighth",
  lives there). Lemma grain: content-lemma segment of the OSHB lemma
  attribute, base Strong number (subletter/'+' stripped); inseparable
  prefixes excluded.
Primary panel: declared numeral lexicon below — cardinals one..ten,
  -teen (asar), tens twenty..ninety, hundred, thousand, myriad
  (revavah/ribbo), sevenfold (shiv'atayim), ordinals first..tenth
  (incl. sheminit 8067). Sense not adjudicated: eleph counted as the
  numeral lemma wherever it stands; rishon "first/former" likewise.
Cross-check panel (never merged): tokens whose OSHB morph segment is
  Ac (cardinal) or Ao (ordinal) — morphology's own numeral tag.
Secondary panels (never merged): dor "generation" 1755, pa'am
  "time/foot" 6471, yachid "only" 3173 — number-adjacent, counted apart.
Books: I 1-41, II 42-72, III 73-89, IV 90-106, V 107-150.
Prover limit: Lean proves relations over extracted tables, not extraction.
"""
import collections, hashlib, json, re, sys
import xml.etree.ElementTree as ET
from pathlib import Path

LEXICON = {  # base Strong -> (value label, gloss)
 "259": ("1", "echad one"), "8147": ("2", "shnayim two"),
 "7969": ("3", "shalosh three"), "702": ("4", "arba four"),
 "2568": ("5", "chamesh five"), "8337": ("6", "shesh six"),
 "7651": ("7", "sheva seven"), "8083": ("8", "shemoneh eight"),
 "8672": ("9", "tesha nine"), "6235": ("10", "eser ten"),
 "6240": ("-teen", "asar (in 11-19)"), "6242": ("20", "esrim twenty"),
 "7970": ("30", "sheloshim thirty"), "705": ("40", "arbaim forty"),
 "2572": ("50", "chamishim fifty"), "8346": ("60", "shishim sixty"),
 "7657": ("70", "shivim seventy"), "8084": ("80", "shemonim eighty"),
 "8673": ("90", "tishim ninety"), "3967": ("100", "meah hundred"),
 "505": ("1000", "eleph thousand"), "7233": ("10000", "revavah myriad"),
 "7239": ("10000", "ribbo myriad"), "7659": ("x7", "shiv'atayim sevenfold"),
 "7223": ("1st", "rishon first"), "8145": ("2nd", "sheni second"),
 "7992": ("3rd", "shelishi third"), "7243": ("4th", "revii fourth"),
 "2549": ("5th", "chamishi fifth"), "8345": ("6th", "shishi sixth"),
 "7637": ("7th", "shevi'i seventh"), "8066": ("8th", "shemini eighth"),
 "8067": ("8th", "sheminit the eighth (musical)"),
 "8671": ("9th", "teshi'i ninth"), "6224": ("10th", "asiri tenth"),
}
SECONDARY = {"1755": "dor generation", "6471": "pa'am time", "3173": "yachid only"}
BOOKS = [(1, 41), (42, 72), (73, 89), (90, 106), (107, 150)]

def book(p):
    return next(i + 1 for i, (a, b) in enumerate(BOOKS) if a <= p <= b)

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
    lemma_count = collections.Counter()
    locations = collections.defaultdict(list)
    per_psalm = collections.Counter()
    per_book = collections.Counter()
    secondary = collections.Counter()
    secondary_book = collections.defaultdict(collections.Counter)
    morph_panel = []
    tokens = 0
    for v in root.iter():
        if not v.tag.endswith("}verse"):
            continue
        ref = v.get("osisID")  # Ps.<psalm>.<verse>
        psalm = int(ref.split(".")[1])
        for w in v.iter():
            if not w.tag.endswith("}w") or in_note(w):
                continue
            tokens += 1
            if re.search(r"(H|/)A[co][a-z]", w.get("morph", "")):
                morph_panel.append([ref, w.get("lemma"), w.get("morph")])
            for seg in (w.get("lemma") or "").split("/"):
                base = seg.split()[0].rstrip("+") if seg.split() else ""
                if base in LEXICON:
                    lemma_count[base] += 1
                    locations[base].append(ref)
                    per_psalm[psalm] += 1
                    per_book[book(psalm)] += 1
                elif base in SECONDARY:
                    secondary[base] += 1
                    secondary_book[base][book(psalm)] += 1
    out = {
        "freeze_sha256": sha, "tokens": tokens,
        "lexicon": {k: {"value": v[0], "gloss": v[1], "count": lemma_count[k],
                        "locations": locations[k]} for k, v in LEXICON.items()},
        "primary_total": sum(lemma_count.values()),
        "per_psalm_nonzero": {str(k): per_psalm[k] for k in sorted(per_psalm)},
        "psalms_with_numeral": len(per_psalm),
        "per_book": [per_book[i] for i in range(1, 6)],
        "absent": [k for k in LEXICON if lemma_count[k] == 0],
        "morph_panel_count": len(morph_panel), "morph_panel": morph_panel,
        "secondary": {k: {"gloss": SECONDARY[k], "count": secondary[k],
                          "per_book": [secondary_book[k][i] for i in range(1, 6)]}
                      for k in SECONDARY},
    }
    print(json.dumps(out, indent=1, ensure_ascii=False))
    return out

if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "Ps.xml")
