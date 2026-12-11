/- The Lord's Prayer in Lean — Matthew 6:9-13, built 2026-12-10 on
   David's word. Two strata, both counted the Steward way:
   Greek — the text as given in the K1 Greek NT corpus
   (Corpus/Editions/nt/01-Mt.tsv), Greek isopsephy values;
   English — King James text, a1z26 table, same method as
   NASB — New American Standard Bible, 1995 update (the edition
   David calls NASB 1994), quoted with the Lockman copyright
   notice below; five verses only, within the permission to quote.
   K3 General Writing and Studies/StewardVerses.lean.
   NASB notice: Scripture taken from the NEW AMERICAN STANDARD
   BIBLE, Copyright (c) 1960, 1962, 1963, 1968, 1971, 1972, 1973,
   1975, 1977, 1995 by The Lockman Foundation. Used by permission.
   Each verse is its list of letter values; litePin recomputes
   its pin in-kernel. No imports, no sorry, no axioms beyond
   the standard trio. -/

namespace LordsPrayer

/-- Positional sum from a starting position. -/
def aux : Nat -> List Nat -> Nat
  | _, [] => 0
  | i, v :: vs => i * v + aux (i + 1) vs

/-- Lite pin: (letter count, positional sum mod 1000003). -/
def litePin (vs : List Nat) : Nat × Nat :=
  (vs.length, aux 1 vs % 1000003)

-- Greek stratum (Matthew 6:9-13)
-- Matthew 6:9: ουτως ουν προσευχεσθε υμεις πατερ ημων ο εν τοις ουρανοις αγιασθητω το ονομα σου
theorem matthew_6_9 :
    litePin [70, 400, 300, 800, 200, 70, 400, 50, 80, 100, 70, 200, 5, 400, 600, 5, 200, 9, 5, 400, 40, 5, 10, 200, 80, 1, 300, 5, 100, 8, 40, 800, 50, 70, 5, 50, 300, 70, 10, 200, 70, 400, 100, 1, 50, 70, 10, 200, 1, 3, 10, 1, 200, 9, 8, 300, 800, 300, 70, 70, 50, 70, 40, 1, 200, 70, 400] = (67, 309628) := by decide

-- Matthew 6:10: ελθετω η βασιλεια σου γενηθητω το θελημα σου ως εν ουρανω και επι γης
theorem matthew_6_10 :
    litePin [5, 30, 9, 5, 300, 800, 8, 2, 1, 200, 10, 30, 5, 10, 1, 200, 70, 400, 3, 5, 50, 8, 9, 8, 300, 800, 300, 70, 9, 5, 30, 8, 40, 1, 200, 70, 400, 800, 200, 5, 50, 70, 400, 100, 1, 50, 800, 20, 1, 10, 5, 80, 10, 3, 8, 200] = (56, 211377) := by decide

-- Matthew 6:11: τον αρτον ημων τον επιουσιον δος ημιν σημερον
theorem matthew_6_11 :
    litePin [300, 70, 50, 1, 100, 300, 70, 50, 8, 40, 800, 50, 300, 70, 50, 5, 80, 10, 70, 400, 200, 10, 70, 50, 4, 70, 200, 8, 40, 10, 50, 200, 8, 40, 5, 100, 70, 50] = (38, 64309) := by decide

-- Matthew 6:12: και αφες ημιν τα οφειληματα ημων ως και ημεις αφηκαμεν τοις οφειλεταις ημων
theorem matthew_6_12 :
    litePin [20, 1, 10, 1, 500, 5, 200, 8, 40, 10, 50, 300, 1, 70, 500, 5, 10, 30, 8, 40, 1, 300, 1, 8, 40, 800, 50, 800, 200, 20, 1, 10, 8, 40, 5, 10, 200, 1, 500, 8, 20, 1, 40, 5, 50, 300, 70, 10, 200, 70, 500, 5, 10, 30, 5, 300, 1, 10, 200, 8, 40, 800, 50] = (63, 256463) := by decide

-- Matthew 6:13: και μη εισενεγκης ημας εις πειρασμον αλλα ρυσαι ημας απο του πονηρου
theorem matthew_6_13 :
    litePin [20, 1, 10, 40, 8, 5, 10, 200, 5, 50, 5, 3, 20, 8, 200, 8, 40, 1, 200, 5, 10, 200, 80, 5, 10, 100, 1, 200, 40, 70, 50, 1, 30, 30, 1, 100, 400, 200, 1, 10, 8, 40, 1, 200, 1, 80, 70, 300, 70, 400, 80, 70, 50, 8, 100, 70, 400] = (57, 157777) := by decide

-- English stratum (King James Version)
-- Matthew 6:9: "Our Father which art in heaven, Hallowed be thy name."
theorem matthew_6_9_en :
    litePin [15, 21, 18, 6, 1, 20, 8, 5, 18, 23, 8, 9, 3, 8, 1, 18, 20, 9, 14, 8, 5, 1, 22, 5, 14, 8, 1, 12, 12, 15, 23, 5, 4, 2, 5, 20, 8, 25, 14, 1, 13, 5] = (42, 9341) := by decide

-- Matthew 6:10: "Thy kingdom come. Thy will be done in earth, as it is in heaven."
theorem matthew_6_10_en :
    litePin [20, 8, 25, 11, 9, 14, 7, 4, 15, 13, 3, 15, 13, 5, 20, 8, 25, 23, 9, 12, 12, 2, 5, 4, 15, 14, 5, 9, 14, 5, 1, 18, 20, 8, 1, 19, 9, 20, 9, 19, 9, 14, 8, 5, 1, 22, 5, 14] = (48, 12896) := by decide

-- Matthew 6:11: "Give us this day our daily bread."
theorem matthew_6_11_en :
    litePin [7, 9, 22, 5, 21, 19, 20, 8, 9, 19, 4, 1, 25, 15, 21, 18, 4, 1, 9, 12, 25, 2, 18, 5, 1, 4] = (26, 3728) := by decide

-- Matthew 6:12: "And forgive us our debts, as we forgive our debtors."
theorem matthew_6_12_en :
    litePin [1, 14, 4, 6, 15, 18, 7, 9, 22, 5, 21, 19, 15, 21, 18, 4, 5, 2, 20, 19, 1, 19, 23, 5, 6, 15, 18, 7, 9, 22, 5, 15, 21, 18, 4, 5, 2, 20, 15, 18, 19] = (41, 11189) := by decide

-- Matthew 6:13: "And lead us not into temptation, but deliver us from evil: For thine is the kingdom, and the power, and the glory, for ever. Amen."
theorem matthew_6_13_en :
    litePin [1, 14, 4, 12, 5, 1, 4, 21, 19, 14, 15, 20, 9, 14, 20, 15, 20, 5, 13, 16, 20, 1, 20, 9, 15, 14, 2, 21, 20, 4, 5, 12, 9, 22, 5, 18, 21, 19, 6, 18, 15, 13, 5, 22, 9, 12, 6, 15, 18, 20, 8, 9, 14, 5, 9, 19, 20, 8, 5, 11, 9, 14, 7, 4, 15, 13, 1, 14, 4, 20, 8, 5, 16, 15, 23, 5, 18, 1, 14, 4, 20, 8, 5, 7, 12, 15, 18, 25, 6, 15, 18, 5, 22, 5, 18, 1, 13, 5, 14] = (99, 58771) := by decide

-- NASB stratum (New American Standard Bible, 1995 update)
-- Matthew 6:9: "Pray, then, in this way: Our Father who is in heaven, Hallowed be Your name."
theorem matthew_6_9_nasb :
    litePin [16, 18, 1, 25, 20, 8, 5, 14, 9, 14, 20, 8, 9, 19, 23, 1, 25, 15, 21, 18, 6, 1, 20, 8, 5, 18, 23, 8, 15, 9, 19, 9, 14, 8, 5, 1, 22, 5, 14, 8, 1, 12, 12, 15, 23, 5, 4, 2, 5, 25, 15, 21, 18, 14, 1, 13, 5] = (57, 19220) := by decide

-- Matthew 6:10: "Your kingdom come. Your will be done, On earth as it is in heaven."
theorem matthew_6_10_nasb :
    litePin [25, 15, 21, 18, 11, 9, 14, 7, 4, 15, 13, 3, 15, 13, 5, 25, 15, 21, 18, 23, 9, 12, 12, 2, 5, 4, 15, 14, 5, 15, 14, 5, 1, 18, 20, 8, 1, 19, 9, 20, 9, 19, 9, 14, 8, 5, 1, 22, 5, 14] = (50, 14448) := by decide

-- Matthew 6:11: "Give us this day our daily bread."
theorem matthew_6_11_nasb :
    litePin [7, 9, 22, 5, 21, 19, 20, 8, 9, 19, 4, 1, 25, 15, 21, 18, 4, 1, 9, 12, 25, 2, 18, 5, 1, 4] = (26, 3728) := by decide

-- Matthew 6:12: "And forgive us our debts, as we also have forgiven our debtors."
theorem matthew_6_12_nasb :
    litePin [1, 14, 4, 6, 15, 18, 7, 9, 22, 5, 21, 19, 15, 21, 18, 4, 5, 2, 20, 19, 1, 19, 23, 5, 1, 12, 19, 15, 8, 1, 22, 5, 6, 15, 18, 7, 9, 22, 5, 14, 15, 21, 18, 4, 5, 2, 20, 15, 18, 19] = (50, 16012) := by decide

-- Matthew 6:13: "And do not lead us into temptation, but deliver us from evil. For Yours is the kingdom and the power and the glory forever. Amen."
theorem matthew_6_13_nasb :
    litePin [1, 14, 4, 4, 15, 14, 15, 20, 12, 5, 1, 4, 21, 19, 9, 14, 20, 15, 20, 5, 13, 16, 20, 1, 20, 9, 15, 14, 2, 21, 20, 4, 5, 12, 9, 22, 5, 18, 21, 19, 6, 18, 15, 13, 5, 22, 9, 12, 6, 15, 18, 25, 15, 21, 18, 19, 9, 19, 20, 8, 5, 11, 9, 14, 7, 4, 15, 13, 1, 14, 4, 20, 8, 5, 16, 15, 23, 5, 18, 1, 14, 4, 20, 8, 5, 7, 12, 15, 18, 25, 6, 15, 18, 5, 22, 5, 18, 1, 13, 5, 14] = (101, 63375) := by decide

end LordsPrayer

#print axioms LordsPrayer.matthew_6_9
#print axioms LordsPrayer.matthew_6_13_en

#print axioms LordsPrayer.matthew_6_13_nasb
