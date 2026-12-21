/-
  Steward.Solomon — Solomonic Kernel registry data package.
  DOI 10.5281/zenodo.25460530. Measured corpus only; protocol
  claims separate. Solomon beside 003-A, never inside.
-/
import Steward.Receipt

namespace Steward.Solomon

def doi : String := "10.5281/zenodo.25460530"

structure BookRow where
  name : String
  chapters : Nat
  verses : Nat
  tokens : Nat
deriving Repr

def primary : List BookRow := [
  ⟨"Proverbs", 31, 915, 6915⟩,
  ⟨"Ecclesiastes", 12, 222, 2987⟩,
  ⟨"Song", 8, 117, 1251⟩,
  ⟨"1 Kings 1-11", 11, 434, 6865⟩
]

def secondary : List BookRow := [⟨"2 Chronicles 1-9", 9, 201, 3319⟩]

def sumVerses (rows : List BookRow) : Nat :=
  rows.foldl (fun a r => a + r.verses) 0

def sumTokens (rows : List BookRow) : Nat :=
  rows.foldl (fun a r => a + r.tokens) 0

theorem primary_census :
    sumVerses primary = 1688 ∧ sumTokens primary = 18018 := by decide

theorem secondary_separate :
    sumVerses secondary = 201 ∧ sumTokens secondary = 3319 := by decide

/-- Primary field counts. Song wisdom/folly 0/0; hevel 38 all
    Ecclesiastes; Ecclesiastes YHWH 0 / Elohim 40. -/
structure Fields where
  wisdom : Nat
  folly : Nat
  heart : Nat
  righteousness : Nat
  mercyTruth : Nat
  wealth : Nat
  lifeDeath : Nat
  king : Nat
deriving Repr

def fields : Fields := ⟨340, 127, 168, 179, 19, 145, 69, 257⟩

theorem wisdom_exceeds_folly : fields.folly < fields.wisdom := by decide

/-- Gate ledger, printed unreworded. -/
def gateLedger : List String := [
  "Entry 001 FAIL",
  "Entry 002 mediation present, not clean pass",
  "Entry 003-A protocol-only, no device/efficacy/safety claim",
  "Panel 2 fails printed"
]

theorem gate_ledger_count : gateLedger.length = 4 := by decide

def receipt : Receipt where
  packageName := "Solomonic Kernel"
  versionDOI := doi
  grain := ⟨"verse/token, lemma fields", "primary corpus",
    "secondary never merged"⟩
  label := .measured
  sourceHash := "SolomonicKernel/MANIFEST.md"
  statement := "1688 verses, 18018 tokens primary"
  failures := gateLedger

theorem receipt_valid :
    Steward.ReceiptCheck.valid receipt = true := by decide

end Steward.Solomon
