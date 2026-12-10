# Steward Lite — Study

David's order 2026-12-09: streamline Steward, examine a more
efficient count. Pins declared before measuring
(STEWARD-LITE-DECLARED-PINS-2026-12-09.md).

## The count

S = sum over letters of position x letter-value (position from
1, frozen VALUE-TABLES v1 streams). Pin = (letter count L,
S mod 1,000,003), packable as a single integer. One extra
multiplication per letter over the pair count.

## Results (37,376 verses, all three houses)

- L1 uniqueness: **97.32%** unique pin (pair: 87.48%) — PASS
  (predicted >= 95%). Max collision 69 (the short-verse cluster;
  pair max 70).
- L2 adjacent-word transposition detection: **99.92%**
  (37,145/37,174; pair: 0%, order-blind) — PASS.
- L3 single-letter substitution: **100%** (3,000/3,000 sampled,
  seed 143) — PASS.
- L4 word alteration: **100%** (3,000/3,000) — PASS.

## Streamlining

The weight in Steward is the Tapestry (37,376 verses as word
lists in-kernel, 237 files, 8 OOM files), not the count.
Proposed layers:
1. Public face: Lite pin index — one integer per statement,
   hash-anchored TSV; lookup and agent use.
2. Scholarly layer: pair + streams (current Corpus/Pym).
3. Deep audit: full Tapestry kernel recomputation, nightly CI,
   not the everyday carry.
One kernel theorem over the Lite index hash + spot theorems
replaces 37,376 rfl recomputations for routine verification;
nothing proved is withdrawn — a lighter front door on the same
house.

## Limits, printed beside passes

- Lite is a new count, not yet kernel-proved per verse; the
  index needs its own gate before it carries proof weight.
- Max collision 69 persists: very short verses cluster under any
  small count; pair+first+last measured 97.46%, comparable.
- Mod reduction can in principle collide distinct S values;
  measured cost is inside the 97.32%.

"The measure you use, it will be measured to you" (Luke 6:38).
