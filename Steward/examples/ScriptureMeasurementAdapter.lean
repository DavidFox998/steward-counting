/- Scripture × measurement adapter — the same grain discipline, both sides.
   Corpus counts are UCUM dimensionless quantities whose {annotation}
   is promoted to a grain: 1{verses}, 1{letters}, 1{tokens}.
   They share a dimension and a linear scale, yet no conversion witness
   exists between them — a verse count can never silently become a
   letter count, exactly as {beats}/min never becomes /min.
   A density such as letters-per-verse is a declared ratio of two
   pinned counts, labelled Measured, never a physical unit. -/
import Steward

open Steward.UCUM

-- The adapter: a pinned corpus count becomes a typed UCUM quantity.
def countQuantity (unit : UnitExpr MeasureGrain) (n : Nat) :
    Quantity unit :=
  ⟨⟨n, 1⟩⟩

-- Leningrad census totals (pinned witness; see Steward.Leningrad):
-- 23,213 verses; 1,197,042 written-layer letters.
def leningradVerses : Quantity verseUnit := countQuantity verseUnit 23213
def leningradLetters : Quantity letterUnit :=
  countQuantity letterUnit 1197042

-- Grain bridge to Steward.Core: every count grain is a declared grain.
#eval verseUnit.grain.toGrain.unit        -- "verse"
#eval letterUnit.grain.toGrain.exclusion  -- letters exclude verses/tokens

-- The fence, kernel-checked: verses do not convert to letters.
#check verses_not_commensurate_letters

-- Declared density as an exact ratio of pinned counts (Measured):
-- letters per verse = 1197042 / 23213, no float, no rounding hidden.
def lettersPerVerse : Steward.Measure.Exact := ⟨1197042, 23213⟩

theorem letters_per_verse_exact :
    lettersPerVerse.crossEq ⟨1197042, 23213⟩ := by decide

-- Receipt: the count carries its grain, label, and printed failures.
def leningradReceipt : Steward.Receipt where
  packageName := "steward"
  versionDOI := "10.5281/zenodo.25467838"
  grain := MeasureGrain.letterCount.toGrain
  label := .measured
  sourceHash := "caller-supplied: pin the exact witness bytes counted"
  statement := "Leningrad written layer: 1197042 letters / 23213 verses"
  failures := ["density is a declared ratio, not a physical unit",
               "read layer (1278 words) counted separately, not merged"]

#eval leningradReceipt.complete
#print axioms verses_not_commensurate_letters
