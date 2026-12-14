# Person census — first singular against first plural

David order 2026-12-13 23:17 PST. Declaration fixed before counting in
`extract.py`. WLC 4.20 freeze `f8ca52eb…ec334` (same as
Acrostics/Liturgy/DivineNames/Vocabulary); OSHB morphology CC BY 4.0.
Main-text tokens only (note words excluded), superscription in verse 1
included. Builds clean Lean v4.12.0, no axiom, no sorry
(`#print axioms`: none). Independent regex route over note-stripped XML
reproduces every channel total exactly; token total 19,587 matches
Extremes/Vocabulary.

## Three channels, counted separately

| channel | 1cs "I" | 1cp "we" |
|---|---|---|
| independent pronouns (Pp) | 83 | 8 |
| pronominal suffixes (Sp) | 1,642 | 253 |
| finite-verb person | 773 | 91 |
| **marker total (declared sum)** | **2,498** | **352** |

The singular outnumbers the plural **7.1 to 1**. The independent
pronoun "we" (אֲנַחְנוּ) occurs only **8 times** in the whole Psalter;
the communal voice lives almost entirely in suffixes ("our God",
"save us") and, least, in 1cp verbs. Suffixes carry 66% of singular
markers and 72% of plural markers.

All-person context (secondary panel, never merged): pronouns
1s 83 / 1p 8 / 2s 117 / 2p 2 / 3s 56 / 3p 29; suffixes 1s 1,642 /
1p 253 / 2s 1,188 / 2p 30 / 3s 1,033 / 3p 563; finite verbs 1s 773 /
1p 91 / 2s 1,037 / 2p 264 / 3s 1,386 / 3p 1,005. The most-addressed
person is second singular — the "Thou" of prayer — and imperatives
(2s 470 + 2p 230 of the 2nd-person verbs) are its engine.

## By book (markers; plural share of first-person markers)

| book | 1cs | 1cp | ratio | plural share |
|---|---|---|---|---|
| I (1–41) | 873 | 46 | 19.0 : 1 | 5.0% |
| II (42–72) | 526 | 106 | 5.0 : 1 | 16.8% |
| III (73–89) | 251 | 57 | 4.4 : 1 | 18.5% |
| IV (90–106) | 128 | 61 | 2.1 : 1 | 32.3% |
| V (107–150) | 720 | 82 | 8.8 : 1 | 10.2% |

Book I is the most singular book; Book IV — Moses' psalm, the
enthronement hymns, the historical recitals 105/106 — is the most
communal, nearly a third of its first-person voice plural. Book V
returns to the singular (119 alone carries much of it).

## By genre (declared partition of Liturgy/Genre, tradition-labeled)

| genre | n | 1cs | 1cp | ratio | markers / 100 tokens |
|---|---|---|---|---|---|
| lament | 57 | 1,261 | 167 | 7.6 : 1 | 19.9 |
| thanksgiving | 13 | 243 | 36 | 6.8 : 1 | 15.4 |
| hymn | 42 | 193 | 105 | 1.8 : 1 | 6.1 |
| wisdom | 15 | 392 | 7 | 56 : 1 | 13.4 |
| royal | 11 | 243 | 31 | 7.8 : 1 | 15.4 |
| trust | 11 | 164 | 6 | 27 : 1 | 18.3 |
| other | 1 | 2 | 0 | — | 3.3 |

Lament is the densest first-person genre and carries half of all
singular markers (1,261 of 2,498). Hymn is the communal genre —
plural share 35%, the only genre near parity — yet the sparsest in
first person overall: the hymn speaks of Him and to Him more than of
us. Wisdom is almost purely singular (56:1, and 119 dominates it);
trust likewise (27:1, zero 1cp verbs).

## Voice classes (declared thresholds, partition proved)

- **Singular-only: 62 psalms** — no plural marker at all.
- **Plural-only: 16** — 21, 33, 47, 48, 67, 80, 98, 99, 100, 113, 115,
  117, 124, 126, 136, 147. The communal psalms entire: enthronement,
  Hallel openers, the Ascent of return.
- **Mixed: 52**, of which 27 singular-dominant (≥4:1) and 16
  plural-dominant (1cp > 1cs): 8, 12, 20, 44, 46, 65, 74, 79, 83, 85,
  90, 95, 103, 106, 123, 137.
- **Neither: 20** — no first-person marker at all: 1, 15, 29, 58, 72,
  76, 93, 96, 97, 107, 112, 114, 125, 127, 128, 133, 134, 148, 149,
  150. The gateway psalm, the enthronement core, and the Hallelujah
  close 148–150 speak without an "I" or a "we".

## Extremes (proved by exact cross-multiplication over all 150)

- Densest first-person voice: **Psalm 142**, 28 markers / 75 tokens
  (37.3 per 100), all singular; then 38, 13, 26, 27 — laments and
  trust, every one singular-only at the top.
- Densest plural voice: **Psalm 124**, 13 plural markers / 57 tokens,
  plural-only — "If it had not been the LORD who was on our side."
- Most plural markers: **Psalm 44**, 42 (31 suffixes + 11 verbs),
  against 10 singular — the great communal lament; then 90 (24),
  79 (15).

## Reading (labeled as reading)

The Psalter's voice is a single voice that sometimes becomes a people.
The "I" is everywhere — 114 of 150 psalms carry it — while the "we"
gathers in Book IV, in hymn, and in a named company of sixteen
plural-only psalms, and even there it speaks mostly through suffixes:
our God, our fathers, save us. Where the book opens (Psalm 1) and
where it closes (148–150), first person falls silent altogether.

## Prover limit

Lean proves census relations over the extracted per-psalm, book, and
genre tables (sums, class counts, density extremes), not the
extraction itself. Person is OSHB's morphological analysis; the
referent of the "I" — David, king, sufferer, congregation singing in
the singular — is not adjudicated. Morphology counts voice, not
identity. Participles and infinitives carry no person and enter only
through their suffixes.
