# Steward Collision Model — is there a system holding ~98.5%?

Beacon, 2026-12-09, on David's order. Declared model: verses
draw pins from an effective space S; expected distinct =
S(1-exp(-n/S)) (birthday occupancy). Fit S per house from
pair pins, then leave-one-out predict each house from the
median S of the others.

## Measured

| house | n | distinct | ratio | effective S |
|---|---|---|---|---|
| Quran | 6,236 | 5,961 | 95.59% | 68,611 |
| Tanakh | 23,213 | 21,522 | 92.72% | 151,491 |
| Greek NT | 7,927 | 7,848 | 99.00% | 395,058 |
| Peshitta OT | 31,341 | 24,698 | 78.80% | 63,067 |
| Peshitta NT | 7,957 | 7,758 | 97.50% | 156,416 |

Leave-one-out errors: Quran +2.52%, Tanakh -2.54%,
Greek NT -2.55%, Peshitta NT -1.06%, Peshitta OT +14.81%.

## Verdict

No universal 98.5% constant. Effective space varies 6x
across houses (63k-395k) with refrain density, statement
length spread, and register uniformity. The occupancy model
predicts four of five houses within ~2.5% held-out; Peshitta
OT breaks it by +14.81% because refrain classes are not
random draws — they are deliberate repetition. Sampling
margin is tiny (±0.14% at OT scale); systematic margin
(corpus definition, normalization, segmentation, edition)
is the wide one, as David flagged.

## Declared pin for the next house (before counting)

For any new kernel corpus: predicted pair distinct ratio
from median S=151,491 (Tanakh-scale) with declared band
±3% for non-refrain corpora; refrain-heavy corpora predicted
below band, direction declared in advance. A house landing
inside band supports the occupancy system; outside falsifies
the single-S form and demands a refrain term.
