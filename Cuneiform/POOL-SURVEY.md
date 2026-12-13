# Pooled hymns — survey for the held-out test (K14)

Written 2026-12-12. Survey only: no counting, no pins computed. David's
order: survey first, pool declaration second, count third. Bands already
set by David for the eventual count, pending his pool declaration:
statement = marked stanza from each composition's own structure, table
v1 wedge count unchanged, pair 85–100%, Lite 95–100%.

Fence (David, binding): pool only compositions whose own structure is
marked the way Kesh's is — lettered divisions in the data, or an
equivalent marked division. No imposed segmentation, no line-blocks, no
hand-cut stanzas.

Corpus: the same frozen epsd2/literary release as the King List and Kesh
work (`epsd2-literary-20220921.zip`, CC0, 2021-12-21; ETCSL CC BY-NC-SA
tension stands as flagged for Talitha's gate).

## Detection method (exact, re-runnable)

Scripts in `~/workspace/cuneiform-work/pool/` (`census.py`,
`divisions.py`, `detail.py`, `refrain.py`). For every composite
(Q-number) text in the freeze — 389 texts, 34,038 line-starts:

1. Extract line-start labels in document order from the cdl tree; also
   census discourse subtypes (only `body` occurs, 386 texts; 3 texts
   have no discourse node) and node types (no section/stanza node type
   exists — marking lives in labels only).
2. Parse each label against three patterns:
   - rubric-letter: `^(.+?) ([A-ZŠŊ]+), (\d+.*)$` — e.g. `e A, 1`
     (Kesh), `sa-gida A, 1`, `barsud C, 35`;
   - segment: `^(?:Ver\.(\d+), )?Seg\.([A-Z]+), (\d+.*)$`;
   - proverb: `^proverb ([\w.\-]+), (\d+.*)$`.
   Anything else is plain numeric or unlabeled.
3. Division = maximal contiguous run of one (rubric, letter) key.
   Unlabeled/plain lines fall inside the open division by position
   (the Kesh convention); lines before the first division are counted
   separately as uncovered.
4. Refrain check on leading candidates: line form-sequences (word
   `f.form` tuples between line-starts); exact repeated lines
   (≥3 occurrences) and their position within divisions.

## Census: how the freeze marks structure

| Marking class | Texts | What it is |
|---|---|---|
| Plain numeric / unlabeled only | 218 | No division marking. Rejected by the fence. |
| Rubric-letter | 72 | Sumerian structural rubrics + letter: `sa-gida`, `sa-jara`, `barsud`, `cagbatuku`, `uru`, `kicu`, `unknown`, and Kesh's `e`. The composition's own section names. |
| Seg-letter | 73 | ETCSL editorial segments (`Seg.A`, `Seg.B`, …), sometimes under `Ver.N`. Lettered divisions in the data, but editorial, not the composition's own rubric. Weaker class — see below. |
| Proverb-numbered | 26 | Each proverb numbered (`proverb 1.1, 1`). Statement would be the proverb, median 1–2 lines: too short, and list-like. Rejected for this test. |

7 texts mix rubric and Seg marking. 34 rubric texts have fewer than 3
divisions (56 divisions pooled) — real marking, small contribution.

## The honest complication: rubric divisions are sections, not uniform stanzas

Kesh's divisions are uniform stanzas (7–24 lines, median 16), each
closing with refrain + self-count. The other rubric-marked texts are
overwhelmingly **adab/tigi hymns** (royal praise, ETCSL 2.4–2.6), whose
divisions are the named sections of a fixed liturgical form:
`barsud` and `cagbatuku` sections run short (often 4–7 lines),
`sa-gida`/`sa-jara` run long (up to 33), `uru` closes. Letters run
across the sections (A, B, C, …), with gaps where sections are lost,
and `unknown` where the rubric itself is not preserved. Exact repeated
refrain lines: **none** in the adab candidates checked (Q000444,
Q000427, Q000483, Q000439, Q000449, Q000484, Q000492 — zero line types
repeated ≥3×); Kesh's refrain exactness is so far unique in the freeze.

So a pooled statement = one marked division, but divisions differ in
kind and length far more than Kesh stanzas or King List reign entries.
Pooled division sizes (clean rubric ≥5 pool below): min 2, median 7,
max 33 lines — a shorter dose than Kesh (median 16) or reign entries
(median ~19 units at line level far longer). David's pair band
85–100% is therefore a genuine risk, not a formality. The survey does
not move the band; it flags the dose.

## Candidates: clean rubric-marked, ≥5 divisions (13 texts, pooled n = 83)

Clean = rubric marking only (no Seg admixture), no embedded second
version, full coverage from line 1. Sorted by division count.
Sizes are lines per division, min/median/max, unlabeled lines assigned
by position.

| Q | Composition | ETCSL | Divs | Lines | Sizes | Unlab. | Division keys |
|---|---|---|---|---|---|---|---|

| Q000751 | The Keš temple hymn | 4.80.2 | 10 | 165 | 7/16/24 | 11 | e A, e B, e C, e D, e E, e F, e G, e H, e I, e J |
| Q000444 | An adab to Nergal for Šu-ilišu (Šu-ilišu A) | 2.5.2.1 | 8 | 68 | 5/6/25 | 1 | barsud A, cagbatuku B, barsud C, cagbatuku D, barsud E, barsud F, sa-jara H, uru I |
| Q000427 | An adab (?) to Suen for Šu-Suen (Šu-Suen F) | 2.4.4.6 | 7 | 68 | 4/6/25 | 0 | barsud A, cagbatuku B, barsud C, cagbatuku D, sa-barsuda E, sa-jara G, uru I |
| Q000463 | An adab to Nanna for Išme-Dagan (Išme-Dagan M) | 2.5.4.13 | 7 | 101 | 2/13/33 | 0 | sa-gida A, unknown C, sa-jara D, uru F, unknown A, sa-jara B, uru D |
| Q000483 | An adab to An for Lipit-Eštar (Lipit-Eštar C) | 2.5.5.3 | 7 | 58 | 3/7/21 | 3 | barsud A, cagbatuku B, cagbatuku C, barsud D, sa-gida E, sa-jara G, uru I |
| Q000439 | A tigi to Nanaya for Išbi-Erra (Išbi-Erra C) | 2.5.1.3 | 6 | 43 | 5/6/15 | 0 | barsud A, cagbatuku B, barsud C, cagbatuku D, sa-gida E, sa-jara G |
| Q000449 | An adab to Ningublaga for Iddin-Dagan (Iddin-Dagan C) | 2.5.3.3 | 6 | 64 | 5/7/27 | 0 | barsud A, cagbatuku B, barsud C, unknown D, sa-jara E, uru G |
| Q000484 | An adab to Ninurta for Lipit-Eštar (Lipit-Eštar D) | 2.5.5.4 | 6 | 51 | 4/7/18 | 0 | barsud A, cagbatuku B, barsud C, sa-gida D, sa-jara F, uru H |
| Q000492 | An adab to Ninurta for Ur-Ninurta (Ur-Ninurta C) | 2.5.6.3 | 6 | 55 | 4/6/23 | 0 | barsud A, cagbatuku B, barsud C, sa-gida D, sa-jara F, uru H |
| Q000425 | A tigi (?) to Ninurta for Šu-Suen (Šu-Suen D) | 2.4.4.4 | 5 | 62 | 5/10/31 | 1 | barsud A, cagbatuku B, barsud C, sa-gida D, sa-jara F |
| Q000426 | An adab to An for Šu-Suen (Šu-Suen E) | 2.4.4.5 | 5 | 21 | 2/5/5 | 0 | cagbatuku A, barsud B, unknown C, sa-gida D, uru F |
| Q000494 | An adab to An for Ur-Ninurta (Ur-Ninurta E) | 2.5.6.5 | 5 | 50 | 5/6/19 | 0 | barsud A, cagbatuku B, sa-gida C, sa-jara D, uru E |
| Q000500 | An adab to Nanna for Gungunum (Gungunum A) | 2.6.2.1 | 5 | 32 | 3/5/10 | 0 | barsud A, cagbatuku B, unknown C, sa-jara D, uru E |

Flags: Q000463's letters restart mid-text (`…uru F, unknown A, sa-jara
B, uru D`) — possibly two pieces concatenated in the composite; its 7
divisions are counted as marked, but David may want it out. Letter gaps
(e.g. Q000444 jumps E, F, H, I) are lost sections, normal in this
material. Q000751 Kesh carries 11 unlabeled lines, assigned by position
as in the gate report.

Excluded from clean despite ≥5 divisions: Q000465 Išme-Dagan O (8
divisions but an embedded `sa-gida version 2` — two versions in one
composite, one key in two runs); Q000438 Išbi-Erra B and Q000479 hymn
to Inana for Išme-Dagan (rubric/Seg mixed marking).

## Wider rubric field (≥3 divisions, 38 texts, pooled n = 173)

Beyond the clean ≥5 set and the 3 excluded ≥5 texts: 22 further rubric texts with 3–4 divisions,
including the only other deity/temple hymns with rubric marking —
Q000752 hymn to the E-kur (ETCSL 4.80.4, 3 divisions, sizes 13/16/42,
the closest kin to Kesh in genre and dose), Q000677 Nanna H, Q000712
Ninisina E, Q000715 Ninlil A (3 divisions each). The rest are adab/tigi
royal praise. Full table in `pool/detail.json`; the ≥3 clean pool is
33 texts, n = 146, sizes 2/9/42.

## Seg-marked hymns: the weaker class (13 texts, pooled n = 48)

Hymns whose only marking is ETCSL `Seg.` divisions include Q000616 Bau
A (4 divisions, 12/20/38), Q000692 Nanše C (5, 12/17/63), Q000659
Dumuzid-Inana C1 (4, 23/26/32), Q000721 Ninurta B and Q000737 Nuska A
(4 each, median 24). Sizes are Kesh-like, but the marking is editorial
segmentation, not the composition's own rubric — under a strict reading
of the fence these do not enter; under a loose reading ("lettered
divisions in the data") they do. David's ruling. Note Q000400 Šulgi F
has 96 plain lines before Seg.A — partial coverage, would need an
exclusion rule.

## Near-misses rejected by the fence

218 of 389 composites carry no division marking at all (plain numeric
labels, unlabeled lines, or both) — including the King List Q000371
itself, Šulgi A Q000395, and Song of the Hoe Q000778. 26 proverb
collections mark proverbs, not stanzas (median statement 1–2 lines).
Honest negative: self-marking hymns are a minority of the freeze, and
uniform-stanza marking like Kesh's is, so far, Kesh alone.

## Pooled n options (no pins counted)

| Pool | Texts | Pooled n | Division sizes min/med/max |
|---|---|---|---|
| Kesh alone (gate-stopped) | 1 | 10 | 7/16/24 |
| Clean rubric ≥6 divisions | 9 | 63 | 2/7/33 |
| **Clean rubric ≥5 divisions** | **13** | **83** | **2/7/33** |
| Clean rubric ≥4 divisions | 16 | 95 | 2/7/33 |
| Clean rubric ≥3 divisions | 33 | 146 | 2/9/42 |
| All rubric ≥3 (incl. mixed/versioned) | 38 | 173 | — |
| Seg hymns ≥3 (weaker class, if ruled in) | 13 | 48 | — |

## Recommended pool

**Clean rubric ≥5: 13 texts, n = 83** — Kesh plus twelve adab/tigi
hymns, every statement a division the composition itself marks, no
editorial segmentation, no embedded versions, full coverage. It is
comparable in n to the King List reign-entry cell (62) and larger,
which the band needs given the shorter median division. Two judgment
calls left to David: Q000463 (letter restart) in or out, and whether
to add Q000752 E-kur hymn (3 divisions, temple hymn, Kesh-like dose)
despite the ≥5 threshold — genre kinship against threshold cleanliness.

Declaration, bands, and count wait on David's pool ruling.
