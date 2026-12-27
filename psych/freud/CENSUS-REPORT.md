# Census report — Part A, Anna Freud, *The Ego and the Mechanisms of Defence* (Hogarth, 1937)

Built 2026-12-27 by Claude (build seat) for Talitha's gate. Nothing published, pushed, minted or sent. The text-bearing
files are under the rights hold (`RIGHTS-HOLD.md`). Declaration: `CENSUS-DECLARATION.md`, written before counting.

## Pin: one witness, found and fetched

Internet Archive item **`a-freud-1937-ego`**: a scan of the 1937 first English edition, the International
Psycho-Analytical Library No. 30, Hogarth Press and the Institute of Psycho-Analysis, London. The title page and
imprint are on the scan. The item is openly downloadable.
- The scan PDF is 66,273,568 bytes, SHA-256 167d7445…e61a.
- The OCR layer counted is `djvu.xml`, SHA-256 1f1f3148…a5b8.
- All five files' SHA-1s match the Archive's metadata.

The other 1937 Hogarth scan, `egomechanismsofd0000freu`, is lending-only and was not used.

**Qualification on every figure:** this counts IA's OCR of the witness, not a retyped text. OCR errors count as they
stand.

## Structure: where the pinned copy differs from the order (printed, not repaired)

The order's declaration and the pinned copy differ in six places (full list in the declaration):
1. The Chapter IV list begins with *regression*, then *repression*.
2. It names *turning against the self* and *reversal*. The order's longer names belong to later translations.
3. The order's tenth reads *sublimation, or displacement of instinctual aims*. Spot-checking found no point on which
   it differs from the printed copy, so no difference is claimed here.
4. Chapter VI is *Denial in Phantasy*.
5. Part B's heading is *Objective 'Pain'*, where revised editions read "unpleasure".
6. Chapter X is *A Form of Altruism*, and its text names *altruistic surrender*.

## COMPUTED (census script) and PROVED (Lean kernel): the same figures, never summed

The script computes each figure, and a kernel theorem states the same figure. Words exclude running heads (172 lines),
page-number lines (182 lines) and headings.

| Span | Leaves | Words | Headings (words) | Names counted (# per declaration table) |
|---|---|---|---|---|
| I | 16–23 | 1,936 | 9 | repression 4, reaction-formation 5 |
| II | 24–42 | 4,660 | 14 | repression 1, reversal 2 |
| III | 43–57 | 3,671 | 12 | repression 5, reaction-formation 1, isolation 2, undoing 1, reversal 3 |
| IV | 58–70 | 3,127 | 6 | regression 4, repression 26, reaction-formation 3, isolation 3, undoing 3, projection 8, introjection 7, turning against the self 3, reversal 4, sublimation 3 |
| V | 71–83 | 3,227 | 17 | repression 3 |
| VI | 86–101 | 4,024 | 5 | regression 2, repression 1, reversal 3 |
| VII | 102–112 | 2,900 | 7 | repression 2, reaction-formation 2, reversal 2, sublimation 1, denial in phantasy 3, denial in word and act 2 |
| VIII | 113–126 | 3,670 | 6 | repression 2, reaction-formation 1, isolation 1, reversal 1, sublimation 2, restriction of the ego 2 |
| IX | 130–144 | 3,652 | 6 | repression 2, projection 8, introjection 3, reversal 4, identification with the aggressor 6 |
| X | 145–159 | 3,912 | 6 | repression 7, reaction-formation 1, projection 13, reversal 1, identification with the aggressor 1, altruism 3, altruistic surrender 6 |
| XI | 162–178 | 4,218 | 9 | repression 1, reaction-formation 1 |
| XII | 179–202 | 6,044 | 6 | regression 3, repression 12, reaction-formation 1, turning against the self 1 |
| Conclusion | 203–206 | 810 | 1 | repression 2, reaction-formation 2, reversal 2, sublimation 1, altruistic surrender 1 |
| **Book body (I–XII + Conclusion)** | | **45,851** | | regression 9, repression 68, reaction-formation 17, isolation 6, undoing 4, projection 29, introjection 10, turning against the self 4, reversal 22, sublimation 7, denial in phantasy 3, denial in word and act 2, restriction of the ego 2, identification with the aggressor 7, altruism 3, altruistic surrender 7 |
| Index (apart) | 208–209 | 401 | 1 | counted apart; not in the book total |

Each chapter heading carries its own chapter's name: Chapter VI's heading has "denial in phantasy", and so on
(`heading_*` theorems). Measured, not adjusted:
- **"Denial in phantasy" occurs 0 times in the body of Chapter VI and 3 times in Chapter VII.** In Chapter VI the
  name stands in the heading only.
- **"Altruism" occurs 3 times in Chapter X; "altruistic surrender" occurs 6 times there and once in the Conclusion.**
- A count is of the name as a word run, whatever its sense. "Reversal" and "isolation" can occur in ordinary use.

**Lean: 271 theorems, all axiom-free.**
- 241 chunk censuses (200 words each, with a 4-word lookahead so a name crossing the cut is counted once).
- 14 span censuses, composed from the chunk theorems by rewriting rather than recomputed.
- 14 heading censuses.
- The book census and the 13-span structure.

The audit covers every theorem: 271 listed, 271 printed, 271 depending on no axioms. `sorry` 0; `native_decide` 0.

## Token map: PINNED DATA under the rights hold

`freud-token-map.tsv`:
- **46,252 entries**: 45,851 in the book body and 401 in the Index.
- **5,222 distinct words** (`census/vocab.tsv`).
- Each entry gives the span, position, scan leaf, OCR line, the OCR token as given, the counted word and its code.
- It is carried by the chunk theorems: every word of the map is a code in a proved chunk.
