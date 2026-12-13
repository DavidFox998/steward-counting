# Teresa of Ávila — Steward Kernel (Saints series #2)

Declaration before counting: `DECLARATION.md` (2026-12-12 23:59 PST).
Steward counting is an exhibition of machinery from a P vs NP
problem, not a solution claimed in hand. The saints belong to
everyone.

Corpus: complete public-domain English works as frozen in the
declaration — Life + Relations (Lewis 1904, Gutenberg #8120),
Interior Castle (Stanbrook/Zimmerman 1921, CCEL), Way of
Perfection (Stanbrook/Zimmerman 1919, Valladolid 42 chapters),
Foundations (Lewis/Zimmerman 1913), Letters (Dalton 1902
selection, 60 letters), Minor Works (Stanbrook/Zimmerman 1913:
Poems, Exclamations, Conceptions, Maxims). Peers and
Kavanaugh/Rodríguez excluded everywhere. Table a1z26, accents
folded, æ/œ and ligatures expanded. Pair (L, T), Lite
(L, S mod 1,000,003). Counted two ways, exact agreement.

## Results — every stratum 100% / 100%, no collisions

| Stratum | n | Pair distinct | Pair % | Lite distinct | Lite % | Max class | Band | Verdict |
|---|---|---|---|---|---|---|---|---|
| life-chapters (Prologue + I–XL) | 41 | 41 | 100.00 | 41 | 100.00 | 1 | 85–100 / 95–100 | PASS |
| life-relations (I–XI) | 11 | 11 | 100.00 | 11 | 100.00 | 1 | unbanded | record |
| castle-chapters (Preface + 27, 7 Mansions) | 28 | 28 | 100.00 | 28 | 100.00 | 1 | 85–100 / 95–100 | PASS |
| castle-paragraphs (fine) | 426 | 426 | 100.00 | 426 | 100.00 | 1 | 85–100 / 95–100 | PASS |
| way-chapters (I–XLII, Valladolid) | 42 | 42 | 100.00 | 42 | 100.00 | 1 | 85–100 / 95–100 | PASS |
| foundations-chapters (Prologue + I–XXXI) | 32 | 32 | 100.00 | 32 | 100.00 | 1 | 85–100 / 95–100 | PASS |
| letters-dalton (No. I–LX, selection) | 60 | 60 | 100.00 | 60 | 100.00 | 1 | 85–100 / 95–100 | PASS |
| exclamations (I–XVI) | 16 | 16 | 100.00 | 16 | 100.00 | 1 | unbanded | record |
| conceptions (Introduction + I–VII) | 8 | 8 | 100.00 | 8 | 100.00 | 1 | unbanded | record |
| poems (1–36) | 36 | 36 | 100.00 | 36 | 100.00 | 1 | 85–100 / 95–100 | PASS |
| maxims | 67 | 67 | 100.00 | 67 | 100.00 | 1 | 85–100 / 95–100 | PASS |
| maxims-additional | 7 | 7 | 100.00 | 7 | 100.00 | 1 | unbanded | record |

No pair or Lite collisions in any stratum; every max class is 1.
Dose is long in the chapter strata (median L: Life 12,530; Castle
9,671; Way 6,591; Foundations 14,602; Letters 3,768), so ceiling
uniqueness there is occupancy-expected and proves separation, not
surprise. The informative cells are the short-dose ones: Castle
paragraphs (n=426, median L=555, min 141) and Maxims (n=67,
median L=73, min 21) still separate completely under both pins,
as do Poems (n=36, median L=780). Total counted letters across
chapter/letter strata: ~2.19M (Castle paragraphs are a fine
re-count of Castle chapters, not additional text).

Lean: `StewardTeresaAvila.lean`, 5 spot pins by `decide`
(maxim 1, poem 14, additional maxim 1, Castle VI.ix.15, poem 33),
Lean 4.12.0, `#print axioms` none for all five, verified by
running. No sorry, no axioms.

## Cleaning log (stripped paragraphs, by work)

Life 746, Castle 518 (+ Zimmerman's Introductory Note to VI.III,
106 lines), Way 463, Foundations 231 (+ 1 argument-fragment
segment dropped), Letters 614, Poems 61, Exclamations 37,
Conceptions 94 + introduction 3, Maxims 19, Additional Maxims 4.
Chapter arguments stripped consistently in every work, including
where they are Teresa's own (Life, Foundations), per declaration.

## Limits and gaps, printed plainly

- **IA OCR strata** (Way, Foundations, Letters, Minor Works) pin
  the OCR witness of the 1902–1919 printings, not a corrected
  text. Footnote/running-head stripping is heuristic; residual
  apparatus contamination and OCR letter error remain possible
  and are part of the frozen witness. Foundations chapter
  segmentation is by argument/paragraph-restart detection; n=32
  (Prologue + 31) is exact, but two segments are far longer than
  the median (ch. XXVIII L=54,547; ch. XXXI L=56,661), so
  boundary placement inside the long Seville/Burgos chapters
  should be re-checked against print before any mint.
- **Letters are Dalton's selection** (60), declared. Stanbrook
  complete Letters (1919–24, US PD) not cleanly machine-readable
  in this build — named gap.
- **Way is Valladolid** (42 chapters). Escorial first redaction
  (73 chapters) not counted — named gap.
- **Foundations volume extras excluded:** Granada appendix,
  Visitation of Nunneries, Rule and Constitutions — hers, but
  separate works, not counted in this build.
- **Exclamations are 16** in this edition (I–XVI), correcting
  the queue's 17. Exclamation XVI is long (L=4,565 vs median
  1,538); counted as printed.
- **Maxims 47 and 55** have no detectable heading in the OCR
  (merged into neighbours); 67 of 69 maxims segmented. Poem
  attribution varies (Zimmerman flags doubtful items); counted
  as printed, attribution stratum not separated.
- Small strata (Relations, Exclamations, Conceptions, Additional
  Maxims) are unbanded record: 100% at n=7–16 proves almost
  nothing on its own.

Files: `DECLARATION.md`, this README, `teresa-<stratum>.tsv`
(id, title, L, T, lite) for all 12 strata,
`StewardTeresaAvila.lean`, `lean-toolchain`.
