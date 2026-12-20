import Leningrad.Books.Zech.P01
/-! Zech: 211 pinned verses, 14 chapters, 1 part module(s). -/
namespace Leningrad.Zech
open Leningrad

/-- The pinned text of Zech, in order. -/
noncomputable def verses : List Verse := text1 ++ text2 ++ text3 ++ text4 ++ text5 ++ text6 ++ text7 ++ text8 ++ text9 ++ text10 ++ text11 ++ text12 ++ text13 ++ text14
/-- The Python spec (verses-wayB.csv) for Zech, in order. -/
noncomputable def spec : List Row := spec1 ++ spec2 ++ spec3 ++ spec4 ++ spec5 ++ spec6 ++ spec7 ++ spec8 ++ spec9 ++ spec10 ++ spec11 ++ spec12 ++ spec13 ++ spec14

/-- Kernel re-count of every verse of Zech from the pinned text equals the Python spec, verse by verse. -/
theorem rows_eq_spec : verses.map Verse.row = spec := by
  simp only [verses, spec, List.map_append, rows1, rows2, rows3, rows4, rows5, rows6, rows7, rows8, rows9, rows10, rows11, rows12, rows13, rows14]

/-- Zech totals: letters, words, verses, qere letters, qere words. -/
theorem total_eq : total (verses.map Verse.row) = ⟨12432, 3128, 211, 32, 6⟩ := by
  rw [rows_eq_spec]; decide +kernel

end Leningrad.Zech
