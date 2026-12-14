# Genre census of the Psalter

Declaration before counting (2026-12-13, David order). **Tradition, labeled:**
primary genre per psalm follows the received Gunkel/Westermann form-critical
tradition, declared as a partition — each of the 150 exactly one primary genre.
Genre assignment is scholarly tradition, not proved by this kernel. Contested
assignments take the declared primary and are printed here: 14/53 (wisdom,
often lament), 15/24 (wisdom/hymn entrance), 18 (royal, also thanksgiving),
19/119 (wisdom/Torah), 27/84 (trust), 46/48/87 (hymn, Zion songs), 50 (hymn,
covenant liturgy), 78 (wisdom, history), 82 (other, judgment scene — the sole
"other"), 89 (royal, also lament), 90 (lament, also wisdom), 106/108/139 (hymn).
Enthronement [47,93,96,97,98,99] is a secondary tag inside hymn; royal is the
same declared list as Liturgy (b7eb11de). Crossed against five books
(b7eb11de), divine-name census (cc95dd02, lemma counts), Genevan meter
signatures (43a9bca6 definition). Prover limit: placement/counts of declared
lists over declared extracted data; no theorem proves genre, date, authorship,
or historical use. Lean v4.12.0 builds clean, no axiom, no sorry
(`#print axioms` checked).

## Counts (proved partition, nodup, total 150)

| genre | n | books I/II/III/IV/V | YHWH | Elohim | Adonai | El | Yah | distinct meters |
|---|---|---|---|---|---|---|---|---|
| lament | 57 | 17/18/8/3/11 | 190 | 158 | 35 | 32 | 5 | 48 |
| hymn | 42 | 4/7/3/11/17 | 209 | 116 | 7 | 21 | 29 | 40 |
| wisdom | 15 | 6/2/2/0/5 | 68 | 27 | 4 | 11 | 1 | 14 |
| thanksgiving | 13 | 5/1/1/1/5 | 114 | 22 | 3 | 3 | 7 | 13 |
| royal | 11 | 4/2/1/1/3 | 57 | 18 | 4 | 7 | 1 | 10 |
| trust | 11 | 5/1/1/1/3 | 49 | 17 | 2 | 2 | 0 | 11 |
| other (82) | 1 | 0/0/1/0/0 | 0 | 4 | 0 | 1 | 0 | 1 |

Column sums re-prove the book sizes [41,31,17,17,44] and name totals
YHWH 687, Elohim 362.

## Reading (labeled reading, not theorem)

- Lament is the largest genre (57/150) and concentrates in Books I–II
  (35/57); hymn concentrates late (28/42 in Books IV–V). The book's center of
  gravity moves lament → praise across the five books.
- Elohim is lament-weighted (158 of 362) — the Elohistic section is largely a
  lament collection; Adonai likewise (35 of 55 in lament). Yah is hymn-weighted
  (29 of 43), matching the Hallelujah close.
- Thanksgiving and trust share no meter internally (13/13, 11/11 distinct);
  meter-sharing concentrates in lament (57 psalms, 48 meters). Tune reuse is
  a lament phenomenon in this declared partition, consistent with the
  superscriptions finding that internal meter-sharing is Davidic.
