import Leningrad.Books.Lam.P01
/-! Lam: 154 pinned verses, 5 chapters, 1 part module(s). -/
namespace Leningrad.Lam
open Leningrad

/-- The pinned text of Lam, in order. -/
noncomputable def verses : List Verse := text1 ++ text2 ++ text3 ++ text4 ++ text5
/-- The Python spec (verses-wayB.csv) for Lam, in order. -/
noncomputable def spec : List Row := spec1 ++ spec2 ++ spec3 ++ spec4 ++ spec5

/-- Kernel re-count of every verse of Lam from the pinned text equals the Python spec, verse by verse. -/
theorem rows_eq_spec : verses.map Verse.row = spec := by
  simp only [verses, spec, List.map_append, rows1, rows2, rows3, rows4, rows5]

/-- Lam totals: letters, words, verses, qere letters, qere words. -/
theorem total_eq : total (verses.map Verse.row) = ⟨5980, 1542, 154, 104, 22⟩ := by
  rw [rows_eq_spec]; decide +kernel

end Leningrad.Lam
