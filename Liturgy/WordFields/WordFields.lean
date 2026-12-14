/-
Psalter word-field census (David order 2026-12-13 23:00 PST).
Declaration in extract.py: WLC 4.20 Ps.xml freeze f8ca52eb...ec334 via OSHB;
lemma grain = content-lemma segment of the OSHB lemma attribute (full segment
string, homograph subletter kept); superscription in verse 1 included; note
words excluded. Fields are declared segment lists (see extract.py); secondary
panels (word/emet/yashar/rasha/distress) are never merged and are not in this
table. Table columns: (psalm, zion, king, enemy, righteousness, mercy, torah).
Prover limit: theorems are over the extracted tables/component lists, not the
extraction; lemma senses are OSHB's analysis, not adjudicated here.
No axiom, no sorry.
-/
set_option maxRecDepth 16384

def table : List (Nat × Nat × Nat × Nat × Nat × Nat × Nat) :=
  [(1,0,0,0,2,0,3)
  ,(2,1,4,0,0,0,1)
  ,(3,0,0,2,0,0,0)
  ,(4,0,0,0,2,1,0)
  ,(5,0,1,1,2,1,0)
  ,(6,0,0,2,0,2,0)
  ,(7,0,0,3,5,0,1)
  ,(8,0,0,2,0,0,0)
  ,(9,2,0,3,2,1,3)
  ,(10,0,1,1,0,0,1)
  ,(11,0,0,1,4,0,0)
  ,(12,0,0,0,0,0,0)
  ,(13,0,0,3,0,1,0)
  ,(14,1,0,0,1,0,0)
  ,(15,0,0,0,1,0,0)
  ,(16,0,0,0,0,0,0)
  ,(17,0,0,1,2,1,1)
  ,(18,0,2,8,2,2,2)
  ,(19,0,0,0,1,0,5)
  ,(20,1,2,0,0,0,0)
  ,(21,0,2,2,0,1,0)
  ,(22,0,0,0,1,0,0)
  ,(23,0,0,1,1,1,0)
  ,(24,0,5,0,1,0,0)
  ,(25,0,0,3,0,5,2)
  ,(26,0,0,1,0,2,0)
  ,(27,0,0,4,0,1,0)
  ,(28,0,1,0,0,0,0)
  ,(29,0,1,0,0,0,0)
  ,(30,0,0,1,0,2,0)
  ,(31,0,0,4,2,4,0)
  ,(32,0,0,0,1,1,0)
  ,(33,0,1,0,2,3,1)
  ,(34,0,0,1,3,0,0)
  ,(35,0,0,2,3,0,1)
  ,(36,0,0,1,2,3,1)
  ,(37,0,0,1,10,2,4)
  ,(38,0,0,2,0,0,0)
  ,(39,0,0,0,0,0,0)
  ,(40,0,0,0,2,3,1)
  ,(41,0,0,4,0,2,0)
  ,(42,0,0,2,0,1,0)
  ,(43,0,0,1,0,0,0)
  ,(44,0,1,6,0,1,0)
  ,(45,0,8,2,2,0,0)
  ,(46,0,1,0,0,0,0)
  ,(47,0,4,0,0,0,0)
  ,(48,3,2,0,1,1,1)
  ,(49,0,0,0,0,0,0)
  ,(50,1,0,1,1,0,1)
  ,(51,2,0,0,3,3,0)
  ,(52,0,0,0,2,2,0)
  ,(53,1,0,0,0,0,0)
  ,(54,0,0,1,0,0,0)
  ,(55,0,0,3,1,0,0)
  ,(56,0,0,1,0,1,0)
  ,(57,0,0,0,0,4,0)
  ,(58,0,0,0,3,0,0)
  ,(59,0,0,1,0,4,0)
  ,(60,0,0,1,0,0,0)
  ,(61,0,1,1,0,1,0)
  ,(62,0,0,0,0,1,0)
  ,(63,0,1,0,0,1,0)
  ,(64,0,0,1,1,0,0)
  ,(65,1,0,0,1,0,0)
  ,(66,0,0,1,0,1,0)
  ,(67,0,0,0,0,1,0)
  ,(68,1,5,4,1,0,0)
  ,(69,1,0,5,2,3,0)
  ,(70,0,0,0,0,0,0)
  ,(71,0,0,1,5,0,0)
  ,(72,0,5,1,4,0,2)
  ,(73,0,0,0,0,0,0)
  ,(74,1,1,6,0,0,1)
  ,(75,0,0,0,1,0,0)
  ,(76,1,1,0,0,0,1)
  ,(77,0,0,0,0,2,0)
  ,(78,1,0,4,0,1,6)
  ,(79,2,1,0,0,1,0)
  ,(80,0,0,1,0,0,0)
  ,(81,0,0,3,0,0,3)
  ,(82,0,0,0,1,0,0)
  ,(83,0,0,2,0,0,0)
  ,(84,1,2,0,0,0,0)
  ,(85,0,0,0,3,2,0)
  ,(86,0,0,1,0,7,0)
  ,(87,2,0,0,0,0,0)
  ,(88,0,0,0,1,1,0)
  ,(89,0,5,7,2,7,5)
  ,(90,0,0,0,0,1,0)
  ,(91,0,0,0,0,0,0)
  ,(92,0,0,2,1,1,0)
  ,(93,0,1,0,0,0,1)
  ,(94,0,0,0,2,1,3)
  ,(95,0,1,0,0,0,0)
  ,(96,0,1,0,1,0,0)
  ,(97,1,1,2,4,0,2)
  ,(98,0,1,0,2,1,0)
  ,(99,1,2,0,1,0,4)
  ,(100,0,0,0,0,1,0)
  ,(101,0,0,1,0,1,1)
  ,(102,4,2,1,0,3,0)
  ,(103,0,0,0,2,9,2)
  ,(104,0,0,0,0,0,0)
  ,(105,0,5,2,0,0,5)
  ,(106,0,0,5,2,4,1)
  ,(107,0,0,1,0,6,0)
  ,(108,0,0,1,0,1,0)
  ,(109,0,0,1,0,5,0)
  ,(110,1,1,2,0,0,0)
  ,(111,0,0,0,1,2,2)
  ,(112,0,0,1,4,3,2)
  ,(113,0,0,0,0,0,0)
  ,(114,0,0,0,0,0,0)
  ,(115,0,0,0,0,1,0)
  ,(116,1,0,0,1,2,0)
  ,(117,0,0,0,0,1,0)
  ,(118,0,0,1,3,5,0)
  ,(119,0,1,7,15,12,136)
  ,(120,0,0,1,0,0,0)
  ,(121,0,0,0,0,0,0)
  ,(122,3,0,0,0,0,2)
  ,(123,0,0,0,0,3,0)
  ,(124,0,0,0,0,0,0)
  ,(125,2,0,0,2,0,0)
  ,(126,1,0,0,0,0,0)
  ,(127,0,0,1,0,0,0)
  ,(128,2,0,0,0,0,0)
  ,(129,1,0,3,1,0,0)
  ,(130,0,0,0,0,1,0)
  ,(131,0,0,0,0,0,0)
  ,(132,1,2,1,1,0,1)
  ,(133,1,0,0,0,0,0)
  ,(134,1,0,0,0,0,0)
  ,(135,2,4,0,0,0,0)
  ,(136,0,4,1,0,26,0)
  ,(137,5,0,0,0,0,0)
  ,(138,0,1,1,0,2,0)
  ,(139,0,0,4,0,0,0)
  ,(140,0,0,0,1,0,1)
  ,(141,0,0,0,1,1,0)
  ,(142,0,0,0,1,1,0)
  ,(143,0,0,4,3,2,1)
  ,(144,0,1,0,0,1,0)
  ,(145,0,1,0,2,4,0)
  ,(146,1,1,0,1,0,1)
  ,(147,3,0,0,0,1,3)
  ,(148,0,1,0,0,0,1)
  ,(149,1,2,0,0,0,1)
  ,(150,0,0,0,0,0,0)]

def bookTable : List (Nat × Nat × Nat × Nat × Nat × Nat × Nat) :=
  [(1,5,20,54,52,39,27)
  ,(2,10,28,33,27,25,4)
  ,(3,8,10,24,8,21,16)
  ,(4,6,14,13,15,22,19)
  ,(5,26,19,30,37,80,151)]

def components_zion : List (String × Nat) := [("6726", 38), ("3389", 17)]
def components_king : List (String × Nat) := [("4427 a", 6), ("4428", 67), ("4467", 6), ("4886", 2), ("4899", 10)]
def components_enemy : List (String × Nat) := [("341", 74), ("8130", 41), ("6862 c", 24), ("6887 d", 14), ("7854", 1)]
def components_righteousness : List (String × Nat) := [("6662", 52), ("6663", 4), ("6664", 49), ("6666", 34)]
def components_mercy : List (String × Nat) := [("2617 a", 127), ("2603 a", 32), ("2587", 6), ("7349", 6), ("7355", 5), ("7356 b", 11)]
def components_torah : List (String × Nat) := [("8451", 36), ("5713 b", 19), ("5715", 13), ("6490", 24), ("4687", 26), ("2706", 31), ("2708", 3), ("4941", 65)]

theorem table_length : table.length = 150 := by decide
theorem book_table_length : bookTable.length = 5 := by decide
theorem zion_sum : (table.map (·.2.1)).foldl (· + ·) 0 = 55 := by decide
theorem zion_book_sum : (bookTable.map (·.2.1)).foldl (· + ·) 0 = 55 := by decide
theorem zion_components_sum : (components_zion.map (·.2)).foldl (· + ·) 0 = 55 := by decide
theorem zion_carrying : (table.filter (fun r => 0 < r.2.1)).length = 35 := by decide
theorem zion_densest : ∀ r ∈ table, r.2.1 ≤ 5 := by decide
theorem zion_densest_attainers : (table.filter (fun r => r.2.1 = 5)).map (·.1) = [137] := by decide
theorem king_sum : (table.map (·.2.2.1)).foldl (· + ·) 0 = 91 := by decide
theorem king_book_sum : (bookTable.map (·.2.2.1)).foldl (· + ·) 0 = 91 := by decide
theorem king_components_sum : (components_king.map (·.2)).foldl (· + ·) 0 = 91 := by decide
theorem king_carrying : (table.filter (fun r => 0 < r.2.2.1)).length = 43 := by decide
theorem king_densest : ∀ r ∈ table, r.2.2.1 ≤ 8 := by decide
theorem king_densest_attainers : (table.filter (fun r => r.2.2.1 = 8)).map (·.1) = [45] := by decide
theorem enemy_sum : (table.map (·.2.2.2.1)).foldl (· + ·) 0 = 154 := by decide
theorem enemy_book_sum : (bookTable.map (·.2.2.2.1)).foldl (· + ·) 0 = 154 := by decide
theorem enemy_components_sum : (components_enemy.map (·.2)).foldl (· + ·) 0 = 154 := by decide
theorem enemy_carrying : (table.filter (fun r => 0 < r.2.2.2.1)).length = 69 := by decide
theorem enemy_densest : ∀ r ∈ table, r.2.2.2.1 ≤ 8 := by decide
theorem enemy_densest_attainers : (table.filter (fun r => r.2.2.2.1 = 8)).map (·.1) = [18] := by decide
theorem righteousness_sum : (table.map (·.2.2.2.2.1)).foldl (· + ·) 0 = 139 := by decide
theorem righteousness_book_sum : (bookTable.map (·.2.2.2.2.1)).foldl (· + ·) 0 = 139 := by decide
theorem righteousness_components_sum : (components_righteousness.map (·.2)).foldl (· + ·) 0 = 139 := by decide
theorem righteousness_carrying : (table.filter (fun r => 0 < r.2.2.2.2.1)).length = 62 := by decide
theorem righteousness_densest : ∀ r ∈ table, r.2.2.2.2.1 ≤ 15 := by decide
theorem righteousness_densest_attainers : (table.filter (fun r => r.2.2.2.2.1 = 15)).map (·.1) = [119] := by decide
theorem mercy_sum : (table.map (·.2.2.2.2.2.1)).foldl (· + ·) 0 = 187 := by decide
theorem mercy_book_sum : (bookTable.map (·.2.2.2.2.2.1)).foldl (· + ·) 0 = 187 := by decide
theorem mercy_components_sum : (components_mercy.map (·.2)).foldl (· + ·) 0 = 187 := by decide
theorem mercy_carrying : (table.filter (fun r => 0 < r.2.2.2.2.2.1)).length = 70 := by decide
theorem mercy_densest : ∀ r ∈ table, r.2.2.2.2.2.1 ≤ 26 := by decide
theorem mercy_densest_attainers : (table.filter (fun r => r.2.2.2.2.2.1 = 26)).map (·.1) = [136] := by decide
theorem torah_sum : (table.map (·.2.2.2.2.2.2)).foldl (· + ·) 0 = 217 := by decide
theorem torah_book_sum : (bookTable.map (·.2.2.2.2.2.2)).foldl (· + ·) 0 = 217 := by decide
theorem torah_components_sum : (components_torah.map (·.2)).foldl (· + ·) 0 = 217 := by decide
theorem torah_carrying : (table.filter (fun r => 0 < r.2.2.2.2.2.2)).length = 41 := by decide
theorem torah_densest : ∀ r ∈ table, r.2.2.2.2.2.2 ≤ 136 := by decide
theorem torah_densest_attainers : (table.filter (fun r => r.2.2.2.2.2.2 = 136)).map (·.1) = [119] := by decide
theorem all_six_fields : (table.filter (fun r => 0 < r.2.1 ∧ 0 < r.2.2.1 ∧ 0 < r.2.2.2.1 ∧ 0 < r.2.2.2.2.1 ∧ 0 < r.2.2.2.2.2.1 ∧ 0 < r.2.2.2.2.2.2)).map (·.1) = [] := by decide
theorem no_field : (table.filter (fun r => r.2.1 = 0 ∧ r.2.2.1 = 0 ∧ r.2.2.2.1 = 0 ∧ r.2.2.2.2.1 = 0 ∧ r.2.2.2.2.2.1 = 0 ∧ r.2.2.2.2.2.2 = 0)).map (·.1) = [12, 16, 39, 49, 70, 73, 91, 104, 113, 114, 121, 124, 131, 150] := by decide

#print axioms torah_sum
#print axioms mercy_densest_attainers
