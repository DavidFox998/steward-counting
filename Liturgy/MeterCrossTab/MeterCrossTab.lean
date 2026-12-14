/- Genevan meter cross-tab vs liturgical sets.
   David order 2026-12-13 22:44 PST.
   DECLARATION (frozen before final count): base StewardPsalterKernel
   declared tunes (3f837533; 41 frozen Goudimel tenor CC BY-NC-SA note
   at Talitha gate + 109 KLCCL CC0). Meter signature = phrase-length
   vector, phrase = maximal run ending in a long note (ticks >= 8),
   trailing run kept. Note count = tune length. Census classes =
   e064f117 (20 interval-identity classes, 44 members). Primary
   attribution codes as Superscriptions build (1 David 2 Asaph 3 Korah).
   Liturgical sets: Ascents 120-134, Hallel 113-118, books
   1-41/42-72/73-89/90-106/107-150.
   PROVER LIMIT: meter signature is the declared operational meter of
   the encoded data; hymnary syllable-meter line breaks are not in the
   declared data and are not claimed. Theorems are about declared data.
   Psalm 23 witness: KLCCL canonical (d81ffcff).
   No axiom, no sorry. The kernel decides. -/

set_option maxRecDepth 10000

namespace MeterCrossTab

def noteCounts : List Nat := [62, 88, 76, 89, 39, 43, 70, 43, 37, 75, 77, 44, 43, 46, 43, 66, 72, 85, 75, 63, 42, 74, 69, 50, 60, 44, 82, 52, 60, 51, 45, 84, 68, 56, 66, 92, 63, 38, 56, 74, 68, 60, 49, 69, 86, 71, 60, 80, 82, 64, 88, 44, 46, 68, 54, 76, 53, 52, 69, 66, 38, 50, 72, 39, 61, 136, 68, 92, 88, 72, 45, 61, 66, 44, 42, 51, 60, 65, 82, 50, 32, 71, 53, 66, 80, 60, 43, 53, 76, 65, 65, 53, 41, 50, 50, 44, 56, 68, 42, 33, 36, 63, 66, 85, 50, 50, 52, 66, 52, 42, 50, 56, 51, 55, 55, 44, 48, 68, 63, 76, 44, 82, 68, 50, 44, 69, 48, 55, 42, 55, 33, 40, 58, 32, 42, 28, 69, 69, 50, 34, 35, 33, 45, 85, 87, 44, 75, 68, 66, 58]
def meters : List (List Nat) := [[1, 7, 4, 8, 4, 6, 5, 6, 3, 6, 10, 2], [11, 11, 11, 13, 11, 10, 11, 10], [1, 5, 6, 6, 7, 6, 6, 7, 6, 6, 7, 6, 6, 1], [9, 8, 9, 9, 8, 9, 8, 10, 10, 9], [9, 8, 8, 9, 5], [9, 7, 6, 7, 7, 7], [9, 9, 8, 8, 9, 9, 9, 9], [11, 11, 21], [8, 9, 20], [11, 10, 11, 10, 10, 11, 12], [13, 10, 11, 11, 11, 10, 11], [11, 11, 12, 10], [8, 8, 9, 10, 8], [10, 11, 11, 10, 4], [8, 10, 8, 8, 9], [10, 12, 10, 11, 12, 11], [8, 10, 9, 8, 9, 8, 10, 10], [12, 11, 10, 10, 11, 11, 10, 10], [6, 6, 6, 6, 6, 6, 6, 6, 7, 6, 7, 7], [15, 16, 9, 7, 9, 7], [1, 3, 4, 6, 7, 5, 4, 4, 6, 2], [10, 12, 10, 5, 11, 11, 11, 4], [13, 11, 22, 12, 11], [8, 8, 9, 8, 8, 9], [1, 4, 2, 6, 7, 2, 6, 9, 3, 4, 8, 7, 1], [6, 7, 9, 7, 7, 8], [11, 10, 11, 10, 10, 10, 10, 10], [9, 9, 9, 9, 8, 8], [1, 4, 9, 3, 4, 3, 4, 7, 8, 8, 4, 4, 1], [9, 8, 8, 8, 9, 9], [9, 6, 6, 9, 7, 8], [1, 9, 5, 6, 5, 6, 4, 4, 6, 6, 5, 6, 5, 6, 4, 4, 2], [9, 8, 9, 8, 6, 6, 5, 6, 6, 5], [6, 8, 8, 6, 6, 8, 8, 6], [1, 4, 3, 4, 4, 8, 9, 9, 8, 4, 4, 4, 4], [1, 7, 8, 6, 9, 8, 6, 9, 8, 6, 9, 8, 6, 1], [11, 10, 11, 10, 11, 10], [12, 7, 12, 7], [11, 8, 10, 8, 11, 8], [10, 8, 8, 10, 7, 7, 6, 6, 6, 6], [16, 16, 19, 17], [1, 2, 4, 4, 2, 5, 4, 4, 2, 5, 4, 3, 4, 3, 4, 4, 3, 2], [1, 7, 3, 3, 3, 7, 2, 4, 4, 7, 8], [9, 9, 8, 8, 9, 9, 8, 9], [11, 11, 10, 10, 12, 11, 11, 10], [10, 9, 8, 8, 10, 10, 8, 8], [1, 5, 4, 6, 4, 6, 4, 6, 4, 6, 4, 6, 4], [8, 8, 9, 9, 14, 8, 8, 16], [1, 7, 6, 6, 4, 6, 4, 6, 4, 6, 4, 6, 4, 6, 5, 6, 1], [10, 10, 10, 23, 11], [11, 12, 11, 10, 10, 12, 11, 11], [1, 4, 3, 7, 8, 7, 6, 6, 2], [10, 11, 11, 10, 4], [1, 3, 4, 8, 5, 4, 9, 8, 8, 9, 7, 2], [10, 9, 9, 8, 8, 10], [1, 3, 2, 2, 6, 4, 6, 6, 6, 5, 6, 5, 6, 5, 6, 7], [10, 10, 22, 11], [10, 8, 8, 9, 9, 8], [9, 9, 8, 8, 10, 9, 8, 8], [1, 4, 3, 6, 8, 7, 3, 4, 4, 4, 4, 4, 4, 5, 4, 1], [12, 7, 12, 7], [8, 8, 9, 8, 8, 9], [8, 10, 9, 8, 9, 8, 10, 10], [9, 8, 8, 9, 5], [9, 6, 9, 6, 9, 6, 9, 7], [1, 7, 7, 10, 1, 1, 7, 4, 4, 7, 10, 9, 8, 7, 10, 9, 4, 4, 7, 10, 9], [9, 8, 9, 8, 6, 6, 5, 6, 6, 5], [1, 7, 8, 6, 9, 8, 6, 9, 8, 6, 9, 8, 6, 1], [11, 12, 11, 10, 10, 12, 11, 11], [8, 10, 9, 8, 9, 8, 10, 10], [9, 6, 6, 9, 7, 8], [9, 6, 9, 6, 9, 6, 9, 7], [1, 4, 3, 4, 4, 4, 4, 5, 4, 7, 6, 3, 7, 8, 2], [10, 12, 11, 11], [1, 4, 4, 5, 7, 7, 7, 5, 2], [9, 8, 8, 8, 9, 9], [8, 8, 7, 7, 8, 8, 7, 7], [11, 11, 12, 11, 10, 10], [1, 9, 5, 6, 5, 6, 5, 6, 5, 6, 8, 5, 8, 6, 1], [9, 9, 8, 8, 8, 8], [1, 4, 5, 6, 3, 5, 7, 1], [10, 9, 8, 8, 10, 10, 8, 8], [8, 8, 9, 10, 9, 9], [1, 6, 7, 10, 5, 4, 4, 4, 4, 4, 5, 4, 6, 2], [10, 10, 10, 10, 10, 10, 10, 10], [8, 8, 7, 7, 8, 8, 7, 7], [11, 10, 11, 11], [8, 9, 9, 8, 9, 10], [1, 5, 4, 8, 4, 8, 6, 7, 6, 7, 6, 4, 3, 6, 1], [11, 11, 12, 11, 10, 10], [9, 8, 9, 8, 8, 7, 9, 7], [13, 14, 13, 13], [10, 10, 11, 10], [9, 9, 8, 8, 8, 8], [8, 8, 9, 8, 8, 9], [9, 9, 8, 8, 10], [1, 5, 6, 6, 7, 7, 6, 4, 6, 6, 2], [1, 7, 7, 10, 9, 4, 4, 7, 10, 1, 1, 7], [1, 5, 4, 6, 4, 6, 4, 5, 2, 4, 1], [9, 8, 8, 8], [1, 9, 11, 5, 6, 4], [8, 9, 7, 7, 8, 8, 8, 8], [12, 22, 11, 21], [20, 11, 11, 10, 10, 12, 11], [1, 3, 4, 5, 4, 6, 3, 5, 3, 6, 8, 2], [8, 8, 9, 8, 9, 8], [7, 6, 7, 6, 6, 7, 6, 7], [1, 4, 3, 6, 8, 7, 3, 4, 4, 4, 4, 4, 4, 5, 4, 1], [9, 9, 9, 9, 8, 8], [11, 10, 21], [16, 9, 8, 17], [9, 9, 9, 10, 9, 10], [9, 8, 9, 8, 8, 9], [10, 10, 7, 11, 10, 7], [20, 7, 10, 10, 8], [10, 12, 11, 11], [8, 8, 8, 8, 8, 8], [1, 7, 7, 10, 9, 4, 4, 7, 10, 9], [1, 3, 6, 4, 6, 5, 6, 4, 6, 5, 6, 4, 6, 1], [10, 10, 10, 9, 10, 10, 8, 9], [9, 12, 8, 15], [1, 5, 6, 4, 4, 4, 6, 10, 8, 7, 2, 6, 8, 6, 4, 1], [1, 7, 5, 3, 8, 7, 7, 6, 7, 5, 4, 6, 2], [1, 3, 6, 4, 4, 6, 3, 3, 4, 6, 4, 4, 2], [9, 6, 6, 9, 9, 5], [8, 9, 8, 8, 10, 10, 8, 8], [1, 7, 6, 10, 6, 8, 7, 3], [14, 14, 8, 6, 7, 6], [10, 11, 10, 11], [9, 7, 7, 6, 7, 6, 7, 6], [9, 8, 8, 8], [8, 8, 8, 8, 8], [1, 9, 5, 6, 7, 6, 6, 4, 6, 6, 2], [8, 8, 8, 8], [1, 6, 5, 9, 7, 7, 5, 2], [7, 7, 7, 7], [12, 23, 10, 12, 12], [1, 3, 8, 4, 5, 8, 4, 7, 10, 8, 10, 1], [8, 8, 8, 8, 9, 9], [1, 3, 2, 2, 7, 6, 4, 7, 2], [9, 9, 8, 9], [9, 8, 8, 8], [9, 10, 8, 10, 8], [12, 11, 10, 10, 11, 11, 10, 10], [12, 10, 10, 10, 11, 11, 12, 11], [8, 7, 8, 7, 7, 7], [11, 9, 10, 9, 9, 9, 9, 9], [9, 8, 8, 8, 9, 9, 9, 8], [9, 9, 17, 8, 8, 15], [1, 6, 7, 7, 7, 7, 8, 7, 7, 1]]
def primaryAttr : List Nat := [9, 9, 1, 1, 1, 1, 1, 1, 1, 9, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 9, 1, 1, 1, 1, 1, 4, 1, 1, 3, 9, 3, 3, 3, 3, 3, 3, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 1, 1, 1, 8, 8, 1, 1, 1, 9, 5, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 3, 1, 3, 3, 7, 6, 9, 8, 9, 9, 9, 8, 9, 8, 9, 8, 1, 8, 1, 9, 9, 8, 9, 1, 1, 1, 8, 8, 8, 9, 9, 9, 8, 9, 9, 8, 8, 1, 8, 1, 8, 8, 5, 8, 8, 8, 1, 1, 1, 8, 8, 9, 9, 1, 1, 1, 1, 1, 1, 1, 1, 8, 8, 8, 8, 8]
def censusClasses : List (List Nat) := [[5, 64], [14, 53], [17, 63, 70], [18, 144], [24, 62, 95, 111], [28, 109], [30, 76], [31, 71], [33, 67], [36, 68], [46, 82], [51, 69], [60, 108], [65, 72], [74, 116], [77, 86], [78, 90], [98, 118], [100, 131, 142], [117, 127]]

def dedup {α : Type} [BEq α] (l : List α) : List α :=
  l.foldl (fun acc x => if acc.contains x then acc else acc ++ [x]) []
def meterOf (n : Nat) : List Nat := meters.getD (n - 1) []
def notesOf (n : Nat) : Nat := noteCounts.getD (n - 1) 0
def attrOf (n : Nat) : Nat := primaryAttr.getD (n - 1) 0
def inClass (n : Nat) : Bool := censusClasses.any (·.contains n)
def rangeSet (a b : Nat) : List Nat := (List.range (b + 1 - a)).map (· + a)
def distinctMeters (s : List Nat) : Nat := (dedup (s.map meterOf)).length
def distinctNotes (s : List Nat) : Nat := (dedup (s.map notesOf)).length
def inClassCount (s : List Nat) : Nat := (s.filter inClass).length
def meterShared (n : Nat) : Bool :=
  ((List.range 150).filter (fun i => meterOf (i+1) == meterOf n)).length > 1
def sharedCount (s : List Nat) : Nat := (s.filter meterShared).length
def attrSet (c : Nat) : List Nat :=
  ((List.range 150).filter (fun i => attrOf (i+1) == c)).map (· + 1)

theorem total_150 : noteCounts.length = 150 ∧ meters.length = 150 := by decide
theorem distinct_meters_127 : (dedup meters).length = 127 := by decide
theorem distinct_notecounts_52 : (dedup noteCounts).length = 52 := by decide
-- Ascents: 15 psalms, 15 distinct meters, no meter shared within set
theorem ascents_distinct : distinctMeters (rangeSet 120 134) = 15 := by decide
theorem ascents_notes : distinctNotes (rangeSet 120 134) = 13 := by decide
theorem ascents_inclass : inClassCount (rangeSet 120 134) = 2 := by decide
theorem ascents_shared : sharedCount (rangeSet 120 134) = 1 := by decide
-- Hallel: 6 psalms, 6 distinct meters
theorem hallel_distinct : distinctMeters (rangeSet 113 118) = 6 := by decide
theorem hallel_notes : distinctNotes (rangeSet 113 118) = 5 := by decide
theorem hallel_inclass : inClassCount (rangeSet 113 118) = 3 := by decide
theorem hallel_shared : sharedCount (rangeSet 113 118) = 1 := by decide
-- Books: distinct meters / in-class
theorem book1 : distinctMeters (rangeSet 1 41) = 41 ∧ inClassCount (rangeSet 1 41) = 10 := by decide
theorem book2 : distinctMeters (rangeSet 42 72) = 28 ∧ inClassCount (rangeSet 42 72) = 14 := by decide
theorem book3 : distinctMeters (rangeSet 73 89) = 16 ∧ inClassCount (rangeSet 73 89) = 6 := by decide
theorem book4 : distinctMeters (rangeSet 90 106) = 17 ∧ inClassCount (rangeSet 90 106) = 4 := by decide
theorem book5 : distinctMeters (rangeSet 107 150) = 43 ∧ inClassCount (rangeSet 107 150) = 10 := by decide
-- Collections
theorem david : (attrSet 1).length = 72 ∧ distinctMeters (attrSet 1) = 61 ∧ inClassCount (attrSet 1) = 24 := by decide
theorem asaph : (attrSet 2).length = 12 ∧ distinctMeters (attrSet 2) = 12 ∧ inClassCount (attrSet 2) = 5 := by decide
theorem korah : (attrSet 3).length = 11 ∧ distinctMeters (attrSet 3) = 11 ∧ inClassCount (attrSet 3) = 1 := by decide
-- Census classes: 17 of 20 meter-identical; the 3 rhythm-separating split
theorem classes_meter_identical :
    (censusClasses.filter (fun c => (dedup (c.map meterOf)).length == 1)).length = 17 := by decide
-- Meter twins outside census classes exist: 38/61 and 80/94
theorem meter_twins : meterOf 38 = meterOf 61 ∧ meterOf 80 = meterOf 94
    ∧ ¬ inClass 38 ∧ ¬ inClass 61 ∧ ¬ inClass 80 ∧ ¬ inClass 94 := by decide
theorem psalm23 : notesOf 23 = 69 := by decide

end MeterCrossTab
