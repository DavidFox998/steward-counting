import Leningrad.Codex
import Leningrad.Witness.MAM.Gen
import Leningrad.Witness.MAM.Exod
import Leningrad.Witness.MAM.Lev
import Leningrad.Witness.MAM.Num
import Leningrad.Witness.MAM.Deut
/-!
# The Torah: two named witnesses, and the located difference

* **Leningrad Codex** — the pinned text (morphhb WLC at db6c5c9b): 304,850 letters (kernel-checked, `Codex.torah_total`).
* **MAM** — Miqra according to the Masorah (Aleppo-tradition text, Breuer method), shipped in the same
  pinned commit as `MAPM/MAPM.xml`, frozen as `pin/MAM-Torah-morphhb-db6c5c9b.tsv`: 304,801 letters (kernel-checked).
* Same letter rule for both (`nLetters`). The kernel locates every verse whose letter count differs.
* **Koren / textus receptus** — 304,805 letters — is *cited only* in the study note; its text is not pinned here,
  so nothing about it is formalized.
-/
namespace Leningrad.Torah
open Leningrad

/-- MAM's Torah, all five books, in order. -/
noncomputable def mamVerses : List WVerse := MAM.Gen.verses ++ MAM.Exod.verses ++ MAM.Lev.verses ++ MAM.Num.verses ++ MAM.Deut.verses

/-- MAM's Torah letters, proved as a sum of its per-book kernel theorems. -/
theorem mam_letters : wletters (mamVerses.map WVerse.row) = 304801 := by
  simp only [mamVerses, List.map_append, wletters_append, MAM.Gen.letters_eq, MAM.Exod.letters_eq, MAM.Lev.letters_eq, MAM.Num.letters_eq, MAM.Deut.letters_eq]

/-- Leningrad's Torah letters (from the per-book theorems). -/
theorem leningrad_letters : (total (Codex.torahVerses.map Verse.row)).L = 304850 := by
  rw [Codex.torah_total]

/-- Gen: verses where Leningrad and MAM differ in letter count (ref, Leningrad, MAM). 12 verses. -/
def locatedGen : List (String × Nat × Nat) := [
  ("Gen.13.8", 67, 66),
  ("Gen.14.22", 50, 49),
  ("Gen.19.16", 76, 77),
  ("Gen.25.3", 47, 46),
  ("Gen.27.31", 67, 66),
  ("Gen.35.5", 53, 54),
  ("Gen.41.35", 60, 61),
  ("Gen.45.15", 39, 38),
  ("Gen.46.9", 29, 28),
  ("Gen.46.12", 68, 67),
  ("Gen.46.13", 27, 26),
  ("Gen.49.13", 42, 41)
]

/-- The two witnesses share versification in Gen, verse for verse. -/
theorem refsGen : Gen.verses.map Verse.ref = MAM.Gen.verses.map WVerse.ref := by decide +kernel

/-- The kernel locates every differing verse of Gen. -/
theorem locateGen :
    locate (Gen.verses.map Verse.ref) ((Gen.verses.map Verse.row).map Row.L)
      ((MAM.Gen.verses.map WVerse.row).map WRow.L) = locatedGen := by
  rw [Gen.rows_eq_spec, MAM.Gen.rows_eq_spec]; decide +kernel

/-- Exod: verses where Leningrad and MAM differ in letter count (ref, Leningrad, MAM). 22 verses. -/
def locatedExod : List (String × Nat × Nat) := [
  ("Exod.4.3", 48, 47),
  ("Exod.6.14", 62, 61),
  ("Exod.8.15", 63, 62),
  ("Exod.10.25", 48, 47),
  ("Exod.12.4", 68, 69),
  ("Exod.14.13", 97, 96),
  ("Exod.14.14", 22, 21),
  ("Exod.14.22", 49, 50),
  ("Exod.19.11", 56, 55),
  ("Exod.19.19", 46, 45),
  ("Exod.23.22", 54, 55),
  ("Exod.25.22", 78, 79),
  ("Exod.26.24", 71, 70),
  ("Exod.28.28", 70, 71),
  ("Exod.29.22", 99, 100),
  ("Exod.32.34", 67, 66),
  ("Exod.34.24", 82, 81),
  ("Exod.36.13", 54, 55),
  ("Exod.37.3", 67, 66),
  ("Exod.38.10", 47, 48),
  ("Exod.39.13", 44, 43),
  ("Exod.39.35", 24, 25)
]

/-- The two witnesses share versification in Exod, verse for verse. -/
theorem refsExod : Exod.verses.map Verse.ref = MAM.Exod.verses.map WVerse.ref := by decide +kernel

/-- The kernel locates every differing verse of Exod. -/
theorem locateExod :
    locate (Exod.verses.map Verse.ref) ((Exod.verses.map Verse.row).map Row.L)
      ((MAM.Exod.verses.map WVerse.row).map WRow.L) = locatedExod := by
  rw [Exod.rows_eq_spec, MAM.Exod.rows_eq_spec]; decide +kernel

/-- Lev: verses where Leningrad and MAM differ in letter count (ref, Leningrad, MAM). 11 verses. -/
def locatedLev : List (String × Nat × Nat) := [
  ("Lev.10.1", 84, 85),
  ("Lev.10.13", 49, 50),
  ("Lev.11.4", 77, 76),
  ("Lev.14.10", 83, 82),
  ("Lev.16.8", 51, 50),
  ("Lev.18.29", 48, 47),
  ("Lev.19.4", 46, 45),
  ("Lev.20.6", 73, 72),
  ("Lev.23.20", 63, 62),
  ("Lev.23.38", 65, 64),
  ("Lev.26.45", 70, 71)
]

/-- The two witnesses share versification in Lev, verse for verse. -/
theorem refsLev : Lev.verses.map Verse.ref = MAM.Lev.verses.map WVerse.ref := by decide +kernel

/-- The kernel locates every differing verse of Lev. -/
theorem locateLev :
    locate (Lev.verses.map Verse.ref) ((Lev.verses.map Verse.row).map Row.L)
      ((MAM.Lev.verses.map WVerse.row).map WRow.L) = locatedLev := by
  rw [Lev.rows_eq_spec, MAM.Lev.rows_eq_spec]; decide +kernel

/-- Num: verses where Leningrad and MAM differ in letter count (ref, Leningrad, MAM). 30 verses. -/
def locatedNum : List (String × Nat × Nat) := [
  ("Num.1.17", 36, 35),
  ("Num.3.2", 41, 40),
  ("Num.3.42", 38, 39),
  ("Num.3.43", 69, 68),
  ("Num.7.7", 42, 43),
  ("Num.7.23", 68, 67),
  ("Num.9.3", 66, 65),
  ("Num.9.7", 80, 81),
  ("Num.9.17", 71, 72),
  ("Num.10.9", 79, 78),
  ("Num.10.16", 28, 27),
  ("Num.11.26", 87, 86),
  ("Num.13.26", 89, 88),
  ("Num.13.29", 66, 67),
  ("Num.13.32", 101, 100),
  ("Num.15.39", 91, 92),
  ("Num.19.7", 54, 53),
  ("Num.20.17", 78, 77),
  ("Num.21.13", 74, 73),
  ("Num.21.30", 40, 39),
  ("Num.22.5", 96, 95),
  ("Num.22.38", 71, 70),
  ("Num.23.29", 58, 57),
  ("Num.26.24", 32, 31),
  ("Num.32.22", 78, 77),
  ("Num.33.35", 25, 24),
  ("Num.33.36", 32, 31),
  ("Num.33.52", 75, 76),
  ("Num.34.11", 53, 52),
  ("Num.35.19", 35, 34)
]

/-- The two witnesses share versification in Num, verse for verse. -/
theorem refsNum : Num.verses.map Verse.ref = MAM.Num.verses.map WVerse.ref := by decide +kernel

/-- The kernel locates every differing verse of Num. -/
theorem locateNum :
    locate (Num.verses.map Verse.ref) ((Num.verses.map Verse.row).map Row.L)
      ((MAM.Num.verses.map WVerse.row).map WRow.L) = locatedNum := by
  rw [Num.rows_eq_spec, MAM.Num.rows_eq_spec]; decide +kernel

/-- Deut: verses where Leningrad and MAM differ in letter count (ref, Leningrad, MAM). 36 verses. -/
def locatedDeut : List (String × Nat × Nat) := [
  ("Deut.1.15", 95, 96),
  ("Deut.2.23", 56, 55),
  ("Deut.3.5", 51, 50),
  ("Deut.3.25", 52, 51),
  ("Deut.4.3", 75, 76),
  ("Deut.4.42", 72, 70),
  ("Deut.6.21", 55, 54),
  ("Deut.7.16", 71, 72),
  ("Deut.8.2", 87, 88),
  ("Deut.8.3", 99, 100),
  ("Deut.8.12", 30, 29),
  ("Deut.9.15", 43, 44),
  ("Deut.10.11", 64, 65),
  ("Deut.12.20", 78, 77),
  ("Deut.18.22", 81, 80),
  ("Deut.20.1", 74, 73),
  ("Deut.21.15", 79, 78),
  ("Deut.22.14", 73, 72),
  ("Deut.24.13", 62, 63),
  ("Deut.25.7", 87, 86),
  ("Deut.28.18", 39, 38),
  ("Deut.28.49", 55, 54),
  ("Deut.28.52", 94, 93),
  ("Deut.28.58", 79, 78),
  ("Deut.28.59", 58, 57),
  ("Deut.30.9", 94, 93),
  ("Deut.30.18", 69, 70),
  ("Deut.30.19", 83, 82),
  ("Deut.32.7", 51, 49),
  ("Deut.32.24", 49, 48),
  ("Deut.32.27", 57, 56),
  ("Deut.32.34", 23, 24),
  ("Deut.33.12", 55, 54),
  ("Deut.33.19", 53, 52),
  ("Deut.33.25", 25, 24),
  ("Deut.34.11", 63, 62)
]

/-- The two witnesses share versification in Deut, verse for verse. -/
theorem refsDeut : Deut.verses.map Verse.ref = MAM.Deut.verses.map WVerse.ref := by decide +kernel

/-- The kernel locates every differing verse of Deut. -/
theorem locateDeut :
    locate (Deut.verses.map Verse.ref) ((Deut.verses.map Verse.row).map Row.L)
      ((MAM.Deut.verses.map WVerse.row).map WRow.L) = locatedDeut := by
  rw [Deut.rows_eq_spec, MAM.Deut.rows_eq_spec]; decide +kernel

/-- All located verses, Torah order. -/
def located : List (String × Nat × Nat) := locatedGen ++ locatedExod ++ locatedLev ++ locatedNum ++ locatedDeut

/-- 111 verses differ; Leningrad exceeds MAM by 49 letters net (113 gross). -/
theorem located_summary :
    located.length = 111 ∧
    (located.map (fun x => x.2.1)).sum = (located.map (fun x => x.2.2)).sum + 49 ∧
    (located.map (fun x => x.2.1 - x.2.2)).sum + (located.map (fun x => x.2.2 - x.2.1)).sum = 113 := by
  decide +kernel

/-- The totals agree with the located difference: 304,850 = 304,801 + 49. -/
theorem two_witnesses :
    (total (Codex.torahVerses.map Verse.row)).L = wletters (mamVerses.map WVerse.row) + 49 := by
  rw [leningrad_letters, mam_letters]

end Leningrad.Torah
