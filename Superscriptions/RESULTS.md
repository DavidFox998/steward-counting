# Superscriptions cross-tab vs contrafactum census

David order 2026-12-13. Census: e064f117 (20 interval-identity
classes, 44/150 members). Source: WLC 4.20 via OSHB Ps.xml,
SHA-256 f8ca52eb40aff5bbcc69f5d9a4e6a668d93a5756d616e233986fa6602abec334
(same freeze as Acrostics). WLC text public domain; morphology unused.

Declaration: consonantal tokens of MT verse 1; attribution lexicon
first 10 tokens, genre first 5, tune first 10; primary priority
Korah > Asaph > Jeduthun > Heman > Ethan > Moses > Solomon > David.
Secondary attributions: 39, 62 Jeduthun+David; 77 Asaph+Jeduthun;
88 Korah+Heman. Prover limit: theorems about declared extracted
data; superscription attribution is textual fact, not authorship proof.

## Primary attribution counts (Lean-proved)
David 72, Asaph 12, Korah 11, Jeduthun 2, Solomon 2, Moses 1,
Ethan 1, genre-only/no-attribution 27, untitled 22. Total 150.
Note: לדוד occurs in first-10 tokens of 74 psalms; primary-David is
72 because 39/62 carry Jeduthun first. Psalm 144's לדוד is incipit-
initial; excluding it gives the traditional 73 לדוד titles.

## In census classes, by primary attribution
David 24/72 (33%), Asaph 5/12 (42%), Korah 1/11 (9%),
Jeduthun 1/2, Solomon 2/2, Moses 1/1, Ethan 0/1,
genre-only 5/27 (19%), untitled 5/22 (23%). Overall 44/150 (29%).

## Class composition
8 of 20 classes homogeneous in primary attribution — all eight are
David+David: [5,64] [14,53] [17,63,70] [18,144] [28,109] [36,68]
[51,69] [60,108]. The other 12 cross attribution lines, e.g.
[46 Korah, 82 Asaph], [65 David, 72 Solomon], [78 Asaph, 90 Moses],
[117 genre-only, 127 Solomon]. Tune-sharing in the Genevan psalter
does not respect superscription attribution except within David.

## Genre / tune tokens (first-5 / first-10 scan)
Genre: lamnatseach 55, mizmor 54, shir 30, maskil 11,
hallelujah-opening 11, miktam 5, tefillah 5, shiggayon 1, tehillah 1.
Tune names: ma-aloth 14, gittith 3, sheminith 2, alamoth 2,
shoshannim 2, mahalath 2, nehiloth 1, ayyelet-hashachar 1,
yedidoth 1, shushan 1. No census class shares a declared tune name
between members — ancient tune names and Genevan tune identity are
independent layers in this data.

Lean: Superscriptions.lean builds clean v4.12.0, no axiom, no sorry
(grep hit is header comment). Theorems: total_150, david_primary_72,
asaph_12, korah_11, jeduthun_2, solomon_2, genre_only_27,
untitled_22, david_inclass_24, asaph_inclass_5, korah_inclass_1,
solomon_inclass_2, homogeneous_classes_8, class_members_44.
