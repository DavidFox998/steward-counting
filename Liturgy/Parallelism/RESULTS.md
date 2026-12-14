# Parallelism — colon length symmetry

David order 2026-12-13 23:00 PST. Declaration in `extract.py`, fixed
before counting. WLC 4.20 freeze `f8ca52eb…ec334`. Primary panel =
body only (superscription separated at the KJV marker, as Inclusio);
colon split at the etnahta (atnach, U+0591) token. Lean
`Parallelism.lean` builds clean v4.12.0, no axiom, no sorry.

**Honest limit first:** semantic parallelism — synonymous, antithetic,
synthetic — is **not proved or classified here**. This measures length
symmetry of accent-divided cola, a proxy only. Token count is not
stress or syllable count, and the Masoretic accents are a received
reading tradition, not direct evidence of the poets' meter.

## Headlines (primary, body panel)

- 2,527 verses: **2,300 bisected** by a single non-final etnahta,
  160 body verses with no etnahta, 67 wholly superscription.
  No verse bears two etnahtas; none bears a final etnahta.
- **Equal cola: 756 (32.9%)** — just under a third.
  **Within 1 token: 1,592 (69.2%)** — just over two thirds.
  Within 2: 1,847 (80.3%).
- Direction is lopsided: **first colon longer 1,173, second longer
  371** — first-longer is a majority and over 3× second-longer.
  Mean lengths 4.45 vs 3.35 tokens. The accent division falls past
  the midpoint: the typical verse front-loads, then answers shorter.
- |a−b| distribution: 0:756, 1:836, 2:255, 3:146, 4:110, 5:68, 6:65,
  7:35, 8:15, 9:9, 10:1, 11:2, 12:1, 14:1. Difference 13 never occurs.
- Commonest pairs: **3+3 (479)**, 4+3 (308), 4+4 (231), 3+4 (203),
  3+2 (124), 5+4 (90), 5+3 (85), 6+3 (73). Balanced 3+3 and 4+4
  together: 710.
- **Qinah shape 3+2: 124, against reverse 2+3: 36** — the limping
  rhythm's token shadow runs over 3× its mirror. (Token shape only;
  qinah proper is stress-based and is not claimed.)
- Most asymmetric: Ps 123:2 (16+2), 84:4 (14+2), 40:6 (13+2),
  75:9 (14+3), 39:13 (13+3), 1:3 (13+4).

## By book (bisected / equal / within-1 / first-longer / second-longer)

| Book | Bisected | Equal | Within 1 | First > | Second > |
|---|---|---|---|---|---|
| I (1–41) | 580 | 171 | 358 | 321 | 88 |
| II (42–72) | 427 | 126 | 269 | 231 | 70 |
| III (73–89) | 345 | 127 | 265 | 157 | 61 |
| IV (90–106) | 307 | 121 | 235 | 134 | 52 |
| V (107–150) | 641 | 211 | 465 | 330 | 100 |

Book V is the most symmetric (within-1 72.5%), Book I the least
(61.7%); first-longer dominates in every book. Column sums re-prove
the whole-book totals in Lean.

## Tricolon proxy (secondary, separate)

Ole (U+05AB) stands in colon 1 in **260 of 260** bisected body verses
that bear it — never in colon 2, consistent with ole we-yored ranking
above etnahta in the poetic accent system. Splitting colon 1 at the
ole gives three parts with means 4.72 / 3.36 / 3.03; all-equal in 13,
spread ≤ 1 in 84 of 260 (32.3%). Commonest shapes 4+3+3 (14),
5+4+3 (13), 3+3+2 (12). The three-part verse descends: each part
shorter on average than the one before.

## No-etnahta verses

160 body verses bear no etnahta and are not paired. Lengths 3–17,
mode 6; longest Ps 42:5 (17), 44:4 (16). Absence of the divider is
not confined to short verses.

## Secondary panel (all tokens, title included; never merged)

2,330 bisected, 197 no-etnahta; equal 753, within-1 1,592. Including
titles moves 30 verses into the bisected set and barely moves the
symmetry — the finding is not a superscription artifact.

## Verification

Independent regex route over the raw XML reproduces the secondary
panel exactly (2,330 / 753 / 1,592) after reconciling one verse:
Ps 80:14, where a suspended-letter `<seg>` nests inside the etnahta
word (מִ/יָּ֑ with suspended ayin) and a naive regex dropped the
token. ElementTree route counts it; corrected regex agrees.

Prover limit: Lean proves arithmetic over the extracted tables, not
the extraction. Reading labeled as reading: the Psalter's received
verse division is near-symmetric in length about two times in three,
and where it leans, it leans front-heavy — a long call and a shorter
answer. Whether that shape is the poets' parallelism or the
Masoretes' reading of it, this count does not decide.
