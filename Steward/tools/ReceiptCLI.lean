/-
  steward-receipt — receipt validation CLI.
  Usage:
    steward-receipt validate <doi> <sourceHash> <statement...>
    steward-receipt relabel measured proved   (prints false)
    steward-receipt benchmark                 (prints task ledger)
  Exit 0 valid, 1 invalid, 2 usage.
-/
import Steward

open Steward

def usage : String :=
  "usage: steward-receipt validate <doi> <sourceHash> <statement...> | relabel <from> <to> | benchmark"

def parseLabel : String → Option ClaimLabel
  | "proved" => some .proved
  | "measured" => some .measured
  | "cited" => some .cited
  | "declared" => some .declared
  | _ => none

def benchmarkTasks : List String := [
  "pin-identity", "grain-declaration", "no-repair-tei",
  "license-gate", "faith-empty-column", "alignment-accounting",
  "receipt-validation", "failure-printing"
]

def main (args : List String) : IO UInt32 := do
  match args with
  | "validate" :: doi :: hash :: rest =>
      let statement := String.intercalate " " rest
      let r : Receipt := {
        packageName := "cli", versionDOI := doi,
        grain := ⟨"cli", "", ""⟩, label := .declared,
        sourceHash := hash, statement := statement, failures := [] }
      let problems := Steward.ReceiptCheck.validate r
      if problems.isEmpty then
        IO.println "VALID"; return 0
      else
        IO.println s!"INVALID {problems.length} problem(s)"; return 1
  | ["relabel", fromLabel, toLabel] =>
      match parseLabel fromLabel, parseLabel toLabel with
      | some f, some t =>
          IO.println (Steward.ReceiptCheck.mayRelabel f t); return 0
      | _, _ => IO.eprintln usage; return 2
  | ["benchmark"] =>
      for t in benchmarkTasks do IO.println t
      return 0
  | _ => IO.eprintln usage; return 2
