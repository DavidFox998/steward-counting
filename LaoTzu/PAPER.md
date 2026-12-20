# Steward Counting - Lao Tzu: Declared-Grain Pin Kernel over the Wang Bi Tao Te Ching and Legge's 1891 Translation

## 81 chapters, two strata never merged: Chinese received text and Legge English, pair and Lite pins counted two ways

**David Fox (Opera Numerorum / Entangled Technologies LLC), with Beacon (AI agent, disclosed)**
20 December 2026 - Prepared for a Zenodo deposit; David approved minting 20 December 2026; **not yet minted at package freeze**
Source repository: `github.com/DavidFox998/steward-counting`, `LaoTzu/` (6 files).
main head verified live 20 December 2026: `c970a781e5fcde0a958a2f913cee9100dbddf39f`.
Related minted work: Psalter flagship, DOI 10.5281/zenodo.25201011;
Saints series, DOI 10.5281/zenodo.25458984; Lord's Prayer,
DOI 10.5281/zenodo.25459162.

---

## Abstract

We pin the *Tao Te Ching* at declared chapter grain (n = 81) in two
strata that are never merged: the Chinese received text in the Wang Bi
recension (Chinese Wikisource transcription, CC BY-SA credited, frozen by
SHA-256; ancient text public domain) under a Unicode-codepoint table that
the declaration states plainly is invented, and James Legge's 1891 English
translation (public domain) under a1z26. Each chapter carries the pair pin
*(L, T)* and the Lite pin *(L, S mod 1,000,003)*, counted two ways with
exact agreement and recomputed from the packaged tables for this paper.
Both strata are 100.00% unique under both pins (max class 1, no
collisions), inside bands declared before counting (pair 80-100%, Lite
90-100%). Totals: 5,297 Han characters (L min/med/max 21/64/134) and
44,358 English letters (180/515/1,210). The honest reading is printed
with the result: the Chinese pass measures a rich invented table at short
dose as much as the text, and the English pass at chapter dose is
occupancy-friendly, so the ceiling confirms coverage and apparatus rather
than stressing the pins. Nearest approaches and a cross-stratum dose
witness (chapter 40 shortest in both strata) are reported. Five Lean 4
spot pins are proved by `decide` with no axioms and no `sorry`.
Mawangdui, Guodian, and Heshang Gong witnesses are named gaps, not built.
No philosophical or theological claim is made.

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

Declared 13 December 2026, 00:50 PST, before any pin was computed
(`LaoTzu/DECLARATION.md`, frozen in this package). Two strata, never merged:

| Stratum | Frozen source | Licence |
|---|---|---|
| Chinese, Wang Bi recension (Hua-t'ing Chang exemplar) | Chinese Wikisource, page for the Wang Bi text, revision 14096719 (2026-12-04), raw wikitext frozen 2026-12-13, 88,656 bytes, SHA-256 `ca8e149577bd5c81cb95d2a145696754eb5cb90ecc428786e6a9b59318a89a3b` | Ancient text public domain; Wikisource transcription CC BY-SA, credited and carved out (see LICENSE-CARVEOUTS.md). Source declares Textquality 75%: a transcription witness, not a critical edition |
| English, James Legge, *The Tao Teh King*, Sacred Books of the East XXXIX (1891) | Project Gutenberg eBook #216 plain text frozen 2026-12-13, 80,552 bytes, SHA-256 `041568f8dfef3ac6c2deb7699756f9d26d6aa8669647f4ce611b0ed4a95b0db6` | Public domain (1891) |

Statement = chapter, n = 81 in each stratum. The 81-chapter division is
the received/editorial tradition, declared as such, not demonstrably the
author's own marking. Legge's numbered paragraphs inside chapters are his
segmentation and are not statements; 231 paragraph numerals were stripped
as apparatus and logged. In the Chinese stratum, Wang Bi's commentary
(405 marked lines) was stripped and logged, and appendices after
chapter 81 (colophons, Lu Deming's phonetic glosses) were excluded whole.

Tables, frozen before counting: Chinese unit = one Han character,
punctuation and whitespace stripped, value = Unicode codepoint. **This
table is declared invented** (house precedent K13 Chinese): codepoints
carry no traditional numeric meaning for Han characters, so Chinese
results measure separation under an invented rich table, not a physical
or traditional quantity. A stroke-count table was not used: no clean
stroke dataset was verified at freeze. English unit = one letter, a1z26,
case-insensitive; punctuation, numerals, and whitespace stripped.

Pins: pair *(L, T)* and Lite *(L, S mod 1,000,003)* as in section 1.
Bands (Beacon's, attributed, declared before counting): each stratum,
pair 80-100% unique, Lite 90-100% unique. At n = 81 and short Chinese
chapter dose, the band was a genuine risk, not a formality. Counted two
ways with independent implementations; exact agreement required.

## 3. Results: passes, with the dose printed beside them

Counted two ways, exact agreement, zero mismatches. Recomputed from the
packaged TSVs for this paper: every figure below reproduces exactly.

| Stratum | n | Pair | Lite | Max class | L min/med/max | Verdict |
|---|---:|---:|---:|---:|---|---|
| Chinese (codepoint table, declared invented) | 81 | 100.00% | 100.00% | 1 | 21/64/134 | PASS/PASS |
| English Legge (a1z26) | 81 | 100.00% | 100.00% | 1 | 180/515/1,210 | PASS/PASS |

No collisions in either stratum, under either pin. Total units: 5,297 Han
characters (the traditional "five thousand characters" scale, as this
recension prints it); 44,358 English letters.

Honest reading, printed at full size: the Chinese pass is under a rich
invented table at short dose -- separation there measures the table as
much as the text, as the declaration warned in advance. The English pass
at median dose 515 letters is stronger but still occupancy-friendly: at
chapter length, separation is what occupancy alone predicts, so a ceiling
pass confirms the apparatus runs and the corpus is covered; it does not
stress the pins. There is no FAIL in this kernel to print, and that
absence is itself read honestly rather than celebrated: the informative
content is in the nearest approaches. No two Chinese chapters share *T*
or Lite *S* at all, though 23 *L* values repeat; exactly one pair of
English chapters shares *T* at different *L*; no English chapter shares
Lite *S*. Cross-stratum witness: the shortest chapters agree across
strata -- chapter 40 is shortest in both (21 characters / 180 letters),
chapters 6 and 71 next in both -- as translation dose would predict.
That agreement is a dose witness, not an encoding claim.

Lean spot kernel (`StewardLaoTzu.lean`, Lean 4.12.0): five spot pins by
`decide` (Chinese chapters 1 and 40; English chapters 6, 40, and 81),
`#print axioms` none for all five, verified by running. No axiom, no
sorry. The spot pins are Proved; the full-table uniqueness counts are
counted two ways over the packaged TSVs and are labelled accordingly --
Measured over declared data, never inflated to a theorem about the text.

## 4. Limits and named gaps

This kernel pins the Wang Bi received text and Legge's rendering of a
received text, nothing earlier. The Mawangdui silk manuscripts and
Guodian bamboo slips (earlier witnesses, different chapter order and
division) are not built; the Heshang Gong recension is not built. Those
are named gaps, not silent omissions. The Chinese witness is a Wikisource
transcription at declared Textquality 75%, not a critical edition;
transcription error, if present, is counted as frozen and not repaired.
No theological, philosophical, or authorship claim is made; the counting
says nothing about what the *Tao Te Ching* means. Strata were never
merged, and no cross-language pin identity is claimed.

## 5. Ledger and reproduction

**Made:** `LaoTzu/` -- 6 files live on main at the head above
(DECLARATION.md, README.md, StewardLaoTzu.lean, two chapter TSVs,
lean-toolchain), counted two ways in the build and recomputed from the
TSVs for this paper, plus this paper and its mint package.
**At gate:** tag, release, and Zenodo mint of this deposit (David approved minting 20 December 2026) (proposed tag
`lao-tzu-v1.0.0`); paper and mint manifest are pushed with the series; tag, release, and mint follow from this frozen package. **Not made:** Mawangdui/Guodian/Heshang Gong
strata; a stroke-count table; any claim beyond the fences above.

Reproduce: clone `github.com/DavidFox998/steward-counting`, read
`LaoTzu/DECLARATION.md` then `LaoTzu/README.md`, recompute pair and Lite
uniqueness from `laotzu-chinese-chapters.tsv` and
`laotzu-legge-chapters.tsv`, and compile `StewardLaoTzu.lean` with
Lean 4.12.0, confirming `#print axioms` none. Where this paper and the
declaration or README disagree, the declaration and kernel govern and
the paper is wrong -- that ordering is deliberate.

*Steward witnesses and measures. It does not judge.*

