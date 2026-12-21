/-
  Steward.Corpus.Alignment — witness-to-witness token alignment.

  An alignment is data, not a repair: paired, source-only, and
  target-only tokens all remain visible. Completeness means the two
  projections recover the declared source and target token lists
  exactly, so every token is accounted for exactly once.
-/
import Steward.Corpus

namespace Steward.Corpus.Alignment

open Steward.Corpus

/-- One alignment step. `pair` does not assert semantic identity; it
    records an editor-declared correspondence. -/
inductive Op where
  | pair (source target : Token)
  | sourceOnly (source : Token)
  | targetOnly (target : Token)
deriving Repr

/-- Source projection of an alignment. -/
def sourceTokens : List Op → List Token
  | [] => []
  | .pair source _ :: rest => source :: sourceTokens rest
  | .sourceOnly source :: rest => source :: sourceTokens rest
  | .targetOnly _ :: rest => sourceTokens rest

/-- Target projection of an alignment. -/
def targetTokens : List Op → List Token
  | [] => []
  | .pair _ target :: rest => target :: targetTokens rest
  | .sourceOnly _ :: rest => targetTokens rest
  | .targetOnly target :: rest => target :: targetTokens rest

/-- An alignment is complete for two readings exactly when its
    projections recover both token lists. -/
def Complete (ops : List Op) (source target : List Token) : Prop :=
  sourceTokens ops = source ∧ targetTokens ops = target

theorem complete_source_length {ops : List Op} {source target : List Token}
    (h : Complete ops source target) :
    (sourceTokens ops).length = source.length := by rw [h.1]

theorem complete_target_length {ops : List Op} {source target : List Token}
    (h : Complete ops source target) :
    (targetTokens ops).length = target.length := by rw [h.2]

theorem sourceTokens_append (a b : List Op) :
    sourceTokens (a ++ b) = sourceTokens a ++ sourceTokens b := by
  induction a with
  | nil => rfl
  | cons op rest ih =>
      cases op <;> simp [sourceTokens, ih]

theorem targetTokens_append (a b : List Op) :
    targetTokens (a ++ b) = targetTokens a ++ targetTokens b := by
  induction a with
  | nil => rfl
  | cons op rest ih =>
      cases op <;> simp [targetTokens, ih]

theorem complete_append {a b : List Op}
    {source₁ target₁ source₂ target₂ : List Token}
    (ha : Complete a source₁ target₁)
    (hb : Complete b source₂ target₂) :
    Complete (a ++ b) (source₁ ++ source₂) (target₁ ++ target₂) := by
  constructor <;> simp [sourceTokens_append, targetTokens_append, ha.1, ha.2, hb.1, hb.2]

/-- Positional alignment: pair the common prefix, then expose every
    excess token as source-only or target-only. This is a declared
    mechanical baseline, not a semantic alignment claim. -/
def zipAlign : List Token → List Token → List Op
  | [], [] => []
  | source :: sources, [] => .sourceOnly source :: zipAlign sources []
  | [], target :: targets => .targetOnly target :: zipAlign [] targets
  | source :: sources, target :: targets =>
      .pair source target :: zipAlign sources targets

theorem zipAlign_complete :
    ∀ source target, Complete (zipAlign source target) source target
  | [], [] => ⟨by rfl, by rfl⟩
  | _ :: sources, [] =>
      let ih := zipAlign_complete sources []
      ⟨by simp [zipAlign, sourceTokens, ih.1],
       by simp [zipAlign, targetTokens, ih.2]⟩
  | [], _ :: targets =>
      let ih := zipAlign_complete [] targets
      ⟨by simp [zipAlign, sourceTokens, ih.1],
       by simp [zipAlign, targetTokens, ih.2]⟩
  | _ :: sources, _ :: targets =>
      let ih := zipAlign_complete sources targets
      ⟨by simp [zipAlign, sourceTokens, ih.1],
       by simp [zipAlign, targetTokens, ih.2]⟩

/-- Counts by operation class, for census tables over alignments. -/
structure Counts where
  pairs : Nat
  sourceOnly : Nat
  targetOnly : Nat
deriving DecidableEq, Repr

def counts : List Op → Counts
  | [] => ⟨0, 0, 0⟩
  | .pair _ _ :: rest =>
      let c := counts rest; ⟨c.pairs + 1, c.sourceOnly, c.targetOnly⟩
  | .sourceOnly _ :: rest =>
      let c := counts rest; ⟨c.pairs, c.sourceOnly + 1, c.targetOnly⟩
  | .targetOnly _ :: rest =>
      let c := counts rest; ⟨c.pairs, c.sourceOnly, c.targetOnly + 1⟩

theorem counts_source_length (ops : List Op) :
    (counts ops).pairs + (counts ops).sourceOnly =
      (sourceTokens ops).length := by
  induction ops with
  | nil => rfl
  | cons op rest ih =>
      cases op <;> simp [counts, sourceTokens] <;> omega

theorem counts_target_length (ops : List Op) :
    (counts ops).pairs + (counts ops).targetOnly =
      (targetTokens ops).length := by
  induction ops with
  | nil => rfl
  | cons op rest ih =>
      cases op <;> simp [counts, targetTokens] <;> omega

end Steward.Corpus.Alignment
