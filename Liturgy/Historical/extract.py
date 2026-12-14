#!/usr/bin/env python3
"""Historical psalms 78, 105, 106, 136 (David order 2026-12-13 23:00 PST).

DECLARATION (fixed before counting):
Source: WLC 4.20 Ps.xml via OSHB morphhb, freeze SHA-256
  f8ca52eb40aff5bbcc69f5d9a4e6a668d93a5756d616e233986fa6602abec334
  (same freeze as Acrostics/Liturgy/DivineNames/Vocabulary).
  WLC text public domain; OSHB morphology CC BY 4.0.
Unit: token = main-text <w> element (note words excluded).
Lemma grain: content-lemma segment of the OSHB lemma attribute, full
  segment string, inseparable prefixes excluded (as Vocabulary build).

EVENT CATALOGUE (declared reading, tradition-labeled): 38 events in
canonical Torah/history sequence (creation; patriarchal covenant/land
promise; patriarchs sojourn; famine/Joseph sold; Joseph exalted;
descent to Egypt; multiplication/oppression; Moses/Aaron sent; the ten
plagues in Exodus order blood-frogs-gnats-flies-livestock-boils-hail-
locusts-darkness-firstborn; exodus departure; sea crossing; cloud/fire
guidance; manna; quail; water from rock; Torah established; golden
calf; wilderness craving; spies; Dathan/Abiram; Meribah; Sihon/Og;
Baal-Peor; land inheritance; peoples not destroyed/idolatry; child
sacrifice; Shiloh/ark; Ephraim rejected/Judah-Zion chosen; David
chosen). The code list EVENTS below is the declaration of record with
narrative loci; ranks are its 1-based positions. Event identification
in a psalm is a declared reading of the verse text (printed in
RESULTS.md with verse anchors), not a theorem; theorems are over the
declared lists.

MENTIONS: per psalm, (event rank, first verse) in verse order, repeats
kept (Ps 78 tells the sea twice). Generic wonders/covenant frames with
no specific event are not mentions. Ps 78:9 (Ephraim turning back) has
no agreed narrative locus: declared UNPLACED, excluded from order
panel, printed. Ps 106:41-47 (oppression/captivity/gathering prayer)
is a cycle/exile summary, declared UNPLACED likewise. Ps 136:23-25
(low estate, rescue, food for all flesh) is summary, UNPLACED.

ORDER MEASURE: for a mention rank sequence, inversions = pairs
(i<j, rank_i > rank_j); concordant = pairs rank_i < rank_j; ties =
equal ranks. Longest non-decreasing subsequence (LNDS) length.
Plague sub-panel: mentions of plague events only, same measures.

SHARED VOCABULARY: distinct content-lemma sets per psalm; pairwise
intersection/union (Jaccard as exact fraction), shared-by-all-four,
distinctive-to-one counts.

Prover limit: Lean proves order/vocabulary relations over the declared
mention lists and extracted counts, not the event identification or
the extraction. Whether reordering is design or history is reading.
"""
import xml.etree.ElementTree as ET, re, json, hashlib, pathlib, itertools
from fractions import Fraction

NS = '{http://www.bibletechnologies.net/2003/OSIS/namespace}'
PS = pathlib.Path('/home/hatch/workspace/acrostics-work/Ps.xml')
sha = hashlib.sha256(PS.read_bytes()).hexdigest()
assert sha == 'f8ca52eb40aff5bbcc69f5d9a4e6a668d93a5756d616e233986fa6602abec334', sha

EVENTS = [
    ("creation", "Gen 1"),
    ("patriarchal covenant and land promise", "Gen 12-35"),
    ("patriarchs sojourn, protected", "Gen 12-35"),
    ("famine; Joseph sold", "Gen 37, 41"),
    ("Joseph imprisoned and exalted", "Gen 39-41"),
    ("Israel goes down to Egypt", "Gen 46"),
    ("multiplication and oppression", "Ex 1"),
    ("Moses and Aaron sent; signs", "Ex 3-7"),
    ("plague: blood", "Ex 7"),
    ("plague: frogs", "Ex 8:1"),
    ("plague: gnats", "Ex 8:16"),
    ("plague: flies", "Ex 8:21"),
    ("plague: livestock pestilence", "Ex 9:3"),
    ("plague: boils", "Ex 9:8"),
    ("plague: hail", "Ex 9:18"),
    ("plague: locusts", "Ex 10:4"),
    ("plague: darkness", "Ex 10:21"),
    ("plague: firstborn", "Ex 12"),
    ("exodus departure", "Ex 12-13"),
    ("sea crossing; Egyptians covered", "Ex 14"),
    ("cloud and fire guidance", "Ex 13:21"),
    ("manna", "Ex 16"),
    ("quail", "Ex 16 / Num 11"),
    ("water from the rock (first)", "Ex 17"),
    ("Torah/testimony established", "Ex 19-24"),
    ("golden calf at Horeb", "Ex 32"),
    ("wilderness craving and testing", "Num 11"),
    ("Dathan and Abiram rebellion", "Num 16"),
    ("spies; land despised", "Num 13-14"),
    ("waters of Meribah", "Num 20"),
    ("Sihon and Og defeated", "Num 21"),
    ("Baal-Peor; Phinehas", "Num 25"),
    ("land inheritance; nations dispossessed", "Josh"),
    ("peoples not destroyed; idolatry in the land", "Judg"),
    ("child sacrifice", "106:37-38"),
    ("Shiloh abandoned; ark to captivity", "1 Sam 4"),
    ("Ephraim rejected; Judah and Zion chosen", "78:67-69"),
    ("David chosen shepherd", "1 Sam 16"),
]
# NOTE: spies (Num 13-14) precede Dathan (Num 16) in Torah order;
# fix ranks to Torah sequence:
EVENTS[27], EVENTS[28] = EVENTS[28], EVENTS[27]
RANK = {name: i + 1 for i, (name, _) in enumerate(EVENTS)}
PLAGUES = set(range(9, 19))

# Declared mentions: (event name, first verse). Verse order.
MENTIONS = {
 78: [
    ("Torah/testimony established", 5),
    ("sea crossing; Egyptians covered", 13),
    ("cloud and fire guidance", 14),
    ("water from the rock (first)", 15),
    ("wilderness craving and testing", 17),
    ("manna", 24),
    ("quail", 27),
    ("plague: blood", 44),
    ("plague: flies", 45),          # arov, with frogs same verse
    ("plague: frogs", 45),
    ("plague: locusts", 46),        # hasil + arbeh
    ("plague: hail", 47),
    ("plague: livestock pestilence", 48),  # cattle to hail/lightning
    ("plague: firstborn", 51),
    ("exodus departure", 52),
    ("sea crossing; Egyptians covered", 53),
    ("land inheritance; nations dispossessed", 54),
    ("peoples not destroyed; idolatry in the land", 58),
    ("Shiloh abandoned; ark to captivity", 60),
    ("Ephraim rejected; Judah and Zion chosen", 67),
    ("David chosen shepherd", 70),
 ],
 105: [
    ("patriarchal covenant and land promise", 8),
    ("patriarchs sojourn, protected", 12),
    ("famine; Joseph sold", 16),
    ("Joseph imprisoned and exalted", 18),
    ("Israel goes down to Egypt", 23),
    ("multiplication and oppression", 24),
    ("Moses and Aaron sent; signs", 26),
    ("plague: darkness", 28),
    ("plague: blood", 29),
    ("plague: frogs", 30),
    ("plague: flies", 31),          # arov + kinnim same verse
    ("plague: gnats", 31),
    ("plague: hail", 32),
    ("plague: locusts", 34),
    ("plague: firstborn", 36),
    ("exodus departure", 37),
    ("cloud and fire guidance", 39),
    ("quail", 40),                  # quail before manna in the verse
    ("manna", 40),
    ("water from the rock (first)", 41),
    ("land inheritance; nations dispossessed", 44),
 ],
 106: [
    ("sea crossing; Egyptians covered", 7),
    ("wilderness craving and testing", 14),
    ("Dathan and Abiram rebellion", 16),
    ("golden calf at Horeb", 19),
    ("spies; land despised", 24),
    ("Baal-Peor; Phinehas", 28),
    ("waters of Meribah", 32),
    ("peoples not destroyed; idolatry in the land", 34),
    ("child sacrifice", 37),
 ],
 136: [
    ("creation", 5),
    ("plague: firstborn", 10),
    ("exodus departure", 11),
    ("sea crossing; Egyptians covered", 13),
    ("Sihon and Og defeated", 19),
    ("land inheritance; nations dispossessed", 21),
 ],
}
UNPLACED = {
 78: [(9, "Ephraim turning back in day of battle — no agreed locus")],
 105: [],
 106: [(41, "oppression/captivity/gathering summary vv.41-47 — cycle/exile, no single locus")],
 136: [(16, "led through the wilderness — guidance summary, no single locus"),
       (23, "low estate / rescue / food for all flesh vv.23-25 — summary")],
}

root = ET.parse(PS).getroot()

def psalm_data(ch):
    verses, tokens, lemmas = 0, 0, []
    for v in root.iter(NS + 'verse'):
        if not re.match(rf'Ps\.{ch}\.\d+$', v.get('osisID', '')):
            continue
        verses += 1
        def walk(el, in_note):
            nonlocal tokens
            tag = el.tag.replace(NS, '')
            if tag == 'note':
                in_note = True
            if tag == 'w' and not in_note:
                tokens += 1
                for seg in (el.get('lemma') or '').split('/'):
                    if seg and seg[0].isdigit():
                        lemmas.append(seg)
            for c in el:
                walk(c, in_note)
        walk(v, False)
    return verses, tokens, lemmas

def order_stats(ranks):
    inv = conc = ties = 0
    for i, j in itertools.combinations(range(len(ranks)), 2):
        if ranks[i] > ranks[j]: inv += 1
        elif ranks[i] < ranks[j]: conc += 1
        else: ties += 1
    # LNDS
    best = [1] * len(ranks)
    for i in range(len(ranks)):
        for j in range(i):
            if ranks[j] <= ranks[i]:
                best[i] = max(best[i], best[j] + 1)
    return inv, conc, ties, (max(best) if best else 0)

out = {"events": [{"rank": i+1, "name": n, "locus": l} for i, (n, l) in enumerate(EVENTS)],
       "psalms": {}, "pairs": {}}
sets = {}
for ch in (78, 105, 106, 136):
    verses, tokens, lemmas = psalm_data(ch)
    sets[ch] = set(lemmas)
    ranks = [RANK[n] for n, _ in MENTIONS[ch]]
    inv, conc, ties, lnds = order_stats(ranks)
    plague_ranks = [r for r in ranks if r in PLAGUES]
    pinv, pconc, pties, plnds = order_stats(plague_ranks)
    out["psalms"][str(ch)] = {
        "verses": verses, "tokens": tokens, "segments": len(lemmas),
        "distinct": len(sets[ch]),
        "mentions": [{"event": n, "rank": RANK[n], "verse": v} for n, v in MENTIONS[ch]],
        "ranks": ranks, "inversions": inv, "concordant": conc, "ties": ties,
        "pairs": len(ranks) * (len(ranks) - 1) // 2, "lnds": lnds,
        "distinct_events": len(set(ranks)),
        "plague_ranks": plague_ranks, "plague_inversions": pinv,
        "plague_pairs": len(plague_ranks) * (len(plague_ranks) - 1) // 2,
        "unplaced": UNPLACED[ch],
    }
for a, b in itertools.combinations((78, 105, 106, 136), 2):
    inter = len(sets[a] & sets[b]); union = len(sets[a] | sets[b])
    out["pairs"][f"{a}-{b}"] = {"inter": inter, "union": union,
                                "jaccard": str(Fraction(inter, union))}
all4 = set.intersection(*sets.values())
out["shared_all_four"] = len(all4)
out["distinctive"] = {str(ch): len(sets[ch] - set.union(*[sets[o] for o in sets if o != ch]))
                      for ch in sets}
ev_sets = {ch: set(out["psalms"][str(ch)]["ranks"]) for ch in sets}
out["event_union"] = len(set.union(*ev_sets.values()))
out["event_intersection"] = sorted(set.intersection(*ev_sets.values()))
out["catalogue_size"] = len(EVENTS)

r78 = out["psalms"]["78"]["ranks"]
out["ps78_panels"] = {
  "frame_and_first_telling_vv5_39": {"ranks": r78[:7], "inversions": order_stats(r78[:7])[0]},
  "first_telling_vv13_39": {"ranks": r78[1:7], "inversions": order_stats(r78[1:7])[0]},
  "second_telling_vv44_72": {"ranks": r78[7:], "inversions": order_stats(r78[7:])[0]},
}
print(json.dumps(out, indent=1, ensure_ascii=False))
pathlib.Path(__file__).with_name('historical.json').write_text(
    json.dumps(out, indent=1, ensure_ascii=False))
