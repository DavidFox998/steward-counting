/-
  Steward.Corpus — verified empirical-corpus foundation.

  The dependency moat is not a subject. It is the canonical, pinned,
  licence-fenced representation of witnesses, units, readings, and
  provenance that downstream work imports instead of reconstructing.
-/
import Steward.Core

namespace Steward.Corpus

/-- Rights travel with every source; a corpus without a rights row
    is not publishable in this API. -/
inductive Rights where
  | publicDomain
  | cc0
  | ccBy (version : String)
  | ccBySa (version : String)
  | ccByNcSa (version : String)
  | apache2
  | mit
  | permissionRequired
  | privateUse
deriving DecidableEq, Repr

/-- A pinned source: exact bytes are identified by hash, never by
    title alone. -/
structure Source where
  id : String
  title : String
  uri : String
  sha256 : String
  rights : Rights
  attribution : String
deriving Repr

def Source.pinned (s : Source) : Bool :=
  !s.id.isEmpty && !s.sha256.isEmpty && !s.attribution.isEmpty

/-- A witness is one attesting source/tradition/edition. Witnesses
    are never silently merged. -/
structure Witness where
  id : String
  label : String
  source : Source
  language : String
  tradition : String
deriving Repr

/-- Canonical address of a counted unit. `ordinal` is the stable
    position inside the declared corpus order. -/
structure UnitRef where
  corpus : String
  book : String
  chapter : Nat
  verse : Nat
  ordinal : Nat
deriving DecidableEq, Repr

/-- One token/segment at the declared grain. Lemma and Strong-style
    addresses are optional data, not interpretation. -/
structure Token where
  surface : String
  lemmaId : Option Nat := none
  addressId : Option String := none
  values : List Int := []
deriving Repr

def Token.pin (t : Token) : Pin := pairPin t.values

/-- A reading attested by exactly one witness at one unit. -/
structure Reading where
  witnessId : String
  unit : UnitRef
  tokens : List Token
deriving Repr

def Reading.pin (r : Reading) : Pin :=
  pairPin (r.tokens.bind Token.values)

/-- An apparatus entry: all readings at a unit, with no preferred
    reading unless an editor explicitly declares one. This is the
    no-repair rule as a data type. -/
structure ApparatusEntry where
  unit : UnitRef
  readings : List Reading
  preferredWitness : Option String := none
deriving Repr

def ApparatusEntry.witnessIds (e : ApparatusEntry) : List String :=
  e.readings.map Reading.witnessId

/-- A corpus package: sources, witnesses, entries, and the grain
    declared before counting. -/
structure Package where
  name : String
  versionDOI : String
  grain : Grain
  sources : List Source
  witnesses : List Witness
  entries : List ApparatusEntry
deriving Repr

def Package.publishable (p : Package) : Bool :=
  !p.versionDOI.isEmpty &&
  p.sources.all Source.pinned &&
  p.witnesses.all (fun w => w.source.pinned) &&
  p.entries.all (fun e => !e.readings.isEmpty)

theorem publishable_doi {p : Package} (h : p.publishable = true) :
    p.versionDOI ≠ "" := by
  simp only [Package.publishable, Bool.and_eq_true, Bool.not_eq_true] at h
  intro hempty
  rw [hempty] at h
  exact absurd h.1.1.1 (by decide)

theorem publishable_sources_pinned {p : Package}
    (h : p.publishable = true) :
    p.sources.all Source.pinned = true := by
  simp only [Package.publishable, Bool.and_eq_true] at h
  exact h.1.1.2

/-- Same pin, same hub. Hub membership nominates; it never proves
    textual identity. -/
def SameHub (a b : Reading) : Prop := a.pin = b.pin

theorem sameHub_refl (r : Reading) : SameHub r r := rfl
theorem sameHub_symm {a b : Reading} (h : SameHub a b) : SameHub b a := h.symm
theorem sameHub_trans {a b c : Reading}
    (hab : SameHub a b) (hbc : SameHub b c) : SameHub a c := hab.trans hbc

end Steward.Corpus
