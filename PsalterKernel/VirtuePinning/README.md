# PsalterKernel/VirtuePinning

The virtue lexicon of the Psalter, pinned and counted at a
declared grain, on the corpus this repo already counts.

## What lives here
- `DECLARATION.md` — corpus, grain, lexicon rules and fences,
  fixed before any further pass is counted.
- `pinning.py` — the counter. Stdlib only; reads the corpus
  .tsv and prints the table.
- `RESULTS.md` — pass 1: the counts, the distribution's shape,
  and the grain findings (F1–F4) with corrected figures beside
  the naive ones.

## How to verify
Run `python3 pinning.py <path-to-27-Ps.tsv>` from anywhere.
Every figure must match RESULTS.md exactly; ḥesed was also
verified by a second, independent count over the .txt form
(128 = 128).

## What it does not do
It does not define virtue, and it does not hold the map. It
counts occurrences of the virtue vocabulary in the counted
Psalter, at a grain whose limits are printed on the results.
The method papers live in `../../VirtueStudies/`.
