import Leningrad.Books.Ezra.P01
/-! Ezra: 280 pinned verses, 10 chapters, 1 part module(s). -/
namespace Leningrad.Ezra
open Leningrad

/-- The pinned text of Ezra, in order. -/
noncomputable def verses : List Verse := text1 ++ text2 ++ text3 ++ text4 ++ text5 ++ text6 ++ text7 ++ text8 ++ text9 ++ text10
/-- The Python spec (verses-wayB.csv) for Ezra, in order. -/
noncomputable def spec : List Row := spec1 ++ spec2 ++ spec3 ++ spec4 ++ spec5 ++ spec6 ++ spec7 ++ spec8 ++ spec9 ++ spec10

/-- Kernel re-count of every verse of Ezra from the pinned text equals the Python spec, verse by verse. -/
theorem rows_eq_spec : verses.map Verse.row = spec := by
  simp only [verses, spec, List.map_append, rows1, rows2, rows3, rows4, rows5, rows6, rows7, rows8, rows9, rows10]

/-- Ezra totals: letters, words, verses, qere letters, qere words. -/
theorem total_eq : total (verses.map Verse.row) = ⟨15764, 3754, 280, 188, 37⟩ := by
  rw [rows_eq_spec]; decide +kernel

end Leningrad.Ezra
