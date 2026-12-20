# Declaration — Wisdom variables from the codex only (2026-12-20)

Declared before category counts are run. This declaration is the contamination boundary.

## Provenance rule (non-negotiable)

No input from any person's journey, biography, prior virtue map, assistant history, or
interpretive framing may enter variable definition, coding, thresholds, or scoring.
Categories are derived only from (a) the pinned codex encoding's own structures and
(b) lexical items named inside Proverbs' own programmatic passages. English glosses are
labels for human readers only; the measured objects are Hebrew lemma IDs in the pinned
morphhb/WLC encoding. If a category cannot be traced to a codex structure or a Proverbs
passage below, it is excluded.

Excluded inputs, explicitly: house virtue rows; Solomon/Panel strata; 419/21; any
author/assistant narrative; reader emotion data (none exists in this study); translation
wording. These may appear in the paper only as fenced framing/provenance, never as data.

## Source and grain

- Source: morphhb/WLC encoding as pinned for the census (commit db6c5c9b; TSV SHA-256
  fcae24c0…b4e89). Local XML copy is admissible only if its recount reproduces the census
  totals exactly: 23,213 verses; ketiv 305,507 words / 1,197,042 letters; qere separate
  1,278 words / 6,029 letters. If totals differ, stop and report; do not analyse.
- Unit: verse (23,213). Denominator: ketiv words. Qere never substituted into ketiv;
  qere is analysed only as the fidelity layer.
- Lemma matching: morphhb lemma attribute, prefix segments (b/, l/, c/, k/, m/, d/) stripped;
  a word matches if any remaining segment equals the declared Strong ID. Homonym suffixes
  (e.g. "7722 b") are recorded; matching is by numeric ID.

## Variables (each traced to its Proverbs warrant)

### W — Wisdom-order lexicon (Proverbs 1:2–7; 8:12–14)
2451 ḥokhmah (wisdom), 998 binah (understanding), 1847 daʿat (knowledge),
4148 musar (discipline), 7919 haskel (insight, verb), 6664 tsedeq (righteousness),
4941 mishpat (justice), 4339 mesharim (equity), 6195 ʿormah (prudence),
4209 mezimmah (discretion), 3374 yirʾah (fear/awe), 8454 tushiyyah (sound wisdom),
6098 ʿetsah (counsel), 8394 tevunah (understanding), 1369 gevurah (might).
Warrant: Prov 1:2–7 names the book's own curriculum; Prov 8:12–14 Wisdom names her
companions. No item is imported from outside these passages.

### C — Conduct lexicon (Proverbs 8:13, 8:20; 1:3)
7451 raʿ (evil, object of hatred in 8:13), 1347 gaʾon (pride), 8419 tahpukhot
(perverse speech), 571 ʾemet (truth), 7562 reshaʿ (wickedness), 6666 tsaddiq
(righteous person), 3477 yashar (upright), 8537 tom (integrity).
Warrant: Wisdom's own stated loves/hatreds and path (8:13, 8:20), plus 1:3.
This measures conduct *language*, not virtue in any person.

### A — Affect lexicon (items occurring in Proverbs, named by lemma)
3374 yirʾah, 6343 paḥad (dread), 8057 simḥah (joy), 1523 gil (rejoice),
639 ʾaph (anger), 2534 ḥemah (wrath), 8130 saneʾ (hate), 157 ʾahav (love),
160 ʾahavah (love), 3820 lev (heart), 5315 nephesh (soul/life), 7307 ruaḥ (spirit/breath).
Warrant: each lemma occurs in Proverbs; the field is lexical only. Lev/nephesh/ruaḥ are
anthropological terms, not emotions; they are included as declared neighbours and must
not be reported as feelings. Reader emotion is not measured in this study.

### F — Fidelity layer (codex structure, no lexicon)
F1 qere density (qere words per 1,000 ketiv words), by book and corpus.
F2 qere lemma agreement: share of qere sites where qere lemma ID equals ketiv lemma ID
(same-lemma reading) vs differs (different-lemma reading).
F3 substitution exposure: verses containing ≥1 qere site (sites where silent substitution
is possible), corpus and Proverbs.
Masorah grades (2 AGREE / 13 DIFFER) are already proved in the census and are cited, not
recounted here.

## Tests (declared)
T1 Density: category hits per 1,000 ketiv words, Proverbs vs rest-of-codex; ratio with
verse-bootstrap 95% interval (2,000 resamples, seed 1419). Prediction: W and C denser in
Proverbs; A reported without directional claim. Falsifier: interval includes 1.0.
T2 Verse prevalence: share of verses with ≥1 hit, Proverbs vs rest.
T3 Co-occurrence: within Proverbs, verses containing both W and C vs independence
expectation from marginal prevalences; same for W∩A. Report observed/expected and
Fisher exact p. No causal reading.
T4 Split-half stability: Proverbs odd vs even chapters, category density ratio; a category
whose halves differ by >2× is flagged unstable, not averaged away.
T5 Fidelity: F1–F3 as defined; no directional prediction.
Negative control: a frequency-matched pseudo-category is not constructed post hoc; instead
T1 is also run for A, where no enrichment is predicted, and any W/C enrichment must exceed
A's ratio to be called specific. If it does not, print that.

## Claim limits
Results are Measured lexical distributions over one pinned encoding. They do not measure
Wisdom herself, virtue in persons, reader emotion, sanctity, or guidance efficacy.
"Her vantage" is operationalised only as: categories sourced from Proverbs' own program
and codex structures, with zero person-derived inputs. Anything stronger is framing.
