import Leningrad.Books.Jonah.P01
/-! Jonah: 48 pinned verses, 4 chapters, 1 part module(s). -/
namespace Leningrad.Jonah
open Leningrad

/-- The pinned text of Jonah, in order. -/
noncomputable def verses : List Verse := text1 ++ text2 ++ text3 ++ text4
/-- The Python spec (verses-wayB.csv) for Jonah, in order. -/
noncomputable def spec : List Row := spec1 ++ spec2 ++ spec3 ++ spec4

/-- Kernel re-count of every verse of Jonah from the pinned text equals the Python spec, verse by verse. -/
theorem rows_eq_spec : verses.map Verse.row = spec := by
  simp only [verses, spec, List.map_append, rows1, rows2, rows3, rows4]

/-- Jonah totals: letters, words, verses, qere letters, qere words. -/
theorem total_eq : total (verses.map Verse.row) = ⟨2700, 688, 48, 0, 0⟩ := by
  rw [rows_eq_spec]; decide +kernel

end Leningrad.Jonah
