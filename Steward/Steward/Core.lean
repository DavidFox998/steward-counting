/-
  Steward.Core — pins, declared grain, receipts, provenance.

  Part of Steward Counting (DavidFox998/steward-counting).
  Copyright 2026 David J. Fox (Entangled Technologies LLC).
  Licensed under the Apache License, Version 2.0. See NOTICE and
  LICENSE-MATRIX.md at the repository root for component carve-outs.

  Cite the exact version used, by its version DOI. The Psalter package
  built on this core is DOI 10.5281/zenodo.25201011.
  See CITE-STEWARD.md at the repository root.

  House discipline, encoded: declaration before counting; grain stated
  before any verdict; failures printed beside passes; no axiom, no
  sorry, no `:= True` sockets. The kernel decides.
-/

namespace Steward

/-- A pin: (length, total). The address of a counted unit.
    Every Pym is a hub keyed by its pin. -/
structure Pin where
  length : Nat
  total : Int
deriving DecidableEq, Repr

/-- Pair pin of a value list: (length, sum). -/
def pairPin (values : List Int) : Pin :=
  ⟨values.length, values.foldl (· + ·) 0⟩

/-- Weighted sum, position-weighted from 1. Order-sensitive:
    distinguishes permutations that share a pair pin. -/
def weighted : List Int → Int → Int
  | [], _ => 0
  | v :: rest, i => i * v + weighted rest (i + 1)

/-- Lite pin: (length, weighted sum mod 1,000,003). -/
def litePin (values : List Int) : Pin :=
  ⟨values.length, weighted values 1 % 1000003⟩

/-- Declared grain: the counting unit, stated before counting.
    A verdict without a declared grain measures the unit chosen,
    not the material. -/
structure Grain where
  unit : String
  inclusion : String
  exclusion : String
deriving Repr

/-- Claim label. Every published number carries exactly one.
    Measured is never relabeled Proved. -/
inductive ClaimLabel where
  | proved
  | measured
  | cited
  | declared
deriving DecidableEq, Repr

/-- A receipt: one counted claim with its provenance chain.
    `sourceHash` pins the exact source bytes counted;
    `failures` prints beside the pass, never instead of it. -/
structure Receipt where
  packageName : String
  versionDOI : String
  grain : Grain
  label : ClaimLabel
  sourceHash : String
  statement : String
  failures : List String
deriving Repr

/-- A receipt is complete only when its DOI and source hash are
    present. Incomplete receipts do not publish. -/
def Receipt.complete (r : Receipt) : Bool :=
  !r.versionDOI.isEmpty && !r.sourceHash.isEmpty

theorem pairPin_length (values : List Int) :
    (pairPin values).length = values.length := rfl

theorem litePin_length (values : List Int) :
    (litePin values).length = values.length := rfl

theorem pairPin_nil : pairPin [] = ⟨0, 0⟩ := rfl

/-- Pins nominate; they do not prove identity. Two different lists
    can share a pair pin — identity is decided by sequence equality,
    never by pin equality alone. -/
theorem pairPin_not_injective :
    pairPin [1, 4] = pairPin [2, 3] ∧ [1, 4] ≠ [2, 3] := by decide

/-- The lite pin separates that same pair: order is visible to it. -/
theorem litePin_separates :
    litePin [1, 4] ≠ litePin [2, 3] := by decide

end Steward
