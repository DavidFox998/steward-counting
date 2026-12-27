import Steward.Dmrs

/-! # Anna Freud's fifteen named forms, against the 30 DMRS defenses

The fifteen are named as the pinned 1937 witness prints them (Part A): the ten of Chapter IV and the five later
chapter forms. An embedding is made only where the DMRS has a defense of the same name *and* the same concept; a name
match alone is not an identification. Every form not embedded is a miss, and `register` gives the reason for each.
The reasons are the build's reading, set out for the gate; they are not cited to a source. -/
namespace Steward.FreudEmbedding
open Steward.Dmrs

inductive Form where
  | regression | repression | reactionFormation | isolation | undoing | projection | introjection
  | turningAgainstTheSelf | reversal | sublimation
  | denialInPhantasy | denialInWordAndAct | restrictionOfTheEgo | identificationWithTheAggressor | aFormOfAltruism
  deriving DecidableEq, Repr

def forms : List Form := [.regression, .repression, .reactionFormation, .isolation, .undoing, .projection, .introjection,
  .turningAgainstTheSelf, .reversal, .sublimation, .denialInPhantasy, .denialInWordAndAct, .restrictionOfTheEgo,
  .identificationWithTheAggressor, .aFormOfAltruism]

theorem forms_fifteen : forms.length = 15 ∧ forms.Nodup := by decide

/-- The embedding: the DMRS defense each form is identified with, or none. -/
def dmrs : Form → Option Defense
  | .repression => some .repression
  | .reactionFormation => some .reactFormation
  | .isolation => some .isolationOfAffects
  | .undoing => some .undoing
  | .projection => some .projection
  | .sublimation => some .sublimation
  | .denialInWordAndAct => some .denial
  | .denialInPhantasy => some .denial
  | _ => none

def hits : List Form := forms.filter (fun f => (dmrs f).isSome)
def misses : List Form := forms.filter (fun f => (dmrs f).isNone)

theorem hits_misses : hits.length = 8 ∧ misses.length = 7 ∧ hits.length + misses.length = forms.length := by decide
theorem misses_are :
    misses = [.regression, .introjection, .turningAgainstTheSelf, .reversal, .restrictionOfTheEgo,
      .identificationWithTheAggressor, .aFormOfAltruism] := by decide
/-- The embedding is not one-to-one: both of Anna Freud's denials land on DMRS denial (D10); no other two forms share. -/
theorem shared_target : dmrs .denialInPhantasy = dmrs .denialInWordAndAct ∧
    (hits.filterMap dmrs).eraseDups.length = 7 := by decide
/-- Where the hits sit in the hierarchy: levels of the seven distinct targets. -/
theorem hit_levels : (hits.filterMap dmrs).eraseDups.map level = [5, 5, 6, 6, 3, 7, 3] := by decide

/-- The printed register of misses and flagged hits: (form, status, reason). -/
def register : List (String × String × String) := [
  ("regression", "miss", "the DMRS rates no regression; it is a shift of developmental level, not one of the 30"),
  ("introjection", "miss", "no DMRS defense of this name or concept"),
  ("turning against the self", "miss", "no DMRS defense of this name; passive aggression (D3) and devaluation of self-image (D14) touch the theme but are not the same mechanism"),
  ("reversal", "miss", "no DMRS defense of this name; reaction formation (D17) is the nearest concept and is distinct"),
  ("restriction of the ego", "miss", "no DMRS defense of this name or concept"),
  ("identification with the aggressor", "miss", "no DMRS defense of this name or concept"),
  ("a form of altruism (altruistic surrender)", "miss, name match refused", "DMRS altruism (D24) is high adaptive and serves the self's motives; Anna Freud's altruistic surrender gives up one's own wishes. Same word, different mechanism"),
  ("denial in phantasy", "hit, flagged", "embedded at denial (D10) by name; Anna Freud's denial in phantasy is a preliminary stage worked in phantasy, and autistic fantasy (D7, same level 3) is the near neighbour"),
  ("denial in word and act", "hit", "denial (D10)"),
  ("isolation", "hit", "isolation of affects (D22)"),
  ("reaction-formation", "hit", "reaction formation (D17; Table 9 prints 'React formation')")]

end Steward.FreudEmbedding
