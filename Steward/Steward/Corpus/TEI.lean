/-
  Steward.Corpus.TEI — bridge to TEI parallel-segmentation apparatus.

  This is the declared subset needed for interchange: an `app` at a
  location, an optional `lem`, and witness-attributed `rdg` readings.
  Conversion preserves witness IDs and token surfaces. It does not
  silently choose a lemma: `lem` is present only when the Steward
  apparatus entry explicitly declares a preferred witness.
-/
import Steward.Corpus

namespace Steward.Corpus.TEI

open Steward.Corpus

/-- TEI `rdg`: witness IDs in `wit`, token surfaces in order. -/
structure Rdg where
  wit : List String
  tokens : List String
deriving DecidableEq, Repr

/-- TEI `app`: location, optional lemma, and variant readings. -/
structure App where
  loc : String
  lem : Option Rdg := none
  rdgs : List Rdg
deriving DecidableEq, Repr

def readingToRdg (reading : Reading) : Rdg :=
  ⟨[reading.witnessId], reading.tokens.map Token.surface⟩

def unitLoc (unit : UnitRef) : String :=
  unit.corpus ++ "/" ++ unit.book ++ "/" ++ toString unit.chapter ++
    ":" ++ toString unit.verse ++ "#" ++ toString unit.ordinal

/-- Export a Steward apparatus entry. The lemma is the explicitly
    preferred reading, if one was declared; otherwise none. -/
def fromApparatus (entry : ApparatusEntry) : App :=
  let lem := entry.preferredWitness.bind fun preferred =>
    (entry.readings.find? fun reading => reading.witnessId = preferred).map
      readingToRdg
  ⟨unitLoc entry.unit, lem, entry.readings.map readingToRdg⟩

theorem fromApparatus_rdgs_length (entry : ApparatusEntry) :
    (fromApparatus entry).rdgs.length = entry.readings.length := by
  simp [fromApparatus]

theorem fromApparatus_witnesses (entry : ApparatusEntry) :
    (fromApparatus entry).rdgs.map (fun rdg => rdg.wit) =
      entry.readings.map (fun reading => [reading.witnessId]) := by
  simp [fromApparatus, readingToRdg]

theorem fromApparatus_no_preferred_no_lem {entry : ApparatusEntry}
    (h : entry.preferredWitness = none) :
    (fromApparatus entry).lem = none := by
  simp [fromApparatus, h]

/-- Import the declared TEI subset at a supplied canonical unit.
    Multi-witness `rdg` elements are expanded into one Steward
    reading per witness; no witness is merged into another. Token
    lemma/address/value fields are absent in this TEI subset and are
    therefore left empty rather than invented. -/
def rdgToReadings (unit : UnitRef) (rdg : Rdg) : List Reading :=
  rdg.wit.map fun witnessId =>
    ⟨witnessId, unit, rdg.tokens.map fun surface => ⟨surface, none, none, []⟩⟩

def toApparatus (unit : UnitRef) (app : App) : ApparatusEntry :=
  ⟨unit, app.rdgs.bind (rdgToReadings unit),
    app.lem.bind fun lem => lem.wit.head?⟩

theorem rdgToReadings_length (unit : UnitRef) (rdg : Rdg) :
    (rdgToReadings unit rdg).length = rdg.wit.length := by
  simp [rdgToReadings]

theorem rdgToReadings_witnesses (unit : UnitRef) (rdg : Rdg) :
    (rdgToReadings unit rdg).map Reading.witnessId = rdg.wit := by
  cases rdg
  simp only [rdgToReadings, List.map_map, Function.comp_def]
  exact List.map_id _

theorem toApparatus_unit (unit : UnitRef) (app : App) :
    (toApparatus unit app).unit = unit := rfl

/-- XML escaping for the small rendered subset. -/
def escapeXml (text : String) : String :=
  (((text.replace "&" "&amp;").replace "<" "&lt;").replace ">" "&gt;").replace
    "\"" "&quot;"

def renderRdg (tag : String) (rdg : Rdg) : String :=
  "<" ++ tag ++ " wit=\"" ++
    escapeXml (String.intercalate " " (rdg.wit.map fun wit => "#" ++ wit)) ++
    "\">" ++ escapeXml (String.intercalate " " rdg.tokens) ++
    "</" ++ tag ++ ">"

/-- Render one TEI `app`. This is an export string, not a claim that
    arbitrary TEI can be parsed by this module. -/
def renderApp (app : App) : String :=
  "<app loc=\"" ++ escapeXml app.loc ++ "\">" ++
    (match app.lem with
     | none => ""
     | some lem => renderRdg "lem" lem) ++
    String.join (app.rdgs.map (renderRdg "rdg")) ++ "</app>"

end Steward.Corpus.TEI
