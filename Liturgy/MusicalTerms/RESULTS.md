# Musical Terms in Superscriptions — Results (2026-12-13)

David order 23:00 PST. Declaration in extract.py, fixed before counting.
WLC 4.20 freeze f8ca52eb…ec334, public-domain text. Title = tokens
before the `<note>KJV:Ps.n.1</note>` marker (Inclusio rule); no marker =
no superscription. **116 titled, 34 untitled.** Main text only, variant
notes excluded; consonantal tokens, finals folded, no stemming.
Lean v4.12.0 builds clean, no sorry; `#print axioms` on headline
theorems: no axioms. Meaning of the terms (instrument / tune / mode /
direction) is tradition, labeled — theorems count declared tokens in
declared titles. Prover limit: extraction script-computed from the
frozen source; Lean proves counts, by-book splits, and intersections
over the extracted lists/masks.

## Lamnatseach למנצח — 55, proved

By book **[19, 25, 8, 0, 3]** — Book IV has none; Book V only
109, 139, 140. By primary attribution (Superscriptions priority):
David 37, Korah 9, Asaph 5, Jeduthun 2, titled-none 2; Solomon,
Moses, Ethan, untitled: 0. Co-occurring genre: mizmor 34, shir 9,
maskil 8, miktam 5; tefillah / tehillah / shiggayon / hammaaloth: 0.
The choirmaster direction belongs to Books I–III and the David /
Korah / Asaph collections; it never heads a prayer-title or an Ascent.

## Accompaniment / tune phrases — 27 psalms, all under lamnatseach

Every psalm carrying a declared accompaniment/tune phrase also
carries lamnatseach (proved: tune-without-lamnatseach = 0);
28 of the 55 lamnatseach titles carry no tune phrase.

| term | count | by book | psalms |
|---|---|---|---|
| binginoth בנגינות/בנגינת | 6 | [2,3,1,0,0] | 4, 6, 54, 55, 67, 76 |
| al-tashcheth אל תשחת | 4 | [0,3,1,0,0] | 57, 58, 59, 75 |
| gittith הגתית | 3 | [1,0,2,0,0] | 8, 81, 84 |
| shoshannim ששנים/שושנים | 3 | [0,2,1,0,0] | 45, 69, 80 (80: אל ששנים עדות) |
| sheminith השמינית | 2 | [2,0,0,0,0] | 6, 12 |
| mahalath מחלת | 2 | [0,1,1,0,0] | 53, 88 |
| al-jeduthun על ידותון/ידיתון | 2 | [0,1,1,0,0] | 62, 77 |
| nehiloth הנחילות | 1 | I | 5 |
| alamoth על עלמות | 1 | II | 46 |
| shushan-eduth שושן עדות | 1 | II | 60 |
| ayyelet-hashachar אילת השחר | 1 | I | 22 |
| yonath-elem יונת אלם רחקים | 1 | II | 56 |
| muth-labben עלמות לבן | 1 | I | 9 |
| yedidoth ידידת | 1 | II | 45 |
| leannoth לענות | 1 | III | 88 (with mahalath) |

No tune phrase occurs in Book IV or V. Psalm 9's עלמות לבן is
counted as muth-labben, not alamoth (declared); Psalm 46 alone is
על עלמות. Gittith crosses collections: David (8), Asaph (81),
Korah (84). Al-tashcheth: David 57–59, Asaph 75.

## Genre terms in titles (full title, not first-5 scan)

mizmor **57** [22,12,12,4,7], shir **30** [1,7,5,1,16],
maskil **13** [1,7,4,0,1], miktam **6** [1,5,0,0,0],
tefillah 5 [1,0,1,2,1], lehazkir 2 (38, 70), shiggayon 1 (7),
tehillah 1 (145), lelammed 1 (60), hammaaloth **15** — exactly
120–134, all Book V (121 למעלות variant counted, declared).

Reconciliation with the Superscriptions build (first-5/first-10
verse-1 scan): full-title counting raises mizmor 54→57,
maskil 11→13, miktam 5→6, shoshannim 2→3 (Ps 80); lamnatseach 55
and shir 30 agree. Primary David here is 71 (לדוד in title = 73,
minus Jeduthun-primary 39, 62); the earlier 72 came from the
verse-1 scan. Both grains printed; neither silently merged.

## Reading (labeled)

Musical direction is an early-book, collection-bound layer:
lamnatseach and every tune phrase live in Books I–III (plus three
late lamnatseach echoes in Book V), while Book V's own musical
vocabulary is shir and the Ascents. The performance apparatus
thins as the book proceeds toward praise — same gradient the
genre census measured, now in the titles themselves.
