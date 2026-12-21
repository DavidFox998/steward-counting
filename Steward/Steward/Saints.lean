/-
  Steward.Saints — Saints Series registry data package.
  DOI 10.5281/zenodo.25458984. Pre-1931 public-domain editions;
  pins/counts, not full texts. Failures printed.
-/
import Steward.Receipt

namespace Steward.Saints

def doi : String := "10.5281/zenodo.25458984"
def folderCount : Nat := 14
def fileCount : Nat := 112

def folders : List String := [
  "AlphonsusLiguori", "Aquinas", "Augustine", "BrotherLawrence",
  "Catherine", "Francis", "FrancisDeSales", "JohnOfTheCross",
  "JulianOfNorwich", "LouisDeMontfort", "RichardRolle",
  "TeresaAvila", "Therese", "WalterHilton"
]

theorem folders_14 : folders.length = folderCount := by decide

/-- Headline failures, basis points (percent × 100). -/
structure Headline where
  name : String
  n : Nat
  pairBP : Nat
  liteBP : Nat
  verdict : String
deriving Repr

def headlines : List Headline := [
  ⟨"Francis writings", 220, 9909, 9909,
    "FAIL overshoot, band 7000-9500"⟩,
  ⟨"Catherine letters paragraphs", 461, 8568, 8568,
    "Lite FAIL, band 9500-10000; salutation class 67"⟩,
  ⟨"Aquinas function segments", 4963, 9859, 9984, "unbanded"⟩,
  ⟨"Therese paragraphs", 528, 10000, 10000, "PASS"⟩
]

theorem headline_count : headlines.length = 4 := by decide

/-- Queue held outside minted set. -/
def heldQueue : List String := [
  "Padre Pio", "Kolbe/Stein originals",
  "Faustina (editorial numbering fence is David's ruling)",
  "Aquinas remaining parts"
]

theorem held_queue_count : heldQueue.length = 4 := by decide

def receipt : Receipt where
  packageName := "Saints Series"
  versionDOI := doi
  grain := ⟨"declared stratum per folder", "pre-1931 PD editions",
    "modern translations excluded"⟩
  label := .measured
  sourceHash := "SaintsSeries/MANIFEST.md (112 files)"
  statement := "14 folders, 112 files; failures printed"
  failures := ["Francis pair FAIL overshoot",
    "Catherine letters-paragraphs Lite FAIL"]

theorem receipt_valid :
    Steward.ReceiptCheck.valid receipt = true := by decide

end Steward.Saints
