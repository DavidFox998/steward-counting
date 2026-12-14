/-
Psalm 119 deep structure (2026-12-13, David order 22:56 PST).
Declaration fixed before counting; full text in extract.py in this folder,
which reproduces every number from the frozen source.

Source: WLC 4.20 Ps.xml freeze SHA-256 f8ca52eb…ec334 (same freeze as
Acrostics / Liturgy / DivineNames), public-domain text.

Declared method:
- Stanza s = verses 8(s-1)+1 .. 8s, s = 1..22 (176 verses). Initial:
  first consonantal letter of first main-text word, finals folded.
  Variant-note readings excluded; main text only.
- Torah-word lexicon, primary panel, eight synonyms by OSHB lemma
  segment (prefixed forms count): torah 8451, edut 5713+5715 (one
  family, declared), piqqudim 6490, mitzvot 4687, chuqqim 2706,
  mishpatim 4941, dabar 1697, imrah 565. Sense not adjudicated:
  every dabar/mishpat token counts, printed as limit.
- Secondary panel, never merged: derech 1870 ("way").
- Exceptions listed by verse number: zero primary words, and more
  than one. Failures beside passes.

Prover limit: Lean proves arithmetic/relations over the extracted
stanza table and exception lists; extraction is script-computed.
"Rotation" as design is reading, labeled. No axiom, no sorry.
-/

set_option maxRecDepth 8192

/-- Stanza initials, extracted: each stanza's eight verse-initials. -/
def stanzaInitials : List String :=
["אאאאאאאא", "בבבבבבבב", "גגגגגגגג", "דדדדדדדד", "הההההההה", "וווווווו", "זזזזזזזז", "חחחחחחחח", "טטטטטטטט", "יייייייי", "ככככככככ", "לללללללל", "ממממממממ", "ננננננננ", "סססססססס", "עעעעעעעע", "פפפפפפפפ", "צצצצצצצצ", "קקקקקקקק", "רררררררר", "שששששששש", "תתתתתתתת"]

/-- The 22 letters in order, extracted as stanza heads. -/
def stanzaLetters : List String :=
["א", "ב", "ג", "ד", "ה", "ו", "ז", "ח", "ט", "י", "כ", "ל", "מ", "נ", "ס", "ע", "פ", "צ", "ק", "ר", "ש", "ת"]

/-- Per stanza: (s, coveredVerses, distinctSynonyms, countVector in
    lexicon order [torah, edut, piqqudim, mitzvot, chuqqim, mishpatim,
    dabar, imrah], derech, yhwh, words). Extracted. -/
def stanzas : List (Nat × Nat × Nat × List Nat × Nat × Nat × Nat) :=
[
  (1, 7, 6, [1, 1, 1, 1, 2, 1, 0, 0], 3, 1, 48),
  (2, 8, 7, [0, 1, 1, 1, 1, 1, 2, 1], 1, 1, 45),
  (3, 8, 6, [1, 2, 0, 2, 1, 1, 1, 0], 0, 0, 50),
  (4, 8, 7, [1, 1, 1, 1, 1, 1, 2, 0], 5, 1, 42),
  (5, 7, 7, [1, 1, 1, 1, 1, 1, 0, 1], 2, 1, 48),
  (6, 8, 8, [1, 1, 1, 2, 1, 1, 3, 1], 0, 1, 49),
  (7, 8, 6, [3, 0, 1, 0, 1, 1, 1, 1], 0, 2, 47),
  (8, 8, 8, [1, 1, 1, 1, 1, 1, 1, 1], 1, 2, 49),
  (9, 8, 6, [2, 0, 1, 1, 2, 0, 1, 1], 0, 1, 54),
  (10, 8, 8, [1, 1, 1, 1, 1, 1, 1, 1], 0, 1, 51),
  (11, 8, 8, [1, 1, 1, 1, 1, 1, 1, 1], 0, 0, 50),
  (12, 7, 6, [1, 1, 2, 1, 0, 1, 1, 0], 0, 1, 49),
  (13, 8, 7, [1, 1, 2, 1, 0, 1, 1, 1], 0, 0, 54),
  (14, 8, 6, [1, 1, 1, 0, 1, 2, 2, 0], 0, 2, 49),
  (15, 8, 7, [1, 1, 0, 1, 2, 1, 1, 1], 0, 0, 46),
  (16, 7, 7, [1, 1, 1, 1, 1, 1, 0, 1], 0, 1, 49),
  (17, 8, 8, [1, 1, 1, 1, 1, 1, 1, 1], 0, 0, 50),
  (18, 8, 7, [1, 2, 1, 1, 0, 1, 1, 1], 0, 1, 42),
  (19, 8, 7, [1, 2, 0, 1, 1, 1, 1, 1], 0, 3, 44),
  (20, 8, 7, [1, 1, 1, 0, 1, 2, 1, 2], 0, 2, 51),
  (21, 8, 7, [2, 2, 1, 1, 0, 1, 1, 1], 1, 1, 48),
  (22, 8, 7, [1, 0, 1, 2, 1, 1, 1, 2], 0, 2, 49)
]

/-- Verses with zero primary Torah words. Extracted. -/
def zeroVerses : List Nat := [3, 37, 90, 122]

/-- Of those, verses carrying derech (secondary panel). Extracted. -/
def zeroWithDerech : List Nat := [3, 37]

/-- Verses with more than one primary Torah word. Extracted. -/
def multiVerses : List Nat := [42, 43, 48, 160, 168, 172]

def sumNat (l : List Nat) : Nat := l.foldl (· + ·) 0

theorem stanza_count : stanzas.length = 22 := by decide
theorem verse_total : stanzas.length * 8 = 176 := by decide

/-- 22x8 acrostic: every stanza's eight initials are its letter,
    eight times, and the 22 heads are pairwise distinct. -/
theorem acrostic_22x8 :
    stanzaInitials.length = 22 ∧
    (∀ p ∈ List.zip stanzaLetters stanzaInitials,
      p.2 = String.join (List.replicate 8 p.1)) ∧
    stanzaLetters.Nodup := by decide

theorem covered_total :
    sumNat (stanzas.map (fun s => s.2.1)) = 172 := by decide

theorem hits_total :
    sumNat (stanzas.map (fun s => sumNat s.2.2.2.1)) = 178 := by decide

/-- Column totals in lexicon order:
    torah 25, edut 23, piqqudim 21, mitzvot 22, chuqqim 21,
    mishpatim 23, dabar 24, imrah 19. -/
theorem column_totals :
    (List.range 8).map (fun j =>
      sumNat (stanzas.map (fun s => s.2.2.2.1.getD j 0)))
    = [25, 23, 21, 22, 21, 23, 24, 19] := by decide

/-- Exceptions exact: four uncovered verses, two of them derech-only;
    six verses carry more than one primary word. 172 + 4 = 176 and
    172 covered + 6 extra hits = 178. -/
theorem exceptions :
    zeroVerses = [3, 37, 90, 122] ∧
    zeroWithDerech = [3, 37] ∧
    multiVerses = [42, 43, 48, 160, 168, 172] ∧
    172 + zeroVerses.length = 176 ∧
    172 + multiVerses.length = 178 := by decide

/-- Perfect rotation stanzas: covered 8, distinct 8, vector all ones
    (each synonym exactly once). Exactly stanzas 8, 10, 11, 17
    (chet, yod, kaf, pe). -/
theorem perfect_rotation :
    (stanzas.filter (fun s =>
      s.2.1 = 8 ∧ s.2.2.1 = 8 ∧ s.2.2.2.1 = [1,1,1,1,1,1,1,1])).map
        (fun s => s.1)
    = [8, 10, 11, 17] := by decide

/-- Every stanza covers at least 7 of 8 verses and shows at least
    6 of the 8 synonyms. -/
theorem stanza_floor :
    ∀ s ∈ stanzas, 7 ≤ s.2.1 ∧ 6 ≤ s.2.2.1 := by decide

theorem derech_total :
    sumNat (stanzas.map (fun s => s.2.2.2.2.1)) = 13 := by decide

theorem yhwh_total :
    sumNat (stanzas.map (fun s => s.2.2.2.2.2.1)) = 24 := by decide

theorem words_total :
    sumNat (stanzas.map (fun s => s.2.2.2.2.2.2)) = 1064 := by decide

#print axioms acrostic_22x8
#print axioms column_totals
#print axioms exceptions
#print axioms perfect_rotation
