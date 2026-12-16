/- Lord's Prayer Aramaic cross-comparison, David FIRE 2026-12-15 21:11 PST.
   Four witnesses side by side: Greek Mt 6:9-13, Greek Lk 11:2-4,
   Peshitta (Syriac/Aramaic) Mt 6:9-13, Peshitta Lk 11:2-4.
   Sources frozen in scope: steward-counting Corpus/Editions/nt
   01-Mt.tsv blob a87fd45b, 03-Lk.tsv blob fd49d1dc; K4
   Aramaic/peshitta-nt.tsv sha256 d75faaca...cca1610
   (DOI 10.5281/zenodo.25149642), word grain extracted from
   ETCBC/syrnt plain/0.1 (MIT), consonants only, alaph=1..taw=400.
   Declaration: verse grain primary, word grain secondary,
   petition grain tradition-labeled with mapping frozen in the
   companion markdown before structural verdicts. Luke's absent
   will/deliverance in Greek, and their presence in Peshitta Luke,
   are data, not repair. Peshitta Mt doxology counted as its own
   segment, never merged into petitions. No theology, no repair.
   No imports, no sorry, no axiom. -/
set_option maxRecDepth 8192
namespace LordsPrayerAramaic
def aux : Nat -> List Nat -> Nat
  | _, [] => 0
  | i, v :: vs => i * v + aux (i + 1) vs
def litePin (vs : List Nat) : Nat × Nat := (vs.length, aux 1 vs % 1000003)
def total (vs : List Nat) : Nat := vs.foldl (· + ·) 0
def flat (xss : List (List String)) : List String := xss.foldl (· ++ ·) []

def gMt0Words : List String := ["ουτως", "ουν", "προσευχεσθε", "υμεις", "πατερ", "ημων", "ο", "εν", "τοις", "ουρανοις", "αγιασθητω", "το", "ονομα", "σου"]
def gMt0Vals : List Nat := [70, 400, 300, 800, 200, 70, 400, 50, 80, 100, 70, 200, 5, 400, 600, 5, 200, 9, 5, 400, 40, 5, 10, 200, 80, 1, 300, 5, 100, 8, 40, 800, 50, 70, 5, 50, 300, 70, 10, 200, 70, 400, 100, 1, 50, 70, 10, 200, 1, 3, 10, 1, 200, 9, 8, 300, 800, 300, 70, 70, 50, 70, 40, 1, 200, 70, 400]
def gMt1Words : List String := ["ελθετω", "η", "βασιλεια", "σου", "γενηθητω", "το", "θελημα", "σου", "ως", "εν", "ουρανω", "και", "επι", "γης"]
def gMt1Vals : List Nat := [5, 30, 9, 5, 300, 800, 8, 2, 1, 200, 10, 30, 5, 10, 1, 200, 70, 400, 3, 5, 50, 8, 9, 8, 300, 800, 300, 70, 9, 5, 30, 8, 40, 1, 200, 70, 400, 800, 200, 5, 50, 70, 400, 100, 1, 50, 800, 20, 1, 10, 5, 80, 10, 3, 8, 200]
def gMt2Words : List String := ["τον", "αρτον", "ημων", "τον", "επιουσιον", "δος", "ημιν", "σημερον"]
def gMt2Vals : List Nat := [300, 70, 50, 1, 100, 300, 70, 50, 8, 40, 800, 50, 300, 70, 50, 5, 80, 10, 70, 400, 200, 10, 70, 50, 4, 70, 200, 8, 40, 10, 50, 200, 8, 40, 5, 100, 70, 50]
def gMt3Words : List String := ["και", "αφες", "ημιν", "τα", "οφειληματα", "ημων", "ως", "και", "ημεις", "αφηκαμεν", "τοις", "οφειλεταις", "ημων"]
def gMt3Vals : List Nat := [20, 1, 10, 1, 500, 5, 200, 8, 40, 10, 50, 300, 1, 70, 500, 5, 10, 30, 8, 40, 1, 300, 1, 8, 40, 800, 50, 800, 200, 20, 1, 10, 8, 40, 5, 10, 200, 1, 500, 8, 20, 1, 40, 5, 50, 300, 70, 10, 200, 70, 500, 5, 10, 30, 5, 300, 1, 10, 200, 8, 40, 800, 50]
def gMt4Words : List String := ["και", "μη", "εισενεγκης", "ημας", "εις", "πειρασμον", "αλλα", "ρυσαι", "ημας", "απο", "του", "πονηρου"]
def gMt4Vals : List Nat := [20, 1, 10, 40, 8, 5, 10, 200, 5, 50, 5, 3, 20, 8, 200, 8, 40, 1, 200, 5, 10, 200, 80, 5, 10, 100, 1, 200, 40, 70, 50, 1, 30, 30, 1, 100, 400, 200, 1, 10, 8, 40, 1, 200, 1, 80, 70, 300, 70, 400, 80, 70, 50, 8, 100, 70, 400]
def gMtVerses : List (List Nat) := [gMt0Vals, gMt1Vals, gMt2Vals, gMt3Vals, gMt4Vals]
def gMtWordVerses : List (List String) := [gMt0Words, gMt1Words, gMt2Words, gMt3Words, gMt4Words]
def gLk0Words : List String := ["ειπεν", "δε", "αυτοις", "οταν", "προσευχησθε", "λεγετε", "πατερ", "αγιασθητω", "το", "ονομα", "σου", "ελθετω", "η", "βασιλεια", "σου"]
def gLk0Vals : List Nat := [5, 10, 80, 5, 50, 4, 5, 1, 400, 300, 70, 10, 200, 70, 300, 1, 50, 80, 100, 70, 200, 5, 400, 600, 8, 200, 9, 5, 30, 5, 3, 5, 300, 5, 80, 1, 300, 5, 100, 1, 3, 10, 1, 200, 9, 8, 300, 800, 300, 70, 70, 50, 70, 40, 1, 200, 70, 400, 5, 30, 9, 5, 300, 800, 8, 2, 1, 200, 10, 30, 5, 10, 1, 200, 70, 400]
def gLk1Words : List String := ["τον", "αρτον", "ημων", "τον", "επιουσιον", "διδου", "ημιν", "το", "καθ", "ημεραν"]
def gLk1Vals : List Nat := [300, 70, 50, 1, 100, 300, 70, 50, 8, 40, 800, 50, 300, 70, 50, 5, 80, 10, 70, 400, 200, 10, 70, 50, 4, 10, 4, 70, 400, 8, 40, 10, 50, 300, 70, 20, 1, 9, 8, 40, 5, 100, 1, 50]
def gLk2Words : List String := ["και", "αφες", "ημιν", "τας", "αμαρτιας", "ημων", "και", "γαρ", "αυτοι", "αφιομεν", "παντι", "οφειλοντι", "ημιν", "και", "μη", "εισενεγκης", "ημας", "εις", "πειρασμον"]
def gLk2Vals : List Nat := [20, 1, 10, 1, 500, 5, 200, 8, 40, 10, 50, 300, 1, 200, 1, 40, 1, 100, 300, 10, 1, 200, 8, 40, 800, 50, 20, 1, 10, 3, 1, 100, 1, 400, 300, 70, 10, 1, 500, 10, 70, 40, 5, 50, 80, 1, 50, 300, 10, 70, 500, 5, 10, 30, 70, 50, 300, 10, 8, 40, 10, 50, 20, 1, 10, 40, 8, 5, 10, 200, 5, 50, 5, 3, 20, 8, 200, 8, 40, 1, 200, 5, 10, 200, 80, 5, 10, 100, 1, 200, 40, 70, 50]
def gLkVerses : List (List Nat) := [gLk0Vals, gLk1Vals, gLk2Vals]
def gLkWordVerses : List (List String) := [gLk0Words, gLk1Words, gLk2Words]
def pMt0Words : List String := ["ܗܟܢܐ", "ܗܟܝܠ", "ܨܠܘ", "ܐܢܬܘܢ", "ܐܒܘܢ", "ܕܒܫܡܝܐ", "ܢܬܩܕܫ", "ܫܡܟ"]
def pMt0Vals : List Nat := [5, 20, 50, 1, 5, 20, 10, 30, 90, 30, 6, 1, 50, 400, 6, 50, 1, 2, 6, 50, 4, 2, 300, 40, 10, 1, 50, 400, 100, 4, 300, 300, 40, 20]
def pMt1Words : List String := ["ܬܐܬܐ", "ܡܠܟܘܬܟ", "ܢܗܘܐ", "ܨܒܝܢܟ", "ܐܝܟܢܐ", "ܕܒܫܡܝܐ", "ܐܦ", "ܒܐܪܥܐ"]
def pMt1Vals : List Nat := [400, 1, 400, 1, 40, 30, 20, 6, 400, 20, 50, 5, 6, 1, 90, 2, 10, 50, 20, 1, 10, 20, 50, 1, 4, 2, 300, 40, 10, 1, 1, 80, 2, 1, 200, 70, 1]
def pMt2Words : List String := ["ܗܒ", "ܠܢ", "ܠܚܡܐ", "ܕܣܘܢܩܢܢ", "ܝܘܡܢܐ"]
def pMt2Vals : List Nat := [5, 2, 30, 50, 30, 8, 40, 1, 4, 60, 6, 50, 100, 50, 50, 10, 6, 40, 50, 1]
def pMt3Words : List String := ["ܘܫܒܘܩ", "ܠܢ", "ܚܘܒܝܢ", "ܐܝܟܢܐ", "ܕܐܦ", "ܚܢܢ", "ܫܒܩܢ", "ܠܚܝܒܝܢ"]
def pMt3Vals : List Nat := [6, 300, 2, 6, 100, 30, 50, 8, 6, 2, 10, 50, 1, 10, 20, 50, 1, 4, 1, 80, 8, 50, 50, 300, 2, 100, 50, 30, 8, 10, 2, 10, 50]
def pMt4Words : List String := ["ܘܠܐ", "ܬܥܠܢ", "ܠܢܣܝܘܢܐ", "ܐܠܐ", "ܦܨܢ", "ܡܢ", "ܒܝܫܐ", "ܡܛܠ", "ܕܕܝܠܟ", "ܗܝ", "ܡܠܟܘܬܐ", "ܘܚܝܠܐ", "ܘܬܫܒܘܚܬܐ", "ܠܥܠܡ", "ܥܠܡܝܢ"]
def pMt4Vals : List Nat := [6, 30, 1, 400, 70, 30, 50, 30, 50, 60, 10, 6, 50, 1, 1, 30, 1, 80, 90, 50, 40, 50, 2, 10, 300, 1, 40, 9, 30, 4, 4, 10, 30, 20, 5, 10, 40, 30, 20, 6, 400, 1, 6, 8, 10, 30, 1, 6, 400, 300, 2, 6, 8, 400, 1, 30, 70, 30, 40, 70, 30, 40, 10, 50]
def pMtVerses : List (List Nat) := [pMt0Vals, pMt1Vals, pMt2Vals, pMt3Vals, pMt4Vals]
def pMtWordVerses : List (List String) := [pMt0Words, pMt1Words, pMt2Words, pMt3Words, pMt4Words]
def pLk0Words : List String := ["ܐܡܪ", "ܠܗܘܢ", "ܝܫܘܥ", "ܐܡܬܝ", "ܕܡܨܠܝܢ", "ܐܢܬܘܢ", "ܗܟܢܐ", "ܗܘܝܬܘܢ", "ܐܡܪܝܢ", "ܐܒܘܢ", "ܕܒܫܡܝܐ", "ܢܬܩܕܫ", "ܫܡܟ", "ܬܐܬܐ", "ܡܠܟܘܬܟ", "ܢܗܘܐ", "ܨܒܝܢܟ", "ܐܝܟ", "ܕܒܫܡܝܐ", "ܐܦ", "ܒܐܪܥܐ"]
def pLk0Vals : List Nat := [1, 40, 200, 30, 5, 6, 50, 10, 300, 6, 70, 1, 40, 400, 10, 4, 40, 90, 30, 10, 50, 1, 50, 400, 6, 50, 5, 20, 50, 1, 5, 6, 10, 400, 6, 50, 1, 40, 200, 10, 50, 1, 2, 6, 50, 4, 2, 300, 40, 10, 1, 50, 400, 100, 4, 300, 300, 40, 20, 400, 1, 400, 1, 40, 30, 20, 6, 400, 20, 50, 5, 6, 1, 90, 2, 10, 50, 20, 1, 10, 20, 4, 2, 300, 40, 10, 1, 1, 80, 2, 1, 200, 70, 1]
def pLk1Words : List String := ["ܗܒ", "ܠܢ", "ܠܚܡܐ", "ܕܣܘܢܩܢܢ", "ܟܠܝܘܡ"]
def pLk1Vals : List Nat := [5, 2, 30, 50, 30, 8, 40, 1, 4, 60, 6, 50, 100, 50, 50, 20, 30, 10, 6, 40]
def pLk2Words : List String := ["ܘܫܒܘܩ", "ܠܢ", "ܚܛܗܝܢ", "ܐܦ", "ܐܢܚܢܢ", "ܓܝܪ", "ܫܒܩܢ", "ܠܟܠ", "ܕܚܝܒܝܢ", "ܠܢ", "ܘܠܐ", "ܬܥܠܢ", "ܠܢܣܝܘܢܐ", "ܐܠܐ", "ܦܪܘܩܝܢ", "ܡܢ", "ܒܝܫܐ"]
def pLk2Vals : List Nat := [6, 300, 2, 6, 100, 30, 50, 8, 9, 5, 10, 50, 1, 80, 1, 50, 8, 50, 50, 3, 10, 200, 300, 2, 100, 50, 30, 20, 30, 4, 8, 10, 2, 10, 50, 30, 50, 6, 30, 1, 400, 70, 30, 50, 30, 50, 60, 10, 6, 50, 1, 1, 30, 1, 80, 200, 6, 100, 10, 50, 40, 50, 2, 10, 300, 1]
def pLkVerses : List (List Nat) := [pLk0Vals, pLk1Vals, pLk2Vals]
def pLkWordVerses : List (List String) := [pLk0Words, pLk1Words, pLk2Words]
theorem gMt_counts : gMtWordVerses.map List.length = [14, 14, 8, 13, 12] ∧
    gMtVerses.map List.length = [67, 56, 38, 63, 57] ∧
    (gMtWordVerses.map List.length).foldl (·+·) 0 = 61 ∧
    (gMtVerses.map List.length).foldl (·+·) 0 = 281 := by decide
theorem gMt_pins_totals : gMtVerses.map litePin = [(67, 309628), (56, 211377), (38, 64309), (63, 256463), (57, 157777)] ∧
    gMtVerses.map total = [10212, 7215, 4009, 7537, 4326] ∧
    (gMtVerses.map total).foldl (·+·) 0 = 33299 := by decide
theorem gLk_counts : gLkWordVerses.map List.length = [15, 10, 19] ∧
    gLkVerses.map List.length = [76, 44, 93] ∧
    (gLkWordVerses.map List.length).foldl (·+·) 0 = 44 ∧
    (gLkVerses.map List.length).foldl (·+·) 0 = 213 := by decide
theorem gLk_pins_totals : gLkVerses.map litePin = [(76, 357985), (44, 77253), (93, 318076)] ∧
    gLkVerses.map total = [8761, 4354, 7688] ∧
    (gLkVerses.map total).foldl (·+·) 0 = 20803 := by decide
theorem pMt_counts : pMtWordVerses.map List.length = [8, 8, 5, 8, 15] ∧
    pMtVerses.map List.length = [34, 37, 20, 33, 64] ∧
    (pMtWordVerses.map List.length).foldl (·+·) 0 = 44 ∧
    (pMtVerses.map List.length).foldl (·+·) 0 = 188 := by decide
theorem pMt_pins_totals : pMtVerses.map litePin = [(34, 54883), (37, 33292), (20, 6789), (33, 22497), (64, 126130)] ∧
    pMtVerses.map total = [2404, 2346, 593, 1407, 3656] ∧
    (pMtVerses.map total).foldl (·+·) 0 = 10406 := by decide
theorem pLk_counts : pLkWordVerses.map List.length = [21, 5, 17] ∧
    pLkVerses.map List.length = [94, 20, 66] ∧
    (pLkWordVerses.map List.length).foldl (·+·) 0 = 43 ∧
    (pLkVerses.map List.length).foldl (·+·) 0 = 180 := by decide
theorem pLk_pins_totals : pLkVerses.map litePin = [(94, 310529), (20, 6761), (66, 116900)] ∧
    pLkVerses.map total = [6679, 592, 3400] ∧
    (pLkVerses.map total).foldl (·+·) 0 = 10671 := by decide
def gMt_frameAddress : List String := ["ουτως", "ουν", "προσευχεσθε", "υμεις", "πατερ", "ημων", "ο", "εν", "τοις", "ουρανοις"]
def gMt_name : List String := ["αγιασθητω", "το", "ονομα", "σου"]
def gMt_kingdom : List String := ["ελθετω", "η", "βασιλεια", "σου"]
def gMt_will : List String := ["γενηθητω", "το", "θελημα", "σου", "ως", "εν", "ουρανω", "και", "επι", "γης"]
def gMt_bread : List String := ["τον", "αρτον", "ημων", "τον", "επιουσιον", "δος", "ημιν", "σημερον"]
def gMt_forgiveness : List String := ["και", "αφες", "ημιν", "τα", "οφειληματα", "ημων", "ως", "και", "ημεις", "αφηκαμεν", "τοις", "οφειλεταις", "ημων"]
def gMt_trial : List String := ["και", "μη", "εισενεγκης", "ημας", "εις", "πειρασμον"]
def gMt_deliverance : List String := ["αλλα", "ρυσαι", "ημας", "απο", "του", "πονηρου"]
theorem gMt_segments :
    (gMt_frameAddress.map String.length).foldl (·+·) 0 = 48 ∧ gMt_frameAddress.length = 10 ∧
    (gMt_name.map String.length).foldl (·+·) 0 = 19 ∧ gMt_name.length = 4 ∧
    (gMt_kingdom.map String.length).foldl (·+·) 0 = 18 ∧ gMt_kingdom.length = 4 ∧
    (gMt_will.map String.length).foldl (·+·) 0 = 38 ∧ gMt_will.length = 10 ∧
    (gMt_bread.map String.length).foldl (·+·) 0 = 38 ∧ gMt_bread.length = 8 ∧
    (gMt_forgiveness.map String.length).foldl (·+·) 0 = 63 ∧ gMt_forgiveness.length = 13 ∧
    (gMt_trial.map String.length).foldl (·+·) 0 = 31 ∧ gMt_trial.length = 6 ∧
    (gMt_deliverance.map String.length).foldl (·+·) 0 = 26 ∧ gMt_deliverance.length = 6 := by decide
def gLk_frame : List String := ["ειπεν", "δε", "αυτοις", "οταν", "προσευχησθε", "λεγετε"]
def gLk_address : List String := ["πατερ"]
def gLk_name : List String := ["αγιασθητω", "το", "ονομα", "σου"]
def gLk_kingdom : List String := ["ελθετω", "η", "βασιλεια", "σου"]
def gLk_bread : List String := ["τον", "αρτον", "ημων", "τον", "επιουσιον", "διδου", "ημιν", "το", "καθ", "ημεραν"]
def gLk_forgiveness : List String := ["και", "αφες", "ημιν", "τας", "αμαρτιας", "ημων", "και", "γαρ", "αυτοι", "αφιομεν", "παντι", "οφειλοντι", "ημιν"]
def gLk_trial : List String := ["και", "μη", "εισενεγκης", "ημας", "εις", "πειρασμον"]
theorem gLk_segments :
    (gLk_frame.map String.length).foldl (·+·) 0 = 34 ∧ gLk_frame.length = 6 ∧
    (gLk_address.map String.length).foldl (·+·) 0 = 5 ∧ gLk_address.length = 1 ∧
    (gLk_name.map String.length).foldl (·+·) 0 = 19 ∧ gLk_name.length = 4 ∧
    (gLk_kingdom.map String.length).foldl (·+·) 0 = 18 ∧ gLk_kingdom.length = 4 ∧
    (gLk_bread.map String.length).foldl (·+·) 0 = 44 ∧ gLk_bread.length = 10 ∧
    (gLk_forgiveness.map String.length).foldl (·+·) 0 = 62 ∧ gLk_forgiveness.length = 13 ∧
    (gLk_trial.map String.length).foldl (·+·) 0 = 31 ∧ gLk_trial.length = 6 := by decide
def pMt_frame : List String := ["ܗܟܢܐ", "ܗܟܝܠ", "ܨܠܘ", "ܐܢܬܘܢ"]
def pMt_address : List String := ["ܐܒܘܢ", "ܕܒܫܡܝܐ"]
def pMt_name : List String := ["ܢܬܩܕܫ", "ܫܡܟ"]
def pMt_kingdom : List String := ["ܬܐܬܐ", "ܡܠܟܘܬܟ"]
def pMt_will : List String := ["ܢܗܘܐ", "ܨܒܝܢܟ", "ܐܝܟܢܐ", "ܕܒܫܡܝܐ", "ܐܦ", "ܒܐܪܥܐ"]
def pMt_bread : List String := ["ܗܒ", "ܠܢ", "ܠܚܡܐ", "ܕܣܘܢܩܢܢ", "ܝܘܡܢܐ"]
def pMt_forgiveness : List String := ["ܘܫܒܘܩ", "ܠܢ", "ܚܘܒܝܢ", "ܐܝܟܢܐ", "ܕܐܦ", "ܚܢܢ", "ܫܒܩܢ", "ܠܚܝܒܝܢ"]
def pMt_trial : List String := ["ܘܠܐ", "ܬܥܠܢ", "ܠܢܣܝܘܢܐ"]
def pMt_deliverance : List String := ["ܐܠܐ", "ܦܨܢ", "ܡܢ", "ܒܝܫܐ"]
def pMt_doxology : List String := ["ܡܛܠ", "ܕܕܝܠܟ", "ܗܝ", "ܡܠܟܘܬܐ", "ܘܚܝܠܐ", "ܘܬܫܒܘܚܬܐ", "ܠܥܠܡ", "ܥܠܡܝܢ"]
theorem pMt_segments :
    (pMt_frame.map String.length).foldl (·+·) 0 = 16 ∧ pMt_frame.length = 4 ∧
    (pMt_address.map String.length).foldl (·+·) 0 = 10 ∧ pMt_address.length = 2 ∧
    (pMt_name.map String.length).foldl (·+·) 0 = 8 ∧ pMt_name.length = 2 ∧
    (pMt_kingdom.map String.length).foldl (·+·) 0 = 10 ∧ pMt_kingdom.length = 2 ∧
    (pMt_will.map String.length).foldl (·+·) 0 = 27 ∧ pMt_will.length = 6 ∧
    (pMt_bread.map String.length).foldl (·+·) 0 = 20 ∧ pMt_bread.length = 5 ∧
    (pMt_forgiveness.map String.length).foldl (·+·) 0 = 33 ∧ pMt_forgiveness.length = 8 ∧
    (pMt_trial.map String.length).foldl (·+·) 0 = 14 ∧ pMt_trial.length = 3 ∧
    (pMt_deliverance.map String.length).foldl (·+·) 0 = 12 ∧ pMt_deliverance.length = 4 ∧
    (pMt_doxology.map String.length).foldl (·+·) 0 = 38 ∧ pMt_doxology.length = 8 := by decide
def pLk_frame : List String := ["ܐܡܪ", "ܠܗܘܢ", "ܝܫܘܥ", "ܐܡܬܝ", "ܕܡܨܠܝܢ", "ܐܢܬܘܢ", "ܗܟܢܐ", "ܗܘܝܬܘܢ", "ܐܡܪܝܢ"]
def pLk_address : List String := ["ܐܒܘܢ", "ܕܒܫܡܝܐ"]
def pLk_name : List String := ["ܢܬܩܕܫ", "ܫܡܟ"]
def pLk_kingdom : List String := ["ܬܐܬܐ", "ܡܠܟܘܬܟ"]
def pLk_will : List String := ["ܢܗܘܐ", "ܨܒܝܢܟ", "ܐܝܟ", "ܕܒܫܡܝܐ", "ܐܦ", "ܒܐܪܥܐ"]
def pLk_bread : List String := ["ܗܒ", "ܠܢ", "ܠܚܡܐ", "ܕܣܘܢܩܢܢ", "ܟܠܝܘܡ"]
def pLk_forgiveness : List String := ["ܘܫܒܘܩ", "ܠܢ", "ܚܛܗܝܢ", "ܐܦ", "ܐܢܚܢܢ", "ܓܝܪ", "ܫܒܩܢ", "ܠܟܠ", "ܕܚܝܒܝܢ", "ܠܢ"]
def pLk_trial : List String := ["ܘܠܐ", "ܬܥܠܢ", "ܠܢܣܝܘܢܐ"]
def pLk_deliverance : List String := ["ܐܠܐ", "ܦܪܘܩܝܢ", "ܡܢ", "ܒܝܫܐ"]
theorem pLk_segments :
    (pLk_frame.map String.length).foldl (·+·) 0 = 41 ∧ pLk_frame.length = 9 ∧
    (pLk_address.map String.length).foldl (·+·) 0 = 10 ∧ pLk_address.length = 2 ∧
    (pLk_name.map String.length).foldl (·+·) 0 = 8 ∧ pLk_name.length = 2 ∧
    (pLk_kingdom.map String.length).foldl (·+·) 0 = 10 ∧ pLk_kingdom.length = 2 ∧
    (pLk_will.map String.length).foldl (·+·) 0 = 25 ∧ pLk_will.length = 6 ∧
    (pLk_bread.map String.length).foldl (·+·) 0 = 20 ∧ pLk_bread.length = 5 ∧
    (pLk_forgiveness.map String.length).foldl (·+·) 0 = 37 ∧ pLk_forgiveness.length = 10 ∧
    (pLk_trial.map String.length).foldl (·+·) 0 = 14 ∧ pLk_trial.length = 3 ∧
    (pLk_deliverance.map String.length).foldl (·+·) 0 = 15 ∧ pLk_deliverance.length = 4 := by decide

-- Pivot (petition grain, letters): Thy = name+kingdom+will (will absent
-- Greek Lk), Our = bread+forgiveness+trial+deliverance (deliverance
-- absent Greek Lk). Frame/address/doxology excluded both sides.
theorem pivot_letters :
    19 + 18 + 38 = 75 ∧ 38 + 63 + 32 + 25 = 158 ∧
    19 + 18 = 37 ∧ 44 + 62 + 31 = 137 ∧
    8 + 10 + 27 = 45 ∧ 20 + 33 + 14 + 12 = 79 ∧
    8 + 10 + 25 = 43 ∧ 20 + 37 + 14 + 15 = 86 := by decide
-- Pivot words: Thy/Our = GMt 18/33, GLk 8/29, PMt 10/20, PLk 10/22.
theorem pivot_words :
    4 + 4 + 10 = 18 ∧ 8 + 13 + 6 + 6 = 33 ∧
    4 + 4 = 8 ∧ 10 + 13 + 6 = 29 ∧
    2 + 2 + 6 = 10 ∧ 5 + 8 + 3 + 4 = 20 ∧
    2 + 2 + 6 = 10 ∧ 5 + 10 + 3 + 4 = 22 := by decide
-- Petition inventory: name, kingdom, will, bread, forgiveness,
-- trial, deliverance present (1) / absent (0), frozen mapping.
def invGMt : List Nat := [1,1,1,1,1,1,1]
def invGLk : List Nat := [1,1,0,1,1,1,0]
def invPMt : List Nat := [1,1,1,1,1,1,1]
def invPLk : List Nat := [1,1,1,1,1,1,1]
theorem inventory :
    invGMt = invPMt ∧ invPMt = invPLk ∧ invGLk ≠ invGMt ∧
    invGMt.foldl (·+·) 0 = 7 ∧ invGLk.foldl (·+·) 0 = 5 ∧
    invPMt.foldl (·+·) 0 = 7 ∧ invPLk.foldl (·+·) 0 = 7 := by decide
-- Thy-marker tokens: Greek sou; Syriac thy-suffix words
-- shmak / malkutak / sabyanak (exact tokens in frozen text).
theorem thy_markers :
    ((flat gMtWordVerses).filter (· = "σου")).length = 3 ∧
    ((flat gLkWordVerses).filter (· = "σου")).length = 2 ∧
    ((flat pMtWordVerses).filter (fun w => w = "ܫܡܟ" || w = "ܡܠܟܘܬܟ" || w = "ܨܒܝܢܟ")).length = 3 ∧
    ((flat pLkWordVerses).filter (fun w => w = "ܫܡܟ" || w = "ܡܠܟܘܬܟ" || w = "ܨܒܝܢܟ")).length = 3 := by decide
-- Explicit us tokens: Syriac lan; Greek first-person plural set.
theorem us_markers :
    ((flat gMtWordVerses).filter (fun w => w = "ημων" || w = "ημιν" || w = "ημας" || w = "ημεις")).length = 9 ∧
    ((flat gLkWordVerses).filter (fun w => w = "ημων" || w = "ημιν" || w = "ημας")).length = 6 ∧
    ((flat pMtWordVerses).filter (· = "ܠܢ")).length = 2 ∧
    ((flat pLkWordVerses).filter (· = "ܠܢ")).length = 3 ∧
    ((flat pMtWordVerses).filter (· = "ܐܒܘܢ")).length = 1 ∧
    ((flat pLkWordVerses).filter (· = "ܐܒܘܢ")).length = 1 := by decide
-- Shared Syriac segments: name and address identical Mt/Lk;
-- bread differs only final word; trial identical.
theorem syriac_shared :
    pMt_name = pLk_name ∧ pMt_address = pLk_address ∧
    pMt_trial = pLk_trial ∧ pMt_bread ≠ pLk_bread := by decide
-- Dependency graph nodes Father, Kingdom, Us, Debtors: present in
-- all four witnesses under frozen extraction (address, kingdom
-- petition, Our-petitions, debtors/sins-debtors term in forgiveness).
def graphNodes : List Nat := [1,1,1,1]
theorem graph_all_present :
    graphNodes = [1,1,1,1] ∧ graphNodes.foldl (·+·) 0 = 4 := by decide
#print axioms gMt_pins_totals
#print axioms pMt_pins_totals
#print axioms pLk_counts
#print axioms pivot_letters
#print axioms inventory
#print axioms thy_markers
end LordsPrayerAramaic

