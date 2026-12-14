# Numbers in the Psalms

David order 2026-12-13 23:00 PST. Declaration fixed before counting
(full text in `extract.py`): WLC 4.20 Ps.xml freeze `f8ca52eb…ec334`
via OSHB (WLC public domain, morphology CC BY 4.0), same freeze as
Acrostics/Liturgy/DivineNames/Vocabulary. Declared numeral lexicon of
35 lemmas — cardinals one–ten, -teen, tens, hundred, thousand, myriad,
sevenfold, ordinals first–tenth — at lemma-segment grain,
superscription in verse 1 included, note words excluded. Sense not
adjudicated. Morph Ac/Ao panel and dor/pa'am/yachid secondary panels
never merged.

Prover limit: Lean proves relations over the extracted tables, not the
extraction. Second route (regex over note-stripped raw XML) reproduces
headline counts 259→9, 505→8, 1755→59, 7659→2, 8067→2 exactly.

## Headline: the Psalter barely counts

- **33 primary numeral occurrences in 19,587 tokens**, in only
  **22 of 150 psalms**. Per book I–V: **[7, 9, 6, 8, 3]** — Book V,
  the praise book, counts least.
- Only **13 of the 35 declared numeral lemmas occur at all**;
  **22 are absent**, including three, four, five, six, eight, nine,
  ten standing alone, twenty, thirty, fifty, sixty, ninety, and
  **hundred — the Psalter never says "a hundred"**.
- Commonest is **one** (echad, 9), then **thousand** (eleph, 8).
  Seven stands once (119:164, seven times a day); sevenfold twice
  (12:7 refined seven times; 79:12 repay sevenfold).
- Densest psalms carry only 3: Psalm 60 (two, -teen, thousand —
  twelve thousand struck down, 60:2) and Psalm 90 (thousand years,
  seventy, eighty — the lifespan psalm counts its years).

| value | lemma | Strong | count | locations (psalm.verse) |
|---|---|---|---|---|
| 1 | echad one | 259 | 9 | 14.3, 27.4, 34.21, 53.4, 62.12, 82.7, 89.36, 106.11, 139.16 |
| 2 | shnayim two | 8147 | 2 | 60.2, 62.12 |
| 7 | sheva seven | 7651 | 1 | 119.164 |
| -teen | asar (in 11-19) | 6240 | 1 | 60.2 |
| 40 | arbaim forty | 705 | 1 | 95.10 |
| 70 | shivim seventy | 7657 | 1 | 90.10 |
| 80 | shemonim eighty | 8084 | 1 | 90.10 |
| 1000 | eleph thousand | 505 | 8 | 50.10, 60.2, 68.18, 84.11, 90.4, 91.7, 105.8, 119.72 |
| 10000 | revavah myriad | 7233 | 2 | 3.7, 91.7 |
| 10000 | ribbo myriad | 7239 | 1 | 68.18 |
| x7 | shiv'atayim sevenfold | 7659 | 2 | 12.7, 79.12 |
| 1st | rishon first | 7223 | 2 | 79.8, 89.50 |
| 8th | sheminit the eighth (musical) | 8067 | 2 | 6.1, 12.1 |

Absent (22): shalosh three (7969), arba four (702), chamesh five (2568), shesh six (8337), shemoneh eight (8083), tesha nine (8672), eser ten (6235), esrim twenty (6242), sheloshim thirty (7970), chamishim fifty (2572), shishim sixty (8346), tishim ninety (8673), meah hundred (3967), sheni second (8145), shelishi third (7992), revii fourth (7243), chamishi fifth (2549), shishi sixth (8345), shevi'i seventh (7637), shemini eighth (8066), teshi'i ninth (8671), asiri tenth (6224).

## Cross-check panel (morphology's own tag, never merged)

OSHB morph Ac/Ao tags **28** tokens. Primary 33 − morph 28 = 5,
exactly the noun/adjective forms morphology tags otherwise:
revavah myriad ×2 (3:7, 91:7, noun), rishon first ×2 (79:8, 89:50,
adjective), sevenfold ×1 of 2 (79:12, noun form; 12:7 is Ac).
Panels reconcile to the token.

## Secondary panels (number-adjacent, never merged)

- **dor, generation: 59** — per book [8, 11, 15, 13, 12]. The
  Psalter's real large number is generations: where numerals are
  33, dor alone is 59, densest in Book III.
- pa'am, time/foot: 8 — per book [1, 2, 2, 1, 2].
- yachid, only: 4 — per book [3, 1, 0, 0, 0], all early.

Reading labeled as reading: this book measures by generation and by
thousand, not by count — one, thousand, myriad, and dor carry the
arithmetic; the small cardinals three through ten are nearly silent.
