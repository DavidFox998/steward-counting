# Verb stems in the Psalter

David order 2026-12-13 23:17 PST. Declaration in `extract.py`, fixed
before counting. WLC 4.20 `Ps.xml` via OSHB morphhb, freeze SHA-256
`f8ca52eb…ec334` (same freeze as Acrostics/Liturgy/DivineNames/
Vocabulary/Numbers). WLC text public domain; OSHB morphology CC BY 4.0.
Main-text words only (note words excluded, ketiv stands), superscription
included, verb morph segment grain. Independent regex second route
reproduces every headline number exactly; token total 19,587 matches
Extremes. Lean v4.12.0 builds clean, no axiom, no sorry
(`#print axioms` checked). Prover limit: Lean proves relations over the
extracted 150×7 table, not the extraction. Sense not adjudicated: stem
is the morphology's tag, not a claim about voice in any given verse.

**Methodology catch, printed openly:** first-position verb segments
carry the language letter (`HVq…`), later segments omit it
(`HC/Vqq3ms`). Counting `HV` only missed every prefixed verb
(4,496 of 5,810 segments). Caught in build by the infinitive-construct
count disagreeing with a raw grep; corrected before any number shipped.

## Primary panel — seven major stems

5,810 verb segments in 19,587 tokens; 5,693 in the seven major stems.

| | Qal | Niphal | Piel | Pual | Hiphil | Hophal | Hithpael | total |
|---|---|---|---|---|---|---|---|---|
| I (1–41) | 1029 | 89 | 209 | 7 | 237 | 3 | 26 | 1600 |
| II (42–72) | 715 | 58 | 198 | 7 | 184 | 5 | 17 | 1184 |
| III (73–89) | 442 | 56 | 129 | 10 | 152 | 0 | 9 | 798 |
| IV (90–106) | 427 | 47 | 100 | 3 | 112 | 1 | 15 | 705 |
| V (107–150) | 868 | 62 | 245 | 16 | 205 | 0 | 10 | 1406 |
| **Total** | **3481** | **312** | **881** | **43** | **890** | **9** | **77** | **5693** |

- **Qal is the majority stem** (3,481 = 61.1%), more than all other
  major stems together — proved in kernel. Qal share by book:
  I 64.3%, II 60.4%, III 55.4%, IV 60.6%, V 61.7%. Book III is the
  least Qal book and the most Hiphil (19.0%) and Niphal (7.0%) —
  the Asaph/Korah book acts causatively and passively more, plainly less.
- Hiphil (890) and Piel (881) near-even for second; Niphal 312;
  Hithpael 77; Pual 43; **Hophal 9, in only 5 psalms (22, 37, 45, 69,
  102), absent from Books III and V entirely.**
- Every psalm carries at least one primary verb. Qal in 149/150 —
  **the exception is Psalm 150: its 13 verbs are all Piel** (hallelu).
  Piel in 140 psalms, Hiphil 136, Niphal 107, Hithpael 49, Pual 31,
  Hophal 5.
- Densest: Qal/Piel Psalm 119 (218/60), Hiphil Psalm 78 (48),
  Niphal Psalm 37 (12), Pual Psalm 87 (4), Hithpael Psalm 18 (6),
  Hophal Psalm 45 (4). Most primary verbs: 119 (334), then 78 (177).

## Secondary panels — never merged

Rare stems, 117 total: Polel 44, Hithpolel 28, Hishtaphel 16, Poel 12,
Pilpel 5, Polal 3, Hithpalpel 3, Qal-passive 2, Pealal 2, Poal 1,
Hithpoel 1. No unknown stem letters in the book.

Conjugation forms, all 5,810 verb segments: imperfect 1,767, perfect
1,405, participle 858, imperative 700, sequential imperfect 333,
infinitive construct 289, cohortative 154, jussive 151, passive
participle 90, sequential perfect 46, infinitive absolute 17.

Reading, labeled as reading: the Psalter speaks mostly in the plain
stem — who acts is usually named outright, causative and intensive
near-even behind it, true passive stems (Pual, Hophal) rare. And the
book closes on pure Piel imperative: Psalm 150 commands praise
thirteen times and does nothing else.
