# Speech acts census — results

David order 2026-12-13 23:17 PST. Declaration in `extract.py` (fixed
before counting): WLC 4.20 Ps.xml via OSHB, freeze SHA-256
`f8ca52eb…ec334`, main-text `<w>` tokens only (note/ketiv-qere words
excluded), MT verse numbers as carried by the freeze. Panels
distinguished, never merged. Lean v4.12.0 builds clean, no axiom
(`#print axioms`: none), no sorry. A second route (regex over
note-stripped XML, 19,587 tokens — the Extremes total) reproduces
Q/IMP/jussive/cohortative exactly.

## Panels

| panel | definition | total | psalms |
|---|---|---:|---:|
| **Q** questions | interrogative-particle morph segment Ti | **164** | 75 |
| **IMP** imperatives | verb segment V\<stem\>v\<person\> | **700** | 125 |
| **VOC** vocatives (proxy) | bare divine name, no prep/object segment, in a verse with an imperative or 2nd-person form | **467** | 125 |
| VOC-strict (secondary) | bare name adjacent to imperative/2nd-person pronoun, or verse-initial in address verse, or suffixed אלהי/אדני/אלי | 339 | 112 |
| jussive (secondary) | V\<stem\>j\<person\> | 151 | 65 |
| cohortative (secondary) | V\<stem\>h\<person\> | 154 | 58 |
| prohibitive אל (secondary) | lemma 408 | 114 | 49 |
| נא (secondary) | lemma 4994 | 16 | 10 |

Limits printed first, not buried: Q is particle-marked questions only —
a question carried by intonation alone is not counted, and rhetorical
vs information-seeking is not classified. IMP is morphology only; the
addressee (God, people, soul, gates) is not classified. VOC is a
declared proxy because Hebrew has no vocative case and OSHB no vocative
code: it overcounts bare Name as subject/object in an address verse and
undercounts non-divine vocatives and divine vocatives in verses with no
2nd-person form. Vocative force is not proved.

## Questions: what the psalms ask with

| host | count |
|---|---:|
| מה mah (incl. למה/כמה/במה) | 66 |
| מי mi | 42 |
| מתי matai "when?" | 13 |
| הלוא halou "is it not?" | 13 |
| הֲ- he-prefix on other hosts | 18 |
| איה ayeh "where?" | 5 |
| איך eikh "how?" | 4 |
| אנה anah "whither?" | 1 |
| other | 2 |

Other printed: מאין 121:1 ("from where?") and יאשר 41:3, whose morph
OSHB carries as HTi though the word is the verb אשר "be called blessed"
— an OSHB analysis anomaly, counted as tagged and flagged, not silently
dropped. Exactly half the book asks a particle-marked question: 75 of
150 psalms carry Q, 75 carry none. Densest: Psalm 94 (11), 42 (8),
89 (7), 119 (6). The Hallelujah close asks nothing: 145–150 all Q-free
except 147.

## Imperatives: who is commanded, by form

700 imperatives in 125 psalms: 2ms 450, 2mp 230, 2fs 20. By stem:
Qal 339, Hiphil 176, Piel 165, the rest 20. Densest: Psalm 119 (60 —
the Torah psalm commands itself), then 37 (18), 25 and 86 (15),
80 and 96 (14), 150 (12, all הללו). 25 psalms carry no imperative,
including 23, 91, 121, 127, 145. Directive mood beyond the imperative
stands separate and is never added in: jussive 151, cohortative 154,
prohibitive אל 114 — "do not" is a lament-and-wisdom form (70 lament,
17 wisdom, 1 royal), while נא clusters late (13 of 16 in Book V,
8 in thanksgiving: הושיעה נא).

## Vocatives (proxy): the Name in a verse of address

467 bare-Name tokens in address verses, 125 psalms: YHWH 240,
Elohim 140, Yah 30, Adonai 30, El 27. Densest: Psalm 119 (16),
68, 86, 135 (12 each). 25 psalms carry none, including 23, 78, 107,
114, 145. The strict panel (339) is printed beside it so the proxy's
width is visible, not hidden.

## By book

| | I (1–41) | II (42–72) | III (73–89) | IV (90–106) | V (107–150) |
|---|---:|---:|---:|---:|---:|
| Q | 45 | 37 | 36 | 17 | 29 |
| IMP | 199 | 141 | 76 | 81 | 203 |
| VOC | 134 | 96 | 50 | 58 | 129 |

Questions thin out toward the close (Book IV fewest, 17); imperatives
and vocative-proxy peak at both ends, Books I and V.

## By genre (declared partition, Genre 434a4b0d, tradition-labeled)

| | lament (57) | thanksgiving (13) | hymn (42) | wisdom (15) | royal (11) | trust (11) | other (1) |
|---|---:|---:|---:|---:|---:|---:|---:|
| Q | **83** | 9 | 25 | 25 | 13 | 8 | 1 |
| IMP | **299** | 47 | 198 | 88 | 32 | 30 | 6 |
| VOC | **222** | 44 | 125 | 28 | 22 | 24 | 2 |

Half of all particle-marked questions are lament questions (83/164).
Per psalm, wisdom asks most (25/15, driven by 73, 78, 119), hymn
least (25/42). Imperatives per psalm: wisdom 5.9 (119 drives it),
lament 5.2, hymn 4.7, trust 2.7 — trust psalms command least.
Vocative-proxy is lament-weighted (222/467) and wisdom-poor (28):
wisdom instructs and asks; lament calls the Name.

## Co-occurrence

Verse grain: Q in 139 verses, IMP in 446, VOC in 363. IMP∩VOC 235
verses; Q∩VOC 30; Q∩IMP only 16; all three in 8 verses. Question and
command rarely share a verse — the psalm asks, or it commands.
Psalm grain: 57 psalms carry all three; 10 carry none of the three
(1, 23, 67, 75, 87, 93, 124, 127, 129, 145) — the gateway, the
shepherd, and the enthronement psalms neither ask, command, nor
(proxy-)call.

Reading, labeled as reading: the Psalter's speech is command and call
first (700 imperatives, 467 name-in-address), question second and
lament-bound (164, half in lament, none in the closing Hallelujahs
but 147). It asks "how long" and "why" in the middle of the book and
ends by telling everything that breathes to praise.
