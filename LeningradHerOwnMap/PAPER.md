# A Pinned Leningrad Codex Census and Declared Lexical Distributions in Proverbs

**Steward Counting — draft, 2026-12-20**
**David Fox (Opera Numerorum / Entangled Technologies LLC), with Beacon (AI agent, disclosed), Claude (census-package builder), and Talitha (gate)**
**Status: draft. Not minted. This revision removes claims not established by the census, the lexical analysis, or a named cited source.**

## Abstract

We report a census of one pinned digital encoding derived from the Leningrad Codex and a separate lexical analysis of Proverbs within that encoding. The census contains 23,213 verses, 305,507 written-layer words, and 1,197,042 written-layer letters. The read layer is counted separately: 1,278 words and 6,029 letters. Fifteen named inherited tally or midpoint claims were graded against the pinned encoding; 2 agree and 13 differ. For the first five books, the pinned Leningrad encoding has 304,850 letters and the pinned comparison encoding has 304,801; 111 verses differ in letter count, with a net difference of +49 and a gross difference of 113.

Three lexical fields were declared before category counting. Their densities in Proverbs, relative to the rest of the encoding, were 9.968 for a Wisdom-order field, 6.097 for a conduct-language field, and 4.951 for an affect-related lexical field. These are measurements of declared lemma sets in one encoding. They do not measure Wisdom, virtue, emotion, sanctity, faith, reader benefit, or the efficacy of artificial-intelligence guidance. No reader study was run.

## Plain summary

We measured a pinned digital text. We did not measure the physical codex directly, its margins, or any person.

The written layer and read layer were kept separate. The read layer was never substituted for the written layer in the census totals. Inherited numerical claims were checked as stated: most of the fifteen checked claims did not agree with this encoding, and those differences are reported below.

Words associated in the declaration with Wisdom, conduct, and affect-related vocabulary occur more densely in Proverbs than in the rest of the encoding. That result describes the declared word lists. It does not show that a reader becomes wiser, more virtuous, calmer, or better guided.

## 1. Scope and claim labels

This paper uses four labels:

- **Proved:** a theorem statement in the installed Lean census package, checked as described in §3.
- **Measured:** a count or statistical summary produced by the declared analysis in §6.
- **Cited:** a result taken from a named package record or source and not re-executed for this revision.
- **Declared:** a definition, rule, or proposed future test. A declaration is not evidence that the proposed test will succeed.

Interpretive or theological language is not used as evidence for a numerical claim. In particular, this paper does not claim that the codex measured itself, that Wisdom supplied the categories, that the baseline is free of bias, or that public readers benefit from it. Those propositions were not tested here.

**Wisdom** in this paper means Wisdom as Proverbs describes Wisdom: Wisdom calls publicly in Proverbs 1:20–21 and speaks in Proverbs 8. The measurements below concern declared word lists and text structures; they do not measure Wisdom.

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

- **W, Wisdom-order field:** 15 lemmas traced in the declaration to Proverbs 1:2–7 and 8:12–14.
- **C, conduct-language field:** 8 lemmas traced to Proverbs 1:3 and 8:13, 8:20.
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

The point ratios for W and C are larger than the point ratio for A. This revision does not claim a statistically tested difference between those ratios, because no ratio-of-ratios interval or test is reported.

Individual lemmas do not all follow the field-level pattern. Examples from the output include lemma 4941, with 20 hits in Proverbs and 401 elsewhere; lemma 1369, with 1 and 60; lemma 4148, with 30 and 20; and lemma 2451, with 39 and 110. Field totals must therefore not be read as uniform behaviour by every included lemma.

### 6.3 Co-occurrence and stability

**Measured, exploratory.** Within Proverbs, verses containing both W and C numbered 15, compared with 22.4 expected from the marginal prevalences under independence (observed/expected 0.67; Fisher exact p = 0.078). Verses containing both W and A numbered 53, compared with 42.2 expected (observed/expected 1.255; p = 0.039). The second result is exploratory and was not adjusted for multiplicity. Neither result establishes causation or a theological relationship.

**Measured.** Odd-chapter/even-chapter density ratios within Proverbs were 0.95 for W, 0.67 for C, and 1.29 for A. None crossed the declaration's 2× instability flag. The C field was nevertheless uneven between halves.

### 6.4 Read-layer distribution

**Measured.** Read-layer density was 4.183 read-layer words per 1,000 written-layer words across the corpus, 9.978 in Proverbs, and 4.049 in the rest of the encoding. Verses containing at least one read-layer item numbered 1,102 of 23,213 corpus-wide (4.75%), 63 of 915 in Proverbs (6.89%), and 1,039 of 22,298 elsewhere (4.66%).

At verse level, 897 verses with a read layer shared at least one lemma ID between the written and read layers under the analysis rule, and 168 did not. This is not a site-by-site pairing proof. The result establishes distribution within this encoding only; it does not measure fidelity as a moral or theological property.

## 7. What these results do not establish

The census and lexical analysis do **not** establish any of the following:

1. That Wisdom, virtue, sanctity, faith, or emotion was measured.
2. That the categories were supplied by Wisdom rather than selected by the investigators from named passages.
3. That the encoding is identical in every relevant respect to the physical Leningrad Codex.
4. That the baseline is unbiased, presenter-independent in interpretation, or suitable for a particular public use.
5. That an AI system using this baseline guides readers better than retrieval alone or better than another presentation.
6. That reader understanding, conduct, emotion, dependency, or harm changes in any direction.
7. That a historical sequence of editions caused any reader outcome.
8. That numerical agreement or disagreement validates a theological interpretation.

Faith was not an endpoint, score, covariate, or inferred variable in this study.

## 8. A test that could evaluate reader-facing claims

**Declared proposal; not run.** Reader benefit and AI-guidance claims would require a prospective, pre-registered comparison. One possible design is a 2×2 factorial trial crossing presentation type (pinned-codex presentation versus a specified comparison presentation) with guidance type (retrieval only versus retrieval plus a locked, falsifiable prediction). The model, passages, interface, and session length would be held constant; readers and passage order would be randomized; scoring would be blinded where feasible.

Possible primary endpoints include citation exactness against the pinned written layer, silent-substitution rate, located-disagreement rate, and change on one named validated reader instrument selected before data collection. Burden, dependency, distress, coercive or condemnation-style use, and other harms would require predeclared measures and stop rules.

The baseline claim would fail if the pinned presentation did not improve the declared text-side endpoints by the registered margin. The prediction claim would fail if locked predictions were no better calibrated than base-rate forecasts or if reader outcomes did not meet the registered criterion. Until such a study is run, no efficacy claim is made.

## 9. Reproduction

The census package records the following route: fetch the source encoding at `db6c5c9b`; regenerate the Leningrad and comparison pins and compare their hashes; run the two census routes; generate the Lean data; build with Lean 4.19.0; run the axiom audit; and run the sensitivity test. The lexical analysis is in `analysis/wisdom_variables.py`, with its declaration in `analysis/DECLARATION.md` and output in `analysis/RESULTS.txt`.

This revision audited theorem statements, CSV sums, recorded outputs, and lexical results. It did not rerun the full Lean build.

## 10. Ledger

**Established here:** the pinned-encoding totals, first-five-books located difference, fifteen inherited-claim grades, and declared lexical distributions stated above, subject to the labels and limits given.

**Cited package results:** full build success, two-route agreement, house-corpus check, sensitivity failures, gate history, and the cited comparison-edition total.

**Not established:** reader benefit, AI-guidance efficacy, bias freedom, virtue or emotion in persons, sanctity, faith, or a theological interpretation of the counts.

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

## Sources

- `LeningradCodex/` package in steward-counting at commit `c970a781`, including README, study note, hash list, theorem files, specification CSVs, and recorded audit outputs.
- The analysis declaration, script, and results file in this package.
- The source encoding at commit `db6c5c9b`, as pinned and cited by the census package.
- Proverbs 1:2–7, 8:12–21, and 8:13, 8:20, used only to trace the declared lexical fields.
