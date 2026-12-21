/-
  steward-receipt — receipt validation and source verification CLI.
  Usage:
    steward-receipt validate <doi> <sourceHash> <statement...>
    steward-receipt validate-json <receipt.json>
    steward-receipt verify-source <receipt.json> <source-file>
    steward-receipt sha256 <file>
    steward-receipt schema
    steward-receipt relabel measured proved   (prints false)
    steward-receipt benchmark                 (StewardBench 48)
    steward-receipt validate-measure <file.json | ->
    steward-receipt validate-batch <bundle.jsonl | ->
  Exit 0 valid/verified, 1 semantic failure, 2 schema/usage/IO
  error. Batch summary always echoes claimLabel=Measured:
  runtime validation is never Proved.
-/
import Steward

open Steward

def usage : String :=
  "usage: steward-receipt validate <doi> <sourceHash> <statement...> | " ++
  "validate-json <receipt.json> | verify-source <receipt.json> <source> | " ++
  "sha256 <file> | schema | relabel <from> <to> | benchmark | " ++
  "validate-measure <file.json | -> | validate-batch <bundle.jsonl | ->"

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


/-- Stream JSONL receipts line by line (constant memory),
    printing each failure beside the running count. Blank lines
    are skipped; every other line is judged by Steward.Batch. -/
partial def streamBatch (stream : IO.FS.Stream)
    (stats : Batch.Stats := {})
    (chain : Pipeline.ChainState := {}) : IO Batch.Stats := do
  let line ← stream.getLine
  if line.isEmpty then
    return stats
  else
    let lineNum := stats.linesRead + 1
    let stats' := { stats with linesRead := lineNum }
    if line.trim.isEmpty then
      streamBatch stream stats' chain
    else
      let (verdict, chain') :=
        Batch.checkLineState chain line.trim
      match verdict with
      | .pass => pure ()
      | .semanticFail msg =>
          IO.eprintln s!"FAIL line={lineNum} code=1 reason={msg}"
      | .schemaError msg =>
          IO.eprintln s!"ERROR line={lineNum} code=2 reason={msg}"
      streamBatch stream (stats'.record verdict) chain'

def openInput (target : String) :
    IO (Except String IO.FS.Stream) := do
  if target == "-" then
    return .ok (← IO.getStdin)
  else
    try
      let h ← IO.FS.Handle.mk ⟨target⟩ IO.FS.Mode.read
      return .ok (IO.FS.Stream.ofHandle h)
    catch e =>
      return .error s!"cannot open '{target}': {e}"

def runBatch (target : String) : IO UInt32 := do
  match ← openInput target with
  | .error err =>
      IO.eprintln s!"ERROR code=2 reason={err}"
      return 2
  | .ok stream =>
      let stats ← streamBatch stream
      let code := stats.exitCode
      let status := if code == 0 then "PASS" else "FAIL"
      IO.println s!"{status} claimLabel=Measured evaluated={stats.evaluated} passed={stats.passed} semanticFails={stats.semanticFails} schemaErrors={stats.schemaErrors} exit={code}"
      return code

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
  | ["validate-batch", target] => runBatch target
  | ["validate-measure", target] => runBatch target
  | _ => IO.eprintln usage; return 2
