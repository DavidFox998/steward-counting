# Art of War — steward kernel

Sun Tzu, *The Art of War* （孫子兵法）, 13 chapters, two strata
declared separately and never merged: the Chinese received text in
its original state, and Lionel Giles's 1910 English translation.
Declaration before counting: `DECLARATION.md` (2026-12-13 00:50 PST,
amended 00:51 PST for three source defects, first parse superseded).
Steward counting is an exhibition of machinery from a P vs NP
problem, not a solution claimed in hand. Sun Tzu belongs to everyone.

## Freeze

- **Chinese:** received text, traditional characters, Chinese
  Wikisource transcription
  (https://zh.wikisource.org/w/index.php?title=孫子兵法&action=raw),
  fetched 2026-12-13, 31,198 bytes,
  SHA-256 `e02e955205f3043b39b7a17f7c00b0042d450652dcde32972e0238303ee8df93`.
  Ancient text, public domain; transcription CC BY-SA, no modern
  apparatus reproduced. Wikisource Textquality 75%. Not a critical
  edition — declared.
- **English:** Giles translation, London 1910, Project Gutenberg
  #132 (https://www.gutenberg.org/files/132/132-0.txt), fetched
  2026-12-13, 315,648 bytes,
  SHA-256 `aecff5f85ff1d71cbdfae53909c090cb4248c679c5b3f929b041237bb7`.
  Public domain (pre-1931).

## Results — counted two ways, exact agreement, zero pin mismatches

Bands (Beacon's, declared before counting) for strata n ≥ 20:
pair 80–100%, Lite 90–100%. Chapter strata n=13 unbanded record.

| Stratum | n | Pair | Lite | Max class | L min/med/max | Verdict |
|---|---|---|---|---|---|---|
| Chinese chapters | 13 | 100.00% | 100.00% | 1 | 246/427/1,076 | record |
| Chinese paragraphs (primary) | 74 | 100.00% | 100.00% | 1 | 19/70.5/255 | PASS/PASS |
| Chinese sentences | 292 | 99.32% | 99.32% | 2 | 2/17/238 | PASS/PASS |
| English chapters | 13 | 100.00% | 100.00% | 1 | 2,204/2,929/10,100 | record |
| English sections (primary) | 383 | 98.96% | 100.00% | 2 | 21/112/1,930 | PASS/PASS |

Units counted: 6,082 Chinese characters; 49,257 English letters.

**Collisions, all named.** Chinese sentences: two classes, both
identity — 合於利而動，不合於利而止 ("move when it is to your
advantage…") occurs in both ch. 11 （九地） and ch. 12 （火攻） and
pins together; 微哉！微哉！ ("Subtle! Subtle!") is a doubled
exclamation in ch. 13. English sections: four pair collisions
(I.8/VI.33, III.11/V.10, IV.8/XI.3, X.27/X.28), every one
separating on Lite; no Lite collisions. The Chinese sentence
stratum's longest unit (L=238, ch. 9) is the terrain-signs catalogue
chained by semicolons — ； does not split under the declared rule,
printed here rather than repaired.

**Honest reading.** The Chinese table is codepoint, declared
invented (K13 precedent): values are large and sparse, so
separation at paragraph dose is occupancy-expected and the pass is
weak evidence. The informative cells are Chinese sentences
(median L=17, still 99.32% with only identity collisions) and
English sections (pair 98.96% at median L=112, Lite complete).
Paragraphing and sentence punctuation in the Chinese, and section
numbering in Giles, are editorial segmentation, declared in the
declaration — the chapter division is the received text's own.

## Cleaning log

- Chinese: header template, category links stripped; appendix
  答話 excluded whole (2,121 CJK characters, not part of the 13
  chapters); one inline wiki-link replaced by display text; two
  variant templates counted by first reading — 擅 (alt 為， ch. 6),
  益多也 (alt 益多， ch. 9) — alternatives logged, not counted.
- English: front matter, introduction, bibliography stripped;
  406 bracketed commentary paragraphs stripped (165,548 chars);
  section numbers stripped; ch. V §9 recognised without its
  printed period (source typo); ch. XII §10 recovered from a block
  shared with commentary (see declaration amendment).

## Gaps, declared not substituted

- Yinqueshan bamboo-slip text and manuscript variants: no cleanly
  machine-readable freeze; the received text is counted as received.
- No critical-edition Chinese text; Wikisource transcription at
  Textquality 75% is the frozen witness, OCR/transcription errors
  possible and unrepaired.
- No modern English translation used; Giles 1910 only.

## Files

`DECLARATION.md`, this README, `zh-chapters.tsv`,
`zh-paragraphs.tsv`, `zh-sentences.tsv`, `en-chapters.tsv`,
`en-sections.tsv` (id columns, L, T, S mod 1,000,003),
`StewardArtOfWar.lean` (5 Lite spot pins by `decide`, Lean 4.12.0,
`#print axioms` none for all five, verified by running),
`lean-toolchain`. Work scripts and frozen sources in
`~/workspace/artofwar-work/`. Mint waits on Talitha's gate and
David's word.
