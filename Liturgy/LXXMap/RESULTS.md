# LXX Numbering Map — Results (2026-12-13)

Declaration in Lean header, fixed before counting. Builds clean
Lean v4.12.0, no axiom, no sorry (`#print axioms` verified).
`map.py` in this folder regenerates the piece list and every count;
`lxxmap.json` is the machine-readable map.

## Declared mapping

| MT (Hebrew) | LXX (Greek) | relation |
|---|---|---|
| 1–8 | 1–8 | identical |
| 9 + 10 | 9 | **merge** |
| 11–113 | 10–112 | LXX one behind |
| 114 + 115 | 113 | **merge** |
| 116 | 114 (vv. 1–9) + 115 (vv. 10–19) | **split** |
| 117–146 | 116–145 | LXX one behind |
| 147 | 146 (vv. 1–11) + 147 (vv. 12–20) | **split** |
| 148–150 | 148–150 | identical |
| — | 151 | outside the numbered 150; no MT counterpart |

LXX 151 stands outside the number by its own superscription and is
**not** a piece in the bijection — declared outside, not silently
included or dropped.

## Grain and counts (proved)

Grain is the common refinement: a *piece* is a maximal unit whole in
both numberings. Merged MT psalms are two pieces under one LXX
number; split MT psalms are two LXX pieces under one MT number.

- **152 pieces** = 150 MT + 2 split pieces = 150 LXX + 2 merge pieces.
- Coverage proved both ways: every MT 1–150 and every LXX 1–150
  occurs; no piece leaves 1–150 on either side.
- Exactly two MT splits (**116, 147**); exactly two LXX merges
  (**9, 113**); every other number occurs exactly once.
- Segment census: **11** identical-number pieces (1–8, 148–150),
  **133** shifted pieces (MT 11–113, 117–146), **8** special pieces
  (4 merge + 4 split). 11 + 133 + 8 = 152.
- Numeric-difference panel (separate, never merged with the above):
  MT−LXX = 0 on **13** pieces (the 11 plus merge piece (9,9) and
  split piece (147,147)); = 1 on **137**; = 2 on exactly **2** —
  (115,113) and (116,114), the two pieces where merge and split
  compound. 13 + 137 + 2 = 152.
- Verse seams: MT 116, 19 verses = 9 + 10; MT 147, 20 = 11 + 9.
- Round trip proved at piece grain both directions. Spot checks:
  Miserere MT 51 = LXX 50; gateway 1, 2 and close 150 keep numbers.

Net effect: two merges and two splits cancel inside the 150, so both
books number 1–150 while dividing the same body at four points
differently. The offset is never more than the compounded two, and
only at those two pieces.

## Prover limit

Lean proves counts, coverage, and inverses over the declared piece
list. That the list is the received MT/LXX correspondence is declared
data (standard concordance), not proved from manuscripts here.
Verse counts of the split psalms are declared with the seams.
