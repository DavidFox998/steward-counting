# Steward Counting

A scientific study of three frozen texts — the Greek New
Testament (MorphGNT SBLGNT), the Hebrew Tanakh (morphhb),
and the delivered Quran text — under one discipline:

**Count truly, say what the measure says, and stop.**
The steward keeps the entrusted text's account truly:
measurement before assertion. Claims are declared before
they are counted, with their falsifiers stated in advance;
failures and refusals are printed beside passes, never
hidden.

Every load-bearing claim in this repository is a Lean 4
theorem (pinned toolchain: **Lean 4.12.0**), proved under
the house gate: build green, sorry census 0, no
file-declared axioms, and `#print axioms` inside the
classical trio (propext, Classical.choice, Quot.sound) —
most of the board depends on fewer, and the Tapestry's
spot-checked pairs on none at all.

## The measure

Three houses, three value tables, never merged
(`Corpus/VALUE-TABLES-v1/`, frozen 2026-11-27):

- **Greek** — isopsephy values (α 1 … ω 800), final sigma
  ς = 200, accents stripped; a word is one MorphGNT row.
- **Hebrew** — standard values (א 1 … ת 400), final forms
  at base value.
- **Arabic** — abjad values (ا 1 … غ 1000).

Levels are kept distinct — Letter, Word, Verse, Phrase,
Root, Corpus, Map. The same integer is a different fact at
different levels, and no relation is carried across levels
without a bridge built for it. The whole-of-scripture pin
index is **Pym** (`Tapestry/Pym/`): 37,376 verses with
their (letter-count, total) pairs, SHA-256
`f465b38e29e066ac93f8962f763c9837de04e0dda6048d5aed46fd560e031f7e`.

## The proved board

- **Theorem 1** — count ≠ sum, as measures: 1a proved over
  a restricted subalphabet; Target1b proved over the whole
  corpus — letter-count 191 occurs in exactly 3 verses,
  verse-total 191 in exactly 0.
- **Theorem 2** — the εὐθέως pair: 2a (Phrase passes for
  John 6:21 / Matthew 4:20, fails for John 1:23), 2b/2c
  (Root passes for the εὐθύς family by Strong's derivation,
  fails for εὐθυμέω — the trap pair).
- **Theorem 3** — the Level framework: three houses, seven
  levels, three value functions; the 191 profile and the
  non-meeting pin (Greek Δαυίδ 419 ≠ Arabic داوود 21).
- **Theorem 4** — the 301 profile (אֵשׁ): letter value in
  no house; a word in every house; a verse count or total
  in none.
- **Theorem 5** — the 2 Timothy 3:16 entry: θεόπνευστος
  1389, ἐλεγμόν 203 beside its lemma ἐλεγμός 353, with
  John 15:10 and Ali 'Imran 3:31–32 placed through Pym.
- **The Tapestry** — every verse of the three corpora
  in-kernel as a pair theorem recomputed to Pym: 237
  files, 37,376 verses, all green. See `Tapestry/`.

Declarations come before execution throughout; the
pinning record (declarations, the Strong's import and its
adoption, the 308-vs-355 correction) is in `Pinning/`,
with SHA-256 hashes in the assembly record.

## How to verify

Install Lean 4.12.0 (elan, toolchain
`leanprover/lean4:v4.12.0`). Every `.lean` file here is
self-contained — no imports beyond the file itself — so
any file checks directly:

```
lean Theorems/Theorem3/StewardCounting_Theorem3_LevelFramework.lean
lean Tapestry/PairTheorems/Tapestry_Quran_073_p1.lean
```

Add `#print axioms <theorem>` to a copy of a file to see
its axiom footprint. The Tapestry's full gate (counts two
ways, censuses, spot-checks, the eight individually
handled failures and their repair) is recorded in
`Tapestry/Finals/` and `Tapestry/Errors/`.

## Layout

- `Theorems/` — Theorems 1–5: Lean files and their records.
- `Tapestry/` — Pym, the 237 pair-theorem files, the
  failure log (Errors), the gate records (Finals).
- `Pinning/` — declarations, import, adoption, correction.
- `Corpus/` — the frozen value tables and the frozen
  editions the counts were taken from.

This repository is canonical. The `Steward counting`
folder inside the p-vs-np repository is assembled from
it, hash-checked; if a file ever differs between the two,
the hash says so.
