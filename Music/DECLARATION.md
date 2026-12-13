# Steward-music first test — declaration

Declared 2026-12-13 01:13 PST, before counting. David's order 2026-12-13: sheet music,
pattern recognition, "see if our math actually creates the note", A ~ 440 Hz.

## Corpus and freeze
Ode to Joy main theme (Beethoven, Symphony No. 9 finale, 1824, public
domain), 16 bars, 62 notes, in G major as printed in Mutopia Project
edition 528 (Peter Chubb, 2009, public-domain dedication), soprano line
bars 1-16, read bar-by-bar 2026-12-13. Durations are the standard hymn
rhythm, consistent with the source's note counts per bar (3-note bars =
dotted quarter + eighth + half; 5-note bars = quarter, eighth, eighth,
quarter, quarter; bar 12 = quarter, quarter, half). Encoded note list
frozen as note-list.tsv, SHA-256 44615cf3b84b7c23c576301f4ab1696e57110e984455a5a404d6275efe88e10e. The symphony original is in
D major; this stratum pins the G-major hymn printing as printed.

## Units, statements, tables
- Unit = note. The theme has no rests; rest handling is therefore
  untested here and declared as a gap (proposed rule for later corpora:
  rest = unit with absolute value 0, interval undefined across a rest).
- Statement = phrase (4 bars, the composition's own phrasing): 4 phrases,
  plus the whole theme as a fifth statement.
- Absolute table: value = MIDI number (A4 = 69, f = 440*2^((n-69)/12) Hz).
- Interval table: value = signed semitones from previous note within the
  statement; first note value 0 (declared handling).
- Rhythm table: value = duration in eighth-note ticks (eighth 1, quarter
  2, dotted quarter 3, half 4).
- Pins: pair (L, T) with T = sum of values; Lite (L, S mod 1000003) with
  S = sum of position*value, positions from 1. Interval T/S may be
  negative; Lite residue taken mod 1000003 in 0..1000002.

## Transposition test
Transposed copy = every note +5 semitones (G major -> C major), durations
unchanged, declared before counting.

## Predictions (phrase structure examined before counting)
Phrase 2 and phrase 4 are note-for-note identical in the source; phrase 1
differs from them only in its final bar. Predictions adjusted accordingly
BEFORE counting:
- P1: transposed absolute pins differ from original in every phrase
  (pair and Lite).
- P2: interval pins identical under transposition in every phrase
  (pair and Lite) — melody shape identity.
- P3: rhythm pins identical under transposition in every phrase.
- P4: phrases pairwise distinct under absolute and interval tables EXCEPT
  phrases 2 and 4, which collide identically under every table (identity,
  not confusion). Phrase 1 separates from 2/4; phrase 3 separates from all.
- P5 (audio): synthesized notes from decoded absolute values measure at
  f = 440*2^((n-69)/12) within FFT resolution; A4 notes measure ~440 Hz.

Counted two ways, exact agreement required. Lean: interval-pin invariance
under transposition proved by decide per phrase; absolute spots by decide;
no sorry, no axioms.
