# Encode the remaining 109 Genevan tunes — results

Run 2026-12-13. Declaration: ENCODE-109-DECLARATION.md (01:56 PST,
amended 02:05 PST after validation, before final count).
David's order: "start the 109 encode as the next freeze."

## Coverage: 109/109

All 109 missing psalms encoded, each independently extracted from
its own KLCCL section PDF (no copying from reuse partners).
Source: KLCCL Korean Genevan Psalter, scores transcribed from
genevanpsalter.com, **edited scores released CC0** (site statement
read 2026-12-13); melodies public domain (1539–1562). Korean lyrics
and harmonization not counted; soprano melody only.
Per-psalm provenance (section, source page, PDF SHA-256, bytes, key
signature, note count, double-whole merges) in
`genevan-tunes-encoded.tsv`. Extractor staged as `klccl_extract.py`
(SMuFL glyph geometry; PyMuPDF). Gaps: none.

Split psalms: 29 psalms have A/B/C… sections in KLCCL; 27 repeat
the tune exactly. Exceptions printed: Psalm 18 (one accidental
differs between sections), Psalm 102 (phrase-order + accidental
differences). First section encoded, as declared.

## Validation against frozen 41 (extractor trust basis)

- Raw interval exact: **10/41**. V1 as originally declared
  (≥38/41) **FAILS — printed as failed.**
- Cause identified: KLCCL fits Korean syllables by splitting long
  notes into repeated same-pitch notes (46 same-pitch insertions
  across 31 psalms), plus edition accidental variants.
- Run-length canonicalizer (consecutive same-pitch merged):
  **34/41 exact**. Exceptions: single-semitone accidental variants
  Psalms 3, 73, 84, 105, 133; larger variant Psalm 75; Psalm 66
  frozen tenor writes the tune nearly twice (136 notes) vs KLCCL
  once (68; frozen first half matches KLCCL 66 run-length exactly).
- One extractor bug found by validation (cross-system staff
  contamination, Psalms 35b/103) fixed and re-extracted.

## Predictions scored

- P1 coverage 109/109 independent: **PASS**.
- P2 literature reuse classes exact interval identity:
  **19/20 classes raw-exact** in KLCCL extraction, including the
  four-way 24/62/95/111 and 66/98/118. Sole exception 30/76/139:
  139 differs raw (one Korean syllable split), run-length exact.
  Declaration error corrected: straddle class is only 117/127
  (127 frozen); 33 and 51 are not in the frozen 41. 117-klccl
  collides with frozen 127 on raw interval across editions.
- P3 KLCCL 66 matches 98/118: **PASS** (raw interval + rhythm +
  absolute identical in KLCCL). The Pattern Index v1 frozen-66
  mismatch is the frozen tenor's double-length writing, now
  explained.
- P4 no extra interval collisions: **PASS at sequence level.**
  Index over frozen 41 + new 109 (150 statements): interval
  Lite collisions 44/150 in 20 classes — exactly the literature
  classes as represented (66 absent, frozen double-length; 139
  split off raw). Run-interval: 49/150 in 22 classes; the two
  extra classes (frozen 1 / 112-klccl, 39 / 106) are **Lite pin
  collisions, not sequence identity** — verified by sequence
  comparison and Lean `decide` (39/106). No discovered
  contrafactum beyond literature; that negative is the result.
- P5 rhythm: within-KLCCL rhythm collisions track reuse classes
  (39/150, 18 classes; 24/62/95/111 rhythm differs in one member,
  30/76/139 rhythm differs). Cross-edition rhythm collisions with
  frozen 41: only the pre-known 36/68 and 60/108 (both frozen);
  117/127 separates on rhythm as declared. **PASS as declared.**
- P6 Psalm 23 eye transcription vs KLCCL: **FAIL, printed.**
  KLCCL 23 (67 67 67 62…) matches the genevanpsalter.com complete
  book soprano by eye check; the psalms-test eye transcription
  from the guitar sheet (66 67 67 62…) is a different melody
  variant. Flagged for Beacon: the Psalm 23 witness in the psalms
  test should be re-examined before it is relied on.

Absolute-pitch collisions 38/150 in 16 classes (reuse classes
printed at same pitch in KLCCL; 60/108 and 117/127 separate —
transposed printings, as in frozen 41).

## Verification

Collision classes recounted brute-force pairwise; exact agreement
with index lookups asserted in the count script. Every collision
class sequence-verified (pin class vs sequence identity reported
separately). Lean spots `StewardGenevan109.lean` (toolchain
v4.12.0): 24/62/95/111 and 66/98/118 interval identity, 30/139
run identity + raw difference, 39/106 pin-collision-not-identity;
all `decide`, `#print axioms` none, run and verified 2026-12-13.

## Licence notes for Talitha's gate

- KLCCL edited scores CC0; melodies PD. No licence barrier known
  for the new freeze; credit KLCCL + genevanpsalter.com.
- Frozen 41 transcription remains CC BY-NC-SA 4.0 (Chorale-Corpus)
  — unchanged licence note before any mint combining both.
- Hymnary harmonizations/text copyrighted — not used. CPDL editor
  licences mixed — not used. English/Korean lyrics not counted.

## Files

- `ENCODE-109-DECLARATION.md` — declaration + amendment
- `ENCODE-109-RESULTS.md` — this file
- `genevan-tunes-encoded.tsv` — 109 tunes, MIDI + ticks, provenance
- `index-all.tsv` — 150 statements, house pins (interval,
  run-interval, rhythm, absolute)
- `klccl_extract.py` — extractor
- `StewardGenevan109.lean`, `lean-toolchain`
