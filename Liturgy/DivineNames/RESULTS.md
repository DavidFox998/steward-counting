# Divine-Name Census — Results (2026-12-13)

Declaration in Lean header and extract.py. WLC 4.20 freeze
`f8ca52eb…ec334`, OSHB lemma-segment counting, main text only.
Builds clean Lean v4.12.0, no axiom, no sorry. Prover limit: form
counts of declared lemma data; referent not adjudicated (אלהים/אלים
can denote other gods); Lean proves arithmetic over the table.

| section | YHWH | Yah | Elohim | Eloah | Adonai | El | Shaddai | Elyon | Tzevaot | Adon | ElyonA | TzevaotA |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| I (1–41) | 278 | 0 | 48 | 2 | 13 | 18 | 0 | 4 | 1 | 3 | 0 | 1 |
| II (42–72) | 28 | 2 | 198 | 1 | 17 | 16 | 1 | 4 | 6 | 1 | 0 | 3 |
| III (73–89) | 43 | 2 | 63 | 0 | 15 | 24 | 0 | 8 | 9 | 0 | 1 | 0 |
| IV (90–106) | 105 | 7 | 24 | 0 | 2 | 9 | 1 | 3 | 0 | 2 | 1 | 1 |
| V (107–150) | 233 | 32 | 29 | 4 | 8 | 10 | 0 | 1 | 0 | 6 | 0 | 2 |
| **Total 1–150** | 687 | 43 | 362 | 7 | 55 | 77 | 2 | 20 | 16 | 12 | 2 | 7 |
| Elohistic 42–83 | 40 | 3 | 245 | 1 | 23 | 34 | 1 | 11 | 10 | 1 | 0 | 3 |
| Psalms containing | 130 | 23 | 100 | 6 | 33 | 47 | 2 | 17 | 9 | 10 | 2 | 7 |

Primary panel (9 names) total: **1269**. Secondary panels
Adon / ElyonA / TzevaotA kept separate, never merged.

- YHWH 687 in 130/150 psalms; Elohim 362 in
  100/150; El 77; Adonai 55; Yah 43
  (Book V 32 of 43 — the Hallelujah close);
  Elyon 20; Tzevaot 16; Eloah 7; Shaddai 2
  (68:15, 91:1 only).
- **Every psalm carries at least one primary name** — proved.
- YHWH absent from 20 psalms: [43, 44, 45, 49, 51, 52, 53, 57, 60, 61, 62, 63, 65, 66, 67, 73, 77, 82, 114, 150];
  of these Elohim present in 18.
- Elohistic inversion reconciled: lemma counts Elohim/YHWH =
  Book I 48/278, 42–83 245/40,
  90–150 53/338.
  The Liturgy token-prefix panel (41/241, 208/39, 43/290) missed
  prefixed forms; these numbers supersede it, inversion stands.
- Densest: YHWH Ps 119 (24), 118 (22); Elohim Ps 68 (26);
  Adonai Ps 86 (7); El Ps 78 (7); Yah Ps 118 (6).
- Per-psalm table: census.json (rows) and DivineNames.lean `table`.
