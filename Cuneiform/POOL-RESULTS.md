# Cuneiform K14 — pooled-hymns held-out test, results

Counted 2026-12-12 under `POOL-DECLARATION.md` (written 23:26 PST,
before counting, unedited). Pool as declared: 12 texts, 76 rubric-letter
divisions, Q000463 and Q000752 out, Seg-marked out, statement = marked
division, table = v1 wedge count unchanged, bands pair 85–100%,
Lite 95–100%.

## Headline — bands pass, on half the pool

- **Pair: 37 distinct pins, 37 unique, uniqueness 100.00%, max class 1
  — PASS (band 85–100%).**
- **Lite: 37 distinct pins, 37 unique, uniqueness 100.00%, max class 1
  — PASS (band 95–100%).**
- **Counted n = 37 of 76 divisions. 39 divisions (51%) were excluded
  whole under the declared poison rule**, listed with reasons in
  `pool-counts.tsv`. No collisions at all in either pin; the nearest
  approach is two divisions sharing Lite S = 3674 at different L
  (Q000484 uru H, L=59; Q000492 barsud C, L=53) — distinct pins.

Counted two ways — primary count, and an independent recount from the
staged `pool-statements.tsv` value sequences — agreement exact, zero
pin mismatches against `pool-counts.tsv`.

## The honest reading

The bands pass, and the pass is weaker than it looks. Three facts,
printed beside it:

1. **Breakage is the binding constraint.** 418 bad units (209 ellipses,
   207 unknown signs X, 2 unresolved values) poisoned 39 of 76
   divisions. Two pool texts contributed nothing countable: Q000425
   Šu-Suen D and Q000426 Šu-Suen E, all 5 divisions each excluded.
   Counted units are 3,606 of the pool's 8,437 (42.7%). By contrast the
   King List lost 31 of 435 lines and counted 62 of 79 reign entries.
   The hymn composites are far more broken than the list composite.
2. **Selection effect.** What counted is the intact half. Counted
   divisions run 3/7/24 lines (min/median/max) and L = 18/70/267 units
   (min/median/max). The line dose is shorter than Kesh alone, as
   declared — but hymn lines are dense, so the unit dose is large:
   median L 70 against King List reign entries' median L 19. At that
   length, with n=37, ceiling uniqueness is what occupancy predicts.
   The test shows intact marked divisions separate completely; it does
   not show the pool as a whole is countable, and it does not stress
   the band the way a full n=76 would have.
3. **Genre generalization, as far as it goes, holds.** Every counted
   division — Kesh stanzas and adab/tigi liturgical sections alike —
   carries a unique pair pin and a unique Lite pin under the unchanged
   physical table. No refrain collisions: the adab sections have no
   exact refrain lines (survey finding), and Kesh's counted stanzas
   differ in their non-refrain lines. Comparison cell: King List
   reign-entry 96.77% / 100% at n=62. This cell: 100% / 100% at n=37
   counted of 76 declared. Same direction, smaller and more selected n.

If the band had been judged on the declared pool without the poison
rule, there would be no pins for half the statements at all. The next
dose question is not table or statement length — it is whether a
declared treatment of broken divisions (counting restored text with
break status in the pin, or a completeness threshold) can be ruled
before counting, the way the poison rule was ruled here. That is a
ruling for David and Talitha's gate, not a repair to make silently.

## Per-text breakdown

| Q | Composition | Divs | Counted | Excluded divisions |
|---|---|---|---|---|
| Q000751 | The Keš temple hymn | 10 | 7 | e D, e E, e G |
| Q000444 | Šu-ilišu A | 8 | 6 | barsud A, sa-jara H |
| Q000427 | Šu-Suen F | 7 | 1 | barsud A, cagbatuku B, cagbatuku D, sa-barsuda E, sa-jara G, uru I |
| Q000483 | Lipit-Eštar C | 7 | 5 | sa-jara G, uru I |
| Q000439 | Išbi-Erra C | 6 | 4 | cagbatuku D, sa-jara G |
| Q000449 | Iddin-Dagan C | 6 | 2 | barsud A, barsud C, unknown D, sa-jara E |
| Q000484 | Lipit-Eštar D | 6 | 3 | barsud A, sa-gida D, sa-jara F |
| Q000492 | Ur-Ninurta C | 6 | 3 | barsud A, sa-gida D, sa-jara F |
| Q000425 | Šu-Suen D | 5 | 0 | all 5 |
| Q000426 | Šu-Suen E | 5 | 0 | all 5 |
| Q000494 | Ur-Ninurta E | 5 | 5 | — |
| Q000500 | Gungunum A | 5 | 1 | barsud A, cagbatuku B, unknown C, sa-jara D |
| **Pool** | | **76** | **37** | **39** |

Every counted statement is unique in the pool under both pins, in every
text — per-text unique counts equal per-text counted counts throughout.

## Table coverage

314 distinct resolved signs in the pool; 163 already in the v1 King
List table, re-derivation reproducing every value exactly (table
unchanged, verified); 151 new signs derived by the same declared v1
method. Coverage 314 of 314 — 256 direct glyph, 58 compound-sum (R4);
new signs 102 direct, 49 compound-sum. Values 1–22. No hand-repair.

## Lean spots

`StewardCuneiformPool.lean` recomputes five division Lite pins by
`decide` (Q000751 e J, Q000444 uru I, Q000483 barsud A, Q000484 uru H,
Q000494 uru E), Lean 4.12.0, core only. `#print axioms` — "does not
depend on any axioms" for all five. No sorry. Verified by running.

## Files

`POOL-DECLARATION.md`, `POOL-RESULTS.md` (this file),
`pool-statements.tsv` (76 divisions: line labels, sign sequences and
value sequences for counted divisions), `pool-counts.tsv` (76
divisions: counted/excluded, pins, exclusion reasons),
`StewardCuneiformPool.lean`, `lean-toolchain`. Staged for Beacon's
verification; not pushed. Mint only on Talitha gate PASS + David's word
+ licence clearance, including her ruling on the ETCSL CC BY-NC-SA note.
