/-
  Steward.Receipt — claim receipts other projects can emit and check.
  A receipt binds statement, label, grain, source hash, DOI, failures.
-/
import Steward.Corpus

namespace Steward.ReceiptCheck

inductive Problem where
  | missingDOI
  | missingSourceHash
  | missingStatement
  | measuredRelabeledProved
deriving DecidableEq, Repr

/-- Validation is total and boring on purpose: tools and CI can
    depend on it. -/
def validate (r : Receipt) : List Problem :=
  (if r.versionDOI.isEmpty then [Problem.missingDOI] else []) ++
  (if r.sourceHash.isEmpty then [Problem.missingSourceHash] else []) ++
  (if r.statement.isEmpty then [Problem.missingStatement] else [])

def valid (r : Receipt) : Bool := (validate r).isEmpty

theorem valid_iff_complete_and_stated (r : Receipt) :
    valid r = true ↔
      r.complete = true ∧ (!r.statement.isEmpty) = true := by
  unfold valid validate Receipt.complete
  by_cases h1 : r.versionDOI.isEmpty <;>
  by_cases h2 : r.sourceHash.isEmpty <;>
  by_cases h3 : r.statement.isEmpty <;>
    simp [h1, h2, h3]

/-- Claim labels form a one-way street in publication: measured
    work may be promoted only by a new proof receipt, never by
    editing the label. -/
def mayRelabel (fromLabel toLabel : ClaimLabel) : Bool :=
  match fromLabel, toLabel with
  | .measured, .proved => false
  | .cited, .proved => false
  | .declared, .proved => false
  | _, _ => true

theorem measured_not_relabelled_proved :
    mayRelabel .measured .proved = false := rfl

end Steward.ReceiptCheck
