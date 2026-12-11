/- Steward verses demo — five grace verses in Lean, built 2026-12-10
   on David's word ('show me'). English KJV text, a1z26 table
   (same method as K3 General Writing). No imports, no sorry,
   no axioms beyond the standard trio. Each verse is a list of
   letter values; litePin recomputes its pin in-kernel. -/

namespace StewardVerses

/-- Positional sum from a starting position. -/
def aux : Nat -> List Nat -> Nat
  | _, [] => 0
  | i, v :: vs => i * v + aux (i + 1) vs

/-- Lite pin: (letter count, positional sum mod 1000003). -/
def litePin (vs : List Nat) : Nat × Nat :=
  (vs.length, aux 1 vs % 1000003)

-- Matthew 7:12: "Therefore all things whatsoever ye would that men should do to you, do ye even so to them: for this is the law and the prophets."
theorem matthew_7_12 :
    litePin [20, 8, 5, 18, 5, 6, 15, 18, 5, 1, 12, 12, 20, 8, 9, 14, 7, 19, 23, 8, 1, 20, 19, 15, 5, 22, 5, 18, 25, 5, 23, 15, 21, 12, 4, 20, 8, 1, 20, 13, 5, 14, 19, 8, 15, 21, 12, 4, 4, 15, 20, 15, 25, 15, 21, 4, 15, 25, 5, 5, 22, 5, 14, 19, 15, 20, 15, 20, 8, 5, 13, 6, 15, 18, 20, 8, 9, 19, 9, 19, 20, 8, 5, 12, 1, 23, 1, 14, 4, 20, 8, 5, 16, 18, 15, 16, 8, 5, 20, 19] = (100, 65649) := by decide

-- John 8:11: "Neither do I condemn thee: go, and sin no more."
theorem john_8_11 :
    litePin [14, 5, 9, 20, 8, 5, 18, 4, 15, 9, 3, 15, 14, 4, 5, 13, 14, 20, 8, 5, 5, 7, 15, 1, 14, 4, 19, 9, 14, 14, 15, 13, 15, 18, 5] = (35, 7004) := by decide

-- Romans 14:19: "Let us therefore follow after the things which make for peace, and things wherewith one may edify another."
theorem romans_14_19 :
    litePin [12, 5, 20, 21, 19, 20, 8, 5, 18, 5, 6, 15, 18, 5, 6, 15, 12, 12, 15, 23, 1, 6, 20, 5, 18, 20, 8, 5, 20, 8, 9, 14, 7, 19, 23, 8, 9, 3, 8, 13, 1, 11, 5, 6, 15, 18, 16, 5, 1, 3, 5, 1, 14, 4, 20, 8, 9, 14, 7, 19, 23, 8, 5, 18, 5, 23, 9, 20, 8, 15, 14, 5, 13, 1, 25, 5, 4, 9, 6, 25, 1, 14, 15, 20, 8, 5, 18] = (87, 42676) := by decide

-- Ephesians 4:32: "And be ye kind one to another, tenderhearted, forgiving one another, even as God for Christ's sake hath forgiven you."
theorem ephesians_4_32 :
    litePin [1, 14, 4, 2, 5, 25, 5, 11, 9, 14, 4, 15, 14, 5, 20, 15, 1, 14, 15, 20, 8, 5, 18, 20, 5, 14, 4, 5, 18, 8, 5, 1, 18, 20, 5, 4, 6, 15, 18, 7, 9, 22, 9, 14, 7, 15, 14, 5, 1, 14, 15, 20, 8, 5, 18, 5, 22, 5, 14, 1, 19, 7, 15, 4, 6, 15, 18, 3, 8, 18, 9, 19, 20, 19, 19, 1, 11, 5, 8, 1, 20, 8, 6, 15, 18, 7, 9, 22, 5, 14, 25, 15, 21] = (93, 51827) := by decide

-- Matthew 7:1-2: "Judge not, that ye be not judged. For with what judgment ye judge, ye shall be judged: and with what measure ye mete, it shall be measured to you again."
theorem matthew_7_1_2 :
    litePin [10, 21, 4, 7, 5, 14, 15, 20, 20, 8, 1, 20, 25, 5, 2, 5, 14, 15, 20, 10, 21, 4, 7, 5, 4, 6, 15, 18, 23, 9, 20, 8, 23, 8, 1, 20, 10, 21, 4, 7, 13, 5, 14, 20, 25, 5, 10, 21, 4, 7, 5, 25, 5, 19, 8, 1, 12, 12, 2, 5, 10, 21, 4, 7, 5, 4, 1, 14, 4, 23, 9, 20, 8, 23, 8, 1, 20, 13, 5, 1, 19, 21, 18, 5, 25, 5, 13, 5, 20, 5, 9, 20, 19, 8, 1, 12, 12, 2, 5, 13, 5, 1, 19, 21, 18, 5, 4, 20, 15, 25, 15, 21, 1, 7, 1, 9, 14] = (117, 77645) := by decide

end StewardVerses

#print axioms StewardVerses.matthew_7_12
#print axioms StewardVerses.john_8_11