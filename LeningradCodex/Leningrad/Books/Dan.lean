import Leningrad.Books.Dan.P01
import Leningrad.Books.Dan.P02
/-! Dan: 357 pinned verses, 12 chapters, 2 part module(s). -/
namespace Leningrad.Dan
open Leningrad

/-- The pinned text of Dan, in order. -/
noncomputable def verses : List Verse := text1 ++ text2 ++ text3 ++ text4 ++ text5 ++ text6 ++ text7 ++ text8 ++ text9 ++ text10 ++ text11 ++ text12
/-- The Python spec (verses-wayB.csv) for Dan, in order. -/
noncomputable def spec : List Row := spec1 ++ spec2 ++ spec3 ++ spec4 ++ spec5 ++ spec6 ++ spec7 ++ spec8 ++ spec9 ++ spec10 ++ spec11 ++ spec12

/-- Kernel re-count of every verse of Dan from the pinned text equals the Python spec, verse by verse. -/
theorem rows_eq_spec : verses.map Verse.row = spec := by
  simp only [verses, spec, List.map_append, rows1, rows2, rows3, rows4, rows5, rows6, rows7, rows8, rows9, rows10, rows11, rows12]

/-- Dan totals: letters, words, verses, qere letters, qere words. -/
theorem total_eq : total (verses.map Verse.row) = ⟨24291, 5919, 357, 528, 116⟩ := by
  rw [rows_eq_spec]; decide +kernel

end Leningrad.Dan
