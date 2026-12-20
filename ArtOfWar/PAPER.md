# Steward Counting - The Art of War: Declared-Grain Pin Kernel over the Chinese Received Text and Giles's 1910 Translation

## 13 chapters at five declared grains, two languages never merged, collisions named

**David Fox (Opera Numerorum / Entangled Technologies LLC), with Beacon (AI agent, disclosed)**
20 December 2026 - Prepared for a Zenodo deposit; David approved minting 20 December 2026; **not yet minted at package freeze**
Source repository: `github.com/DavidFox998/steward-counting`, `ArtOfWar/` (9 files).
main head verified live 20 December 2026: `c970a781e5fcde0a958a2f913cee9100dbddf39f`.
Related minted work: Psalter flagship, DOI 10.5281/zenodo.25201011;
Saints series, DOI 10.5281/zenodo.25458984; Lord's Prayer,
DOI 10.5281/zenodo.25459162.

---

## Abstract

We pin Sun Tzu's *Art of War* in two language strata that are never
merged -- the Chinese received text in its original state (Chinese
Wikisource transcription, CC BY-SA credited, frozen by SHA-256; ancient
text public domain) under a declared-invented Unicode-codepoint table,
and Lionel Giles's 1910 English translation (public domain) under a1z26 --
at five grains declared before counting. Chapter strata (n = 13 each) are
unbanded record, reported as record and never as passes. The banded
strata, counted two ways with exact agreement and recomputed from the
packaged tables for this paper: Chinese paragraphs (primary, n = 74)
100.00% unique under pair pin *(L, T)* and Lite pin
*(L, S mod 1,000,003)*; Chinese sentences (n = 292) 99.32% under both,
with two identity collision classes named; English sections (primary,
n = 383) pair 98.96%, Lite 100.00%, with four pair collisions named, each
separating on Lite. Totals: 6,082 Chinese characters and 49,257 English
letters, reproducing at every grain within each language. Bands (pair
80-100%, Lite 90-100% for n of 20 or more) were declared before counting;
there is no band failure, and the near-misses are printed at full size.
Editorial segmentation (Chinese paragraphing and sentence punctuation,
Giles's section numbering) is declared; the Yinqueshan slip text is a
named gap. Five Lean 4 Lite spot pins are proved by `decide` with no
axioms and no `sorry`. No military or historical claim is made.

## 1. What Steward counting is

Steward counting came out of a P vs NP problem. It is an exhibition of
machinery working toward a valid solution, not a solution claimed in hand.
David Fox's framing, applied identically here and across the minted
K-series, the Psalter flagship (DOI 10.5281/zenodo.25201011), the Saints
series (DOI 10.5281/zenodo.25458984), and the Lord's Prayer deposit
(DOI 10.5281/zenodo.25459162), both minted 20 December 2026:

1. **Declaration before counting.** Corpus, edition, licence, grain,
   inclusion rules, tables, and pass/fail bands are frozen before numbers
   are taken, so a verdict measures the material, not a unit chosen
   afterward to flatter it.
2. **Freeze by hash; strata never merge.** Each witness, language, book,
   panel, and grain is a separate stratum, counted beside the others,
   never inside them. A secondary panel is printed beside the primary,
   never merged into it.
3. **Pins.** A statement carries the pair pin *(L, T)* -- unit count *L*
   and value total *T* under a declared table -- and the Lite pin
   *(L, S mod 1,000,003)*, where *S* is the position-weighted sum
   (positions 1-indexed). Where a table is invented rather than
   traditional, the declaration says so in plain words, and the result
   is read as measuring separation under that declared table.
4. **Count two ways; the kernel decides.** Every headline number is
   produced by two independent routes required to agree exactly; finite
   decidable claims are proved in Lean 4 (4.12.0) by computation, with
   no `axiom`, no `:= True`, no `trivial`, and no `sorry`. Unformalized
   steps become named hypothesis sockets -- visible definitions with
   decidable falsifiers -- never axioms. The labels **Proved**,
   **Measured**, and **Cited** never merge, and Measured is never
   printed as Proved.
5. **Fails beside passes.** Bands and hypotheses are declared in advance
   so misses are results. Collisions are named; a collision that is
   identity (the same repeated words carrying one pin) is the pin
   working, and is distinguished from a genuine separation failure.
   Nothing is repaired to reach a band: no text is emended, no grain is
   moved after the fact, and a map that is wrong is amended as a map,
   not by recounting.
6. **Licence and permission first.** Public-domain and licensed sources
   only. Transcription licences (for example Wikisource CC BY-SA) are
   credited and carved out, not absorbed into the deposit licence.
   Scripture and the classics belong to everyone; this counting is not
   sealed-core material and makes no theological claim.
7. **The ledger is exact.** Each paper closes with what was made, what
   sits at a gate, and what was not made. A paper goes with every mint,
   so a DOI never lands without its declaration, its failures, and its
   fences attached.

Steward witnesses and measures. It does not judge.

## 2. Declaration: corpus, edition, licence, grain

Declared 13 December 2026, 00:50 PST, before any pin was computed, on
David's order of that day to add *The Art of War* "preferable in its
original state" (`ArtOfWar/DECLARATION.md`, frozen in this package;
amended 00:51 PST for three source defects, first parse superseded and
not reported, no statement rule, table, or band changed). Two language
strata, never merged, each at declared grains:

| Stratum | Frozen source | Licence |
|---|---|---|
| Chinese received text, traditional characters, 13 chapters | Chinese Wikisource transcription fetched 2026-12-13, 31,198 bytes, SHA-256 `e02e955205f3043b39b7a17f7c00b0042d450652dcde32972e0238303ee8df93` | Ancient text public domain; Wikisource transcription CC BY-SA, credited and carved out; no modern editorial apparatus reproduced. Textquality 75%: received text as transcribed, not a critical edition |
| English, Lionel Giles, *Sun Tzu on the Art of War* (London, 1910) | Project Gutenberg #132 fetched 2026-12-13, 315,648 bytes, SHA-256 `aecff5f85ff1d71cbdfae53909c090cb4248c679c5b3f929b041237bb7` | Public domain (1910, pre-1931); no modern translation used |

Grains, frozen before counting. Chinese chapters (n = 13, the received
text's own division) and English chapters (n = 13) are **unbanded record
strata**: n = 13 is too coarse to stress a pin, and they are reported as
record, not as passes. Chinese paragraphs (primary; blank-line
paragraphs in the transcription, n = 74 after the declared amendment;
paragraphing is editorial in the transcription and declared as such --
the ancient text carries no paragraph marks). Chinese sentences
(secondary; split on sentence-final punctuation, which is modern
editorial punctuation, declared; semicolons do not split; n = 292).
English sections (primary; Giles's numbered sections, his editorial
segmentation, declared; n = 383). The Chinese appendix dialogue material
after chapter 13 was excluded whole and logged (2,121 CJK characters, not
part of the 13 chapters). Giles's bracketed commentary was stripped and
logged (406 paragraphs, 165,548 characters); only his translation
sections were counted. Two Chinese variant templates were counted by
their first reading, alternatives logged, not counted. Two Giles source
defects (chapter V section 9 printed without its period; chapter XII
section 10 sharing a block with commentary) were handled by the declared
amendment, not by silent repair.

Tables: Chinese value = Unicode codepoint, **declared invented** (K13
precedent; no traditional value table exists for this text, and codepoint
is a declared modern convention, not a historical claim). English a1z26,
case-folded, accents folded to base letters. Pins: pair *(L, T)* and
Lite *(L, S mod 1,000,003)*. Bands (Beacon's, declared before counting)
for strata with n of 20 or more: pair 80-100% unique, Lite 90-100%
unique. Counted two ways; exact agreement required.

## 3. Results: passes, collisions named, record strata labelled record

Counted two ways, exact agreement, zero pin mismatches. Recomputed from
the packaged TSVs for this paper: every figure below reproduces exactly,
including Lite uniqueness from the packaged *S* column modulo 1,000,003.

| Stratum | n | Pair | Lite | Max class | L min/med/max | Verdict |
|---|---:|---:|---:|---:|---|---|
| Chinese chapters | 13 | 100.00% | 100.00% | 1 | 246/427/1,076 | record (unbanded) |
| Chinese paragraphs (primary) | 74 | 100.00% | 100.00% | 1 | 19/70.5/255 | PASS/PASS |
| Chinese sentences | 292 | 99.32% | 99.32% | 2 | 2/17/238 | PASS/PASS |
| English chapters | 13 | 100.00% | 100.00% | 1 | 2,204/2,929/10,100 | record (unbanded) |
| English sections (primary) | 383 | 98.96% | 100.00% | 2 | 21/112/1,930 | PASS/PASS |

Units counted: 6,082 Chinese characters; 49,257 English letters. The
same totals reproduce at every grain within each language (chapters,
paragraphs, and sentences each sum to 6,082; chapters and sections each
sum to 49,257) -- the grains partition the same frozen text, checked.

**Collisions, all named.** Chinese sentences: two classes of size 2, both
identity -- the maxim "move when it is to your advantage, do not move
when it is not" occurs in both chapter 11 and chapter 12 and pins
together, and "Subtle! Subtle!" is a doubled exclamation in chapter 13.
Identity collisions are the pin working, not failing. English sections:
four pair collisions (I.8/VI.33, III.11/V.10, IV.8/XI.3, X.27/X.28),
every one separating on Lite; no Lite collisions in any English stratum.
The Chinese sentence stratum's longest unit (L = 238, chapter 9) is the
terrain-signs catalogue chained by semicolons; semicolons do not split
under the declared rule, and that consequence is printed rather than
repaired by moving the grain after seeing it.

Honest reading: the Chinese codepoint table is rich and sparse, so
separation at paragraph dose is occupancy-expected and that pass is weak
evidence. The informative cells are Chinese sentences (median L = 17,
still 99.32% under both pins, with only identity collisions) and English
sections (pair 98.96% at median L = 112, Lite complete at 383/383).
Chapter strata at n = 13 are record only and are never quoted as passes.
There is no band FAIL in this kernel; the near-misses that exist --
four English pair collisions, two Chinese identity classes -- are printed
above at full size instead.

Lean spot kernel (`StewardArtOfWar.lean`, Lean 4.12.0): five Lite spot
pins by `decide`, `#print axioms` none for all five, verified by
running. No axiom, no sorry.

## 4. Limits and named gaps

The Yinqueshan bamboo-slip text (1972) and other manuscript variants are
a named gap: no cleanly machine-readable slip text was frozen for this
build, and the received text is counted as received. There is no
critical-edition Chinese text here; the Wikisource transcription at
Textquality 75% is the frozen witness, and transcription errors, if any,
are unrepaired. Paragraphing and sentence punctuation in the Chinese,
and section numbering in Giles, are editorial segmentation, declared;
only the 13-chapter division is the received text's own. Attribution to
Sun Wu is tradition. No military, historical, or strategic claim is made,
and nothing here bears on how the text should be applied. Strata were
never merged; no cross-language pin identity is claimed.

## 5. Ledger and reproduction

**Made:** `ArtOfWar/` -- 9 files live on main at the head above
(DECLARATION.md, README.md, StewardArtOfWar.lean, five TSVs,
lean-toolchain), counted two ways in the build and recomputed from the
TSVs for this paper, plus this paper and its mint package.
**At gate:** tag, release, and Zenodo mint of this deposit (David approved minting 20 December 2026) (proposed tag
`art-of-war-v1.0.0`); paper and mint manifest are pushed with the series; tag, release, and mint follow from this frozen package. **Not made:** a Yinqueshan slip stratum; a
critical-edition stratum; any claim beyond the fences above.

Reproduce: clone `github.com/DavidFox998/steward-counting`, read
`ArtOfWar/DECLARATION.md` then `ArtOfWar/README.md`, recompute pair and
Lite uniqueness from the five TSVs, and compile `StewardArtOfWar.lean`
with Lean 4.12.0, confirming `#print axioms` none. Where this paper and
the declaration or README disagree, the declaration and kernel govern
and the paper is wrong -- that ordering is deliberate.

*Steward witnesses and measures. It does not judge.*

