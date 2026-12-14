/-
Psalter word-field census II (David order 2026-12-13 23:17 PST).
Declaration in extract.py: WLC 4.20 Ps.xml freeze f8ca52eb...ec334 via OSHB;
lemma grain = content-lemma segment of the OSHB lemma attribute (full segment
string, homograph subletter kept); superscription in verse 1 included; note
words excluded. Fields are declared segment lists (see extract.py); secondary
panels (bayit/asah/chayyim/adam_ish) are never merged and are not in this
table. Table columns: (psalm, sheol, temple, nations, body, creation).
Prover limit: theorems are over the extracted tables/component lists, not the
extraction; lemma senses are OSHB's analysis, not adjudicated here.
No axiom, no sorry.
-/
set_option maxRecDepth 16384

def table : List (Nat × Nat × Nat × Nat × Nat × Nat) :=
  [(1,0,0,0,1,2)
  ,(2,0,0,3,0,5)
  ,(3,0,0,2,1,1)
  ,(4,0,2,0,2,0)
  ,(5,0,1,0,2,0)
  ,(6,2,0,0,3,0)
  ,(7,3,0,2,3,1)
  ,(8,0,0,0,2,9)
  ,(9,4,0,7,1,0)
  ,(10,0,0,1,9,2)
  ,(11,0,1,0,5,2)
  ,(12,0,0,0,2,1)
  ,(13,1,0,0,4,0)
  ,(14,0,0,2,1,1)
  ,(15,0,0,0,2,1)
  ,(16,2,0,0,3,1)
  ,(17,0,0,0,9,1)
  ,(18,3,1,6,10,7)
  ,(19,0,0,0,6,4)
  ,(20,0,2,0,1,1)
  ,(21,0,0,0,2,1)
  ,(22,1,0,4,8,3)
  ,(23,0,0,0,1,1)
  ,(24,0,0,0,2,4)
  ,(25,0,0,0,5,1)
  ,(26,0,1,0,4,0)
  ,(27,0,3,0,5,1)
  ,(28,1,0,1,6,0)
  ,(29,0,1,2,0,4)
  ,(30,3,0,0,1,0)
  ,(31,2,0,0,12,0)
  ,(32,0,0,0,4,1)
  ,(33,1,0,4,8,8)
  ,(34,1,0,0,6,1)
  ,(35,1,0,1,13,1)
  ,(36,0,0,0,6,2)
  ,(37,1,0,0,6,6)
  ,(38,0,0,0,9,0)
  ,(39,0,0,0,4,0)
  ,(40,1,3,0,4,0)
  ,(41,1,0,0,3,1)
  ,(42,0,0,0,6,5)
  ,(43,0,1,1,1,1)
  ,(44,0,0,7,4,2)
  ,(45,0,3,4,2,1)
  ,(46,0,0,2,1,10)
  ,(47,0,0,6,0,3)
  ,(48,1,1,0,2,5)
  ,(49,7,0,1,7,0)
  ,(50,0,5,2,4,6)
  ,(51,0,6,0,8,1)
  ,(52,0,0,0,0,1)
  ,(53,0,0,2,1,1)
  ,(54,0,1,0,4,0)
  ,(55,3,0,0,6,1)
  ,(56,1,0,1,3,0)
  ,(57,0,0,2,5,6)
  ,(58,0,0,0,3,4)
  ,(59,1,0,3,3,1)
  ,(60,0,0,1,0,1)
  ,(61,0,0,0,1,1)
  ,(62,0,0,1,5,0)
  ,(63,0,0,0,8,4)
  ,(64,0,0,0,2,0)
  ,(65,0,1,1,1,7)
  ,(66,0,2,2,6,5)
  ,(67,0,0,8,0,4)
  ,(68,1,2,4,1,12)
  ,(69,0,0,0,8,7)
  ,(70,0,0,0,1,0)
  ,(71,0,0,0,6,2)
  ,(72,0,1,5,3,14)
  ,(73,1,1,1,10,5)
  ,(74,0,1,2,3,11)
  ,(75,0,0,0,1,3)
  ,(76,0,0,0,3,4)
  ,(77,0,0,3,7,7)
  ,(78,1,2,6,15,19)
  ,(79,0,1,5,2,3)
  ,(80,0,0,2,1,5)
  ,(81,0,0,3,3,3)
  ,(82,1,0,1,1,2)
  ,(83,0,0,2,2,2)
  ,(84,0,1,0,4,1)
  ,(85,0,0,3,0,5)
  ,(86,1,0,1,7,0)
  ,(87,0,0,1,0,0)
  ,(88,6,0,0,4,2)
  ,(89,2,0,3,6,15)
  ,(90,0,0,0,4,2)
  ,(91,0,0,0,1,0)
  ,(92,0,0,0,2,0)
  ,(93,0,0,0,0,5)
  ,(94,1,0,4,5,1)
  ,(95,0,0,2,5,4)
  ,(96,0,2,7,0,8)
  ,(97,0,0,1,3,6)
  ,(98,0,0,2,1,6)
  ,(99,0,1,2,0,2)
  ,(100,0,0,1,0,1)
  ,(101,0,0,0,7,2)
  ,(102,0,0,3,3,7)
  ,(103,1,0,0,4,3)
  ,(104,0,0,0,10,24)
  ,(105,1,0,10,5,15)
  ,(106,1,3,9,7,15)
  ,(107,1,2,1,9,15)
  ,(108,0,0,2,1,3)
  ,(109,1,0,0,9,2)
  ,(110,0,1,2,0,1)
  ,(111,0,0,3,2,0)
  ,(112,0,0,0,2,1)
  ,(113,0,0,2,0,4)
  ,(114,0,0,1,0,7)
  ,(115,1,0,1,4,6)
  ,(116,4,2,2,5,1)
  ,(117,0,0,1,0,0)
  ,(118,2,1,1,1,0)
  ,(119,0,0,0,39,7)
  ,(120,0,0,0,2,0)
  ,(121,0,0,0,3,5)
  ,(122,0,0,0,0,0)
  ,(123,0,0,0,7,1)
  ,(124,0,0,0,3,4)
  ,(125,0,0,1,1,2)
  ,(126,0,0,1,1,0)
  ,(127,0,0,0,1,0)
  ,(128,0,0,0,0,0)
  ,(129,0,0,0,0,0)
  ,(130,0,0,0,2,0)
  ,(131,0,0,0,4,0)
  ,(132,0,2,0,1,0)
  ,(133,0,0,0,1,0)
  ,(134,0,0,0,1,2)
  ,(135,0,0,4,6,6)
  ,(136,0,0,1,2,11)
  ,(137,0,0,0,0,1)
  ,(138,0,1,0,5,1)
  ,(139,1,0,0,5,3)
  ,(140,0,0,0,3,1)
  ,(141,1,1,0,7,1)
  ,(142,0,0,0,3,1)
  ,(143,2,0,0,11,3)
  ,(144,0,1,3,6,3)
  ,(145,0,0,0,4,0)
  ,(146,0,0,0,2,3)
  ,(147,0,0,1,2,7)
  ,(148,0,0,3,1,17)
  ,(149,0,0,3,1,0)
  ,(150,0,0,0,0,0)]

def bookTable : List (Nat × Nat × Nat × Nat × Nat × Nat) :=
  [(1,28,15,35,176,74)
  ,(2,14,23,53,102,105)
  ,(3,12,6,33,69,87)
  ,(4,4,6,41,57,101)
  ,(5,13,11,33,157,119)]

def components_sheol : List (String × Nat) := [("7585", 16), ("4194", 21), ("4191", 15), ("4192", 2), ("7845", 9), ("953 a", 7), ("11", 1)]
def components_temple : List (String × Nat) := [("1964", 13), ("4720", 5), ("2077", 11), ("2076", 9), ("5930 a", 7), ("4503", 6), ("4196", 5), ("3548", 5)]
def components_nations : List (String × Nat) := [("1471 a", 60), ("5971 a", 120), ("3816", 15)]
def components_body : List (String × Nat) := [("3820 a", 100), ("3824", 35), ("5315", 144), ("7307", 39), ("1320", 16), ("3027", 94), ("5869 a", 66), ("6310", 67)]
def components_creation : List (String × Nat) := [("1254 a", 6), ("8064", 74), ("776", 190), ("3220", 38), ("2022", 47), ("8415", 12), ("4325", 53), ("8121", 14), ("3394", 8), ("3556", 4), ("5104", 15), ("4057 b", 19), ("6086", 6)]

theorem table_length : table.length = 150 := by decide
theorem book_table_length : bookTable.length = 5 := by decide
theorem sheol_sum : (table.map (·.2.1)).foldl (· + ·) 0 = 71 := by decide
theorem sheol_book_sum : (bookTable.map (·.2.1)).foldl (· + ·) 0 = 71 := by decide
theorem sheol_components_sum : (components_sheol.map (·.2)).foldl (· + ·) 0 = 71 := by decide
theorem sheol_carrying : (table.filter (fun r => 0 < r.2.1)).length = 40 := by decide
theorem sheol_densest : ∀ r ∈ table, r.2.1 ≤ 7 := by decide
theorem sheol_densest_attainers : (table.filter (fun r => r.2.1 = 7)).map (·.1) = [49] := by decide
theorem temple_sum : (table.map (·.2.2.1)).foldl (· + ·) 0 = 61 := by decide
theorem temple_book_sum : (bookTable.map (·.2.2.1)).foldl (· + ·) 0 = 61 := by decide
theorem temple_components_sum : (components_temple.map (·.2)).foldl (· + ·) 0 = 61 := by decide
theorem temple_carrying : (table.filter (fun r => 0 < r.2.2.1)).length = 35 := by decide
theorem temple_densest : ∀ r ∈ table, r.2.2.1 ≤ 6 := by decide
theorem temple_densest_attainers : (table.filter (fun r => r.2.2.1 = 6)).map (·.1) = [51] := by decide
theorem nations_sum : (table.map (·.2.2.2.1)).foldl (· + ·) 0 = 195 := by decide
theorem nations_book_sum : (bookTable.map (·.2.2.2.1)).foldl (· + ·) 0 = 195 := by decide
theorem nations_components_sum : (components_nations.map (·.2)).foldl (· + ·) 0 = 195 := by decide
theorem nations_carrying : (table.filter (fun r => 0 < r.2.2.2.1)).length = 71 := by decide
theorem nations_densest : ∀ r ∈ table, r.2.2.2.1 ≤ 10 := by decide
theorem nations_densest_attainers : (table.filter (fun r => r.2.2.2.1 = 10)).map (·.1) = [105] := by decide
theorem body_sum : (table.map (·.2.2.2.2.1)).foldl (· + ·) 0 = 561 := by decide
theorem body_book_sum : (bookTable.map (·.2.2.2.2.1)).foldl (· + ·) 0 = 561 := by decide
theorem body_components_sum : (components_body.map (·.2)).foldl (· + ·) 0 = 561 := by decide
theorem body_carrying : (table.filter (fun r => 0 < r.2.2.2.2.1)).length = 129 := by decide
theorem body_densest : ∀ r ∈ table, r.2.2.2.2.1 ≤ 39 := by decide
theorem body_densest_attainers : (table.filter (fun r => r.2.2.2.2.1 = 39)).map (·.1) = [119] := by decide
theorem creation_sum : (table.map (·.2.2.2.2.2)).foldl (· + ·) 0 = 486 := by decide
theorem creation_book_sum : (bookTable.map (·.2.2.2.2.2)).foldl (· + ·) 0 = 486 := by decide
theorem creation_components_sum : (components_creation.map (·.2)).foldl (· + ·) 0 = 486 := by decide
theorem creation_carrying : (table.filter (fun r => 0 < r.2.2.2.2.2)).length = 112 := by decide
theorem creation_densest : ∀ r ∈ table, r.2.2.2.2.2 ≤ 24 := by decide
theorem creation_densest_attainers : (table.filter (fun r => r.2.2.2.2.2 = 24)).map (·.1) = [104] := by decide
theorem all_five_fields : (table.filter (fun r => 0 < r.2.1 ∧ 0 < r.2.2.1 ∧ 0 < r.2.2.2.1 ∧ 0 < r.2.2.2.2.1 ∧ 0 < r.2.2.2.2.2)).map (·.1) = [18, 68, 73, 78, 106, 107, 116] := by decide
theorem no_field : (table.filter (fun r => r.2.1 = 0 ∧ r.2.2.1 = 0 ∧ r.2.2.2.1 = 0 ∧ r.2.2.2.2.1 = 0 ∧ r.2.2.2.2.2 = 0)).map (·.1) = [122, 128, 129, 150] := by decide

#print axioms creation_sum
#print axioms body_densest_attainers
