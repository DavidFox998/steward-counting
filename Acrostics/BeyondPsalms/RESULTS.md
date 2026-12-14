# Acrostics beyond Psalms — generalized rule applied (2026-12-13)

David order 2026-12-13 23:17. The generalized acrostic rule of
`Acrostics/AcrosticFramework.lean` (b5c5aef7) applied outside the Psalter:
a puzzle is parameters (unit, stride, offset, superscription separated,
block size); perfect at block b iff the sequence equals each alphabet
letter repeated b times in order. Verdicts computed, failures beside passes.

## Declaration before counting

Unit = verse, stride = 1 throughout. Initial = first consonant of the
first word, niqqud/cantillation stripped, final forms normalised,
alef..tav = 0..21. Parameters per puzzle:

- **Prov 31:10–31**, block 1 (vv.1–9, the Lemuel oracle, separated).
- **Lam 1, 2, 4**, vv.1–22, block 1. **Lam 3**, vv.1–66, block 3.
- **Lam 5**, vv.1–22, control panel (22 verses, no acrostic claimed).
- **Nah 1:2–8** primary (v.1 superscription verse separated),
  Nah 1:2–14 secondary, block 1. Colon grain **UNTESTED**: the freeze
  carries no declared lineation for Nahum, and none was fitted.

Source: WLC via OSHB morphhb, same freeze as the Psalms work
(Ps.xml SHA-256 f8ca52eb…ec334). File hashes: Prov.xml
964f99c0…abb161, Lam.xml be68fc6a…d0248c4, Nah.xml 5993b28b…adcb62c.
WLC text public domain. Extraction `extract.py`, data `beyond.json`,
Lean `BeyondPsalms.lean` builds clean v4.12.0, no axiom, no sorry
(`#print axioms` checked on headline theorems). Prover limit: theorems
about declared extracted data under declared parameters.

## Verdicts

- **Prov 31:10–31 PASS perfect** — verse, block 1, exact alef..tav.
- **Lam 1 PASS perfect** — verse, block 1, exact alef..tav.
- **Lam 2 pe–ayin order** — complete alphabet, zero missing, exactly
  one descent: pe (16) before ayin (15). Perfect under the declared
  variant alphabet order; not perfect under standard order.
- **Lam 4 pe–ayin order** — identical sequence to Lam 2, same verdict.
- **Lam 3 block 3, pe–ayin order** — 66 = 22×3, each letter three
  times, pe-block before ayin-block, exactly one descent at that seam.
  Perfect under variant order at block 3.
- **Nah 1:2–8 verse grain: partial, disordered** — initials
  alef, yod, gimel, he, lamed, tet, vav; 15 letters missing, 3 descents.
  Whole chapter 1:2–14: 6 descents. The traditional partial-acrostic
  claim is a colon-grain claim; at verse grain it does not reproduce,
  and colon grain is untested here rather than fitted.
- **Lam 5 control: not an acrostic** — 22 verses, 11 letters missing,
  9 descents. Verse count alone does not make the form.

## Reading, labeled as reading

The rule travels: two perfect standard, three perfect under a consistent
pe–ayin variant order (the same transposition in Lam 2, 3, 4 — a
scribal/alphabet-order witness, not three independent errors, since
Lam 1 and Prov 31 keep ayin–pe), one partial at verse grain (Nahum),
one control negative (Lam 5). Whether the pe–ayin order is history or
design is reading, not theorem.
