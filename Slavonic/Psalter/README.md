# K7 Church Slavonic — Psalter scope
## Steward series, 2026-12-10

## Source
Ponomar Project, Elizabeth Bible — `github.com/typiconman/ponomar`,
`Ponomar/languages/cu/bible/elis/Psalm.text`
(commit `b1025b31f88cf2f7d660735224d34316bcadbceb`, fetched 2026-12-10).
Text public domain (Elizabeth Bible, 1751/1756); digital edition GPLv3;
credit Aleksandr Andreev and others (Ponomar Project).
**Ponomar written terms still to confirm** — see
`Studies/LICENSE-CONTACTS-GAPS-2026-12-10.md`.

## Corpus
151 psalms (Septuagint numbering), **2,600 verses**, Psalm 151 present
(8 verses: title + 7 body verses).
Numbering: psalm titles are verse 1, per the Russian Synodal numbering;
body verses follow shifted +1 where a title is present. In the Ponomar
file the title is verse 0 and the body is 1..n; the output renumbers
title → 1, body → 2..n+1. Verse count is unchanged (2,600).
Variant readings in braces `{...}` (54 lines): the main reading outside
the braces is counted; the bracketed variant is dropped, and declared here.

## Table — declared before any count
Traditional Cyrillic letter values inherited from Greek:

| value | letters |
|---|---|
| 1 | а, ꙗ, ѧ |
| 2 | в |
| 3 | г |
| 4 | д |
| 5 | е, є |
| 6 | ѕ |
| 7 | з |
| 8 | и, ї |
| 9 | ѳ |
| 10 | і |
| 20 | к |
| 30 | л |
| 40 | м |
| 50 | н |
| 60 | ѯ |
| 70 | о, ѻ |
| 80 | п |
| 90 | ч |
| 100 | р |
| 200 | с |
| 300 | т |
| 400 | у, ꙋ, ѵ |
| 500 | ф |
| 600 | х |
| 700 | ѱ |
| 800 | ѡ |
| 900 | ц |

Letters with no numeral value contribute 0: ѣ, ъ, ь, ы, э, ю, я, ѫ, ѭ
and others. Stress accents and combining marks contribute 0 and are
not counted in L. L = count of letter characters in the verse.

## Pins
- Pair: (L, S), S = Σ letter values.
- Lite: positional S = Σ position × letter value (position from 1).
- `psalter-1.tsv`: pair pins, 2,600 rows.
- `psalter-2.tsv`: Lite pins, 2,600 rows.
- `psalter-titlo-expanded.tsv`: pair + Lite computed on titlo-expanded
  text (see titlo note). NOT canonical — see below.

## Results (as-written)
- Pair: 2,510 distinct pins of 2,600 verses; **94.73% unique**
  (2,463 verses alone in their class); max class 17.
- Lite: 2,503 distinct; **94.19% unique** (2,449 alone); max class 17.
- Largest classes are repeated **titles**, not body verses:
  (8, 508) ×17 = "(Аллилуіа.)" — verse 1 of Psalms 104–106, 110–118,
  134, 135, 146, 149, 150; (13, 975) ×15 = "Пѣснь степеней," —
  verse 1 of Psalms 119–133.
- Spot check — **Psalm 1:1**: (L, S) = (83, 5966), Lite = 258831.
  Text: "Бл҃же́нъ мꙋ́жъ, и҆́же не и҆́де на совѣ́тъ нечести́выхъ…"

## The titlo question — OPEN, awaiting Talitha's ruling
Titlo abbreviations (nomina sacra and sacred words written under a
titlo, e.g. гдⷭ҇ь for господь, бг҃ъ for богъ) appear 2,238 times
in 314 distinct tokens. Both counts are published and **neither is
chosen as canonical**; the canonical choice awaits Talitha's titlo
ruling. See `TITLO-STUDY.md` for the full treatment, dictionary,
and the unexpanded remainder (195 distinct tokens, 322 occurrences,
mostly rare inflected forms).

## Files
- `psalter-1.tsv` — SHA-256 `c95c16a3b4aee03f1b4391e3722f308296beacbea80578e849030f98d69eb98c`
- `psalter-2.tsv` — SHA-256 `25c24fd229c8570de3bdbe305f4d962fe92422a5d90f358fb31582382239cb4c`
- `psalter-titlo-expanded.tsv` — SHA-256 `9208b9160444c6bd282e7bd3a2a2d2d74dd47575e8776b11b4857603f2c0e7a3`

Build script: `build_psalter.py` (kept in staging; rerun reproduces the TSVs
from the fetched `Psalm.text`).
