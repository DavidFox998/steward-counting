# Abun d-bashmayo Music — Syriac Lord's Prayer, pitch transcription — 2026-12-15

## Source and licence (declared first)
Wikimedia Commons, "Aboun Dbashmayo - the Lord's Prayer in Syriac"
(ܐܒܘܢ ܕܒܫܡܝܐ), Gareth Hughes singing the traditional Beth Gazo melody,
**CC BY-SA 3.0** (attribution + share-alike; this derivative transcription
carries the same licence). File 925,566 bytes, 87.33 s,
sha256 `b8c631448b305e7bc4db1e02d19324a20eea9a6cdf7e96f05f9110b946b69924`.
No public-domain Beth Gazo notation was found; Beth Gazo notation books and
modern arrangements are copyrighted and were not used. No invented melody —
every pitch below is measured from this recording.

## Method (Measured, uncertainty printed)
Autocorrelation pitch track: 16 kHz mono, 2048-sample window, 256-sample
hop; voiced frames RMS > 0.02 and clarity > 0.55 (4,229 / 5,451 frames);
median filter; stable segments >= 0.12 s (152 raw segments — glides and
vibrato over-segment); collapsed to the six observed pitch-degree clusters
**B C D Eb F G** (MIDI 47 48 50 51 53 55; singer ~+30 cents), adjacent
same-degree merged, opening fragments before 3.5 s excluded.
Result: **105 notes**. Segmentation is the main uncertainty: a different
minimum duration or degree rule moves the count by a few notes. This is one
performance measured, not a notation edition.

## Kernel-proved counts of the declared sequence (Lean, no axiom/sorry)
- 105 notes: C 32, Eb 31, D 15, F 14, B 9, G 4 — six degrees, range B–G
  (8 semitones), opens and closes on C.
- Degree spacing B-C-D-Eb-F-G: minor/Nahawand-like collection with B natural
  as lower neighbour; no A or Bb degree observed.
- 104 intervals: -2 x27, -1 x21, +3 x18, +2 x14, +1 x10, -3 x9, +5 x2,
  0 x1, +4 x1, -4 x1. Almost no unison — the opposite of Gregorian
  recitation (78/103 unison). Melodic hymn, not reciting tone.
- Recurring figure Eb-F-G-F at phrase peaks (14.3 s, 33.8 s, 53.4 s,
  74.3 s); phrases by >0.55 s gaps: 16 groups.

## Pattern index (script-measured, labeled Measured)
Same grain as prior work: interval sequences, rhythm excluded.
- vs Gregorian Pater noster (104 notes): longest common interval run **2**
  (3 on nonzero-only intervals). Different musical kind, confirmed.
- vs 150 Genevan tunes: identity **none**; longest common contiguous
  interval substring **10 intervals with Psalm 2**
  ([-2,-1,-2,3,-1,-2,0,3,-1,-2]), next tier 7 (Psalms 20, 26, 79, 88, 92,
  102, 107, 148). Above the motif threshold of 8.
- Null check: 100 shuffles of the Abun interval multiset (seed 1419),
  max-over-150-tunes LCC mean 5.93, p95 8, max 8, none >= 10.
  So the Psalm 2 run exceeds this shuffle null — printed with its limits:
  one measured transcription, segmentation uncertainty, and interval
  vocabulary shared by minor-mode melodies. Suggestive, not probative;
  no historical claim.

## Reading
Syriac Abun is a real melody in a minor collection, phrase-structured with
a repeating peak figure, where Gregorian Pater is two-pitch recitation.
Music is present in the Aramaic tradition as hymn, not as reciting tone.
