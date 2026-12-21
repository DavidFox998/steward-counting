/-
  Steward.Psalter.Census — Psalter census data package.

  Declared grain, stated before counting: psalm is the unit for the
  five-book partition; verse and main-text token (`<w>`, note-words
  excluded) for the text census; exact interval sequence for tune
  identity. Tradition-labelled collections are labelled as such;
  attribution is textual fact, not authorship proof.

  Text census source: WLC 4.20 via OSHB `Ps.xml`, frozen
  SHA-256 f8ca52eb…ec334, public-domain text. Tune data and its
  licence carve-out (109 KLCCL CC0 + 41 Goudimel CC BY-NC-SA, note
  at Talitha's gate) live in `Steward.Psalter.Tunes`; this module
  carries the census ledger over both layers and ties them together.
  Cite the flagship: DOI 10.5281/zenodo.25201011.
-/
import Steward.Corpus
import Steward.Census
import Steward.Receipt
import Steward.Psalter.Tunes
import Steward.Psalter.Contrafactum

set_option maxRecDepth 16384
namespace Steward.PsalterCensus

open Steward.Corpus

def versionDOI : String := "10.5281/zenodo.25201011"

def grain : Grain :=
  ⟨"psalm / verse / main-text token / exact interval sequence",
   "150 psalms, WLC main text, 150 Genevan tunes as declared",
   "note-words (qere layer, counted separately); LXX Psalm 151"⟩

def textSource : Source :=
  ⟨"wlc-ps-xml-f8ca52eb",
   "WLC 4.20 via OSHB Ps.xml (Psalms)",
   "https://github.com/openscriptures/morphhb",
   "f8ca52eb40aff5bbcc69f5d9a4e6a668d93a5756d616e233986fa6602abec334",
   .publicDomain,
   "Westminster Leningrad Codex text public domain; OSHB encoding credited"⟩

/-- Tune source row: the carve-out travels with the data and is not
    relicensed here. Licence note remains at Talitha's gate. -/
def tuneSource : Source :=
  ⟨"genevan-tunes-declared",
   "150 Genevan tunes, declared (pitch, ticks) data",
   "https://github.com/DavidFox998/steward-counting/tree/main/Steward/Steward/Psalter",
   "9a330da354cdc19ec628ee8f3860a6d19349ab56647418012f837e81ad328c2d",
   .ccByNcSa "4.0",
   "109 KLCCL edited scores CC0; 41 Goudimel tenor transcriptions CC BY-NC-SA (licence note at Talitha's gate); carve-out not relicensed"⟩

def sources : List Source := [textSource, tuneSource]

def witnesses : List Witness :=
  [ ⟨"wlc-psalms", "Psalms in pinned WLC encoding", textSource,
      "Hebrew", "Masoretic"⟩,
    ⟨"genevan-psalter", "Genevan Psalter tunes as declared", tuneSource,
      "Music", "Genevan"⟩ ]

/-- Five-book partition: psalms and verses per book. -/
structure BookRow where
  book : Nat
  firstPsalm : Nat
  lastPsalm : Nat
  psalms : Nat
  verses : Nat
deriving DecidableEq, Repr

def fiveBooks : List BookRow :=
  [ ⟨1, 1, 41, 41, 637⟩,
    ⟨2, 42, 72, 31, 495⟩,
    ⟨3, 73, 89, 17, 368⟩,
    ⟨4, 90, 106, 17, 323⟩,
    ⟨5, 107, 150, 44, 704⟩ ]

theorem five_book_partition :
    (fiveBooks.map BookRow.psalms).foldl (· + ·) 0 = 150 ∧
    (fiveBooks.map BookRow.verses).foldl (· + ·) 0 = 2527 ∧
    fiveBooks.map BookRow.lastPsalm = [41, 72, 89, 106, 150] := by
  decide

/-- Text census headline. Tokens are main-text `<w>`; the 70
    note-words are the qere layer, counted separately. Letters from
    the Leningrad census Psalms row (same pinned text family). -/
structure TextCensus where
  psalms : Nat
  verses : Nat
  tokens : Nat
  letters : Nat
  qereWords : Nat
  qereLetters : Nat
deriving DecidableEq, Repr

def textCensus : TextCensus := ⟨150, 2527, 19587, 78833, 70, 323⟩

theorem text_census :
    textCensus.psalms = 150 ∧ textCensus.verses = 2527 ∧
    textCensus.tokens = 19587 ∧ textCensus.letters = 78833 ∧
    19657 - textCensus.qereWords = textCensus.tokens := by decide

/-- Doxology endings are exactly the five book ends. -/
def doxologyEnds : List Nat := [41, 72, 89, 106, 150]

theorem doxology_ends_are_book_ends :
    doxologyEnds = fiveBooks.map BookRow.lastPsalm := by decide

/-- Tradition-labelled collections, labelled as such. Ranges are
    inclusive psalm numbers; counts are proved from the range data. -/
structure Collection where
  name : String
  first : Nat
  last : Nat
  traditionLabelled : Bool
deriving DecidableEq, Repr

def collections : List Collection :=
  [ ⟨"Songs of Ascents", 120, 134, true⟩,
    ⟨"Hallel", 113, 118, true⟩,
    ⟨"Hallelujah frame", 146, 150, false⟩,
    ⟨"Elohistic panel", 42, 83, true⟩ ]

theorem collection_counts :
    collections.map (fun c => c.last + 1 - c.first) = [15, 6, 5, 42] := by
  decide

/-- Primary superscription attribution. Textual fact, not authorship.
    David 72 primary; the לדוד scan finds 74, traditional titles 73
    excluding the Psalm 144 incipit — all three numbers printed. -/
structure Attribution where
  name : String
  psalms : Nat
deriving DecidableEq, Repr

def attributions : List Attribution :=
  [ ⟨"David", 72⟩, ⟨"Asaph", 12⟩, ⟨"Korah", 11⟩, ⟨"Jeduthun", 2⟩,
    ⟨"Solomon", 2⟩, ⟨"Moses", 1⟩, ⟨"Ethan", 1⟩,
    ⟨"genre-only", 27⟩, ⟨"untitled", 22⟩ ]

theorem attribution_partition :
    (attributions.map Attribution.psalms).foldl (· + ·) 0 = 150 := by
  decide

/-- Divine-name census, primary panel. Lemma-segment counting, main
    text only; referent not adjudicated. Secondary panels are kept
    separate in the study and never merged into this total. -/
structure DivineName where
  name : String
  occurrences : Nat
  psalmsContaining : Nat
deriving DecidableEq, Repr

def divineNames : List DivineName :=
  [ ⟨"YHWH", 687, 130⟩, ⟨"Yah", 43, 23⟩, ⟨"Elohim", 362, 100⟩,
    ⟨"Eloah", 7, 6⟩, ⟨"Adonai", 55, 33⟩, ⟨"El", 77, 47⟩,
    ⟨"Shaddai", 2, 2⟩, ⟨"Elyon", 20, 17⟩, ⟨"Tzevaot", 16, 9⟩ ]

theorem divine_name_total :
    (divineNames.map DivineName.occurrences).foldl (· + ·) 0 = 1269 := by
  decide

/-- YHWH absent from exactly 20 psalms; Elohim present in 18 of them.
    Printed as data gives; no repair. -/
def yhwhAbsent : List Nat :=
  [43, 44, 45, 49, 51, 52, 53, 57, 60, 61, 62, 63, 65, 66, 67, 73,
   77, 82, 114, 150]

theorem yhwh_absent_count : yhwhAbsent.length = 20 ∧ 150 - 20 = 130 := by
  decide

/-- Elohistic inversion, lemma counts (superseding the earlier
    token-prefix panel): Elohim/YHWH in Book I, panel 42–83, and
    90–150. The inversion stands under both panels. -/
def elohisticPanel : List (String × Nat × Nat) :=
  [("Book I", 48, 278), ("42-83", 245, 40), ("90-150", 53, 338)]

theorem elohistic_inversion :
    elohisticPanel.map (fun r => decide (r.2.1 > r.2.2)) = [false, true, false] := by
  decide

/-- Tune census, tied to the kernel theorems of the declared data:
    150 tunes, 20 contrafactum classes, 44 members, 106 unique,
    126 distinct interval sequences, completeness proved. -/
theorem tune_census :
    StewardPsalter.psalter.length = 150 ∧
    StewardPsalter.collisionClasses.length = 20 ∧
    150 - 44 = 106 :=
  ⟨StewardPsalter.psalter_length, StewardPsalter.census_class_count,
   by decide⟩

theorem tune_census_completeness :
    (StewardPsalter.dedupEq
      (StewardPsalter.psalter.map StewardPsalter.intervals)).length = 126 :=
  StewardPsalter.census_completeness

/-- Book-level apparatus entries over the five-book partition, no
    preferred witness declared. -/
def bookEntries : List ApparatusEntry :=
  fiveBooks.map fun b =>
    let unit : UnitRef := ⟨"psalter", "Psalms", b.book, 0, b.book⟩
    ⟨unit,
     [⟨"wlc-psalms", unit,
       [⟨"book", none, none, [b.psalms, b.verses]⟩]⟩],
     none⟩

theorem book_entries_no_preferred :
    bookEntries.all (fun e => e.preferredWitness.isNone) = true ∧
    bookEntries.length = 5 := by decide

def package : Package :=
  ⟨"Steward.Psalter.Census", versionDOI, grain, sources, witnesses,
   bookEntries⟩

theorem package_publishable : package.publishable = true := by decide

def censusReceipt : Receipt :=
  ⟨"Steward.Psalter.Census", versionDOI, grain, .proved,
   "f8ca52eb40aff5bbcc69f5d9a4e6a668d93a5756d616e233986fa6602abec334",
   "Five-book partition, text census, attribution, divine names, tune census",
   ["Rhythm separates inside contrafactum classes [24,62,95,111], [98,118], [117,127]",
    "Tune-sharing crosses superscription attribution in 12 of 20 classes",
    "Goudimel 41 tunes CC BY-NC-SA carve-out; licence note at Talitha's gate"]⟩

theorem census_receipt_valid :
    Steward.ReceiptCheck.valid censusReceipt = true := by decide

end Steward.PsalterCensus
