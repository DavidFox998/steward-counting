# A Census of a Pinned Digital Encoding of the Leningrad Codex, with Declared Lexical Distributions in Proverbs

David Fox
Entangled Technologies LLC, Hoquiam, Washington

*Draft, 20 December 2026. Prepared for Zenodo deposit; not yet minted.*

## Abstract

We report a complete census of a pinned digital encoding derived from the Leningrad Codex, together with a lexical distribution study of Proverbs within the same encoding. The census comprises 23,213 verses, 305,507 words and 1,197,042 letters in the written text (ketiv); the read text (qere) is counted separately throughout, at 1,278 words and 6,029 letters. Fifteen inherited tally and midpoint claims, transmitted with named sources in the Masoretic tradition, were assessed against the pinned encoding: two agree and thirteen differ by stated amounts. For the Pentateuch, the pinned Leningrad encoding contains 304,850 letters against 304,801 in a pinned comparison encoding of the Aleppo tradition; 111 verses differ in letter count, for a net difference of +49 letters (gross 113). Three lexical fields, defined by lemma lists declared before counting, occur in Proverbs at densities 9.968, 6.097 and 4.951 times their densities in the remainder of the corpus. A verse-signature analysis (Section 6.5) records the distribution of verses across the declared categories; the category reserved for faith is empty by construction, faith having been declared outside the scope of measurement. Section 7 reports pre-declared tests of specificity, stability, traceability, permutation, invariance, schema coverage and substitution impact. No reader study was conducted.

## 1. Introduction

Counts of the letters, words and verses of the Hebrew Bible have been kept since antiquity; the Masoretes recorded such tallies in the margins of the codices they produced, in part as a safeguard against scribal error. A modern digital encoding permits the same questions to be put to a fixed text with complete reproducibility, provided the text is pinned — identified by a cryptographic hash — and the counting rules are stated in advance.

This paper reports such a census for one pinned encoding derived from the Leningrad Codex, the oldest complete codex of the Hebrew Bible and the base text of the standard critical editions. Three features distinguish the procedure. First, the written text (ketiv) and the read text (qere) are counted as separate layers at every stage and are never substituted for one another. Second, inherited numerical claims — the tallies and midpoint statements transmitted by the Masoretic tradition — are entered as named claims and assessed against the encoding, each reported as agreeing or as differing by a stated amount; no claim is silently corrected and none is discarded. Third, the lexical study of Proverbs rests on lemma lists declared, and hashed, before any category count was taken, so that the definitions precede the measurements they produce.

The paper makes no measurement claim about the physical codex, its marginal notes or its damaged passages: the encoding carries none of these, and Section 7.6 verifies that absence at the level of the source schema. One category that a reader might expect in a study of this kind — faith — is deliberately not measured. It is carried through the analysis as a declared, unmeasured category, so that its absence from the results is a property of the instrument rather than a finding about the text.

## 2. Materials and methods

### 2.1 Source text and pinning

The census package is `LeningradCodex/` in the steward-counting repository, at commit `c970a781`. Its source is the digital encoding at commit `db6c5c9b`, identified by the SHA-256 hash of its tab-separated text file (`fcae24c0…b4e89`; full hashes are given in the package manifest and in `SHA256SUMS`). The comparison encoding of the Pentateuch, representing the Aleppo tradition, is pinned in the same way (`740aedbb…3e65`). The 39 books are taken in the codex's own order, in which the Writings open with Chronicles; combined units of the codex (Samuel, Kings, the Twelve, Chronicles, Ezra–Nehemiah) are treated as sums over the same pinned verses and are never recounted independently.

### 2.2 Counting rules

A letter is a code point in the range U+05D0–U+05EA (the 22 letters and their final forms). Vowel points, cantillation marks, separators and all other marks are not counted as letters. A word is a maximal run of non-space characters within a layer. Each verse record carries three fields: the reference, the written-layer (ketiv) string and the read-layer (qere) string. The record carries no semantic annotation of any kind.

### 2.3 Verification

Every book total, and the corpus totals, are stated as theorems in a Lean 4 formalisation (Lean 4.19.0) shipped with the census package, and were checked by the kernel: 137 theorems are cited, of which 121 depend on the axiom `propext` alone and 16 on no axioms; the package contains no `sorry`, `admit` or `native_decide`. A sensitivity test confirms that the formalisation is not vacuous: deleting one ketiv letter, substituting one ketiv letter for another, deleting one qere letter, or substituting a letter in the comparison encoding each cause the corresponding check to fail. The substitution case is detected by a per-verse checksum (position-weighted code points) carried alongside the counts, since a count alone cannot distinguish one letter from another in the same place. The checksum is a mechanical fingerprint of the encoding and carries no interpretation.

### 2.4 Provenance of the lexical definitions

The lexical declaration (`analysis/DECLARATION.md`) was hashed before any category count was run (SHA-256 `2956892e…e43e7`). The declaration excludes the author's prior virtue classifications, personal labels and translation wording from the definition and scoring of variables. This is a procedural control only. The investigators still chose the encoding, the passages, the lemma lists, the matching rule, the counting unit, the denominators and the statistical summaries, and those choices form part of the scope of every result in Sections 6 and 7.

## 3. Census results

Under the rules of Section 2.2, the pinned encoding contains:

- **23,213 verses; 305,507 written-layer words; 1,197,042 written-layer letters** in total.
- The read layer, counted separately: **1,278 words; 6,029 letters**.
- The Pentateuch: **5,853 verses; 79,982 written-layer words; 304,850 written-layer letters**.
- Psalms: **2,527 verses; 19,587 written-layer words; 78,833 written-layer letters; 70 read-layer words**.

The per-book figures are proved as sums in the formalisation, and the codex's combined units are proved as sums of their component books over the same pinned verses.

No independent published census of this encoding's letter total could be named from the record available to the census package; the total of 1,197,042 therefore rests on the two independent counting routes within the package, which agree exactly, and on the kernel-checked formalisation. Counts of the same encoding produced by the same pipeline were not admitted as an independent witness.

## 4. The Pentateuch in two witnesses

The pinned comparison encoding contains **304,801 letters** for the Pentateuch, against the Leningrad encoding's 304,850. Compared verse by verse, **111 verses** differ in letter count. The net difference is **+49 letters** in the Leningrad encoding; the gross difference is 113 (+81 in one direction, −32 in the other), located verse by verse in the package's located-difference table. The difference is thus a measured distance between two witnesses, attributable in the main to plene and defective spelling; it is not an error term in either.

A third total, 304,805 letters, is cited in the census study note for a printed comparison edition. That edition is not pinned in the package, no locations for its differences are established, and no reconciliation between its total and either pinned witness is attempted here.

## 5. Inherited tally and midpoint claims, assessed

Fifteen named claims transmitted with the Masoretic tradition — book and corpus verse tallies, and midpoint statements for verses, words and letters — were entered with their sources and assessed against the pinned encoding. **Two agree; thirteen differ**, each by the amount stated. A grade of this kind is a statement about this encoding, its versification and its word division; it is not a verdict on any other manuscript, edition or counting convention.

The agreeing claims are:

- The Writings contain 8,064 verses.
- The middle verse of Psalms is Psalm 78:36, under the package's stated counting convention.

The differing claims, with absolute differences:

- Pentateuch verses, first entered total: differs by 8.
- Pentateuch verses, second entered total: differs by 35.
- Prophets verses: differs by 2.
- Whole-corpus verses: differs by 10.
- The literal "eight more" reading for Psalms (Kiddushin): differs by 3,369.
- The literal "eight fewer" reading for Chronicles (Kiddushin): differs by 4,115.
- Middle verse of the Pentateuch entered as Leviticus 8:8: differs by 1 verse; the measured position is Leviticus 8:9.
- Middle-verse claim entered as Leviticus 13:33: differs by 159.
- Middle-verse claim entered as Leviticus 8:23: differs by 14.
- Named middle-letter claim for the Pentateuch: differs by 4,813 letters.
- Named middle-words claim for the Pentateuch: differs by 930 words.
- Psalm 78:38 midpoint claim: differs by 2.
- Named middle-letter claim for Psalms: differs by 3,820 letters.

Because the encoding carries neither the codex's marginal marks nor any damage marks, no claim about those features is assessed.

## 6. Declared lexical distributions in Proverbs

### 6.1 Variables

Three lexical fields were defined by lemma identifiers in the declaration of Section 2.4:

- **W (wisdom field):** 15 lemmas declared from Proverbs 1:2–7 and 8:12–14.
- **C (conduct field):** 8 lemmas declared from Proverbs 1:3 and 8:13, 8:20.
- **A (affect field):** 12 lemmas occurring in Proverbs, including broad terms glossed in English as *heart*, *soul/life* and *spirit/breath*; these are not treated as measurements of emotion.

English glosses are reader's labels only; the measured objects are the lemma identifiers under the declaration's matching rule, by which a word matches a lemma when the segment remaining after declared prefixes are stripped equals the declared identifier. As a preliminary check, an independent recount of the encoding for this analysis reproduced the census totals of Section 3 exactly. Proverbs contains 915 verses and 6,915 written-layer words in this encoding.

### 6.2 Densities

Density is stated as occurrences per 1,000 written-layer words. Intervals are 95% bootstrap confidence intervals over verses (2,000 resamples; seed 1419).

| Field | Proverbs hits | Proverbs density | Rest hits | Rest density | Density ratio [95% CI] |
|---|---:|---:|---:|---:|---:|
| W | 229 | 33.116 | 992 | 3.322 | 9.968 [8.292, 11.800] |
| C | 146 | 21.114 | 1,034 | 3.463 | 6.097 [5.012, 7.337] |
| A | 283 | 40.926 | 2,468 | 8.265 | 4.951 [4.343, 5.630] |

Verse prevalence (the proportion of verses containing at least one occurrence) was 18.36% in Proverbs against 3.83% in the remainder for W; 13.33% against 4.29% for C; and 25.14% against 9.36% for A.

The field-level pattern is not uniform across their member lemmas. Lemma 4941, for example, occurs 20 times in Proverbs and 401 times elsewhere; lemma 1369 once and 60 times; lemma 4148, 30 and 20 times; lemma 2451, 39 and 110 times. Field totals should therefore not be read as the behaviour of every included lemma.

### 6.3 Co-occurrence and internal stability

Within Proverbs, 15 verses contain both W and C, against 22.4 expected from the marginal prevalences under independence (observed/expected 0.67; Fisher's exact test, p = 0.078). Fifty-three verses contain both W and A, against 42.2 expected (observed/expected 1.255; p = 0.039). The second figure is exploratory and unadjusted for multiplicity. Neither result establishes causation, and neither is offered as evidence of a theological relationship.

Density ratios between the odd and even chapters of Proverbs were 0.95 for W, 0.67 for C and 1.29 for A; none crossed the declaration's twofold instability threshold, although the conduct field was unevenly distributed between the two halves.

### 6.4 Distribution of the read layer

Read-layer density was 4.183 read-layer words per 1,000 written-layer words across the corpus, 9.978 in Proverbs and 4.049 in the remainder. Verses containing at least one read-layer item number 1,102 of 23,213 corpus-wide (4.75%), 63 of 915 in Proverbs (6.89%) and 1,039 of 22,298 elsewhere (4.66%). Of the verses with a read layer, 897 share at least one lemma identifier between the written and read layers under the analysis rule, and 168 share none; this is an aggregate comparison, not a site-by-site pairing.

### 6.5 Verse signatures and the declared categories

A further declaration (`analysis/DECLARATION-PINS.md`, SHA-256 `fcc0682f…616a`) fixed the following analysis before it was run; its output is `analysis/PIN-COLUMNS-RESULTS.txt`, and the recount again reproduced the census totals exactly.

Each verse is assigned a *signature* (L, T), where L is its written-layer letter count and T is the sum of the standard numerical values of its letters, final forms taken at their base values. A verse is recorded under category W, C or A when it contains at least one lemma of the corresponding field; under the category *Qere* when it contains at least one read-layer item; and under *None* when it falls under none of these. A verse may fall under several categories, so the category counts overlap and do not sum to the verse total. A fifth category, *Faith*, is declared but unmeasured: no lemma list, rule or score is defined for it, and no verse is assigned to it. Its emptiness is therefore a statement about this instrument — faith was not measured — and not a measurement of zero in any verse, book or person.

Corpus-wide there are 23,213 verses and 21,522 distinct signatures; 20,113 signatures occur once, and the largest multiplicity is 70 verses sharing one signature.

| Scope | Verses | Distinct signatures | W | C | A | Qere | Faith | None |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Whole encoding | 23,213 | 21,522 | 1,022 (4.40%) | 1,078 (4.64%) | 2,316 (9.98%) | 1,102 (4.75%) | — | 18,383 (79.19%) |
| Proverbs | 915 | 899 | 168 (18.36%) | 122 (13.33%) | 230 (25.14%) | 63 (6.89%) | — | 451 (49.29%) |
| Ecclesiastes | 222 | 222 | 34 (15.32%) | 32 (14.41%) | 66 (29.73%) | 12 (5.41%) | — | 109 (49.10%) |
| Remainder | 22,076 | 20,578 | 820 (3.71%) | 924 (4.19%) | 2,020 (9.15%) | 1,027 (4.65%) | — | 17,823 (80.73%) |

At corpus level the Faith category is the only empty category. By book (Appendix B), A is represented in all 39 books, Qere in 37, C in 36 and W in 34; Faith is empty in all 39, by design. Most verses fall under None: 79.19% corpus-wide, 49.29% in Proverbs and 49.10% in Ecclesiastes. Corpus-wide overlaps are 127 verses for W and C, 196 for W and A, 179 for C and A, and 22 for all three fields; Qere overlaps W, C and A in 45, 70 and 113 verses respectively.

Ecclesiastes, taken separately, has 222 verses with 222 distinct signatures. Its densities per 1,000 written-layer words are W 15.400 (46 occurrences), C 12.387 (37) and A 29.796 (89), against Proverbs at 33.116, 21.114 and 40.926, and against the remainder of the encoding excluding Ecclesiastes at 3.884, 3.778 and 8.799. Ecclesiastes accordingly lies between Proverbs and the remainder on all three declared fields: at 0.465, 0.587 and 0.728 of the Proverbs densities, and at 3.965, 3.278 and 3.386 times those of the remainder. These are densities of declared lemma lists in one encoding; they measure neither wisdom, conduct, emotion nor faith in Ecclesiastes or in any reader.

## 7. Pre-declared tests

The tests of this section were fixed, with their seeds and falsification criteria, in `analysis/DECLARATION-SECTION7.md` (SHA-256 `03233905…a391`) before `analysis/section7_tests.py` was run. Output: `analysis/SECTION7-RESULTS.txt`. The recount again reproduced the census totals exactly before any test ran.

### 7.1 Specificity against the affect field

A joint verse-level bootstrap (the same resamples for all fields) gives the following ratios of density ratios:

| Contrast | Estimate | 95% CI | Assessment |
|---|---:|---:|---|
| W/A | 2.013 | [1.628, 2.478] | Specific: the interval excludes 1 |
| C/A | 1.231 | [0.960, 1.560] | Not specific by this test: the interval includes 1 |
| W/C | 1.635 | [1.262, 2.152] | W exceeds C: the interval excludes 1 |

The wisdom field is thus measurably more enriched in Proverbs than the affect field. The conduct field's advantage over the affect field is not established by this test, and no specificity claim is made for it.

### 7.2 Leave-one-lemma-out stability

Removing any single lemma leaves every field enriched (ratio above 1): W ranges from 8.691 (lemma 1847 removed) to 15.270 (lemma 4941 removed); C from 5.558 (lemma 3477) to 7.690 (lemma 7451); A from 4.173 (lemma 3820) to 5.538 (lemma 5315). No single lemma accounts for any field's enrichment, although individual lemmas move the ratios substantially.

### 7.3 Sensitivity to the denominator

Per 1,000 written letters, the density ratios are W 10.194, C 6.235 and A 5.064. As verse-prevalence ratios they are W 4.794, C 3.110 and A 2.687. The ordering W > C > A is unchanged under all three denominators; the magnitudes are denominator-dependent and should be quoted with their denominator.

### 7.4 Traceability of the declared lists

Each declared lemma was checked for occurrence in the verses from which its field was declared. W traces 14 of 15 (lemma 8394 does not occur in Proverbs 1:2–7 or 8:12–14); C traces 4 of 8 (lemmas 571, 7562, 3477 and 8537 do not occur in Proverbs 1:3, 8:13 or 8:20); A traces 12 of 12, its lemmas occurring in Proverbs. The lists are therefore investigator-selected with partial textual traceability — strongest for W and weakest for C — and the conduct field in particular must not be described as purely text-supplied.

### 7.5 Permutation test

In 2,000 random samples of 915 verses drawn from all 23,213 verses, the median density ratios were 0.996 (W), 1.001 (C) and 0.996 (A), with 95th percentiles of 1.299, 1.256 and 1.182. No sampled ratio reached the observed Proverbs ratio for any field (0 of 2,000 in each case). The enrichments are properties of Proverbs as a book in this encoding, not of arbitrary verse sets of the same size. This test does not control for genre or authorship.

### 7.6 Order invariance and schema coverage

Permuting the verse order leaves the census totals and all field counts identical: the reported totals do not depend on presentation order. An inventory of the source XML contains no element or attribute name indicating margin, damage or Masoretic annotation (0 matches), confirming at schema level that marginal and damage features lie outside this encoding's coverage; identity with the physical codex in those respects is not claimed.

### 7.7 Substitution impact

Of the 1,102 verses containing a read-layer item, silently substituting the read layer for the written layer in the affected segment would alter the word count in 34 verses, the letter count in 590, and either in 600 (54.4% of read-layer verses; 2.59% of all verses). This is the measured textual exposure that the separation of layers avoids. It is not a result about readers; no reader study was conducted, and none is claimed.

## 8. Limitations

The census describes one digital encoding, not the physical codex; its totals are exact for that encoding under the stated rules and transfer to any other edition only through a located comparison of the kind reported in Section 4. The inherited claims of Section 5 are graded as entered, under this encoding's versification and word division; a difference records distance between a transmitted claim and this encoding, nothing more. The lexical fields of Sections 6 and 7 are investigator-selected lists with the partial traceability reported in Section 7.4, and their densities are properties of those lists in this encoding. Nothing in this paper measures sanctity, fidelity, virtue, emotion, understanding or faith; the Faith category of Section 6.5 is empty because faith was declared unmeasured, and the paper offers no prediction, guidance or reader outcome of any kind.

## 9. Reproducibility

The installed census folder contains 180 files, of which 152 are Lean sources and 178 are hash-listed in `SHA256SUMS`. The census package records the following route: fetch the source encoding at `db6c5c9b`; regenerate the two pinned texts and compare their hashes; run the two census routes; generate the Lean data; build with Lean 4.19.0; run the axiom audit; run the sensitivity test. The lexical analysis is `analysis/wisdom_variables.py`, with its declaration in `analysis/DECLARATION.md` and output in `analysis/RESULTS.txt`. The tests of Section 7 are `analysis/section7_tests.py`, declared in `analysis/DECLARATION-SECTION7.md`, with output in `analysis/SECTION7-RESULTS.txt`. The signature analysis is `analysis/pin_columns.py`, declared in `analysis/DECLARATION-PINS.md`, with output in `analysis/PIN-COLUMNS-RESULTS.txt`. This paper's figures were audited against the package's theorem statements, specification tables and recorded outputs; the full Lean build was not re-run for this paper.

## Acknowledgements

The census package was constructed by Claude (AI agent, Anthropic) under the author's direction; the lexical and signature analyses were prepared by Beacon (AI agent); the census package and this paper were independently checked at the author's gate by Talitha (AI agent, Meta). All three systems are named because each handled the material at a different stage; responsibility for the claims as printed rests with the author.

## Appendix B. Verses by book and category

Counts are verses falling under each category, under `analysis/DECLARATION-PINS.md`; categories overlap, so a row's counts need not sum to its verse total. Faith is shown as — in every row: unmeasured by design, never assigned, and not measured at zero.

| Book | Verses | Distinct signatures | W | C | A | Qere | Faith | None |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Genesis | 1,533 | 1,527 | 8 | 45 | 94 | 15 | — | 1,378 |
| Exodus | 1,213 | 1,190 | 21 | 12 | 79 | 12 | — | 1,106 |
| Leviticus | 859 | 827 | 15 | 7 | 53 | 5 | — | 781 |
| Numbers | 1,289 | 1,191 | 20 | 11 | 78 | 9 | — | 1,176 |
| Deuteronomy | 959 | 957 | 50 | 51 | 86 | 23 | — | 774 |
| Joshua | 658 | 657 | 8 | 7 | 23 | 30 | — | 596 |
| Judges | 618 | 616 | 7 | 24 | 43 | 19 | — | 531 |
| Ruth | 85 | 85 | 0 | 0 | 3 | 10 | — | 72 |
| 1 Samuel | 811 | 810 | 11 | 35 | 75 | 63 | — | 648 |
| 2 Samuel | 695 | 694 | 15 | 24 | 53 | 78 | — | 544 |
| 1 Kings | 817 | 812 | 37 | 40 | 49 | 44 | — | 668 |
| 2 Kings | 719 | 716 | 17 | 44 | 29 | 66 | — | 569 |
| Isaiah | 1,291 | 1,288 | 105 | 75 | 169 | 49 | — | 957 |
| Jeremiah | 1,364 | 1,347 | 74 | 137 | 174 | 121 | — | 942 |
| Ezekiel | 1,273 | 1,235 | 51 | 55 | 145 | 98 | — | 966 |
| Hosea | 197 | 197 | 13 | 12 | 38 | 4 | — | 133 |
| Joel | 73 | 73 | 0 | 3 | 6 | 1 | — | 65 |
| Amos | 146 | 146 | 5 | 12 | 11 | 3 | — | 122 |
| Obadiah | 21 | 21 | 2 | 1 | 1 | 1 | — | 16 |
| Jonah | 48 | 48 | 0 | 8 | 9 | 0 | — | 33 |
| Micah | 105 | 105 | 8 | 16 | 10 | 4 | — | 75 |
| Nahum | 47 | 47 | 0 | 3 | 4 | 4 | — | 37 |
| Habakkuk | 56 | 56 | 3 | 2 | 9 | 1 | — | 41 |
| Zephaniah | 53 | 53 | 6 | 2 | 5 | 2 | — | 41 |
| Haggai | 38 | 38 | 0 | 0 | 3 | 1 | — | 34 |
| Zechariah | 211 | 208 | 3 | 12 | 18 | 6 | — | 177 |
| Malachi | 55 | 55 | 4 | 5 | 7 | 0 | — | 40 |
| Psalms | 2,527 | 2,429 | 167 | 165 | 420 | 65 | — | 1,819 |
| Proverbs | 915 | 899 | 168 | 122 | 230 | 63 | — | 451 |
| Job | 1,070 | 1,038 | 84 | 31 | 119 | 49 | — | 817 |
| Song of Songs | 117 | 116 | 2 | 0 | 24 | 4 | — | 88 |
| Lamentations | 154 | 154 | 2 | 3 | 33 | 20 | — | 100 |
| Ecclesiastes | 222 | 222 | 34 | 32 | 66 | 12 | — | 109 |
| Esther | 167 | 167 | 1 | 7 | 28 | 11 | — | 124 |
| Daniel | 357 | 356 | 16 | 12 | 11 | 80 | — | 246 |
| Ezra | 280 | 280 | 5 | 2 | 8 | 29 | — | 236 |
| Nehemiah | 405 | 405 | 10 | 17 | 19 | 22 | — | 346 |
| 1 Chronicles | 943 | 939 | 18 | 5 | 23 | 40 | — | 860 |
| 2 Chronicles | 822 | 822 | 32 | 39 | 61 | 38 | — | 665 |

Column audit: W is represented in 34 of the 39 books, C in 36, A in 39 and Qere in 37; Faith in none, by design. Books with an empty measured category are printed above as they fall; no count was adjusted to make a category non-empty.

## Sources

- `LeningradCodex/` in the steward-counting repository, at commit `c970a781`: README, study note, hash list, theorem files, specification tables and recorded audit outputs.
- The declarations, scripts and results files of the present package, including the Section 7 declaration, script and results.
- The source encoding at commit `db6c5c9b`, as pinned and cited by the census package.
- Proverbs 1:2–7; 8:12–21; 8:13, 8:20, used only to trace the declared lexical fields.
