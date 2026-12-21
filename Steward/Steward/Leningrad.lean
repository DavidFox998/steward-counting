/-
  Steward.Leningrad — Leningrad Codex census data package.

  Declared grain, stated before counting: letters are U+05D0–U+05EA;
  words are maximal non-space runs, equal to morphhb `<w>` elements by
  pin construction. Written layer (ketiv) and read layer (qere) are
  counted separately; qere is never substituted into ketiv.

  This module carries the census table of the pinned encoding
  (openscriptures/morphhb, Westminster Leningrad Codex encoding,
  commit db6c5c9b) as importable data with kernel-checked sums.
  The verse-by-verse kernel census lives in `LeningradCodex/` in this
  repository; the paper draft lives in `LeningradHerOwnMap/`.

  MINT GATE, encoded honestly: the Leningrad paper/package is NOT
  minted. `versionDOI` is empty, the package is therefore not
  publishable under the corpus API, and the receipt is incomplete.
  Exact-package approval and the six method adoptions remain David's
  ruling. Nothing here creates a DOI or a citable release.
-/
import Steward.Corpus
import Steward.Census
import Steward.Receipt

set_option maxRecDepth 16384
namespace Steward.Leningrad

open Steward.Corpus

/-- No DOI: not minted. The empty string is the gate, in type. -/
def versionDOI : String := ""

def grain : Grain :=
  ⟨"letter (U+05D0-U+05EA) / word (maximal non-space run = <w>)",
   "pinned morphhb/WLC encoding, codex book order, ketiv and qere separate",
   "marginal Masorah marks and damage marks (absent from encoding); qere substitution"⟩

/-- Pinned written/read-layer source. Hebrew text public domain;
    morphhb encoding layers CC BY 4.0, attribution to Open Scriptures.
    Attribution line to finalize at mint (LICENSE-MATRIX.md). -/
def wlcSource : Source :=
  ⟨"morphhb-wlc-db6c5c9b",
   "openscriptures/morphhb Westminster Leningrad Codex encoding",
   "https://github.com/openscriptures/morphhb",
   "fcae24c0e1209e43fef97171e50e48b7c95f5c223021722483a361bb453b4e89",
   .ccBy "4.0",
   "Hebrew text public domain; morphhb encoding © Open Scriptures, CC BY 4.0 layers; attribution line to finalize at mint"⟩

/-- Second Torah witness: Miqra according to the Masorah (Aleppo
    tradition), same pinned morphhb commit. -/
def mamSource : Source :=
  ⟨"morphhb-mam-torah-db6c5c9b",
   "Miqra according to the Masorah, Torah, via morphhb MAPM",
   "https://github.com/openscriptures/morphhb",
   "740aedbb50651eaa8384dce93177a4244bb359f3e51f6a66dd51cd7f316d3e65",
   .ccBy "4.0",
   "MAM text via Open Scriptures morphhb, CC BY 4.0 layers; attribution line to finalize at mint"⟩

def sources : List Source := [wlcSource, mamSource]

def witnesses : List Witness :=
  [ ⟨"leningrad-wlc", "Leningrad Codex via pinned morphhb/WLC encoding",
      wlcSource, "Hebrew", "Masoretic (Leningrad)"⟩,
    ⟨"mam-aleppo-torah", "MAM Aleppo-tradition Torah witness",
      mamSource, "Hebrew", "Masoretic (Aleppo)"⟩ ]

/-- One book row of the census, codex order. `letters`/`words` are the
    written layer; `qereLetters`/`qereWords` the read layer, separate. -/
structure BookRow where
  ordinal : Nat
  book : String
  letters : Nat
  words : Nat
  verses : Nat
  qereLetters : Nat
  qereWords : Nat
deriving DecidableEq, Repr

/-- The 39-book census table, codex order (Writings open with
    Chronicles). Transcribed from `LeningradCodex/STUDY-NOTE.md` §6,
    where each row is a kernel theorem over the pinned verses. -/
def books : List BookRow :=
  [ ⟨1, "Gen", 78069, 20612, 1533, 74, 17⟩,
    ⟨2, "Exod", 63531, 16713, 1213, 64, 13⟩,
    ⟨3, "Lev", 44795, 11950, 859, 17, 5⟩,
    ⟨4, "Num", 63545, 16413, 1289, 43, 9⟩,
    ⟨5, "Deut", 54910, 14294, 959, 124, 26⟩,
    ⟨6, "Josh", 39807, 10051, 658, 148, 32⟩,
    ⟨7, "Judg", 38944, 9885, 618, 95, 20⟩,
    ⟨8, "1Sam", 51354, 13264, 811, 353, 71⟩,
    ⟨9, "2Sam", 42178, 11039, 695, 414, 91⟩,
    ⟨10, "1Kgs", 50623, 13140, 817, 216, 46⟩,
    ⟨11, "2Kgs", 47837, 12281, 719, 325, 73⟩,
    ⟨12, "Isa", 66888, 16932, 1291, 232, 56⟩,
    ⟨13, "Jer", 84912, 21836, 1364, 655, 140⟩,
    ⟨14, "Ezek", 74499, 18730, 1273, 682, 136⟩,
    ⟨15, "Hos", 9385, 2381, 197, 21, 5⟩,
    ⟨16, "Joel", 3872, 957, 73, 4, 1⟩,
    ⟨17, "Amos", 8033, 2042, 146, 17, 3⟩,
    ⟨18, "Obad", 1119, 291, 21, 5, 1⟩,
    ⟨19, "Jonah", 2700, 688, 48, 0, 0⟩,
    ⟨20, "Mic", 5570, 1396, 105, 16, 4⟩,
    ⟨21, "Nah", 2252, 558, 47, 20, 4⟩,
    ⟨22, "Hab", 2598, 671, 56, 5, 1⟩,
    ⟨23, "Zeph", 2996, 767, 53, 9, 2⟩,
    ⟨24, "Hag", 2336, 600, 38, 6, 1⟩,
    ⟨25, "Zech", 12432, 3128, 211, 32, 6⟩,
    ⟨26, "Mal", 3450, 876, 55, 0, 0⟩,
    ⟨27, "1Chr", 44558, 10747, 943, 211, 43⟩,
    ⟨28, "2Chr", 54920, 13316, 822, 206, 38⟩,
    ⟨29, "Ps", 78833, 19587, 2527, 323, 70⟩,
    ⟨30, "Job", 31862, 8343, 1070, 262, 56⟩,
    ⟨31, "Prov", 26507, 6915, 915, 312, 69⟩,
    ⟨32, "Ruth", 4947, 1294, 85, 55, 12⟩,
    ⟨33, "Song", 5151, 1251, 117, 17, 4⟩,
    ⟨34, "Eccl", 10969, 2987, 222, 49, 12⟩,
    ⟨35, "Lam", 5980, 1542, 154, 104, 22⟩,
    ⟨36, "Esth", 12112, 3045, 167, 77, 12⟩,
    ⟨37, "Dan", 24291, 5919, 357, 528, 116⟩,
    ⟨38, "Ezra", 15764, 3754, 280, 188, 37⟩,
    ⟨39, "Neh", 22513, 5312, 405, 120, 24⟩ ]

def sumBy (f : BookRow → Nat) (rows : List BookRow) : Nat :=
  (rows.map f).foldl (· + ·) 0

theorem book_count : books.length = 39 := by decide

/-- Codex totals: the 39 rows sum to the census headline. -/
theorem codex_totals :
    sumBy BookRow.letters books = 1197042 ∧
    sumBy BookRow.words books = 305507 ∧
    sumBy BookRow.verses books = 23213 := by decide

/-- Read layer totals, counted separately, never substituted. -/
theorem qere_totals :
    sumBy BookRow.qereLetters books = 6029 ∧
    sumBy BookRow.qereWords books = 1278 := by decide

/-- Books with an empty read layer are printed, not repaired. -/
theorem qere_empty_books :
    (books.filter fun b => b.qereWords = 0).map BookRow.book =
      ["Jonah", "Mal"] := by decide

/-- The codex's own units, proved as sums over the same rows. -/
def torah : List BookRow := books.take 5
def samuel : List BookRow := (books.drop 7).take 2
def kings : List BookRow := (books.drop 9).take 2
def twelve : List BookRow := (books.drop 14).take 12
def chronicles : List BookRow := (books.drop 26).take 2
def ezraNehemiah : List BookRow := books.drop 37

theorem unit_totals :
    sumBy BookRow.letters torah = 304850 ∧
    sumBy BookRow.letters samuel = 93532 ∧
    sumBy BookRow.letters kings = 98460 ∧
    sumBy BookRow.letters twelve = 56743 ∧
    sumBy BookRow.letters chronicles = 99478 ∧
    sumBy BookRow.letters ezraNehemiah = 38277 := by decide

theorem torah_verses : sumBy BookRow.verses torah = 5853 := by decide

/-- Two Torah witnesses. MAM total is the second pinned witness;
    Koren 304,805 is cited only in the study note and is not data here. -/
def mamTorahLetters : Nat := 304801

theorem two_witnesses :
    sumBy BookRow.letters torah = mamTorahLetters + 49 := by decide

/-- Located difference ledger: 111 verses differ, net +49, gross 113. -/
def locatedDifference : Nat × Int × Nat := (111, 49, 113)

theorem located_difference_consistent :
    locatedDifference.1 = 111 ∧ locatedDifference.2.1 = 49 ∧
    locatedDifference.2.2 = 113 ∧ 81 - 32 = 49 ∧ 81 + 32 = 113 := by
  decide

/-- Masorah check layer: 15 named historical claims graded against the
    pinned encoding. `differsBy = 0` encodes AGREES; failures print. -/
structure MasorahClaim where
  ordinal : Nat
  claim : String
  differsBy : Nat
deriving DecidableEq, Repr

def masorahClaims : List MasorahClaim :=
  [ ⟨1, "Torah verses 5845", 8⟩,
    ⟨2, "Torah verses 5888 (Kiddushin 30a)", 35⟩,
    ⟨3, "Prophets verses 9294", 2⟩,
    ⟨4, "Writings verses 8064", 0⟩,
    ⟨5, "Whole Bible verses 23203", 10⟩,
    ⟨6, "Psalms eight verses more than Torah", 3369⟩,
    ⟨7, "Chronicles eight verses fewer than Torah", 4115⟩,
    ⟨8, "Middle verse of Torah Lev 8:8", 1⟩,
    ⟨9, "Middle verse of Torah Lev 13:33", 159⟩,
    ⟨10, "Middle verse of Torah Lev 8:23", 14⟩,
    ⟨11, "Vav of gachon middle letter of Torah", 4813⟩,
    ⟨12, "Darosh darosh middle words of Torah", 930⟩,
    ⟨13, "Middle verse of Psalms Ps 78:36", 0⟩,
    ⟨14, "Middle verse of Psalms Ps 78:38", 2⟩,
    ⟨15, "Ayin of miyaar middle letter of Psalms", 3820⟩ ]

theorem masorah_grades :
    masorahClaims.length = 15 ∧
    (masorahClaims.filter fun c => c.differsBy = 0).length = 2 ∧
    (masorahClaims.filter fun c => c.differsBy ≠ 0).length = 13 := by
  decide

/-- Pin columns (declared fields; faith unmeasured by design).
    A verse pin (L, T) falls in a column when its verse contains a
    declared-field lemma (W/C/A) or a read-layer item (Fidelity).
    Columns overlap. Faith has no list, rule, or score. -/
structure PinColumns where
  scope : String
  pins : Nat
  distinct : Nat
  wisdom : Nat
  conduct : Nat
  affect : Nat
  fidelity : Nat
  none : Nat
deriving DecidableEq, Repr

def pinColumns : List PinColumns :=
  [ ⟨"whole encoding", 23213, 21522, 1022, 1078, 2316, 1102, 18383⟩,
    ⟨"Proverbs", 915, 899, 168, 122, 230, 63, 451⟩,
    ⟨"Ecclesiastes", 222, 222, 34, 32, 66, 12, 109⟩,
    ⟨"rest", 22076, 20578, 820, 924, 2020, 1027, 17823⟩ ]

/-- Faith is the only empty column, empty by design: there is no
    faith field in `PinColumns` to assign. Measured columns are
    nonempty at corpus scope; most pins fall in None. -/
theorem faith_only_empty_column :
    pinColumns.map (fun c => (c.wisdom, c.conduct, c.affect, c.fidelity)) =
      [(1022, 1078, 2316, 1102), (168, 122, 230, 63),
       (34, 32, 66, 12), (820, 924, 2020, 1027)] ∧
    18383 > 23213 / 2 := by decide

theorem pin_columns_partition_scopes :
    915 + 222 + 22076 = 23213 ∧ 168 + 34 + 820 = 1022 ∧
    122 + 32 + 924 = 1078 ∧ 230 + 66 + 2020 = 2316 ∧
    63 + 12 + 1027 = 1102 ∧ 451 + 109 + 17823 = 18383 := by decide

/-- Book-level apparatus entries: one entry per book, summary values
    as token values, no preferred witness declared. Verse-level
    entries live in `LeningradCodex/`; this is the importable census. -/
def bookEntries : List ApparatusEntry :=
  books.map fun b =>
    let unit : UnitRef := ⟨"leningrad-codex", b.book, 0, 0, b.ordinal⟩
    ⟨unit,
     [⟨"leningrad-wlc", unit,
       [⟨b.book, none, none,
         [b.letters, b.words, b.verses, b.qereLetters, b.qereWords]⟩]⟩],
     none⟩

theorem book_entry_count : bookEntries.length = 39 := by decide

theorem book_entries_no_preferred :
    bookEntries.all (fun e => e.preferredWitness.isNone) = true := by
  decide

/-- The package object. Publishable is false until mint: no DOI. -/
def package : Package :=
  ⟨"Steward.Leningrad", versionDOI, grain, sources, witnesses,
   bookEntries⟩

theorem sources_pinned :
    sources.all Source.pinned = true ∧
    witnesses.all (fun w => w.source.pinned) = true := by decide

/-- Mint gate unchanged, as a theorem: without a version DOI this
    package does not publish under the corpus API. -/
theorem not_publishable_until_mint : package.publishable = false := by
  decide

def censusReceipt : Receipt :=
  ⟨"Steward.Leningrad", versionDOI, grain, .proved,
   "fcae24c0e1209e43fef97171e50e48b7c95f5c223021722483a361bb453b4e89",
   "39-book census of pinned morphhb/WLC encoding; ketiv/qere separate",
   ["Masorah claims: 2 agree, 13 differ (printed, not repaired)",
    "Conduct specificity not established (interval includes 1)",
    "Encoding carries no marginal Masorah or damage marks",
    "NOT MINTED: exact-package approval and six adoptions unruled"]⟩

/-- Receipt is incomplete until mint supplies a DOI. -/
theorem census_receipt_incomplete_until_mint :
    Steward.ReceiptCheck.valid censusReceipt = false := by decide

end Steward.Leningrad
