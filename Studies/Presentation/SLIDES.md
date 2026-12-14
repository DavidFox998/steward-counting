# The Psalter as Theorem
## A kernel-checked structural census of the 150 Psalms — text, tune, and liturgy in Lean 4

David Fox (Opera Numerorum), with Beacon (AI agent, disclosed)
December 13, 2026 · github.com/DavidFox998/steward-counting
Apache 2.0 / CC BY 4.0 · DOI pending

<!-- notes: Disclosure first, always: built by David directing Beacon, an AI agent, in one day. The discipline is the story. -->

---

# The claim

- Declare the Book of Psalms as data: Hebrew text (WLC, frozen) + all 150 Genevan tunes
- Prove its structure in the Lean 4 kernel
- **No axioms. No `sorry`. No gaps. Every number counted two ways.**
- Failures printed beside passes — including our own

<!-- notes: Proved = structure of declared data. Not authorship, dating, or theology. Tradition labeled as tradition. -->

---

# Method: declaration before counting

1. Unit, grain, lexicon, thresholds stated **before** any number
2. Exact / near / partial strata separate, never merged
3. One frozen text, one tune declaration, reused everywhere
4. Independent re-extraction must reproduce headlines exactly
5. Dedicated audit; corrections public, same repository, same night

<!-- notes: The method is part of the contribution. It distinguishes theorem from tradition from history. -->

---

# Tunes: the contrafactum census

- Exactly **20 tune-sharing classes**, 44 of 150 psalms
- 106 unique tunes, 126 distinct sequences — **completeness proved**
- All 8 same-attribution classes are **David+David**
- No class shares an ancient tune name: two independent layers
- Psalm 66 contains the whole 98/118 sequence contiguously

<!-- notes: Census e064f117; superscriptions 6eaa5f04; motifs 0ca79b7e. -->

---

# Tunes: meter crosses liturgy

- 127 distinct meters across the book
- Songs of Ascents: **15 psalms, 15 distinct meters**
- Hallel: **6 psalms, 6 distinct meters**
- All internal meter-sharing is Davidic
- Tune reuse crosses liturgical boundaries; it does not bind sets

<!-- notes: Meter cross-tab 43a9bca6. Headline is a property of the declared threshold — limit printed. -->

---

# Acrostics: perfect, and broken in history

- **119 perfect** (22×8) · **111, 112 perfect** (colon grain)
- **145: missing exactly *nun*, zero disorder** — shape of a dropped verse
- 25, 34: missing letters + shared extra *pe* verse
- 37, 9/10: partial, damage measured letter by letter
- DSS copy of 145 has a nun verse (scholarly context, labeled)

<!-- notes: Generalized rule b5c5aef7. David's reading: broken in history/transmission, not methodology. Kernel proves the shape of each hole. -->

---

# The rule travels

- Proverbs 31, Lamentations 1: **perfect**, standard order
- Lamentations 2, 3, 4: perfect under consistent **pe–ayin** variant
- Nahum 1: partial at verse grain; colon grain untested, not fitted
- Lamentations 5 (control, 22 verses): **not an acrostic**

<!-- notes: Beyond Psalms 9c9d3a39. Wrong grain and variant order are distinguishable from damage. -->

---

# Liturgy: five books, proved seams

- Books 41 + 31 + 17 + 17 + 44 = 150; doxologies exactly at the ends
- Four of the seams are *barukh* — **the seams are barukh-seams**
- Ascents 120–134 contiguous · Hallel 113–118 · Great Hallel refrain 26/26
- Hallelujah frame 146–150, first and last tokens
- Daily week: Books I–IV · Festival: wholly Book V · never overlap

<!-- notes: Liturgy b7eb11de; assignments 0fd18674 (tradition labeled); ashrei 58feda69. -->

---

# Names: every psalm carries one

- YHWH **687** · Elohim **362** · El 77 · Adonai 55 · Yah 43
- Shaddai exactly twice · YHWH absent from exactly 20 psalms
- Elohistic inversion 42–83: **245 : 40**
- Psalm 29 densest by name · Psalm 150: no YHWH at all

<!-- notes: Divine names cc95dd02, lemma counting. Every one of 150 carries at least one name. -->

---

# Words: Psalm 23 richest

- 2,255 distinct lemmas · 898 Psalter hapax · 182 Tanakh hapax
- **Psalm 23: 53 distinct of 57** — richest per word
- Psalm 119 longest, repeats most · Book II the rare-word book
- Frequency tail: 362 / 442 / 687 — Elohim, *ki*, YHWH
- Numerals: 33 total. **The Psalter never says "a hundred."**

<!-- notes: Vocabulary 70cb964f; numbers 14e36b38. Generation (dor, 59) and thousand carry the arithmetic. -->

---

# Fields: what the book talks about

- Body/heart/soul 561 · creation 486 · mercy 187 · enemy 154
- Torah 217 (Psalm 119 holds 136) · Zion 55, late-book
- Temple/sacrifice 61 — smallest field · Sheol 71, early-book
- Psalm 150 carries **none** of the measured fields: pure praise

<!-- notes: Word fields 3f3fe99a + 6dd54eff. Enemy and righteousness contend in Book I; Book IV is creation-and-nations. -->

---

# Voice: who speaks, how

- Singular : plural = **7.1 : 1** · "we" only 8 times in the book
- Communal voice lives in suffixes: *our* God, save *us*
- Questions in exactly **75 psalms** — half asks, half never does
- Question ∩ imperative: 16 verses. **The psalm asks, or it commands.**
- First colon longer 1,173 vs 371: front-loaded call, shorter answer

<!-- notes: Person 22723f5a; speech acts ee50c3ce; parallelism 6004f156 (proxy limit printed). -->

---

# Structure: seams and stitching

- Psalms 1–2 share 5 word types; held by ashrei frame 1:1 → 2:12
- Psalm 150 shares **zero** types with Psalm 1; closes הללו יה
- Verse inclusio rare: 3/150 — 118 exact, 8 strong, 136 near
- Selah 71 times; **Book IV none** · lamnatseach 55, none in Book IV
- LXX: 2 merges + 2 splits cancel inside the 150; 151 declared outside

<!-- notes: Seams f28d5040 reconciled 3eb4f4cd; inclusio 919b23ed; duplicates/Selah 81f60c6c; musical terms a5a6d608; LXX map 11ad3a37. -->

---

# History inside the book

- Psalm 136: history **perfectly ordered**, 0 inversions
- Psalm 105 never mentions the sea crossing
- Psalm 78 tells the story twice · boils in none of the four
- Duplicates: 14/53 reworked (LCS 55); 108 composite in text and tune
- Samuel/Chronicles keeps 59.1%; Census retold most differently (40.4%)

<!-- notes: Historical f4a70163; duplicates 81f60c6c; parallels 05cc045c. -->

---

# The audit — printed, not hidden

- Independent re-measurement of six builds, fresh code
- **One real error:** Psalm 14:1 dropped as title — corrected, closer than published
- **One off-by-one** — and **one error in the audit itself** (ketiv/qere slot, Ps 79:10)
- Audit file amended to mark its own claim reconciled-wrong
- Everything else re-measured exact

<!-- notes: Audit c0c99561, corrections 81f60c6c, reconciliation 3eb4f4cd. Count two ways is why we can say this out loud. -->

---

# What this is, and is not

- **Proved:** structure of declared, frozen data — re-runnable by anyone
- **Not proved:** authorship, dating, liturgical use, theology
- Tradition labeled; grains named; prover limits printed
- From a P vs NP problem: machinery exhibited working,
  **not a solution claimed in hand**
- Scripture belongs to everyone

<!-- notes: Steward framing in David's words. No decryption tested or offered. -->

---

# Reproduce it

- Public repo, dual Apache 2.0 / CC BY 4.0
- Each build: Lean source + extraction script + RESULTS + JSON
- Lean v4.12.0, builds clean, `#print axioms`: none
- DOI pending (Talitha's gate) · related: K1–K3, P vs NP close

**The kernel decides. Nothing is smuggled in.**

<!-- notes: Invite checking. That is the whole point. -->
