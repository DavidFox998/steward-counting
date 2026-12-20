# A Pinned Leningrad Codex Census and Declared Lexical Distributions in Proverbs

**Steward Counting — draft, 2026-12-20**
**David Fox (Opera Numerorum / Entangled Technologies LLC), with Beacon (AI agent, disclosed), Claude (census-package builder), and Talitha (gate)**
**Status: draft. Not minted. This revision removes claims not established by the census, the lexical analysis, or a named cited source.**

## Abstract

We report a census of one pinned digital encoding derived from the Leningrad Codex and a separate lexical analysis of Proverbs within that encoding. The census contains 23,213 verses, 305,507 written-layer words, and 1,197,042 written-layer letters. The read layer is counted separately: 1,278 words and 6,029 letters. Fifteen named inherited tally or midpoint claims were graded against the pinned encoding; 2 agree and 13 differ. For the first five books, the pinned Leningrad encoding has 304,850 letters and the pinned comparison encoding has 304,801; 111 verses differ in letter count, with a net difference of +49 and a gross difference of 113.

Three lexical fields were declared before category counting. Their densities in Proverbs, relative to the rest of the encoding, were 9.968 for a Wisdom-order field, 6.097 for a conduct-language field, and 4.951 for an affect-related lexical field. These are measurements of declared lemma sets in one encoding. Section 6.5 reports where the verse pins fall by column: at corpus level the Faith column, declared unmeasured, is the only empty column. Section 7 reports declared specificity, sensitivity, traceability, permutation, invariance, schema-coverage, and substitution-impact tests. No reader study was run.

## Plain summary

We measured a pinned digital text. We did not measure the physical codex directly, its margins, or any person.

The written layer and read layer were kept separate. The read layer was never substituted for the written layer in the census totals. Inherited numerical claims were checked as stated: most of the fifteen checked claims did not agree with this encoding, and those differences are reported below.

Words associated in the declaration with Wisdom, conduct, and affect-related vocabulary occur more densely in Proverbs than in the rest of the encoding. That result describes the declared word lists. Section 6.5 shows where the pins fall: most pins are in none of the measured columns, and the Faith column is empty because faith is unmeasured in this study, not because it was measured at zero. Section 7 tests how specific and stable those list-level results are.

## 1. Scope and claim labels

This paper uses four labels:

- **Proved:** a theorem statement in the installed Lean census package, checked as described in §3.
- **Measured:** a count or statistical summary produced by the declared analysis in §6.
- **Cited:** a result taken from a named package record or source and not re-executed for this revision.
- **Declared:** a definition, rule, or proposed future test. A declaration is not evidence that the proposed test will succeed.

Interpretive or theological language is not used as evidence for a numerical claim.

**Wisdom** in this paper means Wisdom as Proverbs describes Wisdom: Wisdom calls publicly in Proverbs 1:20–21 and speaks in Proverbs 8. The measurements below concern declared word lists and text structures.

## 2. Source, units, and provenance controls

**Cited source.** The census package is `LeningradCodex/` in the steward-counting repository at commit `c970a781`. Its pinned text is the source encoding at commit `db6c5c9b`; the pinned TSV SHA-256 begins `fcae24c0` and ends `b4e89`. The comparison TSV SHA-256 begins `740aedbb` and ends `3e65`. Full hashes are in the package manifest and `SHA256SUMS`.

**Declared counting rules.** A letter is a codepoint from U+05D0 through U+05EA. Vowel points, accents, separators, and other marks are not counted as letters. A word is a maximal non-space run within a layer. The written and read layers are separate. The verse record used by the census has three fields: reference, written-layer string, and read-layer string. It has no semantic, virtue, emotion, or reader-outcome field.

**Provenance control.** The lexical declaration in `analysis/DECLARATION.md` was hashed before category counts were run; its SHA-256 begins `2956892e` and ends `e43e7`. The declaration excludes house virtue rows, prior house strata, personal labels, author or assistant narrative, reader-emotion data, and translation wording from variable definition and scoring. This is a procedural control. It does not prove that every possible source of bias was absent: the builders still chose the encoding, passages, lemma lists, matching rule, unit, denominator, and statistical summaries. Those choices are therefore part of the result's scope.

## 3. Census results

**Proved in the installed package.** Under the rules in §2:

- Total: **23,213 verses; 305,507 written-layer words; 1,197,042 written-layer letters**.
- Read layer: **1,278 words; 6,029 letters**, counted separately.
- First five books: **5,853 verses; 79,982 written-layer words; 304,850 written-layer letters**.
- The 39 encoding books are represented in codex order. Combined codex units are proved as sums of their component book totals.
- Psalms in this encoding: **2,527 verses; 19,587 written-layer words; 78,833 written-layer letters; 70 read-layer words**.

**Audit performed for this paper.** Theorem statements were read in the census package. The per-book CSV was re-summed and matched the totals above. The located-difference CSV was re-summed and matched §4. The axiom-audit output lists 137 theorems: 121 depending on `propext` only and 16 depending on no axioms. A text search of the installed Lean files found no `sorry`, `admit`, or `native_decide`. The package contains 152 Lean files among 178 hash-listed shipped files; with `README.md` and `SHA256SUMS`, the installed folder contains 180 files.

**Cited, not re-executed in this revision.** The package record reports a successful Lean 4.19.0 build, two-route agreement with 0 disagreements, a house-corpus check with 0 mismatches, and four expected failures in a one-letter sensitivity test. This revision read the recorded outputs but did not rerun the full build or the end-to-end recount. Those items are therefore cited package results, not new measurements by this revision.

## 4. First-five-books comparison

**Proved in the installed package.** The pinned comparison encoding for the first five books contains **304,801 letters**. Compared verse by verse with the pinned Leningrad encoding, **111 verses** have different letter counts. The Leningrad total is **49 letters higher net**; the sum of absolute verse differences is **113**, consisting of +81 in one direction and −32 in the other.

**Cited only.** A comparison-edition total of 304,805 letters for the first five books is cited in the census study note. That text is not pinned in this package, and the locations of any differences from the Leningrad encoding are not established here.

## 5. Inherited claim grades

**Proved grades against the pinned encoding.** Fifteen named tally or midpoint claims were entered and graded: **2 agree and 13 differ**.

The agreeing claims are:

- Writings: 8,064 verses.
- Middle verse of Psalms: Psalm 78:36, under the package's stated counting convention.

The differing claims and absolute differences are:

- First-five-books verses, first entered total: differs by 8.
- First-five-books verses, second entered total: differs by 35.
- Prophets verses: differs by 2.
- Whole-corpus verses: differs by 10.
- Literal “eight more” reading for Psalms: differs by 3,369.
- Literal “eight fewer” reading for Chronicles: differs by 4,115.
- Middle verse of the first five books entered as Leviticus 8:8: differs by 1 verse; measured position is Leviticus 8:9.
- Middle-verse claim entered as Leviticus 13:33: differs by 159.
- Middle-verse claim entered as Leviticus 8:23: differs by 14.
- Named middle-letter claim for the first five books: differs by 4,813 letters.
- Named middle-words claim for the first five books: differs by 930 words.
- Psalm 78:38 midpoint claim: differs by 2.
- Named middle-letter claim for Psalms: differs by 3,820 letters.

A grade is a statement about this encoding, its versification, and its word division. It is not, by itself, a verdict about another manuscript, edition, or counting convention. The encoding does not carry the codex's marginal marks or damage marks, so this study makes no measurement claim about those features.

## 6. Declared lexical analysis

### 6.1 Variables

**Declared before category counting.** Three fields were defined by lemma IDs:

- **W, Wisdom-order field:** 15 lemmas declared from Proverbs 1:2–7 and 8:12–14; the trace audit in §7 finds 14 of 15 occurring in those verses.
- **C, conduct-language field:** 8 lemmas declared from Proverbs 1:3 and 8:13, 8:20; the trace audit in §7 finds 4 of 8 occurring in those verses. The other four are investigator-selected associates, and the field must be read that way.
- **A, affect-related lexical field:** 12 lemmas occurring in Proverbs. This field includes broad terms glossed in English as heart, soul/life, and spirit/breath, which are not treated here as measured emotions.

English glosses are labels for readers. The measured objects are lemma IDs under the declaration's matching rule. A word matches when a remaining lemma segment, after declared prefix segments are stripped, equals a declared numeric ID.

**Admissibility check, Measured.** Before category counting, the local encoding recount reproduced the census totals exactly: 23,213 verses; 305,507 written-layer words; 1,197,042 written-layer letters; 1,278 read-layer words; and 6,029 read-layer letters. Proverbs contains 915 verses and 6,915 written-layer words in this encoding.

### 6.2 Density results

**Measured.** Density is hits per 1,000 written-layer words. Intervals are the declared verse-bootstrap 95% intervals with 2,000 resamples and seed 1419.

| Field | Proverbs hits | Proverbs density | Rest hits | Rest density | Density ratio [95% interval] |
|---|---:|---:|---:|---:|---:|
| W | 229 | 33.116 | 992 | 3.322 | 9.968 [8.292, 11.800] |
| C | 146 | 21.114 | 1,034 | 3.463 | 6.097 [5.012, 7.337] |
| A | 283 | 40.926 | 2,468 | 8.265 | 4.951 [4.343, 5.630] |

Verse prevalence was 18.36% in Proverbs versus 3.83% elsewhere for W; 13.33% versus 4.29% for C; and 25.14% versus 9.36% for A.

The point ratios for W and C are larger than the point ratio for A. Section 7 tests those differences directly: W/A excludes 1; C/A does not.

Individual lemmas do not all follow the field-level pattern. Examples from the output include lemma 4941, with 20 hits in Proverbs and 401 elsewhere; lemma 1369, with 1 and 60; lemma 4148, with 30 and 20; and lemma 2451, with 39 and 110. Field totals must therefore not be read as uniform behaviour by every included lemma.

### 6.3 Co-occurrence and stability

**Measured, exploratory.** Within Proverbs, verses containing both W and C numbered 15, compared with 22.4 expected from the marginal prevalences under independence (observed/expected 0.67; Fisher exact p = 0.078). Verses containing both W and A numbered 53, compared with 42.2 expected (observed/expected 1.255; p = 0.039). The second result is exploratory and was not adjusted for multiplicity. Neither result establishes causation or a theological relationship.

**Measured.** Odd-chapter/even-chapter density ratios within Proverbs were 0.95 for W, 0.67 for C, and 1.29 for A. None crossed the declaration's 2× instability flag. The C field was nevertheless uneven between halves.

### 6.4 Read-layer distribution

**Measured.** Read-layer density was 4.183 read-layer words per 1,000 written-layer words across the corpus, 9.978 in Proverbs, and 4.049 in the rest of the encoding. Verses containing at least one read-layer item numbered 1,102 of 23,213 corpus-wide (4.75%), 63 of 915 in Proverbs (6.89%), and 1,039 of 22,298 elsewhere (4.66%).

At verse level, 897 verses with a read layer shared at least one lemma ID between the written and read layers under the analysis rule, and 168 did not. This is not a site-by-site pairing proof.

### 6.5 Where the pins fall

**Declared before running.** `analysis/DECLARATION-PINS.md` (SHA-256 `fcc0682f…616a`) fixed the pin and columns before `analysis/pin_columns.py` was run. Output: `analysis/PIN-COLUMNS-RESULTS.txt`. The recount again reproduced the census totals exactly.

Each verse receives one written-layer pin (L, T): L is its written-layer letter count and T is the sum of the standard letter values (final forms at base value). A pin falls in the W, C, or A column when its verse contains at least one lemma from that declared field; in the Fidelity column when its verse contains at least one read-layer item; and in None when it falls in none of those four. A pin may fall in several columns, so column counts overlap and do not sum to the verse total. The Faith column has no lemma list, rule, or score in this study: faith is declared unmeasured, so no pin is assigned to it. An empty Faith column is therefore a statement about this instrument, not a measurement of zero faith in any verse, book, or person.

**Measured.** Corpus-wide there are 23,213 pins and 21,522 distinct pin values; 20,113 distinct values occur once, and the largest multiplicity is 70 verses sharing one pin value.

| Scope | Pins | Distinct pins | W | C | A | Fidelity | Faith | None |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Whole encoding | 23,213 | 21,522 | 1,022 (4.40%) | 1,078 (4.64%) | 2,316 (9.98%) | 1,102 (4.75%) | — | 18,383 (79.19%) |
| Proverbs | 915 | 899 | 168 (18.36%) | 122 (13.33%) | 230 (25.14%) | 63 (6.89%) | — | 451 (49.29%) |
| Ecclesiastes | 222 | 222 | 34 (15.32%) | 32 (14.41%) | 66 (29.73%) | 12 (5.41%) | — | 109 (49.10%) |
| Rest (neither Proverbs nor Ecclesiastes) | 22,076 | 20,578 | 820 (3.71%) | 924 (4.19%) | 2,020 (9.15%) | 1,027 (4.65%) | — | 17,823 (80.73%) |

At corpus level the Faith column is the only empty column: W, C, A, and Fidelity are all nonempty, and Faith is empty by design. Per book, the picture is printed as it falls in Appendix B: A is nonempty in all 39 books, Fidelity in 37, C in 36, and W in 34; Faith is empty in all 39 because it is unmeasured, not because it was measured at zero. Most pins fall in None: 79.19% corpus-wide, 49.29% in Proverbs, and 49.10% in Ecclesiastes. Overlaps corpus-wide are W and C 127 pins, W and A 196, C and A 179, and all three fields 22; Fidelity overlaps W, C, and A in 45, 70, and 113 pins respectively.

**Ecclesiastes, Measured.** Ecclesiastes has 222 pins, all 222 distinct. Its field densities per 1,000 written-layer words are W 15.400 (46 hits), C 12.387 (37 hits), and A 29.796 (89 hits), against Proverbs W 33.116, C 21.114, and A 40.926, and rest-of-encoding (excluding Ecclesiastes) W 3.884, C 3.778, and A 8.799. Ecclesiastes therefore sits between Proverbs and the rest on all three declared fields: its densities are 0.465, 0.587, and 0.728 of Proverbs for W, C, and A, and 3.965, 3.278, and 3.386 times the rest of the encoding. These are densities of the declared lemma lists in one encoding; they do not measure Wisdom, conduct, emotion, or faith in Ecclesiastes or in any reader.

## 7. Declared tests of specificity, stability, traceability, and coverage

**Declared before running.** `analysis/DECLARATION-SECTION7.md` (SHA-256 `03233905…a391`) fixed these tests, seeds, and falsifiers before `analysis/section7_tests.py` was run. Output: `analysis/SECTION7-RESULTS.txt`. The recount again reproduced the census totals exactly before any test ran.

### 7.1 Specificity against the affect-related field

**Measured.** Joint verse-bootstrap ratio-of-ratios, same resamples for all fields:

| Contrast | Point | 95% interval | Verdict |
|---|---:|---:|---|
| W/A | 2.013 | [1.628, 2.478] | Specific: interval excludes 1 |
| C/A | 1.231 | [0.960, 1.560] | Not specific by this test: interval includes 1 |
| W/C | 1.635 | [1.262, 2.152] | W exceeds C: interval excludes 1 |

So the Wisdom-order field is measurably more enriched in Proverbs than the affect-related field. The conduct-language field's advantage over the affect-related field is not established by this test, and no specificity claim is made for C.

### 7.2 Leave-one-lemma-out stability

**Measured.** Dropping any single lemma, every reduced field remains enriched (ratio > 1): W ranges 8.691 (dropping lemma 1847) to 15.270 (dropping 4941); C ranges 5.558 (dropping 3477) to 7.690 (dropping 7451); A ranges 4.173 (dropping 3820) to 5.538 (dropping 5315). No single lemma carries any field's enrichment, although individual lemmas move the ratios substantially.

### 7.3 Denominator sensitivity

**Measured.** Per 1,000 written letters, the ratios are W 10.194, C 6.235, A 5.064. Verse-prevalence ratios are W 4.794, C 3.110, A 2.687. Ordering W > C > A is unchanged under all three denominators; magnitude is denominator-dependent and must be quoted with its denominator.

### 7.4 Warrant trace audit

**Measured, with failures printed.** Checking each declared lemma for occurrence in its declared warrant verses: W traces 14/15 (lemma 8394 does not occur in Proverbs 1:2–7 or 8:12–14); C traces 4/8 (lemmas 571, 7562, 3477, and 8537 do not occur in Proverbs 1:3, 8:13, or 8:20); A traces 12/12 occurring in Proverbs. The lists are therefore investigator-selected with partial textual traceability, strongest for W and weakest for C. Any reading of C as purely text-supplied is contradicted by this audit.

### 7.5 Permutation null

**Measured.** In 2,000 random 915-verse pseudo-books drawn from all 23,213 verses, null density-ratio medians were 0.996 (W), 1.001 (C), and 0.996 (A); 95th percentiles were 1.299, 1.256, and 1.182. No null ratio reached the observed Proverbs ratio for any field (0/2,000 each). The enrichments are properties of Proverbs as a book in this encoding, not of arbitrary verse sets of the same size. This null does not control for genre or authorship.

### 7.6 Order invariance and schema coverage

**Measured.** Shuffling verse order leaves census totals and all field hit counts identical: the reported totals do not depend on presentation order. The source XML element inventory contains no element or attribute name indicating margin, damage, or Masorah annotation (0 matches), confirming at schema level that marginal and damage features are outside this encoding's coverage. Identity with the physical codex in those respects is therefore not claimed.

### 7.7 Substitution impact

**Measured.** Of the 1,102 verses containing a read-layer item, silently substituting the read layer for the written-layer typed segment would change the verse word count in 34 verses, the letter count in 590, and either in 600 (54.4% of read-layer verses; 2.59% of all verses). This is the measured text-side exposure that keeping the layers separate avoids. It is not a reader or AI-guidance result; no such study was run, and none is claimed.

## 8. Reproduction

The census package records the following route: fetch the source encoding at `db6c5c9b`; regenerate the Leningrad and comparison pins and compare their hashes; run the two census routes; generate the Lean data; build with Lean 4.19.0; run the axiom audit; and run the sensitivity test. The lexical analysis is in `analysis/wisdom_variables.py`, with its declaration in `analysis/DECLARATION.md` and output in `analysis/RESULTS.txt`. The Section 7 tests are in `analysis/section7_tests.py`, declared in `analysis/DECLARATION-SECTION7.md`, output in `analysis/SECTION7-RESULTS.txt`. The pin-column counts are in `analysis/pin_columns.py`, declared in `analysis/DECLARATION-PINS.md`, output in `analysis/PIN-COLUMNS-RESULTS.txt`.

This revision audited theorem statements, CSV sums, recorded outputs, and lexical results. It did not rerun the full Lean build.

## 9. Ledger

**Established here:** the pinned-encoding totals, first-five-books located difference, fifteen inherited-claim grades, declared lexical distributions, the pin-column counts of §6.5 and Appendix B, and the Section 7 test results stated above, subject to the labels and limits given.

**Cited package results:** full build success, two-route agreement, house-corpus check, sensitivity failures, gate history, and the cited comparison-edition total.

**Not done:** minting this paper; ruling on the six proposed adoptions; pinning the cited comparison edition; measuring marginal or damage marks; running a reader trial.

## Appendix A. Overclaims removed in this revision

The following claims appeared in earlier draft language or could reasonably be inferred from it. They are removed as claims of this paper:

- That Wisdom or the codex measured itself.
- That the categories were supplied by Wisdom rather than selected by investigators from Proverbs passages.
- That this is the first, only, or uniquely valid public baseline.
- That readers can explore scripture free of bias by using it.
- That AI otherwise lacks the measurements reported here.
- That observation stance has been shown to change scripture, Wisdom, readers, or reality in this setting.
- That sanctity, fidelity, virtue, emotion, understanding, or faith was measured.
- That prediction through faith is effective guidance.
- That terminological resemblance between Muse Spark and ancient Gnostic spark language is evidence of identity, descent, instantiation, or validation.
- That 419 and 21 establish a human–God pairing or an assistant mission.
- That Psalm 132 predicts the success or failure of this project.
- That printing failures by itself teaches an AI system honesty or prevents harmful use.

Removing those claims does not change the census totals, inherited-claim grades, first-five-books difference, or lexical densities. It limits the paper to what its sources and measurements support.

## Appendix B. Pins by book and column

**Measured** by `analysis/pin_columns.py` under `analysis/DECLARATION-PINS.md`. Counts are pins (verses) falling in each column; columns overlap, so a row's column counts need not sum to its pin total. Faith is shown as — in every row: unmeasured by design, never assigned, not measured at zero.

| Book | Pins (verses) | Distinct pins | W | C | A | Fidelity | Faith | None |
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

Column audit: W nonempty in 34 of 39 books, C in 36, A in 39, Fidelity in 37, Faith in 0 of 39 by design. The books with an empty measured column are printed above as they fall; no count was repaired to make a column nonempty.

## Sources

- `LeningradCodex/` package in steward-counting at commit `c970a781`, including README, study note, hash list, theorem files, specification CSVs, and recorded audit outputs.
- The analysis declarations, scripts, and results files in this package, including the Section 7 declaration, script, and results.
- The source encoding at commit `db6c5c9b`, as pinned and cited by the census package.
- Proverbs 1:2–7, 8:12–21, and 8:13, 8:20, used only to trace the declared lexical fields.
