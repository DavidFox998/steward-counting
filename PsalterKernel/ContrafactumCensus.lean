/- Contrafactum Census — complete partition of the 150 Genevan tunes
   by interval-sequence identity. David order 2026-12-13.

   DECLARATION (before counting, frozen):
   Grain: exact interval sequence (successive midi pitch differences),
   rhythm excluded from the primary partition, reported per class.
   Identity: sequence equality decides; pin equality only nominates.
   Prover limit: identical interval sequence + anchor => identical pitch
   sequence; identical pin alone does NOT prove identity/transposition.
   Prediction on record: 20 collision classes, 44/150 members, 106 unique.
   Witness caveat (P6): Psalm 23 eye-transcription variant differs from
   KLCCL witness; re-examine before mint. Census is over declared data.
   No axiom, no sorry. The kernel decides. -/

import PsalterKernel.StewardPsalterKernel

set_option maxRecDepth 10000

namespace StewardPsalter

/-- The 20 collision classes, psalm numbers, in order. -/
def collisionClasses : List (List Nat) :=

  [[5, 64],
   [14, 53],
   [17, 63, 70],
   [18, 144],
   [24, 62, 95, 111],
   [28, 109],
   [30, 76],
   [31, 71],
   [33, 67],
   [36, 68],
   [46, 82],
   [51, 69],
   [60, 108],
   [65, 72],
   [74, 116],
   [77, 86],
   [78, 90],
   [98, 118],
   [100, 131, 142],
   [117, 127]]


/-- Semitone offset of each member's first pitch from its class head. -/
def classOffsets : List (List Int) :=

  [[0, 0],
   [0, 0],
   [0, 0, 0],
   [0, 0],
   [0, 0, 0, 0],
   [0, 0],
   [0, 0],
   [0, 0],
   [0, 0],
   [0, 0],
   [0, 0],
   [0, 0],
   [0, -5],
   [0, 0],
   [0, -1],
   [0, 0],
   [0, 0],
   [0, 0],
   [0, 0, 0],
   [0, -14]]


/-- True where rhythm is identical across the whole class;
    false where rhythm separates at least one member. -/
def classRhythmSame : List Bool :=

  [true, true, true, true, false, true, true, true, true, true, true, true, true, true, true, true, true, false, true, false]


/-- Tune by psalm number (1-indexed into the declared psalter). -/
def tuneOf (n : Nat) : Tune := psalter.getD (n - 1) []

theorem census_class_count : collisionClasses.length = 20 := by decide
theorem census_member_count :
    (collisionClasses.map List.length).foldl (· + ·) 0 = 44 := by decide
theorem census_unique_count : 150 - 44 = 106 := by decide

/-- Every class is interval-identical internally. -/
theorem census_classes_interval_identical :
    collisionClasses.all (fun c =>
      c.all (fun n => intervals (tuneOf n) == intervals (tuneOf (c.headD 0)))) = true := by
  decide

/-- Rhythm status per class, as declared. -/
theorem census_rhythm_status :
    (collisionClasses.zip classRhythmSame).all (fun p =>
      if p.2 then
        p.1.all (fun n => rhythm (tuneOf n) == rhythm (tuneOf (p.1.headD 0)))
      else
        p.1.any (fun n => !(rhythm (tuneOf n) == rhythm (tuneOf (p.1.headD 0))))) = true := by
  decide

/-- Offsets: first-pitch difference from class head, per member. -/
theorem census_offsets :
    (collisionClasses.zip classOffsets).all (fun p =>
      (p.1.zip p.2).all (fun q =>
        ((tuneOf q.1).headD (0,0)).1 - ((tuneOf (p.1.headD 0)).headD (0,0)).1 == q.2)) = true := by
  decide

/-- Completeness: distinct interval sequences in the whole psalter
    number exactly 126 = 106 unique + 20 class representatives.
    Hence no pair outside the declared classes collides. -/
def dedupEq {α : Type} [BEq α] (xs : List α) : List α :=
  xs.foldl (fun acc x => if acc.any (· == x) then acc else acc ++ [x]) []

theorem census_completeness :
    (dedupEq (psalter.map intervals)).length = 126 := by decide

/-- Members are exactly the non-unique tunes: flattening the classes
    gives 44 distinct psalm numbers. -/
theorem census_members_distinct :
    (dedupEq (collisionClasses.foldl (· ++ ·) [])).length = 44 := by decide

end StewardPsalter
