/- Steward Genevan 109 encode — Lean spots.
   Declaration: ENCODE-109-DECLARATION.md (2026-12-13, amended 02:05 PST).
   Core-only, no axioms, no sorry. Pitch = Nat MIDI (A4 = 69).
   Tunes extracted independently per psalm from KLCCL CC0 scores;
   identity below is sequence identity, not pin equality. -/

def diffPair (a b : Nat) : Nat × Nat := (b - a, a - b)

def diffs : List Nat -> List (Nat × Nat)
  | a :: b :: rest => diffPair a b :: diffs (b :: rest)
  | _ => []

def intervalValues (l : List Nat) : List (Nat × Nat) := (0, 0) :: diffs l

/-- Psalm 24 tune (KLCCL extraction, soprano). -/
def ps24 : List Nat := [64, 71, 67, 69, 69, 67, 66, 64, 64, 67, 69, 71, 74, 73, 73, 71, 71, 72, 71, 69, 67, 66, 64, 66, 64, 67, 67, 67, 69, 67, 66, 64, 62, 64, 71, 71, 67, 71, 69, 67, 66, 71, 69, 67, 66, 64, 67, 69, 66, 64]
/-- Psalm 62 tune, independently extracted. -/
def ps62 : List Nat := [64, 71, 67, 69, 69, 67, 66, 64, 64, 67, 69, 71, 74, 73, 73, 71, 71, 72, 71, 69, 67, 66, 64, 66, 64, 67, 67, 67, 69, 67, 66, 64, 62, 64, 71, 71, 67, 71, 69, 67, 66, 71, 69, 67, 66, 64, 67, 69, 66, 64]
/-- Psalm 95 tune, independently extracted. -/
def ps95 : List Nat := [64, 71, 67, 69, 69, 67, 66, 64, 64, 67, 69, 71, 74, 73, 73, 71, 71, 72, 71, 69, 67, 66, 64, 66, 64, 67, 67, 67, 69, 67, 66, 64, 62, 64, 71, 71, 67, 71, 69, 67, 66, 71, 69, 67, 66, 64, 67, 69, 66, 64]
/-- Psalm 111 tune, independently extracted. -/
def ps111 : List Nat := [64, 71, 67, 69, 69, 67, 66, 64, 64, 67, 69, 71, 74, 73, 73, 71, 71, 72, 71, 69, 67, 66, 64, 66, 64, 67, 67, 67, 69, 67, 66, 64, 62, 64, 71, 71, 67, 71, 69, 67, 66, 71, 69, 67, 66, 64, 67, 69, 66, 64]

/-- Literature four-way contrafactum 24/62/95/111: identical interval
    sequences, sequence level. -/
theorem contrafactum_24_62 : intervalValues ps24 = intervalValues ps62 := by decide
theorem contrafactum_24_95 : intervalValues ps24 = intervalValues ps95 := by decide
theorem contrafactum_24_111 : intervalValues ps24 = intervalValues ps111 := by decide

/-- Psalm 66 tune (KLCCL, written once). -/
def ps66 : List Nat := [67, 64, 62, 67, 67, 69, 72, 71, 69, 74, 71, 71, 67, 72, 71, 69, 67, 67, 64, 62, 67, 67, 69, 72, 71, 69, 74, 72, 71, 69, 67, 67, 66, 67, 74, 74, 72, 71, 69, 67, 66, 64, 62, 62, 67, 67, 66, 64, 67, 69, 71, 67, 67, 69, 71, 67, 72, 72, 71, 69, 74, 72, 71, 69, 67, 67, 66, 67]
/-- Psalm 98 tune (KLCCL extraction). -/
def ps98 : List Nat := [67, 64, 62, 67, 67, 69, 72, 71, 69, 74, 71, 71, 67, 72, 71, 69, 67, 67, 64, 62, 67, 67, 69, 72, 71, 69, 74, 72, 71, 69, 67, 67, 66, 67, 74, 74, 72, 71, 69, 67, 66, 64, 62, 62, 67, 67, 66, 64, 67, 69, 71, 67, 67, 69, 71, 67, 72, 72, 71, 69, 74, 72, 71, 69, 67, 67, 66, 67]
/-- Psalm 118 tune (KLCCL extraction). -/
def ps118 : List Nat := [67, 64, 62, 67, 67, 69, 72, 71, 69, 74, 71, 71, 67, 72, 71, 69, 67, 67, 64, 62, 67, 67, 69, 72, 71, 69, 74, 72, 71, 69, 67, 67, 66, 67, 74, 74, 72, 71, 69, 67, 66, 64, 62, 62, 67, 67, 66, 64, 67, 69, 71, 67, 67, 69, 71, 67, 72, 72, 71, 69, 74, 72, 71, 69, 67, 67, 66, 67]

/-- 66/98/118 identical on interval in the KLCCL edition (frozen-41
    Psalm 66 tenor writes the tune nearly twice; see results). -/
theorem contrafactum_66_98 : intervalValues ps66 = intervalValues ps98 := by decide
theorem contrafactum_66_118 : intervalValues ps66 = intervalValues ps118 := by decide

/-- Psalm 30 / 76 / 139: raw interval differs (Korean syllable split),
    run-length pitch sequence identical. Run-length pitches: -/
def runPitch : List Nat -> List Nat
  | [] => []
  | [a] => [a]
  | a :: b :: rest => if a = b then runPitch (b :: rest) else a :: runPitch (b :: rest)

def ps30 : List Nat := [67, 65, 64, 62, 62, 62, 64, 65, 67, 72, 72, 69, 72, 71, 69, 69, 67, 67, 64, 65, 67, 67, 69, 72, 71, 67, 72, 71, 72, 74, 72, 71, 72, 72, 71, 69, 67, 69, 67, 65, 64, 62, 67, 69, 71, 72, 71, 69, 67, 66, 67]
def ps139 : List Nat := [67, 65, 64, 62, 62, 64, 65, 67, 72, 72, 69, 72, 71, 69, 69, 67, 67, 64, 65, 67, 67, 69, 72, 71, 67, 72, 71, 72, 74, 72, 71, 72, 72, 71, 69, 67, 69, 67, 65, 64, 62, 67, 69, 71, 72, 71, 69, 67, 66, 67]

theorem contrafactum_30_139_run :
    intervalValues (runPitch ps30) = intervalValues (runPitch ps139) := by decide
theorem raw_30_139_differ :
    intervalValues ps30 ≠ intervalValues ps139 := by decide

/-- Honest limit, witnessed: Psalms 39 and 106 share a run-interval
    Lite pin ((42, 21)) yet their run-interval sequences differ.
    Pin equality does not imply contrafactum. -/
def ps39 : List Nat := [64, 64, 65, 67, 69, 67, 67, 72, 72, 71, 72, 72, 72, 72, 71, 69, 67, 66, 67, 67, 69, 69, 71, 67, 72, 71, 69, 69, 67, 64, 67, 69, 72, 71, 69, 68, 69, 64, 65, 65, 64, 62, 62, 67, 67, 69, 71, 72, 72, 71, 69, 74, 72, 71, 71, 69]
def ps106 : List Nat := [74, 73, 71, 74, 73, 71, 71, 69, 69, 71, 74, 73, 69, 74, 73, 71, 71, 74, 73, 71, 69, 67, 66, 64, 62, 62, 66, 67, 69, 66, 67, 67, 66, 66, 69, 71, 73, 69, 74, 73, 71, 69, 69, 74, 74, 71, 69, 74, 73, 71]

theorem pin_collision_not_identity :
    intervalValues (runPitch ps39) ≠ intervalValues (runPitch ps106) := by decide

#print axioms contrafactum_24_62
#print axioms contrafactum_66_98
#print axioms contrafactum_30_139_run
#print axioms pin_collision_not_identity
