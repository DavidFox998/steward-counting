import Leningrad.Books.Mal.P01
/-! Mal: 55 pinned verses, 3 chapters, 1 part module(s). -/
namespace Leningrad.Mal
open Leningrad

/-- The pinned text of Mal, in order. -/
noncomputable def verses : List Verse := text1 ++ text2 ++ text3
/-- The Python spec (verses-wayB.csv) for Mal, in order. -/
noncomputable def spec : List Row := spec1 ++ spec2 ++ spec3

/-- Kernel re-count of every verse of Mal from the pinned text equals the Python spec, verse by verse. -/
theorem rows_eq_spec : verses.map Verse.row = spec := by
  simp only [verses, spec, List.map_append, rows1, rows2, rows3]

/-- Mal totals: letters, words, verses, qere letters, qere words. -/
theorem total_eq : total (verses.map Verse.row) = ⟨3450, 876, 55, 0, 0⟩ := by
  rw [rows_eq_spec]; decide +kernel

end Leningrad.Mal
