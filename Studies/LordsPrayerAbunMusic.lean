/- Abun d-bashmayo (Syriac Lord's Prayer) — pitch transcription, MEASURED.
   Source: Wikimedia Commons "Aboun Dbashmayo - the Lord's Prayer in Syriac",
   Gareth Hughes singing traditional Beth Gazo melody, CC BY-SA 3.0
   (https://creativecommons.org/licenses/by-sa/3.0/), file sha256
   b8c631448b305e7bc4db1e02d19324a20eea9a6cdf7e96f05f9110b946b69924, 87.33s.
   Method: autocorrelation pitch track (2048-sample window, 256 hop, 16kHz),
   voiced RMS>0.02 clarity>0.55, median filter, segments >=0.12s, collapsed to
   observed pitch-degree clusters B C D Eb F G (47 48 50 51 53 55), adjacent
   merged. Opening fragments <3.5s excluded. This is a measured transcription
   of one performance, NOT a Beth Gazo notation edition; segmentation and
   degree assignment carry uncertainty (glides, vibrato, +~30 cents tuning).
   Kernel proves counts of the declared sequence only. No axiom, no sorry. -/
namespace AbunMusic
def notes : List Int := [48, 51, 48, 47, 48, 51, 48, 50, 48, 47, 48, 51, 53, 55, 53, 51, 50, 51, 53, 51, 50, 48, 51, 50, 48, 48, 51, 50, 48, 47, 48, 51, 48, 53, 51, 50, 48, 51, 53, 55, 53, 51, 53, 51, 50, 48, 51, 48, 47, 48, 51, 48, 50, 48, 47, 48, 47, 51, 50, 48, 53, 51, 50, 48, 51, 53, 55, 53, 51, 50, 51, 53, 51, 50, 48, 51, 48, 47, 48, 51, 50, 48, 51, 48, 47, 48, 51, 48, 51, 50, 48, 51, 53, 55, 53, 51, 53, 51, 50, 48, 51, 48, 51, 47, 48]
def intervals : List Int := [3, -3, -1, 1, 3, -3, 2, -2, -1, 1, 3, 2, 2, -2, -2, -1, 1, 2, -2, -1, -2, 3, -1, -2, 0, 3, -1, -2, -1, 1, 3, -3, 5, -2, -1, -2, 3, 2, 2, -2, -2, 2, -2, -1, -2, 3, -3, -1, 1, 3, -3, 2, -2, -1, 1, -1, 4, -1, -2, 5, -2, -1, -2, 3, 2, 2, -2, -2, -1, 1, 2, -2, -1, -2, 3, -3, -1, 1, 3, -1, -2, 3, -3, -1, 1, 3, -3, 3, -1, -2, 3, 2, 2, -2, -2, 2, -2, -1, -2, 3, -3, 3, -4, 1]
theorem note_count : notes.length = 105 := by decide
theorem pitch_B : (notes.filter (· = 47)).length = 9 := by decide
theorem pitch_C : (notes.filter (· = 48)).length = 32 := by decide
theorem pitch_D : (notes.filter (· = 50)).length = 15 := by decide
theorem pitch_Eb : (notes.filter (· = 51)).length = 31 := by decide
theorem pitch_F : (notes.filter (· = 53)).length = 14 := by decide
theorem pitch_G : (notes.filter (· = 55)).length = 4 := by decide
theorem six_degrees : ∀ n ∈ notes, n = 47 ∨ n = 48 ∨ n = 50 ∨ n = 51 ∨ n = 53 ∨ n = 55 := by decide
theorem range : ∀ n ∈ notes, 47 ≤ n ∧ n ≤ 55 := by decide
theorem interval_count : intervals.length = 104 := by decide
theorem opens_C_closes_C : notes.head? = some 48 ∧ notes.getLast? = some 48 := by decide
#print axioms note_count
#print axioms six_degrees
end AbunMusic
