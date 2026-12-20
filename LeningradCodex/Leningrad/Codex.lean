import Leningrad.Books
/-!
# Whole codex, Torah, and the codex's own book units

Every row here is a *proved sum* over the per-book kernel theorems; nothing is counted twice.
Book order is the Leningrad Codex's own (Writings open with Chronicles).
-/
namespace Leningrad.Codex
open Leningrad

/-- The whole codex, all 39 books of the encoding in the codex's order -/
noncomputable def codexVerses : List Verse := Gen.verses ++ Exod.verses ++ Lev.verses ++ Num.verses ++ Deut.verses ++ Josh.verses ++ Judg.verses ++ B1Sam.verses ++ B2Sam.verses ++ B1Kgs.verses ++ B2Kgs.verses ++ Isa.verses ++ Jer.verses ++ Ezek.verses ++ Hos.verses ++ Joel.verses ++ Amos.verses ++ Obad.verses ++ Jonah.verses ++ Mic.verses ++ Nah.verses ++ Hab.verses ++ Zeph.verses ++ Hag.verses ++ Zech.verses ++ Mal.verses ++ B1Chr.verses ++ B2Chr.verses ++ Ps.verses ++ Job.verses ++ Prov.verses ++ Ruth.verses ++ Song.verses ++ Eccl.verses ++ Lam.verses ++ Esth.verses ++ Dan.verses ++ Ezra.verses ++ Neh.verses

/-- The whole codex, all 39 books of the encoding in the codex's order: totals proved as a sum of the per-book theorems over the same pinned verses (no recount). -/
theorem codex_total : total (codexVerses.map Verse.row) = ⟨1197042, 305507, 23213, 6029, 1278⟩ := by
  simp only [codexVerses, List.map_append, total_append, Gen.total_eq, Exod.total_eq, Lev.total_eq, Num.total_eq, Deut.total_eq, Josh.total_eq, Judg.total_eq, B1Sam.total_eq, B2Sam.total_eq, B1Kgs.total_eq, B2Kgs.total_eq, Isa.total_eq, Jer.total_eq, Ezek.total_eq, Hos.total_eq, Joel.total_eq, Amos.total_eq, Obad.total_eq, Jonah.total_eq, Mic.total_eq, Nah.total_eq, Hab.total_eq, Zeph.total_eq, Hag.total_eq, Zech.total_eq, Mal.total_eq, B1Chr.total_eq, B2Chr.total_eq, Ps.total_eq, Job.total_eq, Prov.total_eq, Ruth.total_eq, Song.total_eq, Eccl.total_eq, Lam.total_eq, Esth.total_eq, Dan.total_eq, Ezra.total_eq, Neh.total_eq]
  rfl

/-- The Torah (Genesis–Deuteronomy) -/
noncomputable def torahVerses : List Verse := Gen.verses ++ Exod.verses ++ Lev.verses ++ Num.verses ++ Deut.verses

/-- The Torah (Genesis–Deuteronomy): totals proved as a sum of the per-book theorems over the same pinned verses (no recount). -/
theorem torah_total : total (torahVerses.map Verse.row) = ⟨304850, 79982, 5853, 322, 70⟩ := by
  simp only [torahVerses, List.map_append, total_append, Gen.total_eq, Exod.total_eq, Lev.total_eq, Num.total_eq, Deut.total_eq]
  rfl

/-- Samuel — one book in the codex -/
noncomputable def samuelVerses : List Verse := B1Sam.verses ++ B2Sam.verses

/-- Samuel — one book in the codex: totals proved as a sum of the per-book theorems over the same pinned verses (no recount). -/
theorem samuel_total : total (samuelVerses.map Verse.row) = ⟨93532, 24303, 1506, 767, 162⟩ := by
  simp only [samuelVerses, List.map_append, total_append, B1Sam.total_eq, B2Sam.total_eq]
  rfl

/-- Kings — one book in the codex -/
noncomputable def kingsVerses : List Verse := B1Kgs.verses ++ B2Kgs.verses

/-- Kings — one book in the codex: totals proved as a sum of the per-book theorems over the same pinned verses (no recount). -/
theorem kings_total : total (kingsVerses.map Verse.row) = ⟨98460, 25421, 1536, 541, 119⟩ := by
  simp only [kingsVerses, List.map_append, total_append, B1Kgs.total_eq, B2Kgs.total_eq]
  rfl

/-- The Twelve — one book in the codex -/
noncomputable def twelveVerses : List Verse := Hos.verses ++ Joel.verses ++ Amos.verses ++ Obad.verses ++ Jonah.verses ++ Mic.verses ++ Nah.verses ++ Hab.verses ++ Zeph.verses ++ Hag.verses ++ Zech.verses ++ Mal.verses

/-- The Twelve — one book in the codex: totals proved as a sum of the per-book theorems over the same pinned verses (no recount). -/
theorem twelve_total : total (twelveVerses.map Verse.row) = ⟨56743, 14355, 1050, 135, 28⟩ := by
  simp only [twelveVerses, List.map_append, total_append, Hos.total_eq, Joel.total_eq, Amos.total_eq, Obad.total_eq, Jonah.total_eq, Mic.total_eq, Nah.total_eq, Hab.total_eq, Zeph.total_eq, Hag.total_eq, Zech.total_eq, Mal.total_eq]
  rfl

/-- Chronicles — one book in the codex, opening the Writings -/
noncomputable def chroniclesVerses : List Verse := B1Chr.verses ++ B2Chr.verses

/-- Chronicles — one book in the codex, opening the Writings: totals proved as a sum of the per-book theorems over the same pinned verses (no recount). -/
theorem chronicles_total : total (chroniclesVerses.map Verse.row) = ⟨99478, 24063, 1765, 417, 81⟩ := by
  simp only [chroniclesVerses, List.map_append, total_append, B1Chr.total_eq, B2Chr.total_eq]
  rfl

/-- Ezra–Nehemiah — one book in the codex -/
noncomputable def ezraNehemiahVerses : List Verse := Ezra.verses ++ Neh.verses

/-- Ezra–Nehemiah — one book in the codex: totals proved as a sum of the per-book theorems over the same pinned verses (no recount). -/
theorem ezraNehemiah_total : total (ezraNehemiahVerses.map Verse.row) = ⟨38277, 9066, 685, 308, 61⟩ := by
  simp only [ezraNehemiahVerses, List.map_append, total_append, Ezra.total_eq, Neh.total_eq]
  rfl

/-- Qere layer, whole codex: its own totals (1,278 words, 6,029 letters), never substituted into the ketiv count. -/
theorem qere_layer : (total (codexVerses.map Verse.row)).QW = 1278 ∧ (total (codexVerses.map Verse.row)).QL = 6029 := by
  rw [codex_total]; exact ⟨rfl, rfl⟩

/-- Damage register (typed line). -/
def damageRegister : String :=
  "The encoding (morphhb/WLC at db6c5c9b) carries no damage marks. This is a statement about the encoding only; it does not state or imply that the codex itself is undamaged."

end Leningrad.Codex
