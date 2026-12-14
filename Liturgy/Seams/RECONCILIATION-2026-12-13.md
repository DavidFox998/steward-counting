# Seams Rank Reconciliation (2026-12-13 late)

Dispute: audit `c0c99561` said 122 adjacent pairs strictly greater than
(1,2)'s Jaccard 5/129, rank 123; the correction builder's recount said
121. Settled by third route. **121 greater is correct; rank 122, tied.**
The audit's correction was itself an extraction error, and the original
121 was right in count but wrong on ties. Both errors printed openly.

## The flipping pair: (78,79), at Ps 79:10

Ps 79:10 carries a ketiv/qere pair in one word slot:
ketiv בגיים (`<w type="x-ketiv" lemma="b/1471 a">ב/גיים</w>`) in the main
text, qere בגוים inside `<note type="variant"><rdg type="x-qere">`.
Shared types (78∩79) = 20 under every route; only the union moves:

| Route | Ps 79 types | (78,79) Jaccard | vs 5/129 | greater count |
|---|---|---|---|---|
| Original `verses.json` (ketiv **and** qere both counted) | 118 | 20/517 = 0.038685 | less | 121, no tie |
| Audit regex (notes stripped **and** ketiv dropped) | 116 | 20/515 = 0.038835 | greater | 122, no tie |
| **Third route: main text only, ketiv stands** | **117** | **20/516 = 5/129 exactly** | **tie** | **121, tie (78,79)** |
| Fourth check: qere substituted for ketiv | 117 | 20/516 = 5/129 exactly | tie | 121, tie (78,79) |

Why each earlier route erred:
- Original extraction (`superscriptions-work/extract.py`) iterated every
  `<w>` descendant of each verse, including variant-note words — every
  ketiv/qere slot double-counted (45 psalms carry such a note type).
  At 79:10 the extra qere type בגוימ inflated the union 516→517,
  pushing (78,79) just below the threshold and hiding the tie.
- Audit regex `<w lemma="..."[^>]*>` requires `lemma` as first attribute;
  ketiv words are `<w type="x-ketiv" lemma=...>` and never matched.
  With notes also stripped, the slot vanished entirely — union 515,
  (78,79) pushed just above. Same defect dropped ketiv types in
  47 psalms (e.g. Ps 5:9 הושר, Ps 80:14 מיער is the suspended-letter
  analogue: nested `<seg>` inside `<w>` breaks `[^<]*`).
- Grain/finals/title were not the cause: maqqef is a `<seg>` between
  `<w>` elements, so `<w>`-grain is the declared maqqef-split grain;
  finals-fold on/off leaves both ranks unchanged; titles included under
  all routes. The sole cause is ketiv/qere slot handling.

## Settled numbers (main-text-only, one token per word slot)

- (1,2): 5/129, **121 strictly greater, equal pairs [(1,2), (78,79)],
  rank 122 tied** of 149.
- (149,150): 5/79, **52 greater, no other tie** (was published
  51/2-equal: the (125,126) tie at 5/79 was an artifact of the qere
  type שביתנו in Ps 126 inflating its union 78→79; main-text (125,126)
  is 5/78, strictly greater).
- Adjacent top pair (42,43): 21/127 (was 21/128, same double-count).
- Everything else unchanged exactly: sizes 67/50, 92/84, 37/24;
  overlaps 5/129, 0/74, 2/106, 2/151; ashrei 28/21; YHWH 2/3/0.
- Robustness: ketiv-only and qere-substituted routes agree on every
  rank above; only double-counting or dropping the slot disagrees.

Reading unchanged: the seam is carried by placement and the ashrei
inclusio, not vocabulary overlap. `extract.py` now parses the frozen
Ps.xml directly, main text only, exact-fraction rank comparison.
