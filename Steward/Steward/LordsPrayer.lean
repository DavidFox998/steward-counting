/-
  Steward.LordsPrayer — first data package on the corpus API.

  Declared grain: word token for witness counts; marker position for
  thou/us geometry. Strata are never merged. NASB wording is not
  republished here: only derived marker positions/counts are carried,
  with the Lockman fence explicit in the source row. The underlying
  studies and paper are DOI 10.5281/zenodo.25459162.
-/
import Steward.Corpus
import Steward.Corpus.Alignment
import Steward.Corpus.TEI
import Steward.Census
import Steward.Receipt

namespace Steward.LordsPrayer

open Steward.Corpus

def versionDOI : String := "10.5281/zenodo.25459162"

def grain : Grain :=
  ⟨"word token / marker position",
   "declared Lord's Prayer witnesses and marker strata",
   "doxology except where a separate stratum is named; NASB wording"⟩

/-- Source rows pin the study files from which this package's data
    were transcribed. Rights travel with each row. -/
def greekSource : Source :=
  ⟨"lords-prayer-greek-structure", "Greek Matthew structure study",
   "https://github.com/DavidFox998/steward-counting/blob/main/Studies/LordsPrayerStructure.lean",
   "7b954a994f21eceb0dbeeee92bbb7b26e42846f6388d31e990d35b4689ea2c0e",
   .publicDomain, "Greek text public domain; Steward Counting encoding"⟩

def aramaicSource : Source :=
  ⟨"lords-prayer-aramaic", "Peshitta/Greek Aramaic comparison study",
   "https://github.com/DavidFox998/steward-counting/blob/main/Studies/LordsPrayerAramaic.lean",
   "6038639c8166d90209933efb025e2e2cedaa93a3bb540444aa79a9abdd38e34a",
   .mit, "Peshitta via ETCBC syrnt (MIT), credited"⟩

def nasbDerivedSource : Source :=
  ⟨"lords-prayer-nasb-derived", "NASB derived marker positions only",
   "https://github.com/DavidFox998/steward-counting/blob/main/Studies/LordsPrayerNASB.lean",
   "9b1f0a8a71705daff348a2cd136aa826830ace1edec26a09dba2d35fc00bbcf2",
   .permissionRequired,
   "NASB text © The Lockman Foundation; wording excluded, derived numbers only"⟩

def boundarySource : Source :=
  ⟨"lords-prayer-boundary", "Greek/NASB/KJV boundary study",
   "https://github.com/DavidFox998/steward-counting/blob/main/Studies/LordsPrayerB1.lean",
   "23a7b89f79259c1f903e35f5bff66b888af0b24784ead1fcdb69e90f85141140",
   .publicDomain, "Greek and KJV public domain; NASB derived positions fenced"⟩

def sources : List Source :=
  [greekSource, aramaicSource, nasbDerivedSource, boundarySource]

def witnesses : List Witness :=
  [ ⟨"greek-matthew", "Greek Matthew 6:9-13", greekSource, "Greek", "New Testament"⟩,
    ⟨"greek-luke", "Greek Luke 11:2-4", aramaicSource, "Greek", "New Testament"⟩,
    ⟨"peshitta-matthew", "Peshitta Matthew 6:9-13", aramaicSource, "Syriac", "Peshitta"⟩,
    ⟨"peshitta-luke", "Peshitta Luke 11:2-4", aramaicSource, "Syriac", "Peshitta"⟩,
    ⟨"nasb-matthew-derived", "NASB Matthew derived markers", nasbDerivedSource, "English", "NASB"⟩,
    ⟨"kjv-matthew", "KJV Matthew marker stratum", boundarySource, "English", "KJV"⟩ ]

/-- Witness census row. Petition inventory is tradition-labelled
    data; absent petitions are recorded, never repaired. -/
structure WitnessSummary where
  witnessId : String
  words : Nat
  letters : Nat
  petitions : Nat
deriving DecidableEq, Repr

def witnessSummaries : List WitnessSummary :=
  [ ⟨"greek-matthew", 61, 281, 7⟩,
    ⟨"greek-luke", 44, 213, 5⟩,
    ⟨"peshitta-matthew", 44, 188, 7⟩,
    ⟨"peshitta-luke", 43, 180, 7⟩ ]

theorem witness_census :
    witnessSummaries.map (fun w => (w.words, w.letters, w.petitions)) =
      [(61, 281, 7), (44, 213, 5), (44, 188, 7), (43, 180, 7)] := by decide

/-- Inventory isomorphism fails: Greek Luke has five of seven. -/
theorem petition_inventory_not_uniform :
    witnessSummaries.map WitnessSummary.petitions = [7, 5, 7, 7] := by decide

/-- Marker strata. Positions are one-based word positions. -/
def greekMarkers : List Nat := [6, 14, 18, 22, 31, 35, 39, 42, 45, 49, 53, 58]
def nasbMarkers : List Nat := [6, 14, 16, 19, 31, 34, 39, 40, 43, 47, 53, 58]
def kjvMarkers : List Nat := [7, 15, 17, 20, 32, 35, 40, 41, 44, 46, 50, 56]

def greekThou : List Nat := [14, 18, 22]
def nasbThou : List Nat := [14, 16, 19]
def kjvThou : List Nat := [15, 17, 20]

def overlap (a b : List Nat) : List Nat := a.filter fun x => b.contains x

def hingeSplit (markers : List Nat) : Nat × Nat × Nat :=
  ((markers.filter fun x => x < 31).length,
   (markers.filter fun x => x = 31).length,
   (markers.filter fun x => 31 < x).length)

theorem marker_counts :
    greekMarkers.length = 12 ∧ nasbMarkers.length = 12 ∧
      kjvMarkers.length = 12 := by decide

theorem thou_us_ratio :
    greekThou.length = 3 ∧ nasbThou.length = 3 ∧ kjvThou.length = 3 ∧
      greekMarkers.length = 4 * greekThou.length := by decide

theorem greek_nasb_overlap :
    overlap greekMarkers nasbMarkers = [6, 14, 31, 39, 53, 58] := by decide

theorem greek_kjv_overlap :
    overlap greekMarkers kjvMarkers = [35] := by decide

theorem nasb_kjv_overlap :
    overlap nasbMarkers kjvMarkers = [40] := by decide

theorem hinge_splits :
    hingeSplit greekMarkers = (4, 1, 7) ∧
    hingeSplit nasbMarkers = (4, 1, 7) ∧
    hingeSplit kjvMarkers = (4, 0, 8) := by decide

/-- Greek Matthew verse tokens, public-domain stratum, as apparatus
    entries. No preferred witness is declared. -/
def greekMatthewVerses : List (Nat × List String) :=
  [ (9, ["ουτως", "ουν", "προσευχεσθε", "υμεις", "πατερ", "ημων", "ο", "εν",
         "τοις", "ουρανοις", "αγιασθητω", "το", "ονομα", "σου"]),
    (10, ["ελθετω", "η", "βασιλεια", "σου", "γενηθητω", "το", "θελημα",
          "σου", "ως", "εν", "ουρανω", "και", "επι", "γης"]),
    (11, ["τον", "αρτον", "ημων", "τον", "επιουσιον", "δος", "ημιν", "σημερον"]),
    (12, ["και", "αφες", "ημιν", "τα", "οφειληματα", "ημων", "ως", "και",
          "ημεις", "αφηκαμεν", "τοις", "οφειλεταις", "ημων"]),
    (13, ["και", "μη", "εισενεγκης", "ημας", "εις", "πειρασμον", "αλλα",
          "ρυσαι", "ημας", "απο", "του", "πονηρου"]) ]

def greekMatthewEntries : List ApparatusEntry :=
  greekMatthewVerses.map fun verse =>
    let unit : UnitRef :=
      ⟨"lords-prayer", "Matthew", 6, verse.1, verse.1 - 8⟩
    ⟨unit,
     [⟨"greek-matthew", unit,
       verse.2.map fun surface => ⟨surface, none, none, []⟩⟩],
     none⟩

theorem greek_matthew_entry_count : greekMatthewEntries.length = 5 := by decide

theorem greek_matthew_token_count :
    (greekMatthewEntries.bind ApparatusEntry.readings |>.map
      (fun reading => reading.tokens.length)).foldl (· + ·) 0 = 61 := by
  decide

theorem greek_matthew_no_preferred :
    greekMatthewEntries.all
      (fun entry => entry.preferredWitness.isNone) = true := by decide

/-- The package is publishable under the corpus API: DOI present,
    sources and witnesses pinned, no empty apparatus entry. -/
def package : Package :=
  ⟨"Steward.LordsPrayer", versionDOI, grain, sources, witnesses,
   greekMatthewEntries⟩

theorem package_publishable : package.publishable = true := by decide

/-- Mechanical marker-position alignment example. Completeness is
    inherited from the alignment API; semantic correspondence is
    not claimed. -/
def markerTokens (markers : List Nat) : List Token :=
  markers.map fun position => ⟨toString position, none, some (toString position), []⟩

theorem greek_nasb_marker_alignment_complete :
    Alignment.Complete
      (Alignment.zipAlign (markerTokens greekMarkers)
        (markerTokens nasbMarkers))
      (markerTokens greekMarkers) (markerTokens nasbMarkers) :=
  Alignment.zipAlign_complete _ _

/-- TEI export of the first Greek Matthew entry has no lemma,
    because no preferred witness was declared. -/
theorem first_entry_tei_no_lem :
    (greekMatthewEntries.head?.map
      (fun entry => (TEI.fromApparatus entry).lem)) = some none := by decide

def censusReceipt : Receipt :=
  ⟨"Steward.LordsPrayer", versionDOI, grain, .proved,
   "6038639c8166d90209933efb025e2e2cedaa93a3bb540444aa79a9abdd38e34a",
   "Four-witness census and marker geometry as declared",
   ["Petition inventory isomorphism FAIL: Greek Luke 5/7",
    "KJV hinge FAIL: split (4,0,8), not (4,1,7)",
    "NASB wording excluded under Lockman fence"]⟩

theorem census_receipt_valid :
    Steward.ReceiptCheck.valid censusReceipt = true := by decide

end Steward.LordsPrayer
