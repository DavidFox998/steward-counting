# Psalms multidimensional steward test — results

Declaration: `DECLARATION.md`, 2026-12-13 01:25 PST, before counting.
David's design: Genevan Psalter, text + tune + meter, joint pin,
contrafactum. Steward counting is an exhibition of machinery from a
P vs NP problem, not a solution claimed; scripture belongs to everyone.

## Structure correction (gate)

Psalm 23's Genevan tune is used once in the Psalter (126 melodies,
150 psalms; 15 tunes twice, 4 three times, 1 four times). No second
Genevan Psalm 23 setting exists to count, and none was fabricated.
Test as declared: Psalm 23 stanzas 1-2 (same tune, different text)
+ Psalms 36/68 contrafactum pair (same tune, different texts,
tenor lines token-identical in frozen transcription) + 98/118
variant check + transposition control.

## Measured (counted two ways, exact agreement)

Lite pins (L, S mod 1,000,003); pair pins in
`psalms-music-counts.tsv`.

| item | text | interval | rhythm | absolute |
|---|---|---|---|---|
| A Ps23 st.1 | (49, 64880) | (66, 999873) | (66, 3446) | (66, 145637) |
| B Ps23 st.2 | (44, 55259) | (66, 999873) | (66, 3446) | (66, 145637) |
| C Ps36 st.1 | (73, 121162) | (92, 999516) | (92, 13218) | (92, 251857) |
| D Ps68 st.1 | (58, 81315) | (92, 999516) | (92, 13218) | (92, 251857) |
| E Ps98 tune | — | (68, 999898) | (68, 8284) | (68, 144525) |
| E Ps118 tune | — | (68, 999898) | (68, 7318) | (68, 144525) |
| F Ps23 +5 st | — | (66, 999873) | (66, 3446) | (66, 156692) |

Joint Lite pins (text, interval, rhythm) separate A, B, C, D
pairwise. Reading: text pin alone calls A/B and C/D different;
interval pin alone calls them the same tune; joint pin says exactly
what contrafactum is — shared tune, different text, no joint
collision.

## Predictions vs measured

- P1 text separates A/B/C/D: **PASS**
- P2 interval identifies shared tune (A=B, C=D, groups differ): **PASS**
- P3 rhythm tracks meter within source (A=B, C=D): **PASS**
  (cross-source rhythm comparison not evidence; tick scales differ,
  declared)
- P4 joint separates all four: **PASS**
- P5 98/118 interval pins differ: **FAIL, printed as failure.**
  The 3-token difference in the frozen transcription is rhythmic
  only (dotted values); interval and absolute pins are identical,
  rhythm pins differ (8284 vs 7318). The pin set detects the
  variant in the rhythm dimension and identifies the melody shape —
  the prediction named the wrong dimension.
- P6 transposition control: **PASS** (interval/rhythm identical,
  absolute differs)
- P7 audio FFT within 1 Hz: **PASS** after parabolic interpolation
  (first FFT pass at 16k segment failed the 1 Hz band on bin
  resolution 2.69 Hz; measurement refined, band unchanged):
  F#4 370.02 vs 369.99 Hz, B4 493.89 vs 493.88, G4 392.93 vs
  392.00, E4 329.65 vs 329.63.

## Audio

`psalm23-genevan-steward.wav` (delivered to David; binary cannot
ride the GitHub connector): 4,223,060 bytes, SHA-256
5e2bb74306cb73564342daf997446508af63223da1542f9b50443b16b139556f,
sine + harmonics, 44.1 kHz, quarter = 0.45 s, synthesized from
absolute values via f = 440*2^((n-69)/12).

## Lean

`StewardPsalmsMusic.lean`: interval transposition invariance,
36/68 contrafactum interval identity, Psalm 23 stanza text
separation, two Lite spots — all by `decide`, Lean 4.12.0,
`#print axioms` none for all five, verified by running.

## Freeze, licence, gaps

- Tunes 36/68/98/118: Chorale-Corpus Goudimel_C `goudimel.json`
  tenor cantus firmus, SHA-256 37065748…f170. Melodies PD;
  transcription dataset CC BY-NC-SA 4.0 — licence note for
  Talitha's gate before any mint. Only 41/150 psalms transcribed
  there; **150-scale is not cleanly available tonight** —
  genevanpsalter.com has PD sheet music/recordings for all 150
  (English lyrics copyrighted, not counted) but not note data.
  Scaling needs encoding the remaining tunes.
- Psalm 23 tune eye-transcribed from PD sheet music
  (SHA-256 9172923f…a45); witness limit declared.
- Texts French Marot/Beza PD, first stanza(s) only; full-psalm
  text strata and line-level joint pins are next builds.
- Rests excluded from note units (36/68: 11 each; 98/118: 7 each).
