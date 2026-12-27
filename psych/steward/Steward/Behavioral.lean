/-! # Behavioral-health taxonomies (teaching and tracking structures; nothing here asserts efficacy)

- **DBT**: the module structure of Linehan's skills manual, as Guilford's page lists it (`BEHAVIORAL.md`): General
  Skills (orientation and analyzing behavior) and the four modules. Skill names per module are stopped by note: no openly
  reachable copy of a named edition lists them.
- **ACT hexaflex**: the six core processes in three pairs, as Feliu-Soler et al. (2018), J Pain Res 11:2145–2159
  (PMC6174685, CC BY-NC 3.0) state them: open (acceptance, defusion), aware (contact with the present,
  self-as-context), engaged (values, committed action). -/
namespace Steward.Behavioral

inductive DbtModule where
  | mindfulness | interpersonalEffectiveness | emotionRegulation | distressTolerance
  deriving DecidableEq, Repr

def dbtModules : List DbtModule := [.mindfulness, .interpersonalEffectiveness, .emotionRegulation, .distressTolerance]
theorem dbt_four : dbtModules.length = 4 ∧ dbtModules.Nodup ∧ ∀ m : DbtModule, m ∈ dbtModules := by
  refine ⟨by decide, by decide, ?_⟩; intro m; cases m <;> decide

inductive ActProcess where
  | acceptance | defusion | presentMoment | selfAsContext | values | committedAction
  deriving DecidableEq, Repr

inductive ActPair where
  | open_ | aware | engaged
  deriving DecidableEq, Repr

def ActProcess.pair : ActProcess → ActPair
  | .acceptance | .defusion => .open_
  | .presentMoment | .selfAsContext => .aware
  | .values | .committedAction => .engaged

def actProcesses : List ActProcess := [.acceptance, .defusion, .presentMoment, .selfAsContext, .values, .committedAction]
theorem act_six : actProcesses.length = 6 ∧ actProcesses.Nodup ∧ ∀ p : ActProcess, p ∈ actProcesses := by
  refine ⟨by decide, by decide, ?_⟩; intro p; cases p <;> decide
/-- The three pairs partition the six processes, two each. -/
theorem act_pairs : [ActPair.open_, .aware, .engaged].map (fun q => (actProcesses.filter (·.pair == q)).length) = [2, 2, 2] := by
  decide

end Steward.Behavioral
