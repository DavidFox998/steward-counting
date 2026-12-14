/-
Solomonic Kernel — David order 2026-12-14 06:15 PST.
Declaration: DECLARATION.md (fixed before counting).
Corpus: WLC 4.20 via OSHB morphhb (tarball b60320c7…dbc79).
Primary: Proverbs, Ecclesiastes, Song, 1 Kings 1–11.
Secondary, separate, never merged: 2 Chronicles 1–9.
Attribution to Solomon is tradition, labeled; kernel proves counts
over declared data, not authorship. No axiom, no sorry.
Prover limit: Lean proves relations over extracted tables and decides
encoded verdicts; extraction script-computed, second route exact.
-/

structure BookData where
  name : String
  panel : String
  chapters : Nat
  verses : Nat
  tokens : Nat
  segments : Nat
  distinctLemmas : Nat
  fields : List Nat   -- wisdom folly heart righteousness mercyTruth wealthGlory lifeDeath king
  names : List Nat    -- Solomon David YHWH Yah Elohim Adonai El Qohelet
deriving Repr, DecidableEq, Inhabited

def books : List BookData :=
[
  { name := "Prov", panel := "primary", chapters := 31, verses := 915, tokens := 6915, segments := 6832, distinctLemmas := 1359, fields := [256, 109, 95, 138, 13, 72, 22, 38], names := [3, 1, 87, 0, 5, 0, 1, 0] },
  { name := "Eccl", panel := "primary", chapters := 12, verses := 222, tokens := 2987, segments := 2937, distinctLemmas := 574, fields := [57, 18, 42, 18, 1, 19, 44, 12], names := [0, 1, 0, 0, 40, 0, 0, 7] },
  { name := "Song", panel := "primary", chapters := 8, verses := 117, tokens := 1251, segments := 1210, distinctLemmas := 502, fields := [0, 0, 3, 0, 0, 8, 1, 7], names := [7, 1, 0, 1, 0, 0, 0, 0] },
  { name := "1Kgs1-11", panel := "primary", chapters := 11, verses := 434, tokens := 6865, segments := 6746, distinctLemmas := 969, fields := [27, 0, 28, 23, 5, 46, 2, 200], names := [152, 62, 106, 0, 46, 4, 0, 0] },
  { name := "2Chr1-9", panel := "secondary", chapters := 9, verses := 201, tokens := 3319, segments := 3265, distinctLemmas := 633, fields := [18, 0, 14, 10, 1, 57, 0, 57], names := [73, 33, 63, 0, 39, 0, 0, 0] }
]

def primaryBooks : List BookData := books.filter (fun b => b.panel == "primary")
def secondaryBooks : List BookData := books.filter (fun b => b.panel == "secondary")

theorem primary_count : primaryBooks.length = 4 := by decide
theorem secondary_count : secondaryBooks.length = 1 := by decide
theorem primary_verses : (primaryBooks.map BookData.verses).foldl (· + ·) 0 = 1688 := by decide
theorem primary_tokens : (primaryBooks.map BookData.tokens).foldl (· + ·) 0 = 18018 := by decide
theorem primary_segments : (primaryBooks.map BookData.segments).foldl (· + ·) 0 = 17725 := by decide

/-- Field totals, primary panel, declared order. -/
theorem primary_fields :
    (primaryBooks.map BookData.fields).foldl (fun acc fs => List.zipWith (· + ·) acc fs)
      [0,0,0,0,0,0,0,0] = [340, 127, 168, 179, 19, 145, 69, 257] := by decide

/-- Name totals, primary panel, declared order. -/
theorem primary_names :
    (primaryBooks.map BookData.names).foldl (fun acc ns => List.zipWith (· + ·) acc ns)
      [0,0,0,0,0,0,0,0] = [162, 65, 193, 1, 91, 4, 1, 7] := by decide

-- Headline relations, decided over the table (not asserted prose).
theorem eccl_yhwh_zero : (books[1]!).names[2]! = 0 := by decide
theorem eccl_elohim : (books[1]!).names[4]! = 40 := by decide
theorem song_wisdom_zero : (books[2]!).fields[0]! = 0 := by decide
theorem prov_solomon_three : (books[0]!).names[0]! = 3 := by decide
theorem kings_solomon : (books[3]!).names[0]! = 152 := by decide
theorem wisdom_gt_folly_primary : 340 > 127 := by decide

/-! ## Solomon Protocol v0.1 — nine points as named Prop sockets
Locked 2026-12-13. Sockets are definitions over declared entry data:
visible hypotheses with decidable falsifiers, not axioms and not
theorems about the world. -/

structure EntryData where
  purposeOneSentence : Bool      -- P1 discernment/life, no more/faster
  registryComplete : Bool        -- P2 name/harm/authority/stop/checkable
  mediationRanks : Nat           -- P3 ranks present of raw→interp→readable→decided
  bindingCheckable : Bool        -- P4 check exists and is run
  burdenDelta : Int              -- P5 Rehoboam: burden after − before
  counselRejected : Bool         -- P5
  lifeOutcomeServes : Bool       -- P6 delight/life test
  stratumNamed : Bool            -- P7 provenance fence
  failuresPrinted : Bool         -- P8 beside passes, unreworded
  stasisPreservesIdentity : Bool -- P9 fold/seal/wait is PASS state
deriving Repr, DecidableEq

def Socket1Purpose (e : EntryData) : Prop := e.purposeOneSentence = true
def Socket2Registry (e : EntryData) : Prop := e.registryComplete = true
def Socket3Mediation (e : EntryData) : Prop := e.mediationRanks = 4
def Socket4Binding (e : EntryData) : Prop := e.bindingCheckable = true
def Socket5Rehoboam (e : EntryData) : Prop :=
  ¬ (e.burdenDelta > 0 ∧ e.counselRejected = true)
def Socket6Life (e : EntryData) : Prop := e.lifeOutcomeServes = true
def Socket7Provenance (e : EntryData) : Prop := e.stratumNamed = true
def Socket8FailurePrint (e : EntryData) : Prop := e.failuresPrinted = true
def Socket9Stasis (e : EntryData) : Prop := e.stasisPreservesIdentity = true

instance (e : EntryData) : Decidable (Socket3Mediation e) := by
  unfold Socket3Mediation; infer_instance
instance (e : EntryData) : Decidable (Socket5Rehoboam e) := by
  unfold Socket5Rehoboam; infer_instance

/-- All nine sockets, conjunction — a definition, not a claim. -/
def ProtocolSockets (e : EntryData) : Prop :=
  Socket1Purpose e ∧ Socket2Registry e ∧ Socket3Mediation e ∧
  Socket4Binding e ∧ Socket5Rehoboam e ∧ Socket6Life e ∧
  Socket7Provenance e ∧ Socket8FailurePrint e ∧ Socket9Stasis e

/-! ## Steward Gate v1 — entries encoded, verdicts decided -/

inductive GateCheck | Pass | Partial | Fail | Untested
deriving Repr, DecidableEq, Inhabited

inductive Verdict | failCleanPass | protocolOnly | passClean
deriving Repr, DecidableEq

/-- Eight checks: purpose, harm, authority, stop, burden, mediation,
provenance, failure print. Any fail/partial/untested ⇒ not a clean pass. -/
def gateVerdict (checks : List GateCheck) : Verdict :=
  if checks.all (fun c => decide (c = GateCheck.Pass)) then Verdict.passClean
  else Verdict.failCleanPass

-- Entry 001 AI diagnostic, locked record 2026-12-13.
-- Authority PARTIAL, burden PARTIAL, mediation FAIL (skipped human-read
-- rank), failure print UNTESTED post-market. David ruling Option 1:
-- FAILS, Protocol point 3 stands, v1.1 held not in force.
def entry001Checks : List GateCheck :=
  [GateCheck.Pass, GateCheck.Pass, GateCheck.Partial, GateCheck.Pass, GateCheck.Partial, GateCheck.Fail, GateCheck.Pass, GateCheck.Untested]
theorem entry001_verdict : gateVerdict entry001Checks = Verdict.failCleanPass := by decide
theorem entry001_mediation_fails : entry001Checks[5]! = GateCheck.Fail := by decide

-- Entry 001 as EntryData: mediation ranks 3 of 4 (human read skipped).
def entry001Data : EntryData where
  purposeOneSentence := true
  registryComplete := true
  mediationRanks := 3
  bindingCheckable := true
  burdenDelta := 0
  counselRejected := false
  lifeOutcomeServes := false  -- outcome vision-saved UNTESTED, not claimed
  stratumNamed := true
  failuresPrinted := true
  stasisPreservesIdentity := true
theorem entry001_socket3_fails : ¬ Socket3Mediation entry001Data := by decide

-- Entry 002 AI-guided adaptive radiotherapy, locked record.
-- Burden FAIL/PARTIAL encoded partial (conservative), provenance
-- PARTIAL, failure print PARTIAL; mediation PASS (rank present).
-- Verdict: FAIL clean pass; v1.1 pattern NOT MET.
def entry002Checks : List GateCheck :=
  [GateCheck.Pass, GateCheck.Pass, GateCheck.Pass, GateCheck.Pass, GateCheck.Partial, GateCheck.Pass, GateCheck.Partial, GateCheck.Partial]
theorem entry002_verdict : gateVerdict entry002Checks = Verdict.failCleanPass := by decide
theorem entry002_mediation_passes : entry002Checks[5]! = GateCheck.Pass := by decide
theorem entry002_no_fail : entry002Checks.contains GateCheck.Fail = false := by decide

-- Entry 003-A neural interface: protocol/methodology only.
-- No device, efficacy, or safety claim; Solomon beside, never inside.
def entry003Verdict : Verdict := Verdict.protocolOnly
theorem entry003_protocol_only : entry003Verdict = Verdict.protocolOnly := by decide

/-! ## Panel 2 Proverbs v0.1 — fails printed, unreworded
Predictions locked before counting; Hebrew WLC stratum. -/

structure Stratum where
  name : String
  predictedLo : Nat
  predictedHi : Nat
  counted : Nat
deriving Repr, DecidableEq

def panel2 : List Stratum :=
[
  { name := "2a Purpose", predictedLo := 170, predictedHi := 220, counted := 188 },
  { name := "2b Speech", predictedLo := 140, predictedHi := 180, counted := 158 },
  { name := "2c Bio", predictedLo := 75, predictedHi := 110, counted := 218 },
  { name := "2d Burden", predictedLo := 85, predictedHi := 120, counted := 94 },
  { name := "2b∩2d", predictedLo := 25, predictedHi := 40, counted := 8 },
  { name := "2a∩2c", predictedLo := 15, predictedHi := 30, counted := 47 }
]

def stratumPass (s : Stratum) : Bool :=
  s.predictedLo ≤ s.counted && s.counted ≤ s.predictedHi

theorem panel2_verdicts : panel2.map stratumPass =
    [true, true, false, true, false, false] := by decide
-- 2c largest stratum: map wrong as drawn; amend map, not count.
theorem panel2_bio_largest : (panel2.map Stratum.counted).maximum? = some 218 := by decide

#print axioms primary_fields
#print axioms primary_names
#print axioms entry001_verdict
#print axioms entry002_verdict
#print axioms panel2_verdicts
