-- Art of War steward kernel: Lite spot pins by decide.
-- Chinese received text (Wikisource transcription), codepoint table declared invented.
-- English: Giles 1910, Gutenberg #132, a1z26.
-- Lite pin (L, S mod 1000003), S = sum of position * value.

set_option maxRecDepth 10000

def liteAux : List Nat → Nat → Nat → Nat
  | [], _, acc => acc
  | v :: rest, i, acc => liteAux rest (i + 1) (acc + i * v)

def litePin (vals : List Nat) : Nat × Nat :=
  (vals.length, liteAux vals 1 0 % 1000003)

-- Chinese ch.1 para.1, codepoint table
def zh_para_1_1 : List Nat := [23403, 23376, 26352, 20853, 32773, 22283, 20043, 22823, 20107, 27515, 29983, 20043, 22320, 23384, 20129, 20043, 36947, 19981, 21487, 19981, 23519, 20063, 25925, 32147, 20043, 20197, 20116, 20107, 26657, 20043, 20197, 35336, 32780, 32034, 20854, 24773, 19968, 26352, 36947, 20108, 26352, 22825, 19977, 26352, 22320, 22235, 26352, 23559, 20116, 26352, 27861]

theorem zh_para_1_1_pin : litePin zh_para_1_1 = (51, 438242) := by decide

#print axioms zh_para_1_1_pin

-- Chinese ch.13, Wei zai refrain, codepoint table
def zh_sent_13_3_2 : List Nat := [24494, 21705]

theorem zh_sent_13_3_2_pin : litePin zh_sent_13_3_2 = (2, 67904) := by decide

#print axioms zh_sent_13_3_2_pin

-- Giles I.18 All warfare is based on deception
def en_sec_1_18 : List Nat := [1, 12, 12, 23, 1, 18, 6, 1, 18, 5, 9, 19, 2, 1, 19, 5, 4, 15, 14, 4, 5, 3, 5, 16, 20, 9, 15, 14]

theorem en_sec_1_18_pin : litePin en_sec_1_18 = (28, 4145) := by decide

#print axioms en_sec_1_18_pin

-- Giles III.11, pair-collision example
def en_sec_3_11 : List Nat := [14, 15, 23, 20, 8, 5, 7, 5, 14, 5, 18, 1, 12, 9, 19, 20, 8, 5, 2, 21, 12, 23, 1, 18, 11, 15, 6, 20, 8, 5, 19, 20, 1, 20, 5, 9, 6, 20, 8, 5, 2, 21, 12, 23, 1, 18, 11, 9, 19, 3, 15, 13, 16, 12, 5, 20, 5, 1, 20, 1, 12, 12, 16, 15, 9, 14, 20, 19, 20, 8, 5, 19, 20, 1, 20, 5, 23, 9, 12, 12, 2, 5, 19, 20, 18, 15, 14, 7, 9, 6, 20, 8, 5, 2, 21, 12, 23, 1, 18, 11, 9, 19, 4, 5, 6, 5, 3, 20, 9, 22, 5, 20, 8, 5, 19, 20, 1, 20, 5, 23, 9, 12, 12, 2, 5, 23, 5, 1, 11]

theorem en_sec_3_11_pin : litePin en_sec_3_11 = (129, 96379) := by decide

#print axioms en_sec_3_11_pin

-- Giles VII.37, shortest section
def en_sec_7_37 : List Nat := [19, 21, 3, 8, 9, 19, 20, 8, 5, 1, 18, 20, 15, 6, 23, 1, 18, 6, 1, 18, 5]

theorem en_sec_7_37_pin : litePin en_sec_7_37 = (21, 2496) := by decide

#print axioms en_sec_7_37_pin
