# Psalm 23 witness re-examination (P6)

Date: 2026-12-13. Order: David. Status: P6 FAIL explained; no data
silently changed.

## Verdict

**Canonical witness for the Psalter Kernel: the KLCCL reading**, which
is already the declared `psalm23` in `StewardPsalterKernel.lean`
(commit 3f837533) and in the contrafactum census (e064f117). The eye
transcription is **not a transcription error**: it faithfully reads a
different printed witness — the genevanpsalter.com guitar sheet
(GenPs023_Guitar_BoP84.pdf, SHA-256
9172923ff8ea2aedd0e4033675cea79e7ed5b13a2558204f63608b6027ac6a45),
headed "Genevan Psalter, 1543; harm. Claude Goudimel, 1564;
vers. William Helder, 1980", meter 11 11. 11 11. 11 11., Hypodorian,
with guitar chords. That sheet carries a re-metered arrangement
variant; the early psalms test used it as its Psalm 23 witness.
Retain it as a named variant witness; do not merge it into the
canonical tune, and do not cite early-test Psalm 23 numbers as
canonical-tune numbers.

## The two readings, exactly

Eye / guitar-sheet witness: 66 notes, 6 phrases of 11 notes,
102 quarter-note ticks. MIDI notes by phrase:

1. 66 67 67 62 62 64 66 67 66 64 64
2. 71 69 67 66 62 64 66 67 66 64 64
3. 71 74 74 66 69 71 69 67 66 64 59
4. 66 66 64 62 62 64 62 64 66 67 66
5. 71 69 67 66 62 64 66 67 66 64 59
6. 71 69 67 66 64 62 66 69 67 66 64

KLCCL witness (klccl.org/en/psalter/023.html, CC0 edited score;
extract row SHA in genevan-tunes-encoded.tsv): 69 notes,
5 phrases (13/11/22/12/11 by long-note phrase endings),
key signature one flat. MIDI notes:

67 67 67 62 62 62 62 65 67 69 67 65 67 |
70 69 67 65 62 65 67 69 67 65 67 |
74 74 74 67 72 72 70 69 67 65 62 67 67 65 67 65 67 65 67 69 70 69 |
70 69 67 65 62 65 65 65 67 65 64 62 |
74 72 70 69 65 67 70 72 70 69 67

## Where they differ

- Opening: eye 66 67 67 62 (F#–G–G–D) vs KLCCL 67 67 67 62
  (G–G–G–D). The first interval differs (+1 vs 0); this alone
  decides P6 FAIL under sequence identity.
- Phrase structure: 6×11 (eye, matching the sheet's printed
  11 11. 11 11. 11 11. meter) vs 5 phrases (KLCCL). Note counts
  66 vs 69; total duration 102 vs 111 quarter ticks.
- Mode/accidentals: eye is in D major / B minor colouring
  (F# 66, C# implied by key signature two sharps on the sheet);
  KLCCL one flat (Bb 70, F 65). Not a transposition of each
  other: interval sequences differ throughout, not only at the
  opening.
- Shared skeleton: both open with the drop to 62, both peak at
  74, both are recognisably the same tune family — variant, not
  a different tune, and not a copyist slip in our transcription.
  Re-reading the sheet image confirms the eye notes as printed.

## Why KLCCL is canonical here

1. It matches the genevanpsalter.com complete-book soprano by
   eye check (ENCODE-109-RESULTS P6 note) — two independent
   witnesses agree against the guitar sheet.
2. It is the witness already declared in the kernel and census;
   changing it would silently move proved counts (20 classes,
   44/150, 106 unique). Psalm 23 is in no collision class under
   KLCCL; under the eye variant it would also stand alone
   (66 notes, distinct interval sequence), so the census verdict
   is robust to the choice, but the declared data must stay one
   named witness.
3. Licence: KLCCL edited scores CC0; guitar sheet is a modern
   arrangement (Helder versification 1980) — the canonical
   corpus should not rest on it.
4. The frozen-41 Goudimel tenor corpus (goudimel.json SHA-256
   3706574825920839061b93f7be8db275d1a84061d93e38adc1ee5be0cef7f170)
   does not contain Psalm 23 as a tenor witness, so it cannot
   arbitrate; KLCCL vs complete-book agreement is the evidence.

## Consequences, printed

- Early psalms-test Psalm 23 numbers (eye witness) remain valid
  as measurements of that variant, labelled as such; they are
  not canonical-tune measurements.
- Kernel/census caveat can now read: witness examined, variant
  identified as Helder guitar-sheet arrangement, canonical
  KLCCL reading retained, no data changed.
- Mint gate: P6 no longer blocks on an unexplained discrepancy;
  remaining licence note is the frozen-41 transcription
  (CC BY-NC-SA) at Talitha's gate, unchanged.
