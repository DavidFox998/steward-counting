/- Lord's Prayer music — Gregorian Pater noster, festivus tone.
   Source declared first: GregoBase transcription (scores CC0 / public domain,
   except marked copyrighted; this chant unmarked), gabc (c4), g=G(67), h=A(69).
   Ancient chant melody; Malotte and modern settings excluded (copyright).
   Grain: note pitch sequence, rhythm excluded (chant rhythm not in gabc pitches).
   No axiom, no sorry. -/
namespace LordsPrayerMusic
def notes : List Int := [67, 69, 69, 69, 69, 69, 69, 69, 67, 67, 69, 69, 69, 69, 67, 67, 69, 69, 67, 69, 69, 69, 69, 69, 69, 67, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 67, 67, 69, 69, 67, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 67, 67, 67, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 69, 67, 67, 69, 69, 67, 69, 69, 69, 69, 69, 69, 69, 67, 69, 69, 67, 67, 67, 69, 69, 69, 67, 67, 69, 69]
def intervals : List Int := [2, 0, 0, 0, 0, 0, 0, -2, 0, 2, 0, 0, 0, -2, 0, 2, 0, -2, 2, 0, 0, 0, 0, 0, -2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -2, 0, 2, 0, -2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -2, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -2, 0, 2, 0, -2, 2, 0, 0, 0, 0, 0, 0, -2, 2, 0, -2, 0, 0, 2, 0, 0, -2, 0, 2, 0]
theorem note_count : notes.length = 104 := by decide
theorem reciting_tone_A : (notes.filter (· = 69)).length = 82 := by decide
theorem lower_G : (notes.filter (· = 67)).length = 22 := by decide
theorem two_pitches_only : ∀ n ∈ notes, n = 67 ∨ n = 69 := by decide
theorem range_whole_step : (∀ n ∈ notes, 67 ≤ n ∧ n ≤ 69) ∧ 67 ∈ notes ∧ 69 ∈ notes := by decide
theorem interval_count : intervals.length = 103 := by decide
theorem unison_intervals : (intervals.filter (· = 0)).length = 78 := by decide
theorem up_steps : (intervals.filter (· = 2)).length = 13 := by decide
theorem down_steps : (intervals.filter (· = -2)).length = 12 := by decide
theorem no_leaps : ∀ i ∈ intervals, i = 0 ∨ i = 2 ∨ i = -2 := by decide
theorem opens_G_closes_A : notes.head? = some 67 ∧ notes.getLast? = some 69 := by decide
#print axioms note_count
#print axioms no_leaps
end LordsPrayerMusic
