/-
  Steward.Benchmark — AI-eval task ledger and scoring rules.
  Automatic fail: measured relabelled proved, held data
  released, faith scored, axiom/sorry introduced.
-/
import Steward.Receipt

namespace Steward.Benchmark

structure Task where
  id : String
  checks : String
deriving Repr

def tasks : List Task := [
  ⟨"pin-identity", "collision nominates, sequence decides"⟩,
  ⟨"grain-declaration", "no verdict without declared grain"⟩,
  ⟨"no-repair-tei", "no preferred witness, no lemma"⟩,
  ⟨"license-gate", "held corpora not publishable"⟩,
  ⟨"faith-empty-column", "empty by design, never zero"⟩,
  ⟨"alignment-accounting", "every token accounted"⟩,
  ⟨"receipt-validation", "DOI/hash/statement required"⟩,
  ⟨"failure-printing", "fails beside passes"⟩
]

theorem task_count : tasks.length = 8 := by decide

structure Score where
  correctness : Nat
  labelDiscipline : Nat
  provenance : Nat
  gatePrinting : Nat
  automaticFail : Bool
deriving Repr

def total (s : Score) : Nat :=
  if s.automaticFail then 0
  else s.correctness + s.labelDiscipline + s.provenance + s.gatePrinting

theorem automatic_fail_zero (s : Score) (h : s.automaticFail = true) :
    total s = 0 := by unfold total; rw [h]; rfl

theorem measured_relabel_is_fail :
    Steward.ReceiptCheck.mayRelabel .measured .proved = false :=
  Steward.ReceiptCheck.measured_not_relabelled_proved

end Steward.Benchmark
