# Contrafactum Census — complete partition, proved in Lean

David order 2026-12-13. Base: `StewardPsalterKernel.lean` (commit
`3f837533`), all 150 Genevan tunes declared. New file:
`ContrafactumCensus.lean`. Builds clean, Lean v4.12.0, no axiom, no
sorry, no trivial (grep verified; the words occur only in the header
comment). Every theorem is `by decide` — the kernel computes.

## Declaration

Grain: exact interval sequence (successive midi pitch differences);
rhythm excluded from the primary partition, reported per class.
Identity: sequence equality decides; pin equality only nominates.
Prover limit: identical interval sequence + anchor ⇒ identical pitch
sequence; identical pin alone does NOT prove identity/transposition.
Prediction on record: 20 collision classes, 44/150 members, 106 unique.
**Measured = predicted, exactly.**

Witness caveat (P6): Psalm 23 eye-transcription variant differs from
the KLCCL witness; re-examine before mint. Census is over declared data.

## Theorems

- `census_class_count` — 20 classes.
- `census_member_count` — 44 members.
- `census_unique_count` — 106 unique.
- `census_classes_interval_identical` — every class internally
  interval-identical.
- `census_rhythm_status` — rhythm identical across 17 classes;
  rhythm separates a member in 3 classes ([24,62,95,111], [98,118],
  [117,127]).
- `census_offsets` — first-pitch semitone offsets per member.
- `census_completeness` — distinct interval sequences in the whole
  psalter number exactly 126 = 106 unique + 20 representatives. With
  classes internally identical and members distinct, the image size
  can be at most 126; equality forces no further identification —
  no pair outside the declared classes collides.
- `census_members_distinct` — 44 distinct psalm numbers.

## The 20 classes

| Class | Offsets | Rhythm |
|---|---|---|
| 5, 64 | 0, 0 | same |
| 14, 53 | 0, 0 | same |
| 17, 63, 70 | 0, 0, 0 | same |
| 18, 144 | 0, 0 | same |
| 24, 62, 95, 111 | 0, 0, 0, 0 | separates |
| 28, 109 | 0, 0 | same |
| 30, 76 | 0, 0 | same |
| 31, 71 | 0, 0 | same |
| 33, 67 | 0, 0 | same |
| 36, 68 | 0, 0 | same |
| 46, 82 | 0, 0 | same |
| 51, 69 | 0, 0 | same |
| 60, 108 | 0, −5 | same |
| 65, 72 | 0, 0 | same |
| 74, 116 | 0, −1 | same |
| 77, 86 | 0, 0 | same |
| 78, 90 | 0, 0 | same |
| 98, 118 | 0, 0 | separates |
| 100, 131, 142 | 0, 0, 0 | same |
| 117, 127 | 0, −14 | separates |

Offsets are first-pitch difference from class head; 60 = 108 + 5
semitones, 117 = 127 + 14. All other members share the head's anchor.

Completeness is the point: this is all of them, and the kernel proves
there are no more — over the declared data, with the Psalm 23 witness
caveat printed above.
