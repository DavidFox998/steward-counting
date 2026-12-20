import Leningrad.Books.Hag.P01
/-! Hag: 38 pinned verses, 2 chapters, 1 part module(s). -/
namespace Leningrad.Hag
open Leningrad

/-- The pinned text of Hag, in order. -/
noncomputable def verses : List Verse := text1 ++ text2
/-- The Python spec (verses-wayB.csv) for Hag, in order. -/
noncomputable def spec : List Row := spec1 ++ spec2

/-- Kernel re-count of every verse of Hag from the pinned text equals the Python spec, verse by verse. -/
theorem rows_eq_spec : verses.map Verse.row = spec := by
  simp only [verses, spec, List.map_append, rows1, rows2]

/-- Hag totals: letters, words, verses, qere letters, qere words. -/
theorem total_eq : total (verses.map Verse.row) = ⟨2336, 600, 38, 6, 1⟩ := by
  rw [rows_eq_spec]; decide +kernel

end Leningrad.Hag
