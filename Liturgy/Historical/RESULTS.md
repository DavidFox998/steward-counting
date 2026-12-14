# Historical psalms 78, 105, 106, 136 — events, order, shared vocabulary

David order 2026-12-13 23:00 PST. Declaration in `extract.py` (fixed before counting): WLC 4.20 Ps.xml freeze `f8ca52eb…ec334` via OSHB; 38-event declared catalogue in canonical Torah/history sequence; mentions are a declared reading with verse anchors below; unplaced summaries excluded from the order panel and printed. Lemma grain as the Vocabulary build (content-lemma segment, full string). Lean v4.12.0 builds clean, no axiom, no sorry (`#print axioms` checked).

## Sizes

| Psalm | verses | tokens | lemma segments | distinct lemmas | mentions | distinct events |
|---|---|---|---|---|---|---|
| 78 | 72 | 530 | 520 | 306 | 21 | 20 |
| 105 | 45 | 294 | 287 | 181 | 21 | 21 |
| 106 | 48 | 331 | 321 | 197 | 9 | 9 |
| 136 | 26 | 166 | 165 | 65 | 6 | 6 |

## Order vs Torah/history sequence

Inversions = mention pairs out of canonical order; LNDS = longest non-decreasing subsequence.

| Psalm | mentions | pairs | inversions | concordant | ties | LNDS | plague mentions | plague inversions |
|---|---|---|---|---|---|---|---|---|
| 78 | 21 | 210 | 75 | 134 | 1 | 11 | 7 | 4 |
| 105 | 21 | 210 | 8 | 202 | 0 | 18 | 8 | 7 |
| 106 | 9 | 36 | 4 | 32 | 0 | 6 | 0 | 0 |
| 136 | 6 | 15 | 0 | 15 | 0 | 6 | 1 | 0 |

Findings (over the declared lists):

- **Psalm 136 is perfectly ordered**: 0 inversions — creation, firstborn,
  exodus, sea, Sihon/Og, inheritance, in sequence.
- **Psalm 105 is near-ordered**: 8 inversions of 210 pairs, and 7 of the 8
  are inside the plague list (darkness named first, v.28, before blood;
  flies before gnats, v.31). The eighth is quail before manna within v.40.
  Outside the plagues the patriarch-to-inheritance march is exact. Notably
  105 never mentions the sea crossing.
- **Psalm 106**: 4 inversions of 36 — craving (Num 11) and Dathan/Abiram
  (Num 16) are told before the golden calf (Ex 32), and Baal-Peor (Num 25)
  before Meribah (Num 20). The confession rearranges the wilderness sins.
- **Psalm 78**: 75 inversions of 210, but the structure explains them: it
  tells the story twice. First telling (vv.13-39: sea, guidance, rock,
  craving, manna, quail) has 4 inversions; second telling (vv.44-72:
  plagues, exodus, sea again, inheritance, Shiloh, Zion, David) has 4,
  all inside its plague list (flies before frogs v.45; locusts, hail,
  livestock in that order vv.46-48). The restart at v.44 plus the Torah
  frame at v.5 generates the rest. The one tie is the sea told twice.
- **Plague lists**: 78 names 7 plagues, 105 names 8, neither in Exodus
  order (4 and 7 inversions). Boils (Ex 9:8) is named in none of the four
  psalms; it is the only catalogue event of 38 absent from all four
  (union 37/38). 106 names no plague; 136 names only the firstborn.
- **No event is mentioned in all four psalms** (intersection empty): the
  sea is in 78/106/136 but not 105; inheritance in 78/105/136 but not 106.

## Shared vocabulary (distinct content lemmas)

| Pair | intersection | union | Jaccard |
|---|---|---|---|
| 78–105 | 87 | 400 | 87/400 |
| 78–106 | 78 | 425 | 78/425 |
| 78–136 | 37 | 334 | 37/334 |
| 105–106 | 63 | 315 | 1/5 |
| 105–136 | 28 | 218 | 14/109 |
| 106–136 | 28 | 234 | 14/117 |

Shared by all four: **18 lemmas**. Distinctive to one
psalm (in no other of the four): 78: 174,
105: 69, 106: 92,
136: 21. Closest pair by Jaccard is 78–105
(87/400); 136 is the most separate from each of the others, its refrain
vocabulary repeated rather than shared.

## Declared mentions (event rank, verse)

**Psalm 78**: Torah/testimony established [25] v.5; sea crossing; Egyptians covered [20] v.13; cloud and fire guidance [21] v.14; water from the rock (first) [24] v.15; wilderness craving and testing [27] v.17; manna [22] v.24; quail [23] v.27; plague: blood [9] v.44; plague: flies [12] v.45; plague: frogs [10] v.45; plague: locusts [16] v.46; plague: hail [15] v.47; plague: livestock pestilence [13] v.48; plague: firstborn [18] v.51; exodus departure [19] v.52; sea crossing; Egyptians covered [20] v.53; land inheritance; nations dispossessed [33] v.54; peoples not destroyed; idolatry in the land [34] v.58; Shiloh abandoned; ark to captivity [36] v.60; Ephraim rejected; Judah and Zion chosen [37] v.67; David chosen shepherd [38] v.70.
  Unplaced v.9: Ephraim turning back in day of battle — no agreed locus.

**Psalm 105**: patriarchal covenant and land promise [2] v.8; patriarchs sojourn, protected [3] v.12; famine; Joseph sold [4] v.16; Joseph imprisoned and exalted [5] v.18; Israel goes down to Egypt [6] v.23; multiplication and oppression [7] v.24; Moses and Aaron sent; signs [8] v.26; plague: darkness [17] v.28; plague: blood [9] v.29; plague: frogs [10] v.30; plague: flies [12] v.31; plague: gnats [11] v.31; plague: hail [15] v.32; plague: locusts [16] v.34; plague: firstborn [18] v.36; exodus departure [19] v.37; cloud and fire guidance [21] v.39; quail [23] v.40; manna [22] v.40; water from the rock (first) [24] v.41; land inheritance; nations dispossessed [33] v.44.

**Psalm 106**: sea crossing; Egyptians covered [20] v.7; wilderness craving and testing [27] v.14; Dathan and Abiram rebellion [29] v.16; golden calf at Horeb [26] v.19; spies; land despised [28] v.24; Baal-Peor; Phinehas [32] v.28; waters of Meribah [30] v.32; peoples not destroyed; idolatry in the land [34] v.34; child sacrifice [35] v.37.
  Unplaced v.41: oppression/captivity/gathering summary vv.41-47 — cycle/exile, no single locus.

**Psalm 136**: creation [1] v.5; plague: firstborn [18] v.10; exodus departure [19] v.11; sea crossing; Egyptians covered [20] v.13; Sihon and Og defeated [31] v.19; land inheritance; nations dispossessed [33] v.21.
  Unplaced v.16: led through the wilderness — guidance summary, no single locus.
  Unplaced v.23: low estate / rescue / food for all flesh vv.23-25 — summary.

Segment/distinct counts agree exactly with the Vocabulary build's
per-psalm table (78: 520/306, 105: 287/181, 106: 321/197, 136: 165/65) —
independent second route.

## Prover limit

Event identification is a declared reading, tradition-labeled; Lean proves
the order and vocabulary relations over the declared mention lists and
extracted counts, not the identification or the extraction. Whether the
reorderings are design or history is reading, not theorem.
