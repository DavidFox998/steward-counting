/- Duplicate psalms + Selah/refrain census (2026-12-13)
Declaration: WLC freeze f8ca52eb (same as Acrostics/Liturgy), MT numbering,
consonantal tokens at maqqef-split grain (declared per audit c0c99561:
verses.json splits maqqef-joined words; counts are at this grain, not
word grain). Ps 14/53 drops title tokens only (Ps 14:1 first 2 tokens;
Ps 53:1 pure title) — audit correction of published 60/72 LCS 46.
Duplicates by exact token LCS (script-computed, Lean checks
relations); verse scan exact verse-string identity, >=4 tokens, cross-psalm.
Selah = token סלה. Prover limit: theorems about declared extracted data. -/
namespace DuplicatesSelah
-- (lenA, lenB, lcs): 14/53 body, 40:14-18/70:2-6, 57:8-12+60:7-14 / 108:2-14
def dupPairs : List (Nat × Nat × Nat) := [(71,72,55),(48,44,35),(100,96,86)]
theorem dup_lcs_bounds : dupPairs.all (fun p => p.2.2 ≤ p.1 && p.2.2 ≤ p.2.1) = true := by decide
theorem dup_108_strongest : (86 * 100 / 100) > (55 * 100 / 71) := by decide
def exactDupVerseClasses : Nat := 9
def selahByBook : List Nat := [17,30,20,0,4]
theorem selah_total : selahByBook.foldl (·+·) 0 = 71 := by decide
theorem selah_book4_zero : selahByBook[3]? = some 0 := by decide
def selahPsalms : Nat := 39
-- refrain occurrence counts: 42/43 exact-final, 46, 57 near, 107 thanksgiving, 136
def refrainCounts : List Nat := [2,2,2,4,26]
theorem refrain_total : refrainCounts.foldl (·+·) 0 = 36 := by decide
theorem refrain_136_all : refrainCounts[4]? = some 26 := by decide
end DuplicatesSelah
