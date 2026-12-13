# John of the Cross — Steward Kernel (Saints series #4)

David Lewis translation only, Benedict Zimmerman's corrected
Thomas Baker editions (Ascent 1906, Dark Night 1908, Canticle
1909/1919, Living Flame with Letters, Poems and Minor Writings
1912/1919), all public domain. Peers excluded — see
DECLARATION.md, declared 2026-12-13 00:23 PST before counting.
Steward counting is an exhibition of machinery from a P vs NP
problem, not a solution claimed in hand. The saints belong to
everyone.

## Results (counted two ways, exact agreement)

Bands (Beacon's, attributed): pair 85–100%, Lite 95–100% where
n≥20; smaller strata unbanded, reported as record.

| Stratum | n | Pair distinct / uniq | Lite distinct / uniq | Max class | Band |
|---|---|---|---|---|---|
| ascent-chapters | 93 | 93 / 100.00% | 93 / 100.00% | 1 | PASS / PASS |
| ascent-poem | 8 | 8 / 100.00% | 8 / 100.00% | 1 | unbanded |
| darknight-chapters | 41 | 41 / 100.00% | 41 / 100.00% | 1 | PASS / PASS |
| darknight-poem | 8 | 8 / 100.00% | 8 / 100.00% | 1 | unbanded |
| canticle-poem | 40 | 40 / 100.00% | 40 / 100.00% | 1 | PASS / PASS |
| canticle-commentary | 41 | 41 / 100.00% | 41 / 100.00% | 1 | PASS / PASS |
| canticle-paragraphs | 416 | 415 / 99.76% | 416 / 100.00% | 2 pair | PASS / PASS |
| flame-commentary | 5 | 5 / 100.00% | 5 / 100.00% | 1 | unbanded |
| flame-poem | 4 | 4 / 100.00% | 4 / 100.00% | 1 | unbanded |
| flame-paragraphs | 196 | 196 / 100.00% | 196 / 100.00% | 1 | PASS / PASS |
| instructions | 11 | 11 / 100.00% | 11 / 100.00% | 1 | unbanded |
| letters | 18 | 18 / 100.00% | 18 / 100.00% | 1 | unbanded |
| maxims | 358 | 355 / 99.16% | 356 / 99.44% | 2 | PASS / PASS |
| poems | 27 | 27 / 100.00% | 27 / 100.00% | 1 | PASS / PASS |

Every banded cell passes. Dose is long: chapter/commentary
statements run to thousands of letters (median L 4,109 Ascent
chapters, 6,177 Canticle commentary), so ceiling uniqueness at
these n is what occupancy predicts; the informative cells are
the fine strata — Canticle paragraphs (median L 539), Flame
paragraphs (median L 636), maxims (median L 146) — and the
poem stanzas (L ~80–140), which separate completely.

## Collisions

- Maxims 126 = 287 and 216 = 347 collide on **both** pins
  because the letter sequences are identical: the Maxims are
  "selected from the writings" and the selection repeats these
  two sayings verbatim. Identity, not failure — the pin
  correctly witnesses that the same statement was printed twice.
- Maxims 45 / 64 share a pair pin (86, 1048) but separate on
  Lite. Canticle paragraphs xvii.11 / xxxviii.12 share a pair
  pin (469, 5459), separate on Lite. No Lite collision anywhere
  except the two duplicate maxims.

## Structure notes

- Canticle stanzas XIV–XV and XX–XXI are explained together as
  printed (38 commentary units for 40 stanzas); paragraph
  numbering restarts inside XIV–XV at the XV sub-explanation.
- Flame explanation of stanza I, paragraph 20 is genuinely
  long (L 6,451) — the passage Zimmerman restored from the
  manuscripts; not a segmentation merge.
- Maxims numbered 1–365 as printed; 356 numbered starts were
  mechanically recoverable, 9 numbers (15, 19, 33, 110, 111,
  155, 180, 193, 332) have OCR-garbled starts and are merged
  into the preceding maxim, logged here not repaired. With the
  Prologue and the closing Prayer of the Enamoured Soul the
  stratum n is 358.
- Poems are counted as printed in the Lewis/Zimmerman volume
  (27 items), including the verse translations of the Dark
  Night and Canticle, the Spanish songs, and pieces whose
  attribution is Zimmerman's editorial judgment; titles in the
  TSV as printed. Attribution is declared, not adjudicated.
- The Dark Night poem and Ascent Argument poem are the same
  eight stanzas in slightly different Lewis wording; both
  strata separate internally. Across printings, stanzas III,
  IV and VIII pin identically on both pins, the other five
  differ — a witness pair, kept separate.

## Limits

IA OCR is the frozen witness: OCR error, residual footnote
contamination (736 footnote lines stripped by siglum heuristic;
continuation lines may remain), and garbled headings located by
sequence are declared, not hand-repaired. Cleaning log:
1,816 running heads, 452 page numbers, 180 "Digitized by"
lines, 200 chapter-title-block lines, 28 maxim section heads,
6 Canticle speaker labels stripped. Spanish originals and a
second English stratum are named gaps for a later version;
Peers remains excluded on rights.

## Files

DECLARATION.md (freeze hashes, strata, bands, cleaning rules),
one TSV per stratum (`john-<stratum>.tsv`: id, title, L, T,
lite), StewardJohnOfTheCross.lean (5 spot pins by `decide`,
Lean 4.12.0, `#print axioms` none for all five, verified by
running), lean-toolchain.
