import Leningrad.Books.Nah.P01
/-! Nah: 47 pinned verses, 3 chapters, 1 part module(s). -/
namespace Leningrad.Nah
open Leningrad

/-- The pinned text of Nah, in order. -/
noncomputable def verses : List Verse := text1 ++ text2 ++ text3
/-- The Python spec (verses-wayB.csv) for Nah, in order. -/
noncomputable def spec : List Row := spec1 ++ spec2 ++ spec3

/-- Kernel re-count of every verse of Nah from the pinned text equals the Python spec, verse by verse. -/
theorem rows_eq_spec : verses.map Verse.row = spec := by
  simp only [verses, spec, List.map_append, rows1, rows2, rows3]

/-- Nah totals: letters, words, verses, qere letters, qere words. -/
theorem total_eq : total (verses.map Verse.row) = ⟨2252, 558, 47, 20, 4⟩ := by
  rw [rows_eq_spec]; decide +kernel

end Leningrad.Nah
