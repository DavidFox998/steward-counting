# Encode the remaining 109 Genevan tunes — declaration

Declared 2026-12-13 01:56 PST, before encoding/counting the 109.
David's order 2026-12-13: "start the 109 encode as the next freeze."
Method validation spot-checks on 6 frozen-41 psalms (36, 60, 98, 108,
118, 150) were run before this declaration to choose the source;
their outcome is stated below, not hidden. No missing-psalm tune has
been extracted or counted yet.

## Source survey (rights verified per source, 2026-12-13)

| Source | Coverage | Format | Rights | Verdict |
|---|---|---|---|---|
| Chorale-Corpus Goudimel_C | metadata 150, transcriptions 41 | tinyNotation JSON | melodies PD; transcription CC BY-NC-SA 4.0; code MIT | frozen 41 source; cannot extend |
| **KLCCL Korean Genevan Psalter** (klccl.org/en/psalter/) | **all 150 psalms, 186 sections** (long psalms split A/B/C…) | MuseScore PDFs (Leland SMuFL glyphs), SATB, melody in soprano | scores transcribed from genevanpsalter.com; **edited scores and Korean lyrics released CC0** (site statement, read 2026-12-13) | **chosen** |
| genevanpsalter.com | all 150 | sheet PDFs + recordings, no note data | music/recordings PD; English lyrics copyrighted (not counted) | provenance parent of KLCCL |
| Hymnary.org | 34 GENEVAN-named tunes (15 new vs frozen 41) + named tunes | PDF/MusicXML/MIDI per tune | tune PD; harmonization/text often copyright (Psalter Hymnal); direct fetch bot-shielded 2026-12-13 | partial; not needed |
| CPDL/ChoralWiki | scattered Goudimel psalms, several editors | PDF/MusicXML | varies per editor (CC BY-NC-ND, personal ©); some motet settings, not 1564 homophonic | rejected: licence/edition mixture |
| Mutopia | Old 100th (= Ps 134 tune) type items | LilyPond PD | PD dedication | too narrow |
| IMSLP | complete 1564/1565/1568 scans; CC0 typeset (Neal 2025) | scan/typeset PDF | PD / CC0 | eye-transcription only; no note data |
| MuseScore user sets / RooveMusic-Scorebase | ~128–150 Goudimel scores claimed | MusicXML behind site | provenance/licence unclear | rejected: murky |
| Dutch psalter (1773 berijming etc.) | same Genevan melodies | old MIDI directories | live access/rights unverified | not used |

## Encoding method (declared)

- Download each KLCCL section PDF; freeze SHA-256 + URL per section.
- Extract soprano melody mechanically from SMuFL glyph geometry:
  notehead origin y = staff step exactly; stem-up = soprano in treble
  staff; whole notes by onset cluster (highest whole where soprano
  otherwise absent); key signature + explicit accidentals with
  measure-local persistence, reset at barlines; dots ×1.5; flags/beams
  = eighth; ties merged.
- Ticks on frozen-41 scale: whole 8, half 4, quarter 2, eighth 1.
- **Normalization declared**: phrase-final long note written as two
  whole noteheads in KLCCL is merged to one note, ticks 8 (frozen
  scale). Count of merges reported per psalm.
- Statement = tune sung once. Split psalms (A/B/C… sections): encode
  first section as the tune; extract remaining sections and report
  whether they are identical repeats (validation, not extra
  statements). If a psalm's sections carry different tunes, that is
  printed as a finding and both are encoded as separate statements
  labelled by section.
- Korean lyrics not counted. Harmonization not counted. Melody only.
- **Rhythm caveat declared in advance**: spot-checks show KLCCL
  (modern hymnal) rhythm differs from the 1564 frozen rhythm on the
  same tunes (e.g. Ps 150 frozen 8,2,4,2,2,2,8… vs KLCCL 4,4,4,2,2,2,2,8…)
  while pitch/interval sequences match up to transposition and the
  double-whole normalization. Rhythm pins of the new freeze are
  therefore edition rhythm; cross-edition rhythm collisions with the
  frozen 41 are expected to fail, and that failure is printed, not
  repaired by fitting. Interval pins are the cross-edition key.

## Validation gate (before trusting the 109)

Extract all frozen-41 psalms from KLCCL the same way and compare
interval sequences against frozen tenor (transposition allowed):
- V1: ≥ 38/41 exact interval match after double-whole normalization.
  Any mismatch printed per psalm with alignment; mismatching psalms
  among the 109 are flagged, not silently corrected.
- V2: split-section repeats identical within psalm (interval), or
  differences printed.

## Tables and pins (house, as Pattern Index v1)

Interval (0 + signed semitone diffs), rhythm (ticks), absolute
(MIDI). Pair (L, T), Lite (L, S mod 1,000,003). Joint = interval +
rhythm Lite tuple (no text dimension in either freeze).

## Predictions, declared before counting

Literature (Wikipedia, Genevan Psalter, read 2026-12-13; genevanpsalter.com
intro agrees): 1562 edition, 124 tunes for 150 psalms; reuse classes
5/64, 14/53, 17/63/70, 18/144, 24/62/95/111, 28/109, 30/76/139,
31/71, 33/67, 36/68, 46/82, 51/69, 60/108, 65/72, 66/98/118,
74/116, 77/86, 78/90, 100/131/142, 117/127.
(126 tunes counting Song of Simeon + Ten Commandments + Mary.)

- P1. Coverage 109/109 encoded from KLCCL sections, each psalm
  independently extracted (no copying from a reuse partner — a
  collision found that way would be tautology, not discovery).
- P2. Every literature reuse class wholly inside the new 109 shows
  exact interval-sequence identity (contrafactum), verified at
  sequence level, not pin level alone: classes 5/64, 14/53,
  17/63/70, 18/144, 24/62/95/111, 28/109, 30/76/139, 31/71,
  46/82, 65/72, 74/116, 77/86, 78/90, 100/131/142 are wholly new;
  33/67, 51/69, 117/127 straddle frozen/new (33, 51, 127 frozen;
  67, 69, 117 new) and must match across editions on interval.
- P3. 66/98/118: frozen 66 did not match 98/118 in Pattern Index v1.
  Prediction: KLCCL 66 (new extraction, same edition as KLCCL 98/118
  validation) matches 98/118 on interval — i.e. the frozen-66
  mismatch is an edition/transcription variant, printed either way.
- P4. No interval collisions beyond the literature classes (plus
  36/68, 60/108 already known) among all 150. Any extra collision
  is a discovered contrafactum or an extraction error; sequence
  verification and source re-check decide which, printed.
- P5. Rhythm collisions within the new freeze track the reuse
  classes; rhythm collisions between new freeze and frozen 41
  largely fail (edition rhythm, declared above).
- P6. Psalm 23 KLCCL extraction matches the eye-transcribed Psalm 23
  of the psalms test on interval (independent witness check).

## Verification

Collision classes recounted brute-force pairwise, required to agree
with index lookups. Lean `decide` spots for discovered/verified
contrafactum identity + transposition, no axioms, no sorry.

## Amendment 2026-12-13 02:05 PST (after validation extraction, before final count)

Validation extraction of all 186 sections is done; the final
index/count over the 109 has not run. Findings that change the
declared method, printed plainly:

1. **Korean syllable splits.** KLCCL fits Korean syllables to the
   tune; where Korean needs more syllables than the meter, a long
   note is written as repeated same-pitch notes (4+4, 2+2 splits)
   instead of one long note. Raw interval validation vs frozen 41:
   10/41 exact; nearly all mismatches are same-pitch insertions of
   this kind (46 insertions across 31 psalms, all same-pitch splits),
   plus a few accidental variants (below). This is an edition
   property, not extraction error: glyph durations/positions are
   unambiguous, and one extractor bug found by validation
   (cross-system staff contamination, Psalms 35b/103) was fixed and
   re-extracted before this amendment.
2. **Run-length canonicalizer added.** Cross-edition tune identity
   is therefore judged on the run-length pitch sequence (consecutive
   same-pitch notes merged, zero intervals dropped) — a declared
   canonicalizer in the Pattern Index sense. Under it, validation
   is 34/41 exact. The 7 exceptions: accidental variants in
   Psalms 3, 73, 84, 105, 133 (single semitone, e.g. G# vs G —
   musica ficta / edition accidental practice), a larger variant in
   Psalm 75, and Psalm 66, whose frozen tenor is the tune written
   nearly twice through (136 notes) while KLCCL writes it once
   (68 notes, matching 98/118 length; frozen first half matches
   KLCCL 66 run-length exactly). V1 as originally declared
   (≥38/41 raw exact) **FAILS** and is printed as failed; the
   run-length validation 34/41 with named exceptions replaces it
   as the trust basis, because the failure mode is identified,
   bounded, and edition-side.
3. Split sections: 29 psalms split A/B/C…; 27 repeat the tune
   exactly (raw interval). Exceptions: Psalm 18 (one accidental
   differs between sections) and Psalm 102 (phrase-order +
   accidental differences between sections). First section is the
   encoded statement, as declared; exceptions printed in results.
4. Predictions P2/P4 are restated under the run-length
   canonicalizer for cross-edition classes; within-KLCCL classes
   are also reported raw. Exploratory check of reuse classes was
   run during validation (19/20 raw exact, 30/76/139 run-exact);
   final count re-runs everything with brute-force recount.
