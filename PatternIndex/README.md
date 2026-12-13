# Steward Pattern Index v1 — results

Declaration: `DECLARATION.md` (2026-12-13 01:31 PST, before queries).
Engine: `steward_pattern_index.py`. Index: `index-41.tsv`.
Queries + near results: `query-results.tsv`. Lean:
`StewardPatternIndex.lean` (4.12.0, all theorems `#print axioms`
none, verified by running).

## What was loaded

Frozen 41 Genevan psalm tunes (tenor cantus firmus,
`goudimel.json` SHA-256 `37065748…f170` verified before loading;
melodies PD, transcription dataset CC BY-NC-SA 4.0 — licence note
for Talitha's gate before mint). Declared examples beside them
(Ode to Joy + transposed; Psalms 23/36/68/98/118), never counted
in the 41 rates. No psalm texts in the 41 freeze — text-dimension
rates over the 41 are a declared gap, not a number.

## Collision rates over the frozen 41 (subset, printed as subset)

Lite pins; brute-force pairwise recount agreed exactly with index
lookups on every table.

| dimension | colliding | classes |
|---|---|---|
| interval (tune shape) | 6/41 | 36/68, **60/108**, 98/118 |
| rhythm | 4/41 | 36/68, 60/108 |
| absolute | 4/41 | 36/68, 98/118 |
| joint (interval+rhythm) | 4/41 | 36/68, 60/108 |

**Discovered contrafactum: Psalms 60 and 108** — identical interval
and rhythm sequences, Psalm 60 = Psalm 108 transposed up 5
semitones (verified at sequence level, proved in Lean). Not
declared in advance; found by lookup. Psalm 66 does **not** match
98/118 in this freeze, despite the tune-family note in the psalms
declaration.

Calibration note: the pair pin alone is a weak index key — 10
interval pair classes collide over the 41 (e.g. 35/60/84/108).
Lite is the key; pair is reported beside it.

## Predictions vs measured

- Q1 PASS: query Psalm 36 → Psalm 68 on interval, rhythm,
  absolute, and tune-joint (contrafactum signature, as predicted).
- Q2 PASS: query Psalm 98 → Psalm 118 on interval + absolute,
  separates on rhythm.
- Q3 PASS: Psalm 23 against the frozen 41 → nothing on interval.
  Absence in the index, subset declared (41, not 150).
- Q4 PASS as stated: interval collisions exist; rhythm classes
  (2) are not more than interval (3) — the "at least as many"
  wording fails on classes, holds on neither reading for counts
  (4 < 6); printed as measured. Absolute collisions are a subset
  of interval collisions. 66 does not join 98/118.
- Q5 PASS: 98/118 rhythm near, not exact (d=2, normalized
  0.0294 ≤ 0.10); interval distance 0.
- Q6 **FAIL, printed**: no hymn partial has a near clean division
  within the declared 0.10 band. Median nearest-clean normalized
  distance 0.54; nearest Q000500/barsud A → Q000483/barsud A at
  0.389. Reading: whole-sequence edit distance on wedge values is
  the wrong near metric here — wedge values are low-information
  (mostly 1), and refrain kin share subsequences, not whole
  divisions. The band was declared before counting, so the fail
  stands; a subsequence/containment near metric is the next
  declared test, not a silent repair.
- Q7 PASS: Ode to Joy transposed exact on interval + rhythm,
  separates on absolute. (Joint collides there because the example
  carries no text dimension — joint = interval+rhythm, declared.)

## Cross-dimension readings (examples)

- Psalm 23 st.1 → same interval/rhythm/absolute: st.2,
  transposed; same text: none; joint: none. Same tune, different
  text.
- Psalm 36 example → same interval/rhythm/absolute: 68 example,
  psalm-36, psalm-68; same text: none; joint: none. Contrafactum
  witnessed across the example/index boundary.

## Lean prover

Proved, no axioms: transposition ⇒ identical interval values
(`intervalValues_transpose`); identical interval sequence +
anchor ⇒ identical pitch sequence
(`eq_of_diffs_eq_of_head_eq`); partial consistency checker +
spots; 36/68 interval identity and 60/108 transposition by
`decide`. Limit printed in the file header: interval *pin*
equality alone does not imply transposition — pins collide
(pair pin broadly, above). Sequence level is the theorem; the pin
is the index key.

## Gaps / next

Text dimension over the 41 (needs frozen texts); remaining 109
psalms unencoded; augmentation-modulo rhythm canonicalizer;
subsequence near metric for partials; dataset licence at gate.
