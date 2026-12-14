# Acrostic Psalms — results (2026-12-13)

Declaration before counting: WLC text via Open Scriptures Hebrew Bible
(morphhb) `wlc/Ps.xml` (WLC 4.20), frozen 2026-12-13,
SHA-256 `f8ca52eb40aff5bbcc69f5d9a4e6a668d93a5756d616e233986fa6602abec334`.
WLC text public domain; OSHB lemma/morphology CC BY 4.0, not used.
Unit: verse as numbered in source (superscription merged into v1 where
source merges it). Initial: first consonant of first word, niqqud and
cantillation stripped, final forms normalised. Secondary unit Ps 111/112:
etnachta colon. Extraction: `extract.py` -> `initials.json`.
Prover limit: Lean theorems are about this declared extracted data.
Builds clean Lean v4.12.0, no axiom, no sorry.

## Verdicts, failures beside passes

- **Ps 119: PASS, perfect.** 176 verses = 22 letters x 8, exact order
  (`ps119_perfect`).
- **Ps 145: FAIL as complete acrostic, gap proved.** Verse initials
  tav(title-merged v1), bet..tav with **nun missing** and alef not a
  verse initial (alef line sits inside v1 after the superscription).
- **Ps 111 / 112: FAIL at verse unit; colon stratum near-complete.**
  Verse initials identical in both: he gimel he zayin tet kaf mem samekh
  pe resh. Etnachta-colon initials identical in both, 20 units:
  he(title) bet gimel dalet he vav zayin het tet yod kaf lamed mem nun
  samekh ayin pe qof resh tav — **alef and shin missing** under this
  rule (alef colon merged with hallelujah title; shin line inside v10).
- **Ps 25: FAIL complete.** Initials lamed(title) alef gimel dalet he
  zayin het tet yod kaf lamed mem nun samekh ayin pe tsadi resh resh shin
  tav pe — **bet, vav, qof missing**, resh doubled, extra final pe.
- **Ps 34: FAIL complete.** Title verse, then alef..tav with **vav
  missing**, extra final pe verse.
- **Ps 37: FAIL verse-unit acrostic.** 40 verses, initials printed in
  data; acrostic lines are not every verse under this unit.
- **Ps 9 / 10: FAIL verse-unit acrostic.** 21 + 18 verses, initials in
  data; partial/anomalous under declared rule, unreworded.

Counts proved: [21,18,22,23,40,10,10,176,21] for
[9,10,25,34,37,111,112,119,145].
