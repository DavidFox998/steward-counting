# Ashrei census — results

David order 2026-12-13 23:00 PST. Declaration in `extract.py` (fixed
before counting): WLC 4.20 Ps.xml via OSHB, freeze SHA-256
`f8ca52eb…ec334`, main-text `<w>` tokens only (note/ketiv-qere words
excluded), MT verse numbers as carried by the freeze. Panels
distinguished, never merged. Lean v4.12.0 builds clean, no axiom
(`#print axioms`: none), no sorry. A second route (regex over
note-stripped XML, 19,587 words — the Extremes total) reproduces every
panel total exactly.

## The two "blessed" words, distinguished

| panel | definition | total | psalms |
|---|---|---:|---:|
| **ashrei** אַשְׁרֵי | lemma 835, incl. suffixed אַשְׁרֶיךָ 128:2 | **26** | 19 |
| **barukh** בָּרוּךְ | lemma 1288, Qal passive participle (Vqs*), incl. pl. בְּרוּכִים 115:15 | **17** | 15 |
| mevorakh מְבֹרָךְ (secondary) | lemma 1288, Pual participle (VPs*) | 2 | 37, 113 |
| verb 1288, all forms (secondary) | every ברך token | 75 | 43 |
| berakhah בְּרָכָה (secondary) | lemma 1293, noun | 9 | 8 |

Ashrei pronounces a person happy; barukh blesses (mostly God, in
formula). English "blessed" merges what Hebrew keeps apart — here they
are counted apart.

## By book

| | I (1–41) | II (42–72) | III (73–89) | IV (90–106) | V (107–150) |
|---|---:|---:|---:|---:|---:|
| ashrei | 8 | 1 | 4 | 2 | 11 |
| barukh | 4 | 5 | 1 | 1 | 6 |

Ashrei is scarce in Book II (65:5 alone — the Elohistic book) and
concentrates in Book V (11/26). Barukh is steadier, and four of its 17
are the book-end doxologies themselves: 41:14, 72:18, 89:53, 106:48
(72 carries a second at 72:19). The seams of the five books are
barukh-seams.

## By genre (declared partition, Genre 434a4b0d, tradition-labeled)

| | lament | thanksgiving | hymn | wisdom | royal | trust | other |
|---|---:|---:|---:|---:|---:|---:|---:|
| ashrei | 4 | 4 | 4 | **7** | 4 | 3 | 0 |
| barukh | 3 | 3 | 5 | 1 | **5** | 0 | 0 |

Ashrei is wisdom-weighted (7 of 26 in 15 wisdom psalms — 1, 112, 119×2,
127, 128×2 among them) but appears in every genre except the singleton
"other" (82). Barukh leans hymn/royal and never appears in a trust
psalm. Genre assignment is tradition, not proved here.

## Locations

Ashrei (26): 1:1, 2:12, 32:1, 32:2, 33:12, 34:9, 40:5, 41:2, 65:5,
84:5, 84:6, 84:13, 89:16, 94:12, 106:3, 112:1, 119:1, 119:2, 127:5,
128:1, 128:2, 137:8, 137:9, 144:15 (×2), 146:5.
17 of 26 are verse-initial; it is the first token of the book (1:1) and
stands in the gateway's last verse (2:12). Densest psalms: 84 (×3);
32, 119, 128, 137, 144 (×2). Note 137:8–9 — ashrei pronounced over
Babylon's repayer; the formula is not always gentle.

Barukh (17): 18:47, 28:6, 31:22, 41:14, 66:20, 68:20, 68:36, 72:18,
72:19, 89:53, 106:48, 115:15, 118:26, 119:12, 124:6, 135:21, 144:1.
14 of 17 verse-initial.

Both words in one psalm: 41, 89, 106, 119, 144. Neither: 121 of 150.

## Reconciliation with Seams (f28d5040) — printed openly

Seams reported "אשרי … whole book, same method: 28 occurrences, 21
psalms." That was consonantal-token grain, and it conflates a
homograph: consonantal אשרי includes אֲשֻׁרַי "my steps" (lemma 838)
at 17:5, 40:3, 73:2, and misses suffixed אַשְׁרֶיךָ at 128:2.
26 − 1 + 3 = 28, and 19 + 2 = 21 psalms (17 and 73 added; 40 already
present). At lemma grain the true ashrei census is **26 in 19 psalms**,
as here. The seams reading itself (ashrei frame 1:1 → 2:12) is
unaffected; only its whole-book side count was a grain artifact.

## Prover limit

Lean proves totals, book/genre sums, psalm counts, the 144:15 double,
gateway and doxology placement over the extracted location lists — not
the extraction. Lemma/morph identity is OSHB's analysis; "blessed"
glosses are labels. No theorem proves translation, genre, or use.
