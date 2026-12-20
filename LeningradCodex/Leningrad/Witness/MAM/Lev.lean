import Leningrad.Witness.MAM.Lev.P01
import Leningrad.Witness.MAM.Lev.P02
import Leningrad.Witness.MAM.Lev.P03
/-! MAM (second witness) Lev: 859 verses. -/
namespace Leningrad.MAM.Lev
open Leningrad

noncomputable def verses : List WVerse := text1 ++ text2 ++ text3 ++ text4 ++ text5 ++ text6 ++ text7 ++ text8 ++ text9 ++ text10 ++ text11 ++ text12 ++ text13 ++ text14 ++ text15 ++ text16 ++ text17 ++ text18 ++ text19 ++ text20 ++ text21 ++ text22 ++ text23 ++ text24 ++ text25 ++ text26 ++ text27
noncomputable def spec : List WRow := spec1 ++ spec2 ++ spec3 ++ spec4 ++ spec5 ++ spec6 ++ spec7 ++ spec8 ++ spec9 ++ spec10 ++ spec11 ++ spec12 ++ spec13 ++ spec14 ++ spec15 ++ spec16 ++ spec17 ++ spec18 ++ spec19 ++ spec20 ++ spec21 ++ spec22 ++ spec23 ++ spec24 ++ spec25 ++ spec26 ++ spec27

theorem rows_eq_spec : verses.map WVerse.row = spec := by
  simp only [verses, spec, List.map_append, rows1, rows2, rows3, rows4, rows5, rows6, rows7, rows8, rows9, rows10, rows11, rows12, rows13, rows14, rows15, rows16, rows17, rows18, rows19, rows20, rows21, rows22, rows23, rows24, rows25, rows26, rows27]

theorem letters_eq : wletters (verses.map WVerse.row) = 44790 := by
  rw [rows_eq_spec]; decide +kernel

end Leningrad.MAM.Lev
