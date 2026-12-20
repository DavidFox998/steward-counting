# Declaration — Section 7 measurable tests (2026-12-20)

Declared before running `section7_tests.py`. Purpose: replace a list of
unestablished claims with every part that can be measured now, and remove the
rest. No reader trial, no person outcome, no construct claim is tested or implied.

Source/grain/matching: identical to `DECLARATION.md`. Admissibility: recount must
reproduce 23,213 verses; written 305,507 words / 1,197,042 letters; read layer
1,278 words / 6,029 letters, or stop.

Tests:
S1 Specificity: joint verse-bootstrap (2,000, seed 1419, same resamples for all
fields) ratio-of-ratios W/A, C/A, W/C with 95% percentile intervals.
Falsifier for specificity: interval includes 1.
S2 Leave-one-lemma-out: density ratio recomputed dropping each lemma in turn;
report min/max and whether every reduced field remains enriched (ratio > 1).
S3 Denominator sensitivity: density ratio per 1,000 written letters and verse-
prevalence ratio, beside the per-1,000-words ratio.
S4 Warrant trace: each W lemma checked for occurrence in Proverbs 1:2-7 or
8:12-14; each C lemma in 1:3, 8:13, or 8:20; each A lemma in Proverbs.
Report traced/total and name untraced IDs. This measures traceability of the
investigator-selected lists, nothing more.
S5 Permutation null: 2,000 random 915-verse pseudo-books drawn from all verses
(seed 2718); density ratio pseudo-book vs remainder for W/C/A; report null
median, 95th percentile, and share of null ratios at or above the observed
Proverbs ratio.
S6 Order invariance: verse order shuffled (seed 3141); census totals and field
hits must be identical.
S7 Schema coverage: inventory of XML element names in the source encoding;
count elements/attributes whose names indicate margin or damage annotation.
S8 Substitution impact: verses with a read layer where replacing the written-
layer typed segment(s) with the read-layer segment(s) would change the verse
word count, letter count, or either. Descriptive exposure only.

Removed as unsupported, not tested: measured Wisdom/virtue/sanctity/faith/
emotion in persons; Wisdom supplying categories; bias freedom; AI-guidance
efficacy; reader benefit/harm; historical causation of reader outcomes;
theological validation by numerical agreement.
