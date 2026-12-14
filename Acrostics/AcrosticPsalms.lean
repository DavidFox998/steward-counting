/-
Acrostic Psalms — Steward kernel proof pack
Declaration (before counting): source Westminster Leningrad Codex text via
Open Scriptures Hebrew Bible (morphhb) wlc/Ps.xml, WLC 4.20, frozen
2026-12-13, SHA-256 f8ca52eb40aff5bbcc69f5d9a4e6a668d93a5756d616e233986fa6602abec334.
WLC text public domain; OSHB lemma/morphology CC BY 4.0 (not used here).
Unit: verse as numbered in source (superscription merged into verse 1
where the source merges it). Initial: first consonant of first word,
niqqud/cantillation stripped, final forms normalised. Alphabet codes
0..21 = alef..tav. Secondary unit for Ps 111/112: etnachta colon.
Prover limit: theorems are about this declared extracted data; extraction
script Acrostics/extract.py is the witness route back to the freeze.
Failures/gaps printed beside passes, unreworded.
-/
set_option maxRecDepth 10000
namespace Acrostics
def alphabet : List Nat := List.range 22

def ps9 : List Nat := [11, 0, 0, 1, 10, 2, 4, 5, 5, 5, 5, 6, 10, 7, 11, 8, 13, 9, 10, 18, 20]
def ps10 : List Nat := [11, 1, 10, 19, 9, 0, 0, 9, 9, 5, 0, 18, 15, 19, 20, 9, 21, 11]
def ps25 : List Nat := [11, 0, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 19, 19, 20, 21, 16]
def ps34 : List Nat := [11, 0, 1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 16]
def ps37 : List Nat := [11, 10, 1, 5, 2, 5, 3, 4, 10, 5, 5, 6, 0, 7, 7, 8, 10, 9, 11, 10, 11, 10, 12, 10, 13, 10, 14, 10, 17, 16, 21, 17, 9, 18, 19, 5, 20, 5, 5, 5]
def ps111 : List Nat := [4, 2, 4, 6, 8, 10, 12, 14, 16, 19]
def ps112 : List Nat := [4, 2, 4, 6, 8, 10, 12, 14, 16, 19]
def ps119 : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 8, 8, 8, 9, 9, 9, 9, 9, 9, 9, 9, 10, 10, 10, 10, 10, 10, 10, 10, 11, 11, 11, 11, 11, 11, 11, 11, 12, 12, 12, 12, 12, 12, 12, 12, 13, 13, 13, 13, 13, 13, 13, 13, 14, 14, 14, 14, 14, 14, 14, 14, 15, 15, 15, 15, 15, 15, 15, 15, 16, 16, 16, 16, 16, 16, 16, 16, 17, 17, 17, 17, 17, 17, 17, 17, 18, 18, 18, 18, 18, 18, 18, 18, 19, 19, 19, 19, 19, 19, 19, 19, 20, 20, 20, 20, 20, 20, 20, 20, 21, 21, 21, 21, 21, 21, 21, 21]
def ps145 : List Nat := [21, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 14, 15, 16, 17, 18, 19, 20, 21]
def ps111colon : List Nat := [4, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 18, 19, 21]
def ps112colon : List Nat := [4, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 18, 19, 21]

theorem ps119_perfect : ps119 = (List.range 22).bind (fun n => List.replicate 8 n) := by decide
theorem ps119_length : ps119.length = 176 := by decide
theorem ps145_sequence : ps145 = [21,1,2,3,4,5,6,7,8,9,10,11,12,14,15,16,17,18,19,20,21] := by decide
theorem ps145_nun_missing : 13 ∉ ps145 := by decide
theorem ps145_alef_missing_verse_initial : 0 ∉ ps145 := by decide
theorem ps25_sequence : ps25 = [11,0,2,3,4,6,7,8,9,10,11,12,13,14,15,16,17,19,19,20,21,16] := by decide
theorem ps25_missing_bet_vav_qof : 1 ∉ ps25 ∧ 5 ∉ ps25 ∧ 18 ∉ ps25 := by decide
theorem ps34_sequence : ps34 = [11,0,1,2,3,4,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,16] := by decide
theorem ps34_missing_vav : 5 ∉ ps34 := by decide
theorem ps111_verse_initials : ps111 = [4,2,4,6,8,10,12,14,16,19] := by decide
theorem ps112_same_verse_initials : ps112 = ps111 := by decide
theorem ps111_colon_sequence : ps111colon = [4,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,18,19,21] := by decide
theorem ps112_colon_same : ps112colon = ps111colon := by decide
theorem ps111_colon_missing_alef_shin : 0 ∉ ps111colon ∧ 20 ∉ ps111colon := by decide
theorem ps37_length : ps37.length = 40 := by decide
theorem ps9_length : ps9.length = 21 := by decide
theorem ps10_length : ps10.length = 18 := by decide
theorem counts : [ps9.length, ps10.length, ps25.length, ps34.length, ps37.length,
  ps111.length, ps112.length, ps119.length, ps145.length]
  = [21,18,22,23,40,10,10,176,21] := by decide
end Acrostics
