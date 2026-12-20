import Leningrad.Books.Zeph.P01
/-! Zeph: 53 pinned verses, 3 chapters, 1 part module(s). -/
namespace Leningrad.Zeph
open Leningrad

/-- The pinned text of Zeph, in order. -/
noncomputable def verses : List Verse := text1 ++ text2 ++ text3
/-- The Python spec (verses-wayB.csv) for Zeph, in order. -/
noncomputable def spec : List Row := spec1 ++ spec2 ++ spec3

/-- Kernel re-count of every verse of Zeph from the pinned text equals the Python spec, verse by verse. -/
theorem rows_eq_spec : verses.map Verse.row = spec := by
  simp only [verses, spec, List.map_append, rows1, rows2, rows3]

/-- Zeph totals: letters, words, verses, qere letters, qere words. -/
theorem total_eq : total (verses.map Verse.row) = ⟨2996, 767, 53, 9, 2⟩ := by
  rw [rows_eq_spec]; decide +kernel

end Leningrad.Zeph
