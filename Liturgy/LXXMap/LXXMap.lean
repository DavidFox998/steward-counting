/-
LXX numbering map (2026-12-13, David order 22:56 PST).
Declaration fixed before counting.

Declared mapping (standard MT/LXX psalm-number correspondence):
  MT 1-8     = LXX 1-8        identical
  MT 9 + 10  = LXX 9          merge
  MT 11-113  = LXX 10-112     LXX one behind
  MT 114+115 = LXX 113        merge
  MT 116     = LXX 114 (vv.1-9) + 115 (vv.10-19)   split
  MT 117-146 = LXX 116-145    LXX one behind
  MT 147     = LXX 146 (vv.1-11) + 147 (vv.12-20)   split
  MT 148-150 = LXX 148-150    identical
  LXX 151 stands outside the numbered 150 (its own superscription
  places it outside the number); it has no MT counterpart here and
  is NOT a piece in the bijection below.

Grain: the common refinement. A "piece" is a maximal unit that is
whole in both numberings: merged MT psalms are two pieces under one
LXX number; split MT psalms are one MT number over two LXX pieces.
At piece grain the correspondence is a bijection of lists: 152 pieces
project onto MT 1-150 and onto LXX 1-150.

Prover limit: Lean proves counts/coverage/inverses over the declared
piece list. That this list is the received correspondence is declared
data (standard concordance), not proved from manuscripts here.
No axiom, no sorry.
-/

set_option maxRecDepth 8192

/-- Pieces as (MT number, LXX number), in MT order. Declared. -/
def pieces : List (Nat × Nat) :=
[
  (1, 1), (2, 2), (3, 3), (4, 4), (5, 5), (6, 6),
  (7, 7), (8, 8), (9, 9), (10, 9), (11, 10), (12, 11),
  (13, 12), (14, 13), (15, 14), (16, 15), (17, 16), (18, 17),
  (19, 18), (20, 19), (21, 20), (22, 21), (23, 22), (24, 23),
  (25, 24), (26, 25), (27, 26), (28, 27), (29, 28), (30, 29),
  (31, 30), (32, 31), (33, 32), (34, 33), (35, 34), (36, 35),
  (37, 36), (38, 37), (39, 38), (40, 39), (41, 40), (42, 41),
  (43, 42), (44, 43), (45, 44), (46, 45), (47, 46), (48, 47),
  (49, 48), (50, 49), (51, 50), (52, 51), (53, 52), (54, 53),
  (55, 54), (56, 55), (57, 56), (58, 57), (59, 58), (60, 59),
  (61, 60), (62, 61), (63, 62), (64, 63), (65, 64), (66, 65),
  (67, 66), (68, 67), (69, 68), (70, 69), (71, 70), (72, 71),
  (73, 72), (74, 73), (75, 74), (76, 75), (77, 76), (78, 77),
  (79, 78), (80, 79), (81, 80), (82, 81), (83, 82), (84, 83),
  (85, 84), (86, 85), (87, 86), (88, 87), (89, 88), (90, 89),
  (91, 90), (92, 91), (93, 92), (94, 93), (95, 94), (96, 95),
  (97, 96), (98, 97), (99, 98), (100, 99), (101, 100), (102, 101),
  (103, 102), (104, 103), (105, 104), (106, 105), (107, 106), (108, 107),
  (109, 108), (110, 109), (111, 110), (112, 111), (113, 112), (114, 113),
  (115, 113), (116, 114), (116, 115), (117, 116), (118, 117), (119, 118),
  (120, 119), (121, 120), (122, 121), (123, 122), (124, 123), (125, 124),
  (126, 125), (127, 126), (128, 127), (129, 128), (130, 129), (131, 130),
  (132, 131), (133, 132), (134, 133), (135, 134), (136, 135), (137, 136),
  (138, 137), (139, 138), (140, 139), (141, 140), (142, 141), (143, 142),
  (144, 143), (145, 144), (146, 145), (147, 146), (147, 147), (148, 148),
  (149, 149), (150, 150)
]

def mtToLxx (n : Nat) : List Nat :=
  (pieces.filter fun p => p.1 == n).map Prod.snd

def lxxToMt (n : Nat) : List Nat :=
  (pieces.filter fun p => p.2 == n).map Prod.fst

def countMt (n : Nat) : Nat := (mtToLxx n).length
def countLxx (n : Nat) : Nat := (lxxToMt n).length

/-- 152 pieces: 150 MT psalms + 2 split pieces; equally
    150 LXX psalms + 2 merge pieces. -/
theorem pieces_length : pieces.length = 152 := by decide

/-- Every MT number 1-150 occurs; every LXX number 1-150 occurs. -/
theorem mt_coverage :
    (List.range 150).all (fun i => pieces.any fun p => p.1 == i + 1) = true := by
  decide

theorem lxx_coverage :
    (List.range 150).all (fun i => pieces.any fun p => p.2 == i + 1) = true := by
  decide

/-- No piece leaves the numbered 150 on either side: LXX 151 is
    outside this map, declared, not silently included. -/
theorem pieces_bounded :
    pieces.all (fun p => p.1 ≤ 150 && p.2 ≤ 150) = true := by decide

theorem lxx151_outside : lxxToMt 151 = [] := by decide
theorem mt151_none : mtToLxx 151 = [] := by decide

/-- Exactly two MT psalms split (116, 147); exactly two LXX psalms
    are merges (9, 113). Every other number occurs once. -/
theorem mt_splits :
    (List.range 150).filter (fun i => countMt (i + 1) == 2) = [115, 146] := by
  decide

theorem lxx_merges :
    (List.range 150).filter (fun i => countLxx (i + 1) == 2) = [8, 112] := by
  decide

theorem mt_no_gaps :
    (List.range 150).all (fun i => countMt (i + 1) ≥ 1) = true := by decide

theorem lxx_no_gaps :
    (List.range 150).all (fun i => countLxx (i + 1) ≥ 1) = true := by decide

/-- Segment census. Special MT psalms are the merge/split six:
    9, 10, 114, 115, 116, 147 (8 pieces). Outside them, 11 pieces
    keep their number (1-8, 148-150) and 133 shift by one
    (MT 11-113, 117-146). 11 + 133 + 8 = 152. -/
def isSpecialMt (n : Nat) : Bool :=
  [9, 10, 114, 115, 116, 147].contains n

theorem identical_segment_pieces :
    (pieces.filter fun p => !isSpecialMt p.1 && p.1 == p.2).length = 11 := by
  decide

theorem shifted_segment_pieces :
    (pieces.filter fun p => !isSpecialMt p.1 && p.1 == p.2 + 1).length = 133 := by
  decide

theorem special_pieces :
    (pieces.filter fun p => isSpecialMt p.1).length = 8 := by decide

/-- Numeric-difference census, a different panel, not to be merged
    with the segment census: MT-LXX = 0 on 13 pieces (the 11 above
    plus merge piece (9,9) and split piece (147,147)); = 1 on 137;
    = 2 on exactly 2, namely (115,113) and (116,114).
    13 + 137 + 2 = 152. -/
theorem diff_zero_pieces :
    (pieces.filter fun p => p.1 == p.2).length = 13 := by decide

theorem diff_one_pieces :
    (pieces.filter fun p => p.1 == p.2 + 1).length = 137 := by decide

theorem diff_two_pieces :
    pieces.filter (fun p => p.1 == p.2 + 2) = [(115, 113), (116, 114)] := by
  decide

/-- The merges and splits, named. -/
theorem merge_9_10 : lxxToMt 9 = [9, 10] := by decide
theorem merge_114_115 : lxxToMt 113 = [114, 115] := by decide
theorem split_116 : mtToLxx 116 = [114, 115] := by decide
theorem split_147 : mtToLxx 147 = [146, 147] := by decide

/-- Verse seams of the splits (declared verse counts):
    MT 116 has 19 verses = 9 + 10; MT 147 has 20 = 11 + 9. -/
theorem split_116_verses : 9 + 10 = 19 := by decide
theorem split_147_verses : 11 + 9 = 20 := by decide

/-- Spot checks a reader actually uses: the Miserere MT 51 = LXX 50;
    the gateway and the close keep their numbers. -/
theorem miserere : mtToLxx 51 = [50] ∧ lxxToMt 50 = [51] := by decide
theorem gateway : mtToLxx 1 = [1] ∧ mtToLxx 2 = [2] := by decide
theorem close : mtToLxx 150 = [150] ∧ lxxToMt 150 = [150] := by decide

/-- Round trip at piece grain: every piece's MT number maps to a
    list containing its LXX number, and conversely. -/
theorem round_trip_mt :
    pieces.all (fun p => (mtToLxx p.1).contains p.2) = true := by decide

theorem round_trip_lxx :
    pieces.all (fun p => (lxxToMt p.2).contains p.1) = true := by decide

#print axioms pieces_length
#print axioms mt_splits
#print axioms identical_segment_pieces
