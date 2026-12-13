# Steward-music first test — Ode to Joy

Declaration 2026-12-13 01:13 PST before counting (DECLARATION.md). Counted two ways,
exact agreement. Audio synthesized from decoded absolute values,
f = 440*2^((n-69)/12); WAVs delivered separately (binary cannot ride the
GitHub connector): ode-to-joy-steward.wav, ode-to-joy-steward-transposed.wav.

## Pins, original (G major)
| statement | absolute | interval | rhythm |
|---|---|---|---|
| phrase1 | L=15 pair=(15,1057) Lite=(15,8384) | L=15 pair=(15,-2) Lite=(15,999979) | L=15 pair=(15,32) Lite=(15,269) |
| phrase2 | L=15 pair=(15,1051) Lite=(15,8300) | L=15 pair=(15,-4) Lite=(15,999953) | L=15 pair=(15,32) Lite=(15,269) |
| phrase3 | L=17 pair=(17,1176) Lite=(17,10521) | L=17 pair=(17,-7) Lite=(17,999874) | L=17 pair=(17,32) Lite=(17,304) |
| phrase4 | L=15 pair=(15,1051) Lite=(15,8300) | L=15 pair=(15,-4) Lite=(15,999953) | L=15 pair=(15,32) Lite=(15,269) |
| theme | L=62 pair=(62,4335) Lite=(62,135947) | L=62 pair=(62,-4) Lite=(62,999818) | L=62 pair=(62,128) Lite=(62,4055) |

Transposed (+5 semitones, C major): absolute pins all differ; interval and
rhythm pins identical, every phrase and the theme.

## Predictions
- P1 absolute pins differ under transposition: PASS
- P2 interval pins identical under transposition: PASS
- P3 rhythm pins identical under transposition: PASS
- P4 phrases distinct except phrase2 = phrase4 identity: PASS
- P5 audio frequencies match formula (FFT): PASS

Phrase 2 and phrase 4 collide under every table — they are the same notes;
identity, not confusion. Phrase 1 separates from them on its final bar.

## Audio verification (FFT peak vs formula, Hz)
| note | formula | measured |
|---|---|---|
| note 1 B4 (MIDI 71) | 493.88 | 493.92 |
| note 4 D5 (MIDI 74) | 587.33 | 587.45 |
| note 8 A4 (MIDI 69) | 440.00 | 440.08 |
| note 15 A4 (MIDI 69) | 440.00 | 440.08 |
| note 31 A4 (MIDI 69) | 440.00 | 440.08 |
| note 62 G4 (MIDI 67) | 392.00 | 391.97 |
| transposed note 1 E5 (MIDI 76) | 659.26 | 659.12 |

A4 notes measure at ~440 Hz as declared. The math creates the note:
absolute values decoded through f = 440*2^((n-69)/12) sing the theme;
interval values alone cannot (shape without anchor — transposition
invariance is exactly that loss, measured).

## Limits, printed
One tune, 4 phrases; no rests in corpus (rest rule untested); interval
first-note 0 is a declared convention; G-major hymn printing pinned, not
the D-major symphony original; durations standard hymn rhythm. Next test:
a corpus of tunes, collision rate across distinct melodies.
