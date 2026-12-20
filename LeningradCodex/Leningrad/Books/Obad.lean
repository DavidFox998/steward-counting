import Leningrad.Books.Obad.P01
/-! Obad: 21 pinned verses, 1 chapters, 1 part module(s). -/
namespace Leningrad.Obad
open Leningrad

/-- The pinned text of Obad, in order. -/
noncomputable def verses : List Verse := text1
/-- The Python spec (verses-wayB.csv) for Obad, in order. -/
noncomputable def spec : List Row := spec1

/-- Kernel re-count of every verse of Obad from the pinned text equals the Python spec, verse by verse. -/
theorem rows_eq_spec : verses.map Verse.row = spec := by
  simp only [verses, spec, List.map_append, rows1]

/-- Obad totals: letters, words, verses, qere letters, qere words. -/
theorem total_eq : total (verses.map Verse.row) = ⟨1119, 291, 21, 5, 1⟩ := by
  rw [rows_eq_spec]; decide +kernel

end Leningrad.Obad
