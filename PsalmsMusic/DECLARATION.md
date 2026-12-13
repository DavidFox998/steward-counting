# Psalms multidimensional steward test — declaration

Declared 2026-12-13 01:25 PST, before counting. David's design, fired
2026-12-13 ("actually have them. Let's fire the test").

## Structure found at freeze (gate, printed before counting)

The assumed structure does not exist, and is not fabricated:

- The Genevan Psalter has 126 melodies for 150 psalms + 3 songs.
  15 tunes are used twice, 4 three times, 1 four times
  (genevanpsalter.com introduction, Michael E. Owens).
- **Psalm 23's tune (Genevan 23, "Mon Dieu me paist", 1543) is used
  once.** There is no second Genevan setting of Psalm 23 and no other
  psalm reuses its tune. The Psalm-23-in-two-settings test as first
  proposed cannot be run inside this corpus.
- Adjusted test, declared here before counting: Psalm 23 as anchor
  (stanzas 1 and 2, same tune, different text), plus the clean
  contrafactum pair the corpus actually contains machine-readably:
  **Psalms 36 and 68 share one tune** (Greiter Strasbourg melody;
  Beza's Psalm 68, the "Psaume des Batailles", reuses Marot's
  Psalm 36 tune). In the frozen transcription their tenor
  cantus-firmus lines are token-identical.
- Near-variant check: Psalms 98 and 118 (same tune family, also
  Psalm 66) differ in 3 of 75 tenor tokens in the frozen
  transcription — declared as a variant-detection item, not assumed
  identical.

## Freeze

- Tunes 36/68/98/118: Chorale-Corpus `Goudimel_C` repository,
  `goudimel.json` (tenor = cantus firmus in Goudimel 1564
  harmonization; harmonization itself not counted), fetched
  2026-12-13 via GitHub, blob SHA 5ec0a983, file SHA-256
  3706574825920839061b93f7be8db275d1a84061d93e38adc1ee5be0cef7f170.
  Melodies are public domain (1539-1562); the transcription dataset
  is CC BY-NC-SA 4.0 — pins and counts here are measurements of PD
  melodies; dataset licence noted for Talitha's gate before any mint.
  Only 41 of 150 psalms have full tinyNotation transcriptions in this
  dataset; the other 109 are metadata only. **150-scale feasibility:
  not cleanly available tonight from this source.** genevanpsalter.com
  holds PD sheet music + recordings for all 150 (music PD, English
  lyrics copyrighted as noted), but as PDFs/MP3s, not note data.
  Scaling to 150 needs transcription/encoding of the remaining tunes
  or a fuller dataset — declared gap, not substituted.
- Psalm 23 tune: melody line transcribed by eye from
  genevanpsalter.com `GenPs023_Guitar_BoP84.pdf` (music PD per site;
  Goudimel 1564 harmonization and Helder 1980 English text excluded),
  PDF SHA-256
  9172923ff8ea2aedd0e4033675cea79e7ed5b13a2558204f63608b6027ac6a45,
  frozen note list SHA-256
  3c855ae69736e5ea1138b5c551d70ffd436f2c3eef27c4154e7805b8c08696ef.
  Eye-transcription is a declared witness limit.
- Texts: French Marot/Beza (public domain), first stanza(s) as
  printed in PD sources (RIMe Marot edition for Psalm 23; CPDL
  Sweelinck Psalm 36 text; LiederNet/Oratoire Psalm 68 text).
  English metrical texts on genevanpsalter.com are copyrighted
  (Helder 1980 etc.) and are NOT counted.

## Statement, units, tables

- Statement = stanza (verse as printed, one strophe sung to the tune
  once). Line-level pins reported as secondary stratum for Psalm 23.
- Text table: units = words; word value = sum of a1z26 letter values,
  accents folded to base letter, œ = oe, apostrophes split words,
  punctuation stripped. French stratum only.
- Interval table: units = notes; value = signed semitones from
  previous note, first note 0. Transposition-invariant.
- Rhythm table: units = notes; value = duration ticks. Psalm 23
  source: quarter=1, half=2, dotted half=3, whole=4. Goudimel
  tinyNotation source: suffix 1 = 8, suffix 2 = 4, no suffix = 2,
  dot x1.5 (integer scale). Tick scales differ by source; rhythm
  pins are compared within source, and the scale difference is
  printed wherever cross-source comparison is made. Rests excluded
  from note units, counted and reported.
- Absolute table (for audio + control): value = MIDI number,
  A4 = 69 = 440 Hz.
- Pins: pair (L, T), Lite (L, S mod 1,000,003), S positional.
  Joint pin = (text Lite, interval Lite, rhythm Lite); pair joint
  also tabulated.

## Test items

A. Psalm 23 stanza 1 text + Genevan 23 tune.
B. Psalm 23 stanza 2 text + same tune.
C. Psalm 36 stanza 1 text (12 lines) + tune 36 tenor.
D. Psalm 68 stanza 1 text (12 lines) + tune 68 tenor.
E. Psalm 98 tune tenor vs Psalm 118 tune tenor (variant check,
   tune only, no text counted).
F. Psalm 23 tune transposed +5 semitones (control).

## Predictions, declared before counting

P1. Text pins separate A, B, C, D pairwise (all distinct).
P2. Interval pins identify shared tune across different texts:
    A = B interval pin; C = D interval pin; {A,B} != {C,D}.
P3. Rhythm pins track meter: A = B; C = D; {A,B} != {C,D}
    (within-source comparisons; cross-source rhythm inequality is
    not evidence, tick scales differ).
P4. Joint pin separates A, B, C, D pairwise: joint collision only
    where text + tune + rhythm all shared, and no two items here
    share all three.
P5. Variant check E: interval pins of 98 and 118 differ (3-token
    transcription difference is real in the frozen data), i.e. the
    pin detects the variant rather than identifying the tunes.
P6. Control F: interval and rhythm pins identical to A under
    transposition; absolute pin differs.
P7. Audio: Psalm 23 tune synthesized from absolute values,
    FFT-measured frequencies match 440*2^((n-69)/12) within 1 Hz
    at spot notes.
