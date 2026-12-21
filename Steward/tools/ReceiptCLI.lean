/-
  steward-receipt — receipt validation and source verification CLI.
  Usage:
    steward-receipt validate <doi> <sourceHash> <statement...>
    steward-receipt validate-json <receipt.json>
    steward-receipt verify-source <receipt.json> <source-file>
    steward-receipt sha256 <file>
    steward-receipt schema
    steward-receipt relabel measured proved   (prints false)
    steward-receipt benchmark                 (StewardBench 36)
  Exit 0 valid/verified, 1 invalid/mismatch, 2 usage or IO error.
-/
import Steward

open Steward

def usage : String :=
  "usage: steward-receipt validate <doi> <sourceHash> <statement...> | " ++
  "validate-json <receipt.json> | verify-source <receipt.json> <source> | " ++
  "sha256 <file> | schema | relabel <from> <to> | benchmark"

def parseLabel : String → Option ClaimLabel
  | "proved" => some .proved
  | "measured" => some .measured
  | "cited" => some .cited
  | "declared" => some .declared
  | _ => none

def readReceipt (path : String) : IO (Option Receipt) := do
  try
    let text ← IO.FS.readFile path
    return ReceiptJson.parseReceipt text
  catch _ =>
    return none

def main (args : List String) : IO UInt32 := do
  match args with
  | "validate" :: doi :: hash :: rest =>
      let statement := String.intercalate " " rest
      let r : Receipt := {
        packageName := "cli", versionDOI := doi,
        grain := ⟨"cli", "", ""⟩, label := .declared,
        sourceHash := hash, statement := statement, failures := [] }
      let problems := ReceiptCheck.validate r
      if problems.isEmpty && ReceiptJson.canonicalSourcePin hash then
        IO.println "VALID"; return 0
      else
        IO.println "INVALID"; return 1
  | ["validate-json", path] =>
      match ← readReceipt path with
      | some r =>
          if ReceiptCheck.valid r then
            IO.println "VALID"; return 0
          else
            IO.println "INVALID"; return 1
      | none => IO.println "INVALID"; return 1
  | ["verify-source", receiptPath, sourcePath] =>
      match ← readReceipt receiptPath with
      | some r =>
          try
            let source ← IO.FS.readBinFile sourcePath
            if ReceiptJson.verifySource r source then
              IO.println "VERIFIED"; return 0
            else
              IO.println s!"MISMATCH expected {r.sourceHash} got {Sha256.sourcePin source}"
              return 1
          catch _ =>
            IO.eprintln s!"cannot read source: {sourcePath}"; return 2
      | none => IO.println "INVALID RECEIPT"; return 1
  | ["sha256", path] =>
      try
        let source ← IO.FS.readBinFile path
        IO.println (Sha256.sourcePin source); return 0
      catch _ =>
        IO.eprintln s!"cannot read file: {path}"; return 2
  | ["schema"] =>
      IO.print ReceiptJson.jsonSchema; return 0
  | ["relabel", fromLabel, toLabel] =>
      match parseLabel fromLabel, parseLabel toLabel with
      | some f, some t =>
          IO.println (ReceiptCheck.mayRelabel f t); return 0
      | _, _ => IO.eprintln usage; return 2
  | ["benchmark"] =>
      for t in Benchmark.tasks do
        IO.println s!"{t.id}\t{t.category}\t{t.expected}"
      IO.println s!"tasks={Benchmark.tasks.length} maxScore={Benchmark.maxScore}"
      return 0
  | _ => IO.eprintln usage; return 2
