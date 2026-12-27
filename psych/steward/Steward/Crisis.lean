import Steward.Instruments

/-! # The crisis rule, as structure

Two properties, both by construction:
1. **The crisis surface comes first.** Whatever state the platform is in, the first thing it surfaces is the crisis
   resource (988 in the US). No state exists in which another function precedes it.
2. **No risk score without routing.** The C-SSRS triage, and a non-zero PHQ-9 item 9, exist only inside a `RiskRecord`,
   and every `RiskRecord` carries routing to human professionals. The platform records and routes; it never handles.

The C-SSRS triage is the Frequent Screener's own key (Columbia, "C-SSRS Frequent Screener with triage points",
2026; see `INSTRUMENTS.md`): a YES to Q2 is low risk, a YES to Q3 moderate, a YES to Q4, Q5 or Q6 high. If Q2 is NO,
Q3–Q5 are not asked. The form omits Q1. Item wording is Columbia's and is not reproduced. Routing every PHQ-9 item 9
answer above 0 is a platform rule from the order's crisis rule, not a rule of the PHQ manual. -/
namespace Steward.Crisis
open Steward.Instruments

inductive Surface where
  | crisis988 | ledger | instruments | learning | records
  deriving DecidableEq, Repr

/-- Whatever the platform's own ordering of its functions, the surface list begins with the crisis resource. -/
def surfaces (platformOrder : List Surface) : List Surface :=
  .crisis988 :: platformOrder.filter (· ≠ .crisis988)

theorem crisis_first (o : List Surface) : (surfaces o).head? = some .crisis988 := rfl
theorem crisis_once (o : List Surface) : (surfaces o).count .crisis988 = 1 := by
  simp [surfaces, List.count_cons, List.count_eq_zero, List.mem_filter]

/-- The Frequent Screener's answers. `none` = not asked (Q3–Q5 when Q2 is NO). -/
structure Screener where
  q2 : Bool
  (q3 q4 q5 : Option Bool)
  q6 : Bool

/-- A well-formed sheet follows the skip rule: Q3–Q5 answered exactly when Q2 is YES. -/
def Screener.wellFormed (s : Screener) : Bool :=
  if s.q2 then s.q3.isSome && s.q4.isSome && s.q5.isSome else s.q3.isNone && s.q4.isNone && s.q5.isNone

inductive Triage where
  | low | moderate | high
  deriving DecidableEq, Repr

/-- The form's key: the highest-coloured YES. No YES, no triage colour. -/
def triage (s : Screener) : Option Triage :=
  if s.q4 = some true ∨ s.q5 = some true ∨ s.q6 then some .high
  else if s.q3 = some true then some .moderate
  else if s.q2 then some .low else none

/-- Routing: to a human professional, with the crisis surface shown first. There is no other constructor. -/
inductive Routing where
  | humanProfessional
  deriving DecidableEq, Repr

inductive Source where
  | cssrs (s : Screener) | phq9item9 (answer : Nat)

/-- A risk record: what was answered, what the form's key says, and the routing, inseparably. -/
structure RiskRecord where
  source : Source
  triage : Option Triage
  routing : Routing
  surfaced : List Surface

/-- The only way a risk score is computed: as a record carrying its routing and the crisis surface. -/
def scoreScreener (s : Screener) (o : List Surface) : RiskRecord :=
  ⟨.cssrs s, triage s, .humanProfessional, surfaces o⟩

def scorePhq9Item9 (r : PHQ9) (o : List Surface) : Option RiskRecord :=
  if r.q9.val > 0 then some ⟨.phq9item9 r.q9.val, none, .humanProfessional, surfaces o⟩ else none

theorem screener_routed (s : Screener) (o : List Surface) :
    (scoreScreener s o).routing = .humanProfessional ∧ (scoreScreener s o).surfaced.head? = some .crisis988 :=
  ⟨rfl, rfl⟩

theorem phq9_item9_routed (r : PHQ9) (o : List Surface) (h : r.q9.val > 0) :
    ∃ rec, scorePhq9Item9 r o = some rec ∧ rec.routing = .humanProfessional ∧ rec.surfaced.head? = some .crisis988 := by
  refine ⟨⟨.phq9item9 r.q9.val, none, .humanProfessional, surfaces o⟩, ?_, rfl, rfl⟩
  simp [scorePhq9Item9, h]

/-- The key, checked on its colours: Q2 alone is low; Q3 moderate; Q4, Q5 or Q6 high; all NO gives no colour. -/
theorem key :
    triage ⟨true, some false, some false, some false, false⟩ = some .low ∧
    triage ⟨true, some true, some false, some false, false⟩ = some .moderate ∧
    triage ⟨true, some true, some true, some false, false⟩ = some .high ∧
    triage ⟨true, some false, some false, some true, false⟩ = some .high ∧
    triage ⟨false, none, none, none, true⟩ = some .high ∧
    triage ⟨false, none, none, none, false⟩ = none := by decide

/-- Any YES on the sheet gives a triage colour (and so a routed record). -/
theorem yes_gives_colour (s : Screener) (h : s.q2 = true ∨ s.q6 = true) : (triage s).isSome = true := by
  unfold triage; split <;> (try simp) <;> split <;> (try simp) <;> cases h <;> simp_all

end Steward.Crisis
