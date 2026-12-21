/-
  Steward.AddressGraph — canonical addresses across corpora.

  Nodes are declared unit addresses. Edges are declared
  correspondences (alignment, parallel, citation, same-hub
  nomination), never semantic identity by themselves. A path is
  evidence of declared linkage; interpretation remains outside
  the kernel.
-/
import Steward.Corpus

namespace Steward.AddressGraph

open Steward.Corpus

inductive EdgeKind where
  | alignment
  | parallel
  | citation
  | sameHubNomination
  | witnessOf
deriving DecidableEq, Repr

structure Edge where
  source : UnitRef
  target : UnitRef
  kind : EdgeKind
  declaredBy : String
deriving DecidableEq, Repr

structure Graph where
  nodes : List UnitRef
  edges : List Edge
deriving Repr

def Graph.outgoing (g : Graph) (u : UnitRef) : List Edge :=
  g.edges.filter (fun e => e.source = u)

def Graph.incoming (g : Graph) (u : UnitRef) : List Edge :=
  g.edges.filter (fun e => e.target = u)

def Graph.degree (g : Graph) (u : UnitRef) : Nat :=
  (g.outgoing u).length + (g.incoming u).length

/-- Every edge endpoint is accounted for when both endpoints are
    declared nodes. This is a completeness check, not a truth
    claim about the correspondence. -/
def Graph.wellFormed (g : Graph) : Bool :=
  g.edges.all (fun e => g.nodes.contains e.source && g.nodes.contains e.target)

theorem wellFormed_edges_declared {g : Graph}
    (h : g.wellFormed = true) {e : Edge} (he : e ∈ g.edges) :
    e.source ∈ g.nodes ∧ e.target ∈ g.nodes := by
  unfold Graph.wellFormed at h
  have := List.all_eq_true.mp h e he
  simp only [Bool.and_eq_true] at this
  exact ⟨by simpa using this.1, by simpa using this.2⟩

/-- Reachability by declared edges only. Reflexive-transitive
    closure; no edge, no reach. -/
inductive Reachable (g : Graph) : UnitRef → UnitRef → Prop where
  | refl (u : UnitRef) : Reachable g u u
  | step {u v w : UnitRef} (e : Edge) (he : e ∈ g.edges)
      (hs : e.source = u) (ht : e.target = v)
      (rest : Reachable g v w) : Reachable g u w

theorem reachable_refl (g : Graph) (u : UnitRef) :
    Reachable g u u := Reachable.refl u

theorem reachable_trans {g : Graph} {u v w : UnitRef}
    (h₁ : Reachable g u v) (h₂ : Reachable g v w) :
    Reachable g u w := by
  induction h₁ with
  | refl _ => exact h₂
  | step e he hs ht _ ih => exact Reachable.step e he hs ht (ih h₂)

/-- Same-hub nomination is explicitly weaker than identity:
    the edge kind records nomination, and no theorem here
    promotes it to equality of readings. -/
def nominationEdge (a b : UnitRef) (declaredBy : String) : Edge :=
  ⟨a, b, .sameHubNomination, declaredBy⟩

theorem nomination_kind (a b : UnitRef) (d : String) :
    (nominationEdge a b d).kind = .sameHubNomination := rfl

end Steward.AddressGraph
