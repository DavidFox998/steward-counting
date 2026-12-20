import Leningrad.Books.Ezek.P01
import Leningrad.Books.Ezek.P02
import Leningrad.Books.Ezek.P03
import Leningrad.Books.Ezek.P04
/-! Ezek: 1273 pinned verses, 48 chapters, 4 part module(s). -/
namespace Leningrad.Ezek
open Leningrad

/-- The pinned text of Ezek, in order. -/
noncomputable def verses : List Verse := text1 ++ text2 ++ text3 ++ text4 ++ text5 ++ text6 ++ text7 ++ text8 ++ text9 ++ text10 ++ text11 ++ text12 ++ text13 ++ text14 ++ text15 ++ text16 ++ text17 ++ text18 ++ text19 ++ text20 ++ text21 ++ text22 ++ text23 ++ text24 ++ text25 ++ text26 ++ text27 ++ text28 ++ text29 ++ text30 ++ text31 ++ text32 ++ text33 ++ text34 ++ text35 ++ text36 ++ text37 ++ text38 ++ text39 ++ text40 ++ text41 ++ text42 ++ text43 ++ text44 ++ text45 ++ text46 ++ text47 ++ text48
/-- The Python spec (verses-wayB.csv) for Ezek, in order. -/
noncomputable def spec : List Row := spec1 ++ spec2 ++ spec3 ++ spec4 ++ spec5 ++ spec6 ++ spec7 ++ spec8 ++ spec9 ++ spec10 ++ spec11 ++ spec12 ++ spec13 ++ spec14 ++ spec15 ++ spec16 ++ spec17 ++ spec18 ++ spec19 ++ spec20 ++ spec21 ++ spec22 ++ spec23 ++ spec24 ++ spec25 ++ spec26 ++ spec27 ++ spec28 ++ spec29 ++ spec30 ++ spec31 ++ spec32 ++ spec33 ++ spec34 ++ spec35 ++ spec36 ++ spec37 ++ spec38 ++ spec39 ++ spec40 ++ spec41 ++ spec42 ++ spec43 ++ spec44 ++ spec45 ++ spec46 ++ spec47 ++ spec48

/-- Kernel re-count of every verse of Ezek from the pinned text equals the Python spec, verse by verse. -/
theorem rows_eq_spec : verses.map Verse.row = spec := by
  simp only [verses, spec, List.map_append, rows1, rows2, rows3, rows4, rows5, rows6, rows7, rows8, rows9, rows10, rows11, rows12, rows13, rows14, rows15, rows16, rows17, rows18, rows19, rows20, rows21, rows22, rows23, rows24, rows25, rows26, rows27, rows28, rows29, rows30, rows31, rows32, rows33, rows34, rows35, rows36, rows37, rows38, rows39, rows40, rows41, rows42, rows43, rows44, rows45, rows46, rows47, rows48]

/-- Ezek totals: letters, words, verses, qere letters, qere words. -/
theorem total_eq : total (verses.map Verse.row) = ⟨74499, 18730, 1273, 682, 136⟩ := by
  rw [rows_eq_spec]; decide +kernel

end Leningrad.Ezek
