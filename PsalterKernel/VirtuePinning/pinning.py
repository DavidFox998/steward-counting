#!/usr/bin/env python3
"""Virtue pinning counter — Psalter, pass 1 (declared grain).

Counts virtue roots in the house's counted Hebrew Psalter
(Corpus/Editions/tanakh/27-Ps.tsv, morphhb). A token counts for
an entry when it contains one of the entry's surfaces and none
of its exclusions. Prints verses-containing and occurrences
per entry. The grain and its known misses are declared in
DECLARATION.md; the expected output is banked in RESULTS.md.

Usage: python3 pinning.py [path-to-27-Ps.tsv]
"""
import csv, sys
from collections import Counter

# name, gloss, surfaces, exclusions, flag
LEXICON = [
    ("hesed",   "lovingkindness",        ["חסד"], [], ""),
    ("tsedeq",  "righteousness",         ["צדק"], [], ""),
    ("mishpat", "justice",               ["משפט"], [], ""),
    ("tsaddiq", "the righteous one",     ["צדיק"], [], ""),
    ("hasah",   "take refuge (family)",  ["חסה", "חסי", "יחס"], [], "suffix surfaces included"),
    ("batach",  "trust",                 ["בטח"], [], ""),
    ("qavah",   "wait (family)",         ["קוה", "קוי", "יקו"], [], "suffix surfaces included"),
    ("yirah",   "fear/awe (family)",     ["ירא"], [], "FLAG: a few 'and he saw' forms share the consonants at this grain"),
    ("tov",     "good/goodness",         ["טוב"], [], ""),
    ("simchah", "joy (family)",          ["שמח"], [], ""),
    ("ahav",    "love (family)",         ["אהב"], [], ""),
    ("emet",    "truth",                 ["אמת"], [], ""),
    ("yashar",  "upright",               ["ישר"], ["ישראל", "ישרון"], "name contamination excluded"),
    ("tamim",   "blameless",             ["תמי"], [], ""),
    ("anav",    "humble/afflicted grain", ["ענו"], [], "FLAG: the humble and the afflicted share this root; one grain in pass 1"),
    ("shalom",  "peace",                 ["שלום"], [], ""),
    ("racham",  "compassion (family)",   ["רחמ"], [], ""),
    ("tiqvah",  "hope (all surfaces)",   ["תקו"], [], "suffix surfaces included"),
    ("todah",   "thanksgiving (noun)",   ["תודה"], [], "verb family deferred: הוד is contaminated by Judah/majesty (DECLARATION F3)"),
    ("emunah",  "faithfulness (noun)",   ["אמונה"], [], ""),
    ("chanan",  "grace (surface 1)",     ["חנן"], [], "plus the standalone noun חן counted below in the run"),
    ("tachanun","supplication (surface 2 of grace)", ["תחנ"], [], ""),
    ("selach",  "forgive (verb)",        ["סלח"], [], ""),
    ("selichah","forgiveness (noun)",    ["סליח"], [], ""),
    ("rasha",   "the wicked",            ["רשע"], [], ""),
    ("sheqer",  "falsehood",             ["שקר"], [], ""),
    ("gaavah",  "pride (family)",        ["גאו"], [], ""),
]

def main():
    path = sys.argv[1] if len(sys.argv) > 1 else "Corpus/Editions/tanakh/27-Ps.tsv"
    rows = list(csv.DictReader(open(path, encoding="utf-8"), delimiter="\t"))
    print(f"verse rows: {len(rows)}")
    for name, gloss, surfaces, exclusions, flag in LEXICON:
        verses = occ = 0
        for row in rows:
            n = 0
            for tok in row["letters"].split():
                if any(s in tok for s in surfaces) and not any(x in tok for x in exclusions):
                    n += 1
            if n:
                verses += 1; occ += n
        extra = f"  [{flag}]" if flag else ""
        print(f"{name} ({gloss}): verses {verses}, occurrences {occ}{extra}")
    # standalone grace noun חן (whole token or suffixed הגוף forms as banked)
    verses = occ = 0
    for row in rows:
        n = sum(1 for t in row["letters"].split()
                if "חנן" not in t and (t == "חן" or t.endswith("חן") or "החן" in t))
        if n: verses += 1; occ += n
    print(f"chen (grace, standalone noun): verses {verses}, occurrences {occ}")

if __name__ == "__main__":
    main()
