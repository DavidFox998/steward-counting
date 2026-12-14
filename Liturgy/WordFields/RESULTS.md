# Psalter word-field census

David order 2026-12-13 23:00 PST. Declaration fixed before counting
(full text in `extract.py`): WLC 4.20 Ps.xml freeze
`f8ca52eb…ec334` via OSHB (WLC public domain, morphology CC BY 4.0),
same freeze as Acrostics/Superscriptions/Liturgy/DivineNames/Extremes/
Vocabulary. Lemma grain: content-lemma segment of the OSHB lemma
attribute, full segment string as identity (homograph subletter kept);
token = main-text `<w>`, note words excluded, superscription in
verse 1 included. A field is a declared segment list, fixed before
counting. Two independent routes (ElementTree and regex over raw text
with note spans stripped) agree on every per-psalm count; token total
19,587 re-proved against Extremes/Vocabulary.

Prover limit: Lean proves relations over the extracted per-psalm
table, book table, and component lists, not the extraction. Lemma
identity and subletter senses are OSHB's analysis, not adjudicated
here; a field is a declared lemma list, not a claim that every
occurrence carries the field's sense (melek can name foreign kings,
mishpat can be a lawsuit, sane can be hated as well as hating).

## Declared fields and component counts

| Field | Segments (Strong + subletter) | Total |
|---|---|---|
| Zion/Jerusalem | 6726 Tsiyon 38, 3389 Yerushalayim 17 | **55** |
| King/anointed | 4427 a malak 6, 4428 melek 67, 4467 mamlakah 6, 4886 mashach 2, 4899 mashiach 10 | **91** |
| Enemy | 341 oyeb 74, 8130 sane 41, 6862 c tsar-adversary 24, 6887 d tsorer 14, 7854 satan 1 | **154** |
| Righteousness | 6662 tsaddiq 52, 6663 tsadaq 4, 6664 tsedeq 49, 6666 tsedaqah 34 | **139** |
| Mercy/hesed | 2617 a hesed 127, 2603 a chanan 32, 2587 channun 6, 7349 rachum 6, 7355 racham 5, 7356 b rachamim 11 | **187** |
| Torah (strict) | 8451 torah 36, 5713 b edut 19, 5715 edut 13, 6490 piqqudim 24, 4687 mitzvah 26, 2706 choq 31, 2708 chuqqah 3, 4941 mishpat 65 | **217** |

Subletters are load-bearing and printed: enemy counts 6862 c
(adversary), not 6862 b (narrow/distress, 14, secondary panel);
6887 d (adversary participle), not 6887 b (be in distress, 2);
Torah counts 5713 b (edut, testimonies), not 5713 a (congregation);
mercy counts 7356 b (rachamim, compassion), not 7356 a (womb).
Satan occurs exactly once in the Psalter, as a common adversary noun
(Ps 109:6, "let an accuser stand at his right hand").

Secondary panels, counted and **never merged**: word (1697 dabar 69 +
565 a imrah 26 = 95, the generic pair of the Psalm 119 eight, sense
not adjudicated outside 119); emet 571 = 37 (hesed's usual partner);
yashar 3477 = 25 (upright); rasha 7563 = 82 (wicked); distress
6862 b + 6887 b = 16.

## By book (raw counts; density per 1,000 lemma segments in brackets)

Segment denominators per book from Vocabulary (same freeze):
I 5,147, II 3,937, III 2,725, IV 2,385, V 4,970.

| Book | Zion | King | Enemy | Righteousness | Mercy | Torah |
|---|---|---|---|---|---|---|
| I (1–41) | 5 [0.97] | 20 [3.89] | 54 [10.49] | 52 [10.10] | 39 [7.58] | 27 [5.25] |
| II (42–72) | 10 [2.54] | 28 [7.11] | 33 [8.38] | 27 [6.86] | 25 [6.35] | 4 [1.02] |
| III (73–89) | 8 [2.94] | 10 [3.67] | 24 [8.81] | 8 [2.94] | 21 [7.71] | 16 [5.87] |
| IV (90–106) | 6 [2.52] | 14 [5.87] | 13 [5.45] | 15 [6.29] | 22 [9.22] | 19 [7.97] |
| V (107–150) | 26 [5.23] | 19 [3.82] | 30 [6.04] | 37 [7.44] | 80 [16.10] | 151 [30.38] |
| **Total** | **55** | **91** | **154** | **139** | **187** | **217** |

Column sums, book sums, and component sums are all proved in Lean
against the per-psalm table.

## Carrying, densest, co-occurrence (proved over all 150)

- Psalms carrying each field: mercy **70**, enemy **69**,
  righteousness **62**, king **43**, Torah **41**, Zion **35**.
- Densest single psalm per field, unique attainers proved:
  Zion **137** (5), king **45** (8), enemy **18** (8),
  righteousness **119** (15), mercy **136** (26, the hesed refrain,
  every verse), Torah **119** (136).
- Next in line: Zion 102 (4), 48/122/147 (3); king 24/68/72/89/105
  (5 each); enemy 89/119 (7), 44/74 (6); righteousness 37 (10),
  7/71 (5); mercy 119 (12), 103 (9), 86/89 (7); Torah 78 (6),
  19/89/105 (5).
- **No psalm carries all six fields.** Fourteen carry none of the
  six: 12, 16, 39, 49, 70, 73, 91, 104, 113, 114, 121, 124, 131,
  150 — including the Hallel openers 113/114 and the close, 150,
  whose vocabulary is praise and instruments, none of these fields.
- Co-occurrence (psalms carrying both): enemy+mercy 39,
  righteousness+mercy 33, enemy+righteousness 30,
  righteousness+Torah 27, enemy+Torah 23, mercy+Torah 20,
  king+enemy 19, king+Torah 18, king+righteousness 17,
  king+mercy 17, Zion+king 16, Zion+righteousness 15,
  Zion+Torah 14, Zion+enemy 11, Zion+mercy 9.

## Concentration, honestly stated

- Torah's Book V density is one psalm: 119 alone holds 136 of 217
  (62.7%); outside 119 the field totals 81, and Book V outside 119
  holds 15. Torah vocabulary outside 119 is densest in the
  historical psalms (78, 105) and 19/89.
- Mercy is hesed-led: hesed alone is 127 of 187 (67.9%), and 136's
  refrain is 26 of those. Outside 136, mercy totals 161 and still
  leads enemy as the most-carried field.
- Enemy and righteousness both peak in Book I by count and density
  (54 and 52; 10.49 and 10.10 per 1,000) — the lament-heavy opening
  book is where adversary and righteous contend, matching the genre
  census (lament concentrates in I–II).
- Zion is a late-book word: 26 of 55 in Book V, only 5 in Book I;
  density rises fivefold from I to V. King peaks in Book II
  (28, density 7.11) — the Davidic-collection book — and mashiach
  itself is 10 of the field's 91.
- Book II is Torah-poorest by far (4 total, density 1.02) while
  king-richest: the Elohistic book speaks of the king, scarcely of
  Torah. Book III is righteousness-poorest (8, density 2.94).

Reading, labeled as reading: the six fields trace the book's arc
already measured from other sides — enemy and righteousness contend
in the early lament books, the king stands in Book II, Zion and
hesed gather in Book V, and Torah vocabulary is overwhelmingly one
great psalm with a historical-psalm penumbra. No single psalm holds
all six; the fields are distributed, not fused.

## Files

`extract.py` (declaration + two-route extraction + Lean generation),
`wordfields.json` (per-psalm table, components, co-occurrence),
`WordFields.lean` (table, book table, component lists; column/book/
component sums, carrying counts, densest attainers, all-six and
no-field sets proved by `decide`; builds clean on Lean v4.12.0,
`#print axioms`: none, no sorry), this file.
