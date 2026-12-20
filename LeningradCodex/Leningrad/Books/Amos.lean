import Leningrad.Books.Amos.P01
/-! Amos: 146 pinned verses, 9 chapters, 1 part module(s). -/
namespace Leningrad.Amos
open Leningrad

/-- The pinned text of Amos, in order. -/
noncomputable def verses : List Verse := text1 ++ text2 ++ text3 ++ text4 ++ text5 ++ text6 ++ text7 ++ text8 ++ text9
/-- The Python spec (verses-wayB.csv) for Amos, in order. -/
noncomputable def spec : List Row := spec1 ++ spec2 ++ spec3 ++ spec4 ++ spec5 ++ spec6 ++ spec7 ++ spec8 ++ spec9

/-- Kernel re-count of every verse of Amos from the pinned text equals the Python spec, verse by verse. -/
theorem rows_eq_spec : verses.map Verse.row = spec := by
  simp only [verses, spec, List.map_append, rows1, rows2, rows3, rows4, rows5, rows6, rows7, rows8, rows9]

/-- Amos totals: letters, words, verses, qere letters, qere words. -/
theorem total_eq : total (verses.map Verse.row) = ⟨8033, 2042, 146, 17, 3⟩ := by
  rw [rows_eq_spec]; decide +kernel

end Leningrad.Amos
