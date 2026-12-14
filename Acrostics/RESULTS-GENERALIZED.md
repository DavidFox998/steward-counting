# Generalized acrostic framework — results addendum (2026-12-13)

Correction to prior framing: the earlier verse-unit FAILs for colon-built
psalms measured the grain, not the psalm. Only Ps 119 is verse-built.
This addendum declares each puzzle's parameters before counting and
re-measures at the correct grain. Prior RESULTS.md stands as the
verse-grain measurement; this file supersedes its interpretation.

## The rule

A puzzle is parameters (unit, stride, offset, superscription words
separated, block size). A sequence is a perfect acrostic at block b iff
it equals each alphabet letter (alef..tav, 0..21) repeated b times in
order. Verdict classes are computed: perfect / missing letters named /
doubled letters named / extra final letter / descents counted.
Source: WLC 4.20 freeze SHA-256 f8ca52eb...ec334, extraction
`extract_generalized.py`, Lean `AcrosticFramework.lean`, builds clean
v4.12.0, no axiom, no sorry. Prover limit: theorems about declared
extracted data under declared parameters; colon lineation for 111/112
is declared half-verse segmentation, part of the puzzle declaration.

## Verdicts at correct grain, failures beside passes

- **Ps 119 PASS perfect** — verse unit, block 8, 176 = 22x8.
- **Ps 111 PASS perfect** — colon unit, 22 cola, exact alef..tav.
- **Ps 112 PASS perfect** — colon unit, identical sequence to 111.
- **Ps 145 missing nun** — verse, superscription separated: alef..tav
  with exactly nun absent, zero descents.
- **Ps 25 missing bet, vav, qof** — alef/resh doubled, extra final pe.
- **Ps 34 missing vav** — extra final pe, otherwise ordered.
- **Ps 37 missing ayin, disordered** — verse grain: 16 descents counted;
  acrostic letters present except ayin but not at uniform stride.
- **Ps 9/10 joint missing dalet, mem, samekh, pe, tsadi** — verse grain,
  13 descents; partial acrostic, printed as measured.
