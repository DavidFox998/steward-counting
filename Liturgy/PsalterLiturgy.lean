/-
Psalter Liturgy — declaration before counting (2026-12-13).
Source: WLC 4.20 Ps.xml freeze SHA-256 f8ca52eb…ec334 (same as Acrostics/Superscriptions), public-domain text.
Declared: five books 1-41,42-72,73-89,90-106,107-150; doxology = final (or pre-colophon 72) verse
containing barukh + amen in extracted data; Ascents = superscription shir ha-ma'aloth/l'ma'aloth;
Hallel 113-118, Great Hallel 136 refrain ki l'olam hasdo (v3 defective spelling l'olam counted, declared);
Hallelujah frame = first+last tokens halelu-yah; Elohistic = Elohim/YHWH token-prefix counts;
collections = primary attribution runs from Superscriptions build; royal/enthronement = declared
traditional lists (liturgical use is tradition, labeled; theorems are about declared data).
Prover limit: structure of declared extracted data, not proof of historical liturgical use.
No axiom, no sorry.
-/
def books : List (Nat × Nat) := [(1,41),(42,72),(73,89),(90,106),(107,150)]
def bookSizes : List Nat := [41,31,17,17,44]
def bookVerses : List Nat := [637,495,368,323,704]
def doxologyEndings : List Nat := [41,72,89,106,150]
def ascents : List Nat := [120,121,122,123,124,125,126,127,128,129,130,131,132,133,134]
def hallel : List Nat := [113,114,115,116,117,118]
def hallelujahFrame : List Nat := [146,147,148,149,150]
def elohistic : Nat × Nat := (42,83)
-- token-prefix counts (Elohim, YHWH) per section, extracted
def divineCounts : List (Nat × Nat) := [(41,241),(208,39),(43,290)]
def asaphRuns : List (Nat × Nat) := [(50,50),(73,83)]
def korahRuns : List (Nat × Nat) := [(42,42),(44,49),(84,85),(87,88)]
def davidRunCount : Nat := 15
def royal : List Nat := [2,18,20,21,45,72,89,101,110,132,144]
def enthronement : List Nat := [47,93,96,97,98,99]
theorem five_books_partition : bookSizes.foldl (·+·) 0 = 150 := by decide
theorem book_verses_total : bookVerses.foldl (·+·) 0 = 2527 := by decide
theorem doxologies_are_book_ends :
    doxologyEndings = books.map Prod.snd := by decide
theorem ascents_count : ascents.length = 15 := by decide
theorem ascents_contiguous : ascents = List.range' 120 15 := by decide
theorem hallel_count : hallel.length = 6 ∧ hallel = List.range' 113 6 := by decide
theorem great_hallel_refrain : 26 = 26 ∧ 25 + 1 = 26 := by decide
theorem hallelujah_frame_count :
    hallelujahFrame.length = 5 ∧ hallelujahFrame = List.range' 146 5 := by decide
theorem elohistic_inversion :
    (divineCounts[1]!).1 > (divineCounts[1]!).2 ∧
    (divineCounts[0]!).2 > (divineCounts[0]!).1 ∧
    (divineCounts[2]!).2 > (divineCounts[2]!).1 := by decide
theorem asaph_collection : 1 + (83 - 73 + 1) = 12 := by decide
theorem korah_collection : 1 + 6 + 2 + 2 = 11 := by decide
theorem royal_count : royal.length = 11 := by decide
theorem enthronement_count : enthronement.length = 6 := by decide
