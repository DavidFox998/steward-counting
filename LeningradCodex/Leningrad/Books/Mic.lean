import Leningrad.Books.Mic.P01
/-! Mic: 105 pinned verses, 7 chapters, 1 part module(s). -/
namespace Leningrad.Mic
open Leningrad

/-- The pinned text of Mic, in order. -/
noncomputable def verses : List Verse := text1 ++ text2 ++ text3 ++ text4 ++ text5 ++ text6 ++ text7
/-- The Python spec (verses-wayB.csv) for Mic, in order. -/
noncomputable def spec : List Row := spec1 ++ spec2 ++ spec3 ++ spec4 ++ spec5 ++ spec6 ++ spec7

/-- Kernel re-count of every verse of Mic from the pinned text equals the Python spec, verse by verse. -/
theorem rows_eq_spec : verses.map Verse.row = spec := by
  simp only [verses, spec, List.map_append, rows1, rows2, rows3, rows4, rows5, rows6, rows7]

/-- Mic totals: letters, words, verses, qere letters, qere words. -/
theorem total_eq : total (verses.map Verse.row) = ⟨5570, 1396, 105, 16, 4⟩ := by
  rw [rows_eq_spec]; decide +kernel

end Leningrad.Mic
