# Psalter word-field census II

David order 2026-12-13 23:17 PST. Declaration in `extract.py`:
WLC 4.20 Ps.xml freeze `f8ca52eb…ec334` via OSHB (WLC public
domain, morphology CC BY 4.0), same freeze as WordFields/
DivineNames/Vocabulary. Lemma grain: content-lemma segment of the
OSHB lemma attribute, full segment string as identity (homograph
subletter kept); token = main-text `<w>`, note words excluded,
superscription in verse 1 included. A field is a declared segment
list. Two independent routes (ElementTree and regex over raw text
with note spans stripped) agree on every per-psalm count; token
total 19,587 re-proved against Extremes/Vocabulary.

Prover limit: Lean proves relations over the extracted per-psalm
table, book table, and component lists, not the extraction. Lemma
identity and subletter senses are OSHB's analysis, not adjudicated
here; a field is a declared lemma list, not a claim that every
occurrence carries the field's sense (am can be Israel, hekhal a
palace, ruach wind or breath, erets land, yad power, nefesh life
itself).

## Declared fields and component counts

| Field | Segments (Strong + subletter) | Total |
|---|---|---|
| Sheol/death | 7585 sheol 16, 4194 mavet 21, 4191 mut 15, 4192 met 2, 7845 shachat 9, 953 a bor 7, 11 avaddon 1 | **71** |
| Temple/sacrifice | 1964 hekhal 13, 4720 miqdash 5, 2077 zevach 11, 2076 zavach 9, 5930 a olah 7, 4503 minchah 6, 4196 mizbeach 5, 3548 kohen 5 | **61** |
| Nations/peoples | 1471 a goy 60, 5971 a am 120, 3816 leom 15 | **195** |
| Body/heart/soul | 3820 a lev 100, 3824 levav 35, 5315 nefesh 144, 7307 ruach 39, 1320 basar 16, 3027 yad 94, 5869 a ayin 66, 6310 peh 67 | **561** |
| Creation/sea/mountains | 1254 a bara 6, 8064 shamayim 74, 776 erets 190, 3220 yam 38, 2022 har 47, 8415 tehom 12, 4325 mayim 53, 8121 shemesh 14, 3394 yareach 8, 3556 kokhav 4, 5104 nahar 15, 4057 b midbar 19, 6086 ets 6 | **486** |

Secondary panels, counted and **never merged**: bayit 1004 b = 53
(house; temple sense not adjudicated — nearly as many as the whole
temple field); asah 6213 a = 110 (make/do; creation sense not
adjudicated); chayyim-family 2416 a/c/d/e = 51 (life/living);
adam/ish 120 + 376 = 107 (man/human, generic).

## By book (raw counts; density per 1,000 lemma segments in brackets)

Segment denominators per book from Vocabulary (same freeze):
I 5,147, II 3,937, III 2,725, IV 2,385, V 4,970.

| Book | Sheol | Temple | Nations | Body | Creation |
|---|---|---|---|---|---|
| I (1–41) | 28 [5.44] | 15 [2.91] | 35 [6.80] | 176 [34.19] | 74 [14.38] |
| II (42–72) | 14 [3.56] | 23 [5.84] | 53 [13.46] | 102 [25.91] | 105 [26.67] |
| III (73–89) | 12 [4.40] | 6 [2.20] | 33 [12.11] | 69 [25.32] | 87 [31.93] |
| IV (90–106) | 4 [1.68] | 6 [2.52] | 41 [17.19] | 57 [23.90] | 101 [42.35] |
| V (107–150) | 13 [2.62] | 11 [2.21] | 33 [6.64] | 157 [31.59] | 119 [23.94] |
| **Total** | **71** | **61** | **195** | **561** | **486** |

Column sums, book sums, and component sums are all proved in Lean
against the per-psalm table.

## Carrying, densest, co-occurrence (proved over all 150)

- Psalms carrying each field: body **129**, creation **112**,
  nations **71**, Sheol/death **40**, temple/sacrifice **35**.
- Densest single psalm per field, unique attainers proved:
  Sheol **49** (7), temple **51** (6), nations **105** (10),
  body **119** (39), creation **104** (24).
- Next in line: Sheol 88 (6), 9/116 (4); temple 50 (5),
  27/40/45/106 (3); nations 106 (9), 67 (8), 9/44/96 (7);
  body 78 (15), 35 (13), 31 (12); creation 78 (19), 148 (17),
  89/105/106/107 (15).
- **Seven psalms carry all five fields:** 18, 68, 73, 78, 106,
  107, 116. Four carry none: 122, 128, 129, 150 — the close
  again among them, as in WordFields I.
- Co-occurrence (psalms carrying both): body+creation 97,
  nations+creation 59, nations+body 57, Sheol+body 40,
  Sheol+creation 29, temple+creation 28, Sheol+nations 23,
  temple+nations 21, temple+body 31, Sheol+temple 11.
  Every Sheol psalm carries body (40 = Sheol's carrying count).

## Concentration, honestly stated

- Body/heart/soul is the Psalter's largest field yet measured
  (561, 129 psalms): nefesh 144 and lev/levav 135 lead, yad 94
  follows. It peaks in Book I by count and density and again in
  Book V; the middle books speak less of heart and soul per word.
- Creation is erets-led: erets alone is 190 of 486 (39.1%), and
  bara "create" itself is only 6. The field is the made world
  named, not the making verb. Density rises steadily I→IV
  (14.38 → 42.35) — Book IV, the Moses book, is the creation
  book — then falls back in V.
- Nations density peaks in Book IV (17.19) and II (13.46); am
  (120) is twice goy (60), and am's referent (Israel or the
  peoples) is not adjudicated here.
- Sheol/death is an early-book field: Book I holds 28 of 71 and
  the highest density; Book IV only 4. Sheol itself is 16 of the
  71 — mavet/mut (36) carry the field.
- Temple/sacrifice is the smallest field (61, 35 psalms) and
  peaks in Book II (23, density 5.84, double any other book).
  The Psalter sings toward the temple more than it names its
  furniture: bayit "house" unadjudicated is 53 beside it.

Reading, labeled as reading: the second panel is the embodied
book — heart, soul, hand, eye, mouth in nearly every psalm, the
made world in three of four — while death gathers in the lament
opening, the nations and creation gather in Book IV, and temple
vocabulary stays a thin, Book II-weighted layer. Seven psalms
hold all five at once; the close, 150, holds none of either
panel's fields, only praise.

## Files

`extract.py` (declaration + two-route extraction + Lean
generation), `wordfields2.json` (per-psalm table, components,
co-occurrence), `WordFields2.lean` (table, book table, component
lists; column/book/component sums, carrying counts, densest
attainers, all-five and no-field sets proved by `decide`; builds
clean on Lean v4.12.0, `#print axioms`: none, no sorry), this file.
