/-
Seam Psalms 1, 2 (gateway) and 150 (close) — declaration before counting
(2026-12-13, David order 22:44 PST).

Source: WLC 4.20 Ps.xml freeze SHA-256 f8ca52eb…ec334 (same freeze as
Acrostics / Superscriptions / Liturgy), public-domain text, consonantal
extraction main-text only (variant-note/qere <w> excluded, ketiv stands;
reconciliation 2026-12-13 late, RECONCILIATION-2026-12-13.md); extract.py
in this folder reproduces every number from the frozen Ps.xml.

Declared method (fixed before counting):
- Token: consonantal word split on whitespace and maqqef; final letters
  folded (ךםןףץ -> כמנפצ). No stemming, no prefix stripping, no lemma
  merging: ובדרך and דרך are different types, יהגה and יהגו are different
  types. Shared types are printed in this normalized spelling (דרכ = דרך).
- Type = distinct normalized token; vocabulary = type set.
- Overlap: shared = |A∩B|, union = |A∪B|, Jaccard kept as exact
  (shared, union) pair, containment denominator min(|A|,|B|).
- Sets: Ps 1, Ps 2, gateway G = types(1) ∪ types(2), Ps 150.
  Pairs (1,2), (1,150), (2,150), (G,150).
- Ashrei frame: exact type אשרי occurrences with (verse, token, verse length);
  whole-book occurrences / containing psalms as context, same method.
- Baseline: Jaccard of every adjacent pair (n,n+1), n = 1..149, same method;
  rank of (1,2) and (149,150) with ties counted. Lengths differ across
  psalms, so Jaccard is reported beside raw shared counts, never alone.

Prover limit: Lean proves arithmetic and relations over the extracted counts
and lists below; extraction is script-computed from the frozen source.
"Gateway", "twin pillars", "close" are traditional framings, labeled;
theorems are about declared data. No axiom, no sorry.
-/

/-- (verses, tokens, types) per seam psalm, extracted. -/
def ps1 : Nat × Nat × Nat := (6, 67, 50)
def ps2 : Nat × Nat × Nat := (12, 92, 84)
def ps150 : Nat × Nat × Nat := (6, 37, 24)
/-- Gateway 1+2: (tokens summed, types union). -/
def gateway : Nat × Nat := (159, 129)

/-- Overlap matrix rows: (a, b, shared, union). a = 0 denotes gateway G. -/
def overlaps : List (Nat × Nat × Nat × Nat) :=
  [(1, 2, 5, 129), (1, 150, 0, 74), (2, 150, 2, 106), (0, 150, 2, 151)]

/-- Shared types in full, normalized spelling. -/
def shared12 : List String := ["אשרי", "דרכ", "יהוה", "כי", "על"]
def shared1_150 : List String := []
def shared2_150 : List String := ["אל", "כל"]
def sharedG150 : List String := ["אל", "כל"]

/-- Ashrei occurrences: (psalm, verse, token position, verse length). -/
def ashreiFrame : List (Nat × Nat × Nat × Nat) := [(1, 1, 1, 15), (2, 12, 11, 14)]
def ashreiIn150 : Nat := 0
/-- Whole book, same method: (occurrences, psalms containing אשרי). -/
def ashreiBook : Nat × Nat := (28, 21)

/-- First and last tokens as extracted (normalized). Ps 150 opens הללו and
    closes יה: the two-word spelling, not the single token הללויה. -/
def frameTokens : List (Nat × String × String) :=
  [(1, "אשרי", "תאבד"), (2, "למה", "בו"), (150, "הללו", "יה")]

/-- YHWH-prefix token counts in Ps 1, 2, 150. -/
def yhwhCounts : List Nat := [2, 3, 0]

/-- Adjacent-pair baseline: (pair start, shared, union, pairs strictly
    greater in Jaccard, pairs equal incl. self, total pairs). -/
def adjacentRank12 : Nat × Nat × Nat × Nat × Nat × Nat := (1, 5, 129, 121, 2, 149)
def adjacentRank149 : Nat × Nat × Nat × Nat × Nat × Nat := (149, 5, 79, 52, 1, 149)

theorem gateway_tokens : gateway.1 = ps1.2.1 + ps2.2.1 := by decide
theorem gateway_types_from_overlap :
    gateway.2 = ps1.2.2 + ps2.2.2 - 5 := by decide
theorem overlap_unions_consistent :
    50 + 84 - 5 = 129 ∧ 50 + 24 - 0 = 74 ∧ 84 + 24 - 2 = 106 ∧
    129 + 24 - 2 = 151 := by decide
theorem shared_lists_match_counts :
    shared12.length = 5 ∧ shared1_150.length = 0 ∧
    shared2_150.length = 2 ∧ sharedG150.length = 2 := by decide
/-- The gateway's only shared types with the close come through Ps 2. -/
theorem gateway_close_via_ps2_only : sharedG150 = shared2_150 ∧ shared1_150 = [] := by decide
/-- Ashrei opens the book (Ps 1:1, token 1) and stands in the final verse
    of Ps 2 (12:11 of 14); exactly one in each gateway psalm, none in 150. -/
theorem ashrei_frame :
    ashreiFrame = [(1, 1, 1, 15), (2, 12, 11, 14)] ∧ ashreiIn150 = 0 ∧
    ashreiBook = (28, 21) := by decide
theorem ashrei_is_first_token_of_book :
    frameTokens[0]!.2.1 = "אשרי" ∧ frameTokens[2]!.2.1 = "הללו" ∧
    frameTokens[2]!.2.2 = "יה" := by decide
/-- Honest negative, printed: under the strict declared method the twin
    pillars share only 5 types, Jaccard 5/129, below 121 of 149 adjacent
    pairs and tied with (78,79) at exactly 20/516 = 5/129 (rank 122 tied;
    audit c0c99561's 122/rank 123 was itself an extraction error — see
    RECONCILIATION-2026-12-13.md); Ps 1 and Ps 150 share zero types.
    The seam is carried by the
    ashrei frame and placement, not by vocabulary overlap. -/
theorem pillars_overlap_is_low :
    adjacentRank12.2.2.2.1 = 121 ∧ adjacentRank12.2.2.2.2.1 = 2 ∧ adjacentRank12.2.2.2.2.2 = 149 ∧
    5 * 149 < 129 * 6 := by decide
theorem close_overlap_rank :
    adjacentRank149.2.2.2.1 = 52 ∧ adjacentRank149.2.2.2.2.1 = 1 := by decide
theorem yhwh_in_gateway_not_close : yhwhCounts = [2, 3, 0] := by decide
theorem seam_verse_counts : ps1.1 + ps2.1 + ps150.1 = 24 := by decide
