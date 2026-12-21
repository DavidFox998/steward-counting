/-
  Steward.LocusAdapter — neutral locus adapter.

  Lean_Scripture (Daniel Ari Friedman, Active Inference
  Institute, DOI 10.5281/zenodo.25168405) addresses corpus units
  by tradition-indexed loci: a tradition, a unit path, and a
  content uid. Steward addresses counted units by UnitRef:
  corpus, book, chapter, verse, ordinal. This adapter is the
  neutral meeting point: an external locus shape compatible with
  that addressing idea, mapped to UnitRef only through a
  caller-declared socket, with the uid carried in the receipt.

  Neutrality fences: no Lean_Scripture code or data is imported,
  copied, or bundled; no tradition mapping is asserted here —
  the socket declares it, and unmapped traditions/paths print
  as failures. An adapted edge is a declared correspondence in
  the address graph, never semantic identity. No axiom, no sorry.
-/
import Steward.AddressGraph

namespace Steward.LocusAdapter

open Steward.Corpus (UnitRef)

/-- External locus shape: tradition name, unit path, content uid.
    The uid is carried, never recomputed or trusted here. -/
structure ExternalLocus where
  tradition : String
  unitPath : List Nat
  uid : UInt64
deriving DecidableEq, Repr

/-- The mapping socket. Both halves are declared by the caller;
    `none` from either is a printed failure, not a guess. -/
structure MappingSocket where
  declaredBy : String
  traditionToCorpus : String → Option String
  pathToUnitRef : String → List Nat → Option UnitRef

def MappingSocket.complete (s : MappingSocket) : Bool :=
  !s.declaredBy.isEmpty

/-- Adapt one locus. Incomplete socket, unmapped tradition, or
    unmapped path is `none`. -/
def adapt (socket : MappingSocket) (locus : ExternalLocus) :
    Option UnitRef :=
  if socket.declaredBy = "" then none
  else
    (socket.traditionToCorpus locus.tradition).bind
      (fun corpus => socket.pathToUnitRef corpus locus.unitPath)

structure AdaptReceipt where
  locus : ExternalLocus
  adapted : Option UnitRef
  declaredBy : String
  failures : List String
  label : Steward.ClaimLabel
deriving Repr

/-- Receipt: the locus as received (uid included), the adapted
    address if any, and failures printed beside it. -/
def receiptOf (socket : MappingSocket) (locus : ExternalLocus) :
    AdaptReceipt :=
  match adapt socket locus with
  | some u => ⟨locus, some u, socket.declaredBy, [], .measured⟩
  | none =>
    ⟨locus, none, socket.declaredBy,
     ["locus: unmapped tradition or path: " ++ locus.tradition],
     .measured⟩

theorem receipt_carries_uid (socket : MappingSocket)
    (locus : ExternalLocus) :
    (receiptOf socket locus).locus.uid = locus.uid := by
  unfold receiptOf
  split <;> rfl

theorem incomplete_socket_adapts_nothing
    (socket : MappingSocket) (h : socket.declaredBy = "")
    (locus : ExternalLocus) :
    adapt socket locus = none := by
  simp [adapt, h]

/-- Declared correspondence edge from an adapted locus to a
    Steward address. Kind is alignment — a declared linkage in
    the address graph, not identity of readings. -/
def edgeOf (socket : MappingSocket) (locus : ExternalLocus)
    (target : UnitRef) :
    Option Steward.AddressGraph.Edge :=
  (adapt socket locus).map (fun source =>
    ⟨source, target, .alignment, socket.declaredBy⟩)

theorem edge_kind_is_alignment (socket : MappingSocket)
    (locus : ExternalLocus) (target : UnitRef)
    (e : Steward.AddressGraph.Edge)
    (h : edgeOf socket locus target = some e) :
    e.kind = .alignment := by
  unfold edgeOf at h
  cases hadapt : adapt socket locus with
  | none => simp [hadapt] at h
  | some source =>
    simp [hadapt] at h
    rw [← h]

/-! ## Example socket (declared, illustrative)

A minimal caller declaration: one tradition mapped, paths of
the form [chapter, verse] mapped into a named book. Everything
else is unmapped and prints. This asserts nothing about any
real corpus; it shows the socket shape. -/

def exampleSocket : MappingSocket :=
  ⟨"Steward example declaration",
   fun t => if t = "example-tradition" then some "example-corpus"
            else none,
   fun corpus path =>
     match path with
     | [chapter, verse] =>
       some ⟨corpus, "ExampleBook", chapter, verse, 0⟩
     | _ => none⟩

theorem example_adapts :
    adapt exampleSocket ⟨"example-tradition", [1, 1], 42⟩ =
      some ⟨"example-corpus", "ExampleBook", 1, 1, 0⟩ := by
  decide

theorem unmapped_tradition_is_none :
    adapt exampleSocket ⟨"unmapped-tradition", [1, 1], 42⟩ =
      none := by decide

theorem unmapped_path_is_none :
    adapt exampleSocket ⟨"example-tradition", [1], 42⟩ =
      none := by decide

theorem unmapped_receipt_prints_failure :
    (receiptOf exampleSocket
      ⟨"unmapped-tradition", [1, 1], 42⟩).failures.length = 1 := by
  decide

end Steward.LocusAdapter
