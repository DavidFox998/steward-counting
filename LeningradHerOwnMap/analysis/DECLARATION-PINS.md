# Declaration — where the pins fall (2026-12-20)

Declared before running `pin_columns.py`. Question: where do the pins actually fall,
column by column, and is faith the only empty column?

## Pin definition
Every verse in the pinned encoding receives one written-layer pin (L, T):
L = count of letters U+05D0–U+05EA in the written layer; T = sum of standard
letter values (1…400 by the usual table, final forms at base value), the house
value table already declared in steward-counting. Read layer never substituted.

## Columns (a pin may fall in several; overlaps printed, not hidden)
- W: verse contains ≥1 lemma from the declared Wisdom-order field (§6).
- C: verse contains ≥1 lemma from the declared conduct-language field.
- A: verse contains ≥1 lemma from the declared affect-related field.
  (Lemma 3374 is in both W and A by declaration; overlap is data.)
- Fidelity: verse contains ≥1 read-layer item (codex structure, no lexicon).
- Faith: declared unmeasured. No lemma list, no rule, no score exists in this
  study, so no pin is assigned to this column. Empty by design; an empty faith
  column is not a measurement of zero faith in any verse, book, or person.
- None: pin in none of W/C/A/Fidelity.

## Reporting
Counts of pins (verses) per column: corpus, Proverbs, Ecclesiastes, rest
(corpus minus Proverbs minus Ecclesiastes, and also rest-of-corpus for
Ecclesiastes comparison), and per book (39 books). Field hit counts and
densities per 1,000 written-layer words for Proverbs, Ecclesiastes, and rest.
Distinct pins and pin-collision counts corpus-wide and for Proverbs/Ecclesiastes.
Empty/nonempty verdict per column at corpus level; per-book zeros printed as
they fall, not repaired. Admissibility: recount must reproduce census totals
exactly or stop. English only in the paper; no source-script terms.
