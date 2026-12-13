# Lao Tzu — Tao Te Ching steward kernel

Ordered by David 2026-12-13. Declaration before counting:
`DECLARATION.md` (2026-12-13 00:50 PST). Framing: steward counting
is an exhibition of machinery from a P vs NP problem, not a
solution claimed in hand. The text belongs to everyone.

## Freeze

- **Chinese stratum:** Wang Bi recension (王弼本), Hua-t'ing Chang
  exemplar, Chinese Wikisource 道德經 (王弼本) revision 14096719
  (2026-12-04), raw wikitext frozen 2026-12-13, 88,656 bytes,
  SHA-256 `ca8e1495…a89a3b`. Ancient text public domain;
  transcription CC BY-SA, credited. Source declares Textquality
  75% — transcription witness, not a critical edition.
- **English stratum:** James Legge, *The Tao Teh King* (Sacred
  Books of the East XXXIX, 1891), Project Gutenberg #216 plain
  text frozen 2026-12-13, 80,552 bytes, SHA-256 `041568f8…0db6`.
  Public domain.

## Results (counted two ways, exact agreement, zero mismatches)

Statement = chapter (81-chapter received division, declared
editorial tradition). Bands Beacon's: pair 80–100%, Lite 90–100%
each stratum.

| Stratum | n | Pair | Lite | Max class | L min/med/max | Verdict |
|---|---|---|---|---|---|---|
| Chinese (codepoint table, declared invented) | 81 | 100.00% | 100.00% | 1 | 21/64/134 | PASS/PASS |
| English Legge (a1z26) | 81 | 100.00% | 100.00% | 1 | 180/515/1,210 | PASS/PASS |

No collisions in either stratum. Total units: 5,297 Han characters
(the traditional "five thousand characters" scale, as this
recension prints it); 44,358 English letters.

Honest reading: the Chinese pass is under a rich invented table
(codepoints) at short dose — separation there measures the table
as much as the text, declared in the declaration. The English
pass at median dose 515 letters is stronger but still
occupancy-friendly. Nearest approaches: no two Chinese chapters
share T or Lite S at all (23 L values repeat); one pair of English
chapters shares T at different L; no English chapter shares Lite S.
Cross-stratum witness: the shortest chapters agree across strata
(ch. 40 shortest in both, 21 characters / 180 letters; ch. 6 and
ch. 71 next in both), as translation dose would predict.

## Cleaning log

- Chinese: 405 Wang Bi commentary lines stripped, 1 part-head
  line, 2 colon lines, 11 blank lines; appendices after ch. 81
  (colophons, Lu Deming 音義) excluded whole. Punctuation stripped;
  unit = Han character.
- English: Gutenberg header/footer, title block, PART 1/PART II
  lines stripped; 81 chapter heads identified sequentially in
  their variant forms and stripped; 231 Legge paragraph numerals
  stripped as apparatus. Unit = ASCII letter, a1z26.

## Gaps declared

Mawangdui silk manuscripts and Guodian bamboo slips (earlier
witnesses, different order/division) not built; Heshang Gong
recension not built; stroke-count table not used (no clean stroke
dataset verified at freeze). Mint waits on Talitha's gate and
David's word.

## Files

- `DECLARATION.md` — declaration before counting.
- `laotzu-chinese-chapters.tsv` — chapter, L, T, Lite, unit string.
- `laotzu-legge-chapters.tsv` — chapter, L, T, Lite, first words.
- `StewardLaoTzu.lean` — 5 spot pins by `decide` (zh ch. 1, 40;
  en ch. 6, 40, 81), Lean 4.12.0, `#print axioms` none for all
  five, verified by running.
- `lean-toolchain` — leanprover/lean4:v4.12.0.
