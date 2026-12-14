/-
Person census of the Psalter (David order 2026-12-13 23:17 PST).
Declaration in extract.py, fixed before counting. WLC 4.20 freeze
f8ca52eb...ec334; OSHB morphology CC BY 4.0.
Channels: independent pronouns Pp1cs/1cp, pronominal suffixes
Sp1cs/1cp, finite-verb person V<stem><conj>1cs/1cp.
Prover limit: Lean proves relations over the extracted tables, not the
extraction; person is OSHB analysis, referent not adjudicated.
-/

/-- (psalm, tokens, pron1s, pron1p, suff1s, suff1p, verb1s, verb1p) -/
def rows : List (Nat × Nat × Nat × Nat × Nat × Nat × Nat × Nat) :=
  [ (1, 67, 0, 0, 0, 0, 0, 0),
    (2, 92, 2, 0, 6, 1, 4, 2),
    (3, 70, 1, 0, 13, 0, 5, 0),
    (4, 77, 0, 0, 10, 2, 2, 0),
    (5, 111, 1, 0, 9, 0, 5, 0),
    (6, 84, 1, 0, 19, 0, 3, 0),
    (7, 142, 0, 0, 19, 0, 6, 0),
    (8, 77, 0, 0, 0, 2, 1, 0),
    (9, 164, 0, 0, 8, 0, 7, 0),
    (10, 162, 0, 0, 0, 0, 1, 0),
    (11, 68, 0, 0, 1, 0, 1, 0),
    (12, 79, 0, 0, 0, 4, 2, 1),
    (13, 55, 1, 0, 13, 0, 6, 0),
    (14, 73, 0, 0, 1, 0, 0, 0),
    (15, 55, 0, 0, 0, 0, 0, 0),
    (16, 97, 0, 0, 20, 0, 6, 0),
    (17, 124, 3, 0, 18, 1, 5, 0),
    (18, 397, 0, 0, 81, 1, 23, 0),
    (19, 126, 0, 0, 6, 0, 2, 0),
    (20, 70, 0, 2, 0, 4, 1, 5),
    (21, 104, 0, 0, 0, 0, 0, 2),
    (22, 253, 1, 0, 43, 3, 7, 0),
    (23, 57, 0, 0, 13, 0, 4, 0),
    (24, 89, 0, 0, 1, 0, 0, 0),
    (25, 159, 1, 0, 28, 0, 7, 0),
    (26, 85, 2, 0, 14, 0, 13, 0),
    (27, 149, 1, 0, 39, 0, 10, 0),
    (28, 96, 0, 0, 14, 0, 4, 0),
    (29, 91, 0, 0, 0, 0, 0, 0),
    (30, 97, 1, 0, 19, 0, 8, 0),
    (31, 220, 3, 0, 45, 0, 17, 0),
    (32, 110, 0, 0, 12, 0, 8, 0),
    (33, 161, 0, 0, 0, 6, 0, 2),
    (34, 165, 0, 0, 7, 0, 3, 1),
    (35, 229, 2, 0, 42, 3, 7, 1),
    (36, 100, 0, 0, 3, 0, 0, 1),
    (37, 298, 0, 0, 1, 0, 5, 0),
    (38, 168, 2, 0, 48, 0, 12, 0),
    (39, 129, 3, 0, 27, 0, 13, 0),
    (40, 185, 1, 0, 31, 2, 12, 0),
    (41, 119, 2, 0, 19, 0, 5, 0),
    (42, 132, 0, 0, 25, 0, 11, 0),
    (43, 59, 0, 0, 13, 0, 4, 0),
    (44, 198, 0, 0, 9, 31, 1, 11),
    (45, 160, 1, 0, 3, 0, 1, 0),
    (46, 100, 1, 0, 0, 5, 2, 1),
    (47, 77, 0, 0, 0, 5, 0, 0),
    (48, 111, 0, 0, 0, 4, 0, 3),
    (49, 167, 0, 0, 8, 0, 3, 0),
    (50, 178, 1, 0, 14, 1, 16, 0),
    (51, 153, 1, 0, 29, 0, 8, 0),
    (52, 90, 1, 0, 0, 0, 3, 0),
    (53, 77, 0, 0, 1, 0, 0, 0),
    (54, 62, 0, 0, 13, 1, 2, 0),
    (55, 192, 2, 0, 26, 0, 15, 2),
    (56, 120, 1, 0, 18, 0, 12, 0),
    (57, 106, 0, 0, 14, 0, 8, 0),
    (58, 100, 0, 0, 0, 0, 0, 0),
    (59, 156, 1, 0, 23, 1, 4, 0),
    (60, 113, 0, 0, 9, 9, 4, 1),
    (61, 68, 0, 0, 9, 0, 4, 0),
    (62, 117, 0, 0, 15, 3, 3, 0),
    (63, 93, 0, 0, 13, 0, 7, 0),
    (64, 82, 0, 0, 4, 0, 0, 1),
    (65, 109, 0, 0, 1, 3, 0, 1),
    (66, 154, 0, 0, 12, 9, 7, 2),
    (67, 53, 0, 0, 0, 6, 0, 0),
    (68, 310, 0, 0, 8, 4, 2, 0),
    (69, 291, 2, 0, 47, 0, 17, 0),
    (70, 47, 1, 0, 7, 0, 0, 0),
    (71, 203, 2, 0, 43, 2, 14, 0),
    (72, 162, 0, 0, 0, 0, 0, 0),
    (73, 193, 4, 0, 20, 0, 16, 0),
    (74, 195, 0, 0, 1, 2, 0, 1),
    (75, 87, 3, 0, 0, 0, 7, 2),
    (76, 90, 0, 0, 0, 0, 0, 0),
    (77, 154, 0, 0, 14, 0, 15, 0),
    (78, 530, 0, 0, 5, 3, 2, 3),
    (79, 132, 0, 1, 1, 10, 0, 4),
    (80, 141, 0, 0, 0, 8, 0, 5),
    (81, 125, 1, 0, 9, 2, 12, 0),
    (82, 61, 1, 0, 0, 0, 1, 0),
    (83, 130, 0, 0, 1, 1, 0, 2),
    (84, 116, 0, 0, 7, 1, 1, 0),
    (85, 96, 0, 0, 0, 9, 1, 0),
    (86, 147, 2, 0, 30, 0, 6, 0),
    (87, 54, 0, 0, 2, 0, 1, 0),
    (88, 142, 2, 0, 21, 0, 9, 0),
    (89, 384, 2, 0, 30, 3, 24, 0),
    (90, 140, 0, 0, 2, 16, 0, 8),
    (91, 112, 1, 0, 8, 0, 9, 0),
    (92, 112, 0, 0, 7, 1, 2, 0),
    (93, 45, 0, 0, 0, 0, 0, 0),
    (94, 169, 0, 0, 12, 1, 1, 0),
    (95, 89, 0, 1, 6, 3, 3, 7),
    (96, 112, 0, 0, 0, 0, 0, 0),
    (97, 95, 0, 0, 0, 0, 0, 0),
    (98, 75, 0, 0, 0, 1, 0, 0),
    (99, 83, 0, 0, 0, 4, 0, 0),
    (100, 43, 0, 1, 0, 1, 0, 0),
    (101, 83, 0, 0, 11, 0, 10, 0),
    (102, 213, 1, 0, 25, 0, 10, 0),
    (103, 167, 0, 1, 4, 7, 0, 0),
    (104, 271, 1, 0, 7, 0, 3, 0),
    (105, 294, 0, 0, 2, 1, 1, 0),
    (106, 331, 0, 0, 2, 5, 0, 3),
    (107, 278, 0, 0, 0, 0, 0, 0),
    (108, 99, 0, 0, 11, 4, 10, 1),
    (109, 227, 3, 0, 24, 0, 5, 0),
    (110, 65, 0, 0, 3, 0, 1, 0),
    (111, 74, 0, 0, 0, 0, 1, 0),
    (112, 79, 0, 0, 0, 0, 0, 0),
    (113, 60, 0, 0, 0, 1, 0, 0),
    (114, 52, 0, 0, 0, 0, 0, 0),
    (115, 135, 0, 1, 0, 4, 0, 1),
    (116, 131, 4, 0, 17, 1, 17, 0),
    (117, 17, 0, 0, 0, 1, 0, 0),
    (118, 198, 1, 0, 21, 2, 14, 3),
    (119, 1064, 11, 0, 165, 0, 139, 0),
    (120, 51, 1, 0, 5, 0, 4, 0),
    (121, 56, 0, 0, 3, 0, 1, 0),
    (122, 62, 0, 0, 3, 2, 3, 1),
    (123, 41, 0, 0, 1, 6, 1, 1),
    (124, 57, 0, 1, 0, 11, 0, 1),
    (125, 49, 0, 0, 0, 0, 0, 0),
    (126, 50, 0, 0, 0, 4, 0, 2),
    (127, 60, 0, 0, 0, 0, 0, 0),
    (128, 47, 0, 0, 0, 0, 0, 0),
    (129, 54, 0, 0, 6, 0, 0, 1),
    (130, 54, 0, 0, 7, 0, 3, 0),
    (131, 33, 0, 0, 6, 0, 3, 0),
    (132, 131, 0, 0, 8, 0, 14, 4),
    (133, 40, 0, 0, 0, 0, 0, 0),
    (134, 25, 0, 0, 0, 0, 0, 0),
    (135, 167, 1, 0, 0, 2, 1, 0),
    (136, 166, 0, 0, 0, 4, 0, 0),
    (137, 84, 0, 0, 3, 8, 3, 4),
    (138, 76, 0, 0, 8, 0, 6, 0),
    (139, 177, 0, 0, 31, 0, 17, 0),
    (140, 116, 0, 0, 13, 0, 1, 0),
    (141, 95, 1, 0, 18, 1, 4, 0),
    (142, 75, 0, 0, 20, 0, 8, 0),
    (143, 117, 1, 0, 27, 0, 9, 0),
    (144, 130, 0, 0, 15, 7, 3, 0),
    (145, 152, 0, 0, 2, 0, 6, 0),
    (146, 85, 0, 0, 4, 0, 2, 0),
    (147, 141, 0, 0, 0, 3, 0, 0),
    (148, 111, 0, 0, 0, 0, 0, 0),
    (149, 64, 0, 0, 0, 0, 0, 0),
    (150, 37, 0, 0, 0, 0, 0, 0) ]

/-- Book table I..V, same columns minus psalm number. -/
def bookRows : List (Nat × Nat × Nat × Nat × Nat × Nat × Nat) :=
  [ (5254, 28, 2, 630, 29, 215, 15),
    (4040, 14, 0, 364, 84, 148, 22),
    (2777, 15, 1, 141, 39, 95, 17),
    (2434, 3, 3, 86, 40, 39, 18),
    (5082, 23, 2, 421, 61, 276, 19) ]

/-- Genre table: lament, thanksgiving, hymn, wisdom, royal, trust, other
    (declared partition of Liturgy/Genre, tradition-labeled). -/
def genreRows : List (Nat × Nat × Nat × Nat × Nat × Nat × Nat) :=
  [ (7173, 45, 1, 904, 121, 312, 45),
    (1814, 10, 1, 142, 26, 91, 9),
    (4854, 5, 4, 107, 81, 81, 20),
    (2976, 15, 0, 210, 3, 167, 4),
    (1778, 5, 2, 157, 16, 81, 13),
    (931, 2, 0, 122, 6, 40, 0),
    (61, 1, 0, 0, 0, 1, 0) ]

set_option maxRecDepth 16384

def total (l : List Nat) : Nat := l.foldl (· + ·) 0

def mark1s (r : Nat × Nat × Nat × Nat × Nat × Nat × Nat × Nat) : Nat :=
  r.2.2.1 + r.2.2.2.2.1 + r.2.2.2.2.2.2.1
def mark1p (r : Nat × Nat × Nat × Nat × Nat × Nat × Nat × Nat) : Nat :=
  r.2.2.2.1 + r.2.2.2.2.2.1 + r.2.2.2.2.2.2.2

theorem rows_length : rows.length = 150 := by decide
theorem tokens_total : total (rows.map (fun r => r.2.1)) = 19587 := by decide
theorem pron1s_total : total (rows.map (fun r => r.2.2.1)) = 83 := by decide
theorem pron1p_total : total (rows.map (fun r => r.2.2.2.1)) = 8 := by decide
theorem suff1s_total : total (rows.map (fun r => r.2.2.2.2.1)) = 1642 := by decide
theorem suff1p_total : total (rows.map (fun r => r.2.2.2.2.2.1)) = 253 := by decide
theorem verb1s_total : total (rows.map (fun r => r.2.2.2.2.2.2.1)) = 773 := by decide
theorem verb1p_total : total (rows.map (fun r => r.2.2.2.2.2.2.2)) = 91 := by decide
theorem mark1s_total : total (rows.map mark1s) = 2498 := by decide
theorem mark1p_total : total (rows.map mark1p) = 352 := by decide

theorem books_tokens : total (bookRows.map (fun b => b.1)) = 19587 := by decide
theorem books_mark1s :
    total (bookRows.map (fun b => b.2.1 + b.2.2.2.1 + b.2.2.2.2.2.1)) = 2498 := by decide
theorem books_mark1p :
    total (bookRows.map (fun b => b.2.2.1 + b.2.2.2.2.1 + b.2.2.2.2.2.2)) = 352 := by decide
theorem genres_tokens : total (genreRows.map (fun b => b.1)) = 19587 := by decide
theorem genres_mark1s :
    total (genreRows.map (fun b => b.2.1 + b.2.2.2.1 + b.2.2.2.2.2.1)) = 2498 := by decide
theorem genres_mark1p :
    total (genreRows.map (fun b => b.2.2.1 + b.2.2.2.2.1 + b.2.2.2.2.2.2)) = 352 := by decide

/-- Voice classes partition the 150: 62 + 16 + 52 + 20. -/
theorem singular_only_count :
    (rows.filter (fun r => mark1p r = 0 ∧ mark1s r > 0)).length = 62 := by decide
theorem plural_only_count :
    (rows.filter (fun r => mark1s r = 0 ∧ mark1p r > 0)).length = 16 := by decide
theorem mixed_count :
    (rows.filter (fun r => mark1s r > 0 ∧ mark1p r > 0)).length = 52 := by decide
theorem neither_count :
    (rows.filter (fun r => mark1s r = 0 ∧ mark1p r = 0)).length = 20 := by decide
theorem mixed_plural_dominant_count :
    (rows.filter (fun r => mark1p r > mark1s r ∧ mark1s r > 0)).length = 16 := by decide

/-- Densest first-person voice: Psalm 142, 28 markers / 75 tokens,
    strictly denser than every other psalm (exact cross-multiplication). -/
theorem densest_142 :
    ∀ r ∈ rows, r.1 ≠ 142 → (mark1s r + mark1p r) * 75 < 28 * r.2.1 := by decide

/-- Densest plural voice: Psalm 124, 13 plural markers / 57 tokens. -/
theorem densest_plural_124 :
    ∀ r ∈ rows, r.1 ≠ 124 → mark1p r * 57 < 13 * r.2.1 := by decide

/-- Most plural markers in one psalm: Psalm 44, 42. -/
theorem most_plural_44 :
    ∀ r ∈ rows, r.1 ≠ 44 → mark1p r < 42 := by decide

#print axioms mark1s_total
#print axioms densest_142
