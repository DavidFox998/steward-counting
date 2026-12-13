# John of the Cross — Declaration Before Counting

**Declared:** 2026-12-13 00:23 PST, before any pin was computed.
**Build:** Saints series #4, ordered by David 2026-12-12 ("Let's do
the Saints. As much as we can."), queue approved by David 2026-12-12
("This is a perfect order of things"). Completes the Carmelite
triad with Teresa of Ávila and Thérèse of Lisieux.
**Framing:** steward counting is an exhibition of machinery from a
P vs NP problem, not a solution claimed in hand. The saints belong
to everyone.

## Corpus and freeze (all downloaded 2026-12-13)

Translator David Lewis (1814–1895) **only**, in Benedict
Zimmerman's corrected Thomas Baker editions. **Excluded:**
E. Allison Peers (1934–35) everywhere — CCEL's "uncopyrighted"
claim for its Peers texts is not credible and was not used.

| Work | Frozen source | Bytes | SHA-256 |
|---|---|---|---|
| Ascent of Mount Carmel | Lewis trans., Zimmerman corrections/prefatory essay, London: Thomas Baker, 1906. IA https://archive.org/download/TheAscentOfMountCarmel/TheAscentOfMountCarmel_djvu.txt | 814,710 | `a90aa8d7520af6c55611d2e7b22b58eee4a675d91a8c74c3eadbb080c6350194` |
| Dark Night of the Soul | Lewis trans., Zimmerman corrections/introductory essay, London: Thomas Baker, 1908. IA https://archive.org/download/TheDarkNightOfTheSoul1908/TheDarkNightOfTheSoul1908_djvu.txt | 293,394 | `2f52b079bdc5d0956d990a86b7ed5aaf9d368a4dbb76765662dd68ef2ee577a0` |
| Spiritual Canticle | Lewis trans., Zimmerman corrections/introduction, first revised ed. 1909, reprinted London: Thomas Baker, 1919. IA https://archive.org/download/aspiritualcantic00zimmuoft/aspiritualcantic00zimmuoft_djvu.txt | 532,821 | `b70a2776e395bfacde0500969b2b96972148363ade463dd1dc8e7c4776cb712b` |
| Living Flame of Love, with Letters, Poems, and Minor Writings | Lewis trans., Wiseman essay, Zimmerman additions/introduction, first revised ed. 1912, reprinted London: Thomas Baker, 1919. IA https://archive.org/download/a588512100johnuoft/a588512100johnuoft_djvu.txt | 530,392 | `1ed855113eb3b490b2f6bb68f3d6639ee7880f16c47ff21d0987201956203a70` |

Public domain: every edition above was printed before 1931
(1906–1919); translator/editor as named. The IA files are OCR of
those printings — OCR error is part of the frozen witness and is
declared, not silently corrected (see Limits in README).

**Edition notes, declared:** Ascent Book III has **44 chapters**
in Lewis (contents and body agree; some modern editions divide
45) — counted as printed: 15 + 32 + 44. Canticle is the
40-stanza second redaction as Lewis prints it. The Dark Night
poem is the same eight stanzas that head the Ascent; Lewis's
wording differs slightly between volumes — both counted, in
their own strata, as a witness pair.

## Strata and statement units (never merged)

| Stratum | Unit | Expected n | Band |
|---|---|---|---|
| ascent-chapters | Argument (prose) + Prologue + chapter (Bk I 15, II 32, III 44) | 93 | pair 85–100%, Lite 95–100% |
| ascent-poem | stanza of the Argument poem | 8 | unbanded |
| darknight-chapters | Argument + Explanation introduction + chapter (Bk I 14, II 25) | 41 | pair 85–100%, Lite 95–100% |
| darknight-poem | stanza | 8 | unbanded |
| canticle-poem | stanza I–XL (speaker labels stripped) | 40 | pair 85–100%, Lite 95–100% |
| canticle-commentary | Prologue + Argument + Note + stanza explanation units (XIV–XV and XX–XXI explained together as printed: 38 units) | 41 | pair 85–100%, Lite 95–100% |
| canticle-paragraphs (fine) | numbered paragraph within stanza explanations | hundreds | pair 85–100%, Lite 95–100% |
| flame-poem | stanza I–IV | 4 | unbanded |
| flame-commentary | Prologue + explanation of stanza I–IV | 5 | unbanded |
| flame-paragraphs (fine) | numbered paragraph in Prologue + explanations | >100 | pair 85–100%, Lite 95–100% |
| instructions | introduction + devil group introduction + 9 Precautions (world/flesh groups have no separate introduction as printed) | 11 | unbanded |
| letters | Letter I–XVIII | 18 | unbanded |
| maxims | Prologue + numbered maxim (section heads stripped) | hundreds | pair 85–100%, Lite 95–100% |
| poems | poem by printed title | as printed | banded iff n≥20 |

Bands are Beacon's, attributed: pair 85–100%, Lite 95–100% where
n≥20; smaller strata unbanded — near-100% at small n proves
almost nothing and is reported as record.

The stanza-commentary structure is John's own: poem first, then
explanation stanza by stanza, line by line. The repeated stanza
lines printed at the head of each Canticle/Flame explanation are
counted as printed inside the commentary statement and declared
here; the poem strata count the poem as first printed. Strata
are never merged, so nothing is double-counted in any one cell.
Chapter divisions and paragraph numbering are as Lewis/Zimmerman
print them; Zimmerman's essays, introductions, notes and indexes
are apparatus and excluded by region.

## Cleaning rules (declared, consistent across works)

Counted: body text of each statement only.
Stripped and logged by count, never silently:
- chapter/stanza headings; the title block immediately after a
  CHAPTER head (first contiguous block, ≤4 lines, <220 chars —
  a summary of the body, not the body; where that block is the
  stanza quotation it is stripped here and counted in the poem
  stratum);
- speaker labels in the Canticle poem (THE BRIDE, etc.);
- footnotes (paragraphs opening with a footnote siglum pattern)
  and footnote markers; Zimmerman/Wiseman essays and
  introductions, contents, indexes, running heads, page numbers,
  "Digitized by" lines, letter addressee heads and datelines
  kept in the letter body as printed (they are part of the
  letter witness), maxim section heads, poem titles (recorded
  in the TSV title column, not counted).
- IA OCR: hyphenated line-breaks rejoined; spaced type collapsed
  by letter extraction; running heads stripped by pattern.
  Residual OCR/footnote contamination is a stated limit of the
  witness, not repaired by hand. OCR-garbled headings
  (e.g. CHAPTER H. for II) are located by sequence and the
  statement id assigned by position, logged in README.

## Table and pins

Table a1z26 on English letters only: case folded, accents folded
to base letter (á→a, ñ→n), æ→ae, œ→oe; all non-letters dropped.
Pair pin (L, T): L = letter count, T = sum of values.
Lite pin (L, S mod 1,000,003): S = sum of position × value,
positions from 1. Uniqueness = distinct pins / n. Counted two
ways (independent re-parse with a separate implementation of pin
arithmetic and collision counting, exact agreement required).
Lean spot pins by `decide`, no sorry, no axioms.
