/-
  Steward.Census — counting that cannot drift from its declaration.
-/
import Steward.Corpus

namespace Steward.Census

open Steward.Corpus

/-- Count entries satisfying a decidable predicate. -/
def countWhere (p : ApparatusEntry → Bool) (entries : List ApparatusEntry) : Nat :=
  (entries.filter p).length

/-- Partition law: every entry is counted exactly once across a
    predicate and its negation. This is the census completeness
    theorem downstream tables inherit. -/
theorem countWhere_partition (p : ApparatusEntry → Bool)
    (entries : List ApparatusEntry) :
    countWhere p entries + countWhere (fun e => !p e) entries = entries.length := by
  induction entries with
  | nil => rfl
  | cons e rest ih =>
      simp only [countWhere] at ih ⊢
      by_cases h : p e = true <;> simp [h] <;> omega

/-- Append law: book censuses sum to corpus census. -/
theorem countWhere_append (p : ApparatusEntry → Bool)
    (a b : List ApparatusEntry) :
    countWhere p (a ++ b) = countWhere p a + countWhere p b := by
  simp [countWhere, List.filter_append, List.length_append]

/-- Witness census: readings attested by one witness. -/
def witnessReadings (witnessId : String) (entries : List ApparatusEntry) : Nat :=
  (entries.bind ApparatusEntry.readings |>.filter
    (fun r => r.witnessId = witnessId)).length

/-- Sum of reading counts, defined recursively so census tables
    and kernel proofs share one definition. -/
def sumLengths : List ApparatusEntry → Nat
  | [] => 0
  | e :: rest => e.readings.length + sumLengths rest

theorem totalReadings_eq_sum (entries : List ApparatusEntry) :
    (entries.bind ApparatusEntry.readings).length = sumLengths entries := by
  induction entries with
  | nil => rfl
  | cons e rest ih => simp [sumLengths, List.length_append, ih]

/-- Density per 1,000 tokens, kept rational-exact as a pair so
    papers quote numerator and denominator, not a rounded float. -/
structure Density where
  hits : Nat
  tokens : Nat
deriving DecidableEq, Repr

def Density.perThousandNumerator (d : Density) : Nat := d.hits * 1000

theorem density_zero_tokens (hits : Nat) :
    (Density.mk hits 0).perThousandNumerator = hits * 1000 := rfl

end Steward.Census
