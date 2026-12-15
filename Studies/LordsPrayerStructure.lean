/- Lord's Prayer structural study, 2026-12-15, David's order.
   Declaration before counting: Greek stratum only, Matthew 6:9-13
   as in Studies/LordsPrayer.lean (K1 Greek NT corpus text,
   unaccented). Grain: word token, whitespace-separated.
   Petition partition is tradition-labeled: seven petitions,
   three "thou" (name/kingdom/will) then four "us"
   (bread/forgiveness/temptation/deliverance).
   No imports, no sorry, no axiom. -/
namespace LordsPrayerStructure

def v9 : List String := ["ουτως","ουν","προσευχεσθε","υμεις","πατερ","ημων","ο","εν","τοις","ουρανοις","αγιασθητω","το","ονομα","σου"]
def v10 : List String := ["ελθετω","η","βασιλεια","σου","γενηθητω","το","θελημα","σου","ως","εν","ουρανω","και","επι","γης"]
def v11 : List String := ["τον","αρτον","ημων","τον","επιουσιον","δος","ημιν","σημερον"]
def v12 : List String := ["και","αφες","ημιν","τα","οφειληματα","ημων","ως","και","ημεις","αφηκαμεν","τοις","οφειλεταις","ημων"]
def v13 : List String := ["και","μη","εισενεγκης","ημας","εις","πειρασμον","αλλα","ρυσαι","ημας","απο","του","πονηρου"]
def prayer : List String := v9 ++ v10 ++ v11 ++ v12 ++ v13
def petitions : List String := ["αγιασθητω","ελθετω","γενηθητω","δος","αφες","εισενεγκης","ρυσαι"]

theorem verse_words : [v9.length, v10.length, v11.length, v12.length, v13.length] = [14,14,8,13,12] := by decide
theorem total_words : prayer.length = 61 := by decide
theorem total_letters : (prayer.map String.length).foldl (·+·) 0 = 281 := by decide
theorem seven_petitions : petitions.length = 7 := by decide
theorem petitions_all_present : petitions.all (fun w => prayer.contains w) = true := by decide
theorem sou_three : (prayer.filter (· = "σου")).length = 3 := by decide
theorem sou_only_thou_half : ((v11 ++ v12 ++ v13).filter (· = "σου")).length = 0 := by decide
theorem emon_four : (prayer.filter (· = "ημων")).length = 4 := by decide
theorem emin_two : (prayer.filter (· = "ημιν")).length = 2 := by decide
theorem emas_two : (prayer.filter (· = "ημας")).length = 2 := by decide
theorem first_person_plural_nine :
  ((prayer.filter (fun w => w = "ημων" || w = "ημιν" || w = "ημας" || w = "ημεις")).length) = 9 := by decide
theorem kai_four : (prayer.filter (· = "και")).length = 4 := by decide
theorem os_twice : (prayer.filter (· = "ως")).length = 2 := by decide
theorem opens_pater : v9[4]? = some "πατερ" := by decide
theorem closes_poneros : prayer.getLast? = some "πονηρου" := by decide
theorem bread_verse_shortest : v11.length < v13.length ∧ v11.length < v12.length ∧ v11.length < v9.length := by decide
end LordsPrayerStructure
#print axioms LordsPrayerStructure.total_words
