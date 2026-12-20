import Leningrad.Codex
/-!
# The Masorah check layer

The tradition's own tallies and midpoint marks, entered as **named historical claims**, each graded
against the pinned text by the kernel: `AGREES`, `DIFFERS BY n`, or `NOT DECIDABLE FROM THIS ENCODING`.
None is upgraded; none is dropped. A grade is a fact about *this encoding* (morphhb WLC at db6c5c9b,
its versification and its word division), not a verdict on the claim's own text tradition.

Positions are 1-based. Where a count is even there are two middle positions; `DIFFERS BY n` is the
distance to the nearer one. Sources are named on each claim and in STUDY-NOTE.md.
-/
namespace Leningrad.Masorah
open Leningrad

inductive Grade where
  | agrees
  | differsBy (n : Nat)
  | notDecidable
deriving DecidableEq, Repr

/-- Grade a claimed number against a measured one. -/
def gradeNat (claimed measured : Nat) : Grade :=
  if claimed = measured then .agrees else .differsBy (if claimed ≤ measured then measured - claimed else claimed - measured)

/-- Grade a claimed position against the middle of `n` items (two middles when `n` is even). -/
def gradeMid (claimed n : Nat) : Grade :=
  let lo := (n + 1) / 2
  let hi := n / 2 + 1
  if claimed = lo ∨ claimed = hi then .agrees
  else if claimed < lo then .differsBy (lo - claimed) else .differsBy (claimed - hi)

/-- 1-based position of the verse `ref` in a list. -/
def verseNo (vs : List Verse) (ref : String) : Nat := (vs.findIdx (·.ref = ref)) + 1

/-- Split a layer into words at single spaces, by structural recursion (kernel-reducible).
Agrees with the pin's word division (one space between words). -/
def splitWords (cs : List Char) : List (List Char) :=
  cs.foldr (fun c acc => if c = ' ' then [] :: acc else
    match acc with
    | [] => [[c]]
    | w :: ws => (c :: w) :: ws) [[]]

/-- 1-based section-wide letter number of letter `i` (0-based, letters only) of word `w` (0-based)
of verse `ref`. Letters before the verse come from the per-verse rows; only the target verse's
own text is read. -/
def letterNo : List Verse → List Row → String → Nat → Nat → Nat → Option (Char × Nat)
  | v :: vs, r :: rs, ref, w, i, acc =>
      if v.ref = ref then
        let ws := splitWords v.k.data
        let before := ((ws.take w).map (fun cs => (cs.filter isLetter).length)).sum
        match ((ws.getD w []).filter isLetter)[i]? with
        | some c => some (c, acc + before + i + 1)
        | none => none
      else letterNo vs rs ref w i (acc + r.L)
  | _, _, _, _, _, _ => none

/-- 1-based section-wide word number of word `w` (0-based) of verse `ref`, with that word's letters. -/
def wordNo : List Verse → List Row → String → Nat → Nat → Option (String × Nat)
  | v :: vs, r :: rs, ref, w, acc =>
      if v.ref = ref then
        some (String.mk ((((splitWords v.k.data).getD w []).filter isLetter)), acc + w + 1)
      else wordNo vs rs ref w (acc + r.W)
  | _, _, _, _, _ => none

/-- Grade a claimed pair of adjacent positions (`a`, `a+1`) against the middle pair of `n` items
(`n` even): distance between the pair starts. -/
def gradeMidPair (a n : Nat) : Grade :=
  gradeNat (n / 2) a

/-! ## Sections (proved sums of the per-book theorems) -/

/-- The Prophets (Joshua–Malachi). -/
noncomputable def prophetsVerses : List Verse := Josh.verses ++ Judg.verses ++ B1Sam.verses ++ B2Sam.verses ++ B1Kgs.verses ++ B2Kgs.verses ++ Isa.verses ++ Jer.verses ++ Ezek.verses ++ Hos.verses ++ Joel.verses ++ Amos.verses ++ Obad.verses ++ Jonah.verses ++ Mic.verses ++ Nah.verses ++ Hab.verses ++ Zeph.verses ++ Hag.verses ++ Zech.verses ++ Mal.verses

theorem prophets_total : total (prophetsVerses.map Verse.row) = ⟨553785, 141513, 9296, 3255, 693⟩ := by
  simp only [prophetsVerses, List.map_append, total_append, Josh.total_eq, Judg.total_eq, B1Sam.total_eq, B2Sam.total_eq, B1Kgs.total_eq, B2Kgs.total_eq, Isa.total_eq, Jer.total_eq, Ezek.total_eq, Hos.total_eq, Joel.total_eq, Amos.total_eq, Obad.total_eq, Jonah.total_eq, Mic.total_eq, Nah.total_eq, Hab.total_eq, Zeph.total_eq, Hag.total_eq, Zech.total_eq, Mal.total_eq]
  rfl

/-- The Writings (Chronicles–Nehemiah, in the codex's order). -/
noncomputable def writingsVerses : List Verse := B1Chr.verses ++ B2Chr.verses ++ Ps.verses ++ Job.verses ++ Prov.verses ++ Ruth.verses ++ Song.verses ++ Eccl.verses ++ Lam.verses ++ Esth.verses ++ Dan.verses ++ Ezra.verses ++ Neh.verses

theorem writings_total : total (writingsVerses.map Verse.row) = ⟨338407, 84012, 8064, 2452, 515⟩ := by
  simp only [writingsVerses, List.map_append, total_append, B1Chr.total_eq, B2Chr.total_eq, Ps.total_eq, Job.total_eq, Prov.total_eq, Ruth.total_eq, Song.total_eq, Eccl.total_eq, Lam.total_eq, Esth.total_eq, Dan.total_eq, Ezra.total_eq, Neh.total_eq]
  rfl


/-! ## Torah row lemma -/

theorem torah_rows : Codex.torahVerses.map Verse.row = Gen.spec ++ Exod.spec ++ Lev.spec ++ Num.spec ++ Deut.spec := by
  simp only [Codex.torahVerses, List.map_append, Gen.rows_eq_spec, Exod.rows_eq_spec, Lev.rows_eq_spec, Num.rows_eq_spec, Deut.rows_eq_spec]

/-! ## Claims and grades -/

/-- 1. Masoretic sources (Blau, JQR 1897; Jewish Encyclopedia "Verse Division"): Torah has 5,845 verses. -/
theorem c01_torah_verses_masorah : gradeNat 5845 (total (Codex.torahVerses.map Verse.row)).V = .differsBy 8 := by
  rw [Codex.torah_total]; decide
/-- 2. Kiddushin 30a (baraita): Torah has 5,888 verses. -/
theorem c02_torah_verses_kiddushin : gradeNat 5888 (total (Codex.torahVerses.map Verse.row)).V = .differsBy 35 := by
  rw [Codex.torah_total]; decide
/-- 3. Blau (via Jewish Encyclopedia): the Prophets have 9,294 verses. -/
theorem c03_prophets_verses : gradeNat 9294 (total (prophetsVerses.map Verse.row)).V = .differsBy 2 := by
  rw [prophets_total]; decide
/-- 4. Blau (via Jewish Encyclopedia): the Writings have 8,064 verses. -/
theorem c04_writings_verses : gradeNat 8064 (total (writingsVerses.map Verse.row)).V = .agrees := by
  rw [writings_total]; decide
/-- 5. Blau (via Jewish Encyclopedia): the whole Bible has 23,203 verses. -/
theorem c05_codex_verses : gradeNat 23203 (total (Codex.codexVerses.map Verse.row)).V = .differsBy 10 := by
  rw [Codex.codex_total]; decide
/-- 6. Kiddushin 30a: Psalms has eight verses more than the Torah's 5,888 (literal reading: 5,896). -/
theorem c06_psalms_verses_kiddushin : gradeNat 5896 (total (Ps.verses.map Verse.row)).V = .differsBy 3369 := by
  rw [Ps.total_eq]; decide
/-- 7. Kiddushin 30a: Chronicles has eight verses fewer than the Torah's 5,888 (literal reading: 5,880). -/
theorem c07_chronicles_verses_kiddushin :
    gradeNat 5880 (total (Codex.chroniclesVerses.map Verse.row)).V = .differsBy 4115 := by
  rw [Codex.chronicles_total]; decide

/-- The encoding's Torah midpoint verse is Lev 8:9 (verse 2,927 of 5,853). -/
theorem torah_middle_verse : (Codex.torahVerses.map Verse.ref)[2926]? = some "Lev.8.9" := by decide +kernel
/-- 8. Masorah: the middle verse of the Torah is Lev 8:8. -/
theorem c08_torah_mid_verse_masorah : gradeMid (verseNo Codex.torahVerses "Lev.8.8") 5853 = .differsBy 1 := by decide +kernel
/-- 9. Kiddushin 30a: the middle verse of the Torah is Lev 13:33 (וְהִתְגַּלָּח). -/
theorem c09_torah_mid_verse_kiddushin : gradeMid (verseNo Codex.torahVerses "Lev.13.33") 5853 = .differsBy 159 := by decide +kernel
/-- 10. Soferim 9:3: the middle verse of the Torah is Lev 8:23. -/
theorem c10_torah_mid_verse_soferim : gradeMid (verseNo Codex.torahVerses "Lev.8.23") 5853 = .differsBy 14 := by decide +kernel

/-- The vav of גחון (Lev 11:42, word 4, letter 3) is Torah letter 157,239 of this encoding. -/
theorem gachon_vav : letterNo Codex.torahVerses (Codex.torahVerses.map Verse.row) "Lev.11.42" 3 2 0 = some ('ו', 157239) := by
  rw [torah_rows]; decide +kernel
/-- 11. Kiddushin 30a: the vav of גחון is the middle letter of the Torah. -/
theorem c11_torah_mid_letter : gradeMid 157239 304850 = .differsBy 4813 := by decide

/-- דרש דרש (Lev 10:16, words 4–5) are Torah words 40,921–40,922 of this encoding. -/
theorem darosh_darash :
    wordNo Codex.torahVerses (Codex.torahVerses.map Verse.row) "Lev.10.16" 3 0 = some ("דרש", 40921) ∧
    wordNo Codex.torahVerses (Codex.torahVerses.map Verse.row) "Lev.10.16" 4 0 = some ("דרש", 40922) := by
  rw [torah_rows]; decide +kernel
/-- 12. Kiddushin 30a: דרש דרש are the middle words of the Torah (79,982 words: middle pair 39,991–39,992; claimed pair 40,921–40,922). -/
theorem c12_torah_mid_words : gradeMidPair 40921 79982 = .differsBy 930 := by decide

/-- The encoding's Psalms midpoint verse is Ps 78:36 (verse 1,264 of 2,527). -/
theorem psalms_middle_verse : (Ps.verses.map Verse.ref)[1263]? = some "Ps.78.36" := by decide +kernel
/-- 13. Masorah: the middle verse of Psalms is Ps 78:36. -/
theorem c13_psalms_mid_verse_masorah : gradeMid (verseNo Ps.verses "Ps.78.36") 2527 = .agrees := by decide +kernel
/-- 14. Kiddushin 30a: the middle verse of Psalms is Ps 78:38 (וְהוּא רַחוּם). -/
theorem c14_psalms_mid_verse_kiddushin : gradeMid (verseNo Ps.verses "Ps.78.38") 2527 = .differsBy 2 := by decide +kernel

/-- The ayin of מיער (Ps 80:14, word 3, letter 3) is Psalms letter 43,237 of this encoding. -/
theorem miyaar_ayin : letterNo Ps.verses (Ps.verses.map Verse.row) "Ps.80.14" 2 2 0 = some ('ע', 43237) := by
  rw [Ps.rows_eq_spec]; decide +kernel
/-- 15. Kiddushin 30a: the ayin of מיער is the middle letter of Psalms (78,833 letters: middle 39,417). -/
theorem c15_psalms_mid_letter : gradeMid 43237 78833 = .differsBy 3820 := by decide

end Leningrad.Masorah
