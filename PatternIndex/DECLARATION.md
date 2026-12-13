# Steward Pattern Index v1 — declaration

Declared 2026-12-13 01:31 PST, before running any query. David's
design (canonicalizer / pin store / matcher / Lean prover), supplied
2026-12-13 with a code draft; reconciliations with house pins are
declared below, not silent.

## What a pattern is

A pattern is a statement modulo a declared transformation group. Each
canonicalizer gets one table, one pin. No canonicalizer, no pattern
claim. The index answers: given one statement, find everything it
matches exactly, near-matches, and shares a dimension with — by
lookup, not by comparing everything to everything.

## Data (frozen, not invented)

- **Frozen 41**: Genevan psalms with tenor cantus-firmus
  transcriptions in Chorale-Corpus `Goudimel_C` `goudimel.json`,
  SHA-256
  `3706574825920839061b93f7be8db275d1a84061d93e38adc1ee5be0cef7f170`
  (verified against the psalms-music freeze before loading).
  Psalm numbers: 1, 3, 21, 25, 29, 32, 35, 36, 42, 43, 47, 49, 52,
  54, 56, 60, 66, 68, 73, 75, 79, 81, 84, 89, 97, 98, 99, 101, 105,
  108, 118, 119, 122, 123, 124, 127, 133, 135, 138, 140, 150.
  Melodies public domain (1539–1562); transcription dataset
  CC BY-NC-SA 4.0 — licence note for Talitha's gate before mint.
  Statement = tune sung once (tenor line). **No psalm texts are in
  this freeze** (titles/incipits only, kept as provenance, not pinned
  as a text dimension — an incipit is not the psalm's text).
  Text-dimension collision rates over the 41 are therefore a
  declared gap, not a number.
- **Declared examples** (loaded beside the 41, labelled as examples,
  never counted in the 41 collision rates): Ode to Joy theme +
  transposed copy (Music/note-list.tsv); Psalms 23 st.1/st.2,
  36, 68, 98, 118, 23-transposed (PsalmsMusic/note-text-lists.tsv,
  French texts where the psalms build froze them).
- **Hymn partials** (near-matcher test): cuneiform partial stratum
  (38 counted partial divisions, legible sign values + legibility)
  against the clean pool divisions (37 counted) from the pool count
  TSVs. Wedge-count table, as declared there.

## Tables and pins (house reconciliation of David's draft)

- Pins are house pins: **pair (L, T)** and **Lite (L, S mod
  1,000,003)**, S positional. David's draft `_pin` returned
  (L, T, S) unreduced; the store keeps (L, T, S mod 1,000,003) so
  every pin here is comparable with every pin already in the repo.
- **Text table: house a1z26**, word value = sum of letter values,
  accents folded, apostrophes split — as in the psalms build. The
  draft's sha256 word-hash table is **not adopted**: it would break
  continuity with every text pin already published, and a hash value
  witnesses nothing about the word. Declared here so the change is
  in the record.
- **Interval table**: signed semitones from previous note, first
  note 0 (length preserved; transposition-invariant).
- **Rhythm table**: duration ticks as frozen (Goudimel tinyNotation
  scale: suffix 1 = 8, 2 = 4, none = 2, dot ×1.5; rests excluded
  from note units, counted). Augmentation-modulo rhythm
  canonicalizer is named future work, not claimed in v1.
- **Absolute table**: MIDI number, A4 = 69.
- **Joint pin** = tuple of dimension Lite pins (text where present,
  interval, rhythm). A hash of the tuple is used only as an index
  key, declared as such; the joint pin itself is the tuple.

## Matcher levels, declared separately

1. **Exact**: same pin, same table. Identity under that
   canonicalizer, not similarity.
2. **Cross-dimension**: same on one pin, different on another.
   Contrafactum lives here.
3. **Near**: unit-sequence Levenshtein distance (substitution /
   insertion / deletion, unit = table value) with **normalized
   distance d / max(len_a, len_b) ≤ 0.10**, declared before
   counting. Tested on: 98/118 (interval and rhythm sequences);
   each hymn partial's legible-value sequence against its nearest
   clean pool division. Near-match is a declared band, not
   "looks similar to me."

## Predictions, declared before counting

- Q1. Query Psalm 36 in the frozen 41 → returns Psalm 68 on
  interval and rhythm (and absolute), nothing on joint-with-text
  (no text dimension in the 41; joint here = interval+rhythm, so
  36/68 DO collide on tune-joint — that collision is the
  contrafactum signature, predicted, not a failure).
- Q2. Query Psalm 98 → returns Psalm 118 on interval, separates
  on rhythm.
- Q3. Query Psalm 23 (declared example, not in the 41) against the
  frozen 41 → returns nothing on interval. Absence in the index,
  subset declared: this proves tune-used-once within the 41, not
  within the 150.
- Q4. Collision rates over the 41 (subset, printed as subset):
  interval collisions exist (at least 36/68 and 98/118, and 66 if
  its tune matches 98/118 as the psalms declaration noted);
  rhythm collisions at least as many as interval; absolute
  collisions a subset of interval collisions. No numeric band is
  claimed for the rates themselves — they are the measurement.
- Q5. Near: 98/118 rhythm sequences are near (normalized distance
  ≤ 0.10) while not exact; interval distance 0.
- Q6. Near: hymn partials — at least some partials have a near
  clean division within band (refrain kin), and the median
  nearest-clean normalized distance is reported either way. No
  pass band claimed beyond existence; the distribution is the
  measurement.
- Q7. Ode to Joy transposed: exact on interval + rhythm, separates
  on absolute (regression check of the store against the music
  build's P1/P2/P3).

## Lean prover scope, with its honest limit

Proved: transposition ⇒ identical interval sequence and pin;
identical interval sequence + one anchor note ⇒ transposition
relationship (sequence level); partial consistency defined (partial
agrees with clean on all legible positions) with a spot proof.
**Limit printed**: interval *pin* equality alone does not imply
transposition — pins can collide. The theorem is at sequence level;
the pin is the index key, not the proof.

## Verification

Collision rates and query results recounted by an independent second
implementation (brute-force pairwise) and required to agree exactly
with the index lookups.
