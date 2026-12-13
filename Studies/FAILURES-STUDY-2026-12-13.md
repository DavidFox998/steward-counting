# Steward Counting — A Study of the Failures

## Calibration record: cuneiform (K14) and the saints series, 12–13 December 2026

David Fox / Opera Numerorum — Beacon. Ordered by David, 2026-12-13:
"Do a study on the failures, PDF and push it with the series."

*"The measure you use, it will be measured to you." — Luke 6:38*

Status: exhibition record. Steward counting is an exhibition of
machinery from a P vs NP problem, working toward a valid solution —
not a solution claimed in hand. Scripture and the saints belong to
everyone. Every number in this study was verified against the staged
declaration or results file it came from; sources are named in the
appendix. Failures are printed beside passes because that is the
house standard, and because, as this study argues, the failures are
where the instrument calibration lives.

## Abstract

On the night of 12–13 December 2026 the steward pipe ran two new
families: cuneiform (K14 candidate: Sumerian King List, a 2×2
factorial, a held-out hymn pool) and the saints series (Francis,
Thérèse, Teresa of Ávila, Aquinas Part I, John of the Cross,
Catherine of Siena, Augustine). Most banded cells passed, many at
100%. This study is about the rest: two band misses low, two
overshoots, one blocked method, one gate stop, one coverage collapse,
one refrain-driven Lite failure, a recurring class of identity
collisions, a long tail of weak-evidence passes, three source traps
caught before counting, and a list of declared gaps. Read together
they calibrate the instrument: uniqueness is governed by dose —
statement length times table richness against corpus size — and by
refrain density; bands fail in both directions when dose is
misjudged; identity collisions are the witness working, not failing,
but they still fail bands declared without them; and the discipline
that produced these failures (declare before counting, fence the
statement rule, print the hole) is the same discipline that makes
the passes mean anything.

## 1. A taxonomy of failure

Not every failure is the same kind of event. Tonight's record
contains nine distinct kinds, and confusing them is how instruments
get misread.

| Kind | What happened | Tonight's instances |
|---|---|---|
| Band miss, low | Measurement below the declared band | King List line pair/Lite; Catherine letters-paragraphs Lite |
| Overshoot | Measurement above the declared band | King List reign-entry pair; Francis writings pair |
| Blocked method | The declared derivation could not be made honestly | Wedge-element table, 0/196 coverage |
| Gate stop | Structure examined, count refused | Kesh Temple Hymn, n=10 |
| Coverage loss | Statements declared but not countable | Hymn pool primary, 37 of 76 |
| Identity collision | Same statement, same pin, correctly | Office Prime ×3; sed-contra ×5; duplicate maxims; salutation ×67 |
| Weak-evidence pass | Band passed where occupancy predicted ceiling | Most saints chapter strata |
| Source trap | Wrong text identified before counting | Abridged Catherine 1907; Peers translations; Taylor/Pauline editing |
| Declared gap | Corpus part named, not built, not substituted | Escorial redaction; Stanbrook letters; Catherine prayers; Enchiridion; Spanish John; de la Warr |

Two of these (gate stop, source trap) are the discipline succeeding,
not the instrument failing. Two (overshoot, weak-evidence pass) are
calibration errors in the humans setting bands. One (blocked
method) is an honest hole. The rest are measurements.

## 2. Band misses, low

### 2.1 The King List at line level: dose misjudged

Declaration (2026-12-12 22:55 PST, before counting): Q000371, the
Sumerian King List, statement = line, table = v1 wedge count derived
from Noto Sans Cuneiform glyphs. Predictions: P1 pair uniqueness
55–80%; P2 Lite 85–97%; P3 largest pair class at least 5; P4 Lite
max class smaller than pair max class.

Measured, 404 lines counted of 435, counted two ways exact: pair
33.91% unique, max class 13 — P1 FAIL. Lite 63.12%, max class 9 —
P2 FAIL. P3 and P4 PASS.

Cause, measured in the analysis that followed: the table is the
bottleneck. Mean unit value 1.91; 2,801 of 4,145 units (67.6%)
carry value 1; DIŠ alone is 1,013 units (24%), because numeral
coefficients expand into single wedges. Effective pin space by
occupancy fit: S ≈ 298 (pair), ≈ 700 (Lite), against 63k–395k for
the verse kernels. Statements are short (median 8 units) and the
composition is refrain machinery: DIŠ DIŠ DIŠ LUGAL ×13, the
"he ruled N years" formula ×10.

What it taught: occupancy reasoning from 10–31k-verse kernels does
not transfer to 404 short formulaic lines. The prediction imported
a dose assumption from a different regime. Simulations on the frozen
sequences priced the levers before any new count: 2-line blocks pair
75.25% / Lite 96.04%; 3-line blocks 89.55% / 100%; dropping
numerals made it worse (30.94% / 60.40% — the reign numbers carry
information, a negative result printed); a richer rank-value table
simulated 79.70% / 84.16%. A bigger corpus alone fixes nothing: at
fixed S, uniqueness falls as n grows.

What changed after: the factorial (§3, §4) and the rule that bands
are set from measured dose — statement length, table value
distribution, refrain load — not from neighbouring kernels.

### 2.2 Catherine's salutation: identity drives a band failure

Catherine of Siena, letters-paragraphs stratum, n=461: pair 85.68%
PASS (band 85–100%), Lite 85.68% FAIL (band 95–100%). One class of
67: the salutation refrain "In the Name of Jesus Christ crucified
and of sweet Mary:", opening letter after letter. Identical
statement, one pin, correctly. Excluding the refrain class, the
stratum is 394/394 unique.

This is the Aramaic lesson recurring in a saint (§7): the pin
identifies statements, not locations, and a corpus built on refrain
will show it. The failure is real as a band event — the band was
declared before counting and the refrain was not priced into it —
and it is not a pin defect. Both facts print. The calibration
lesson: fine strata (paragraphs) inherit refrain density that
chapter strata hide; bands for fine strata must be set with the
refrain load measured or declared as a risk.

## 3. Overshoots: bands set too low

### 3.1 Reign entries

The factorial's reign-entry × v1 cell: n=62, pair 96.77% against a
declared 75–90% band — FAIL, overshoot; Lite 100% PASS (95–100%).
The statement lever measured +62.86 pair points and +36.88 Lite
points over the line cell, but confounded, and stated as such: n
fell 404 → 62, so occupancy alone raises uniqueness, and entry
length varied widely (L 7–181, median 19) where the prediction had
assumed roughly 3-line statements. The AK-closure rule sometimes
spans dynasty summaries; that is the declared rule operating, not
judgment, and it is part of why separation overshot.

### 3.2 Francis writings

Francis, writings primary stratum, n=220, median L=321: pair 99.09%
against a declared 70–95% band — FAIL, overshoot; Lite 99.09% PASS
(90–100%). At natural-unit dose the pair pin separates nearly
everything; the band was set for a smaller effective dose. The only
collision is identity: Office of the Passion, At Prime ×3.

Overshoot is not a pass wearing a disguise. A band that cannot fail
high is not measuring; it is decorating. Both overshoots say the
same thing from opposite ends of the dose scale: the humans setting
bands underestimated statement length — reign entries longer than
assumed, Francis's natural units longer than assumed. The fix is
mechanical: declare expected median L and n beside the band, so the
next overshoot is diagnosable from the declaration alone.

## 4. Blocked method: the wedge-element table

The factorial declared a physical richer table — wedge count by
element class — with bands line pair 70–85% / Lite 80–90%,
reign-entry pair 85–97% / Lite 97–100%. Both cells are BLOCKED, not
counted, coverage 0 of 196 by any honest method. The evidence,
printed in the declaration: the font's bold forms merge wedges into
solid blobs (KI rasterizes as one blob, AN as one contour);
distance-transform head detection overcounts with sign size (LUGAL
26 heads, MU 16, DIŠ 2); skeleton endpoints fork inside single
wedges (DIŠ 3 endpoints for one wedge, AN 12, LUGAL 23). Tuning
thresholds until AN ≈ 8 and DIŠ = 1 would be fitting to the answer,
and was rejected. Gottstein's spotlight elements are PDF-only;
tce-cuneiform traced lists cover ~140 signs with no clean
fetch/licence; the sign list carries catalogue numbers, not
elements.

What filled the column instead was declared as a different lever:
the OGSL-order table (catalogue number, values 1–2,844), measuring
richness, not physicality. It passed all four bands — line pair
81.93% / Lite 84.41%, reign-entry 100% / 100% — and measured the
interaction: table effect at line level +48.02 pair / +21.29 Lite,
at reign level +3.23 / 0. Length and richness are substitutes at
this dose; either alone reaches the ceiling region, together they
saturate and the factorial can no longer distinguish them at n=62.

What the blocked column does not show, printed in its results: that
a rich physical table would do the same. Catalogue values are far
richer than any wedge-derived table can be. The physical-table
question stays open, and the two blocked cells stand as the honest
hole in the factorial. A blocked cell with evidence is worth more
than a filled cell with fitted thresholds: it tells the next builder
exactly where the derivation breaks (touching wedges merge in every
openly available form source) and what would unblock it (an openly
licensed traced wedge dataset at full inventory coverage).

## 5. Gate stop and coverage loss: the hymn pool

### 5.1 Kesh: the count that did not happen

The Kesh Temple Hymn (Q000751) marks its own stanzas three ways:
lettered divisions e A–e J, a three-line rib-ba refrain closing
divisions e A–e I, and a closing line counting the stanzas
themselves ("the Nth house" — running 1, 2, 3, broken, 4, 5, 6, 8,
7, 8 as frozen, transpositions unrepaired). The natural statement
rule gives n=10. David's gate: under 20, stop. It stopped. Nothing
was counted, no declaration written, no pins computed. Near-100% at
n=10 would have proved almost nothing, and claiming a held-out
genre test on it would have been hollow. The gate stop is the
discipline working; it belongs in a failures study because the
temptation it refused — count anyway, the numbers will look good —
is the standard way instruments lie.

### 5.2 The pool: bands pass on half the pool

The pooled test that replaced it: 12 rubric-letter hymn texts, 76
marked divisions, statement from each composition's own structure,
v1 table unchanged, bands pair 85–100% / Lite 95–100%. Exclusions
declared and held: Išme-Dagan M out (division letters restart
mid-text), E-kur out (3 divisions, under threshold), Seg-marked
texts out (editorial segmentation, not self-marking — 13 hymns,
n=48, Kesh-like sizes, excluded under the fence).

Primary result, poison rule: 37 of 76 divisions counted, pair and
Lite both 100.00% PASS, no collisions. And 39 divisions (51%)
excluded whole: 418 bad units (209 ellipses, 207 unknown signs, 2
unresolved) poisoned them; two texts contributed nothing countable;
counted units were 3,606 of 8,437 (42.7%). The pass is weaker than
it looks, printed beside it: what counted is the intact half, at
median L=70 where ceiling is occupancy-expected. Genre
generalization holds for intact marked divisions; the pool as a
whole was not shown countable.

### 5.3 The partial stratum and its caveats

David's ruling: primary stays poison; a secondary partial stratum,
declared before counting, reported separately, never merged. Rule:
division counts if at least 50% of its units are legible, marked
partial, bad units listed per-unit. Result: 38 of 39 recovered,
pair and Lite 100.00% PASS, no collisions — breakage at this dose
is a coverage loss, not a measurement change. Four qualifications
print beside the pass: the 50% threshold barely binds (median
legibility 0.907; one unknown sign had poisoned a division 307/308
legible; only the 11 divisions at 50–75% are a real damage dose);
legibility is counted in edition units, and an ellipsis is one unit
however much text it hides, so true completeness is lower than
stated; median length matches the primary, so ceiling is partly
occupancy-expected; cross-stratum collisions are untested by
design, and partial pins witness the legible remainder, not the
composition — the stratum label must stay attached.

The sequence — gate stop, fence, poison primary, declared secondary
— is the method in miniature: every repair was declared before it
was measured, and the clean 37 were never contaminated by the
recovery of the other 38.

## 6. Identity collisions: failure or witness?

Four cases tonight, one doctrine.

- Francis, Office of the Passion: At Prime ×3, pair (40, 469),
  Lite (40, 9173) — the same short Prime section repeated across
  seasons.
- Aquinas, function segments (n=4,963, pair 98.59%, Lite 99.84%):
  largest pair class 5, the sed-contra refrain "Suffices the
  authority of Scripture" (Q.69 A.1, Q.70 A.1, Q.70 A.2, Q.71 A.1,
  Q.72 A.1).
- John of the Cross, maxims (n=358, pair 99.16%, Lite 99.44%):
  maxims 126 = 287 and 216 = 347 collide on both pins because the
  letter sequences are identical — the printed selection repeats two
  sayings verbatim. The pin witnesses that the same statement was
  printed twice.
- Catherine, salutation ×67 (§2.2): the same opening, letter after
  letter.

In every case the pin is correct: identical statements carry one
pin. That is the witness working — steward identifies statements,
not locations, and refrain, repetition, and editorial duplication
are exactly what it should surface. John of the Cross adds the
converse measurement: the Dark Night poem stanzas III, IV, VIII pin
identically across the Ascent and Dark Night printings while five
differ — variant detection on the author's own poem.

But identity still fails bands declared without it, as Catherine's
Lite cell shows. The doctrine that follows: report equivalence
classes (distinct statements and their multiplicities) beside
uniqueness, price refrain load into fine-stratum bands, and never
repair a refrain away to make a band pass. A refrain class of 67 is
one statement witnessed 67 times; that is a finding about Catherine,
not a defect in the pin.

## 7. The older record: this has happened before

Tonight's failures rhyme with the kernel history, verified from the
workspace documents.

Aramaic K4 (failure study, 2026-12-09): Peshitta OT pair uniqueness
62.42% at 31,341 verses, max class 65 — "And the LORD spoke to
Moses, saying" 65 times, "the word of the LORD came to me" 45
times. The study's verdict is tonight's doctrine in earlier words:
verse-address uniqueness was the wrong measure for a corpus built
on refrain; identity is statement, not verse; Lite (95.53% OT)
separates where pair saturates. Catherine's salutation is the same
measurement in a different century.

Pali K8: Dhammapada, 477 gatha units as the edition segments them,
distinct pair pins exactly 423 — the verse count — meaning the
segmentation splits some verses into lines. Pair 78.83%, Lite
95.81%; P3 (423 verses Lite 100%) FAILS as segmented. A statement-
rule failure, not a pin failure: the unit was wrong, and the fix is
a declared verse-joining rule, still awaiting ruling. The Kesh gate
and the pool fence are this lesson applied in advance.

Tonight-pipe low cells: Burmese pair 36.26% (30,542 verses, Lite
91.35%) in the 2026-12-10 pipe summary; Esperanto pair 40.05%
cited in the cuneiform declaration from prior kernels, beside
Rigveda 43.84%. Sparse tables at verse dose saturate — the same
dose law the King List measured at line dose, in alphabetic dress.

## 8. Weak-evidence passes: the ceiling critique

Most saints passes are weak evidence, and their READMEs say so.
Thérèse story-paragraphs n=528 at median L=401: both bands PASS,
"the pass is weak evidence: ceiling uniqueness is what occupancy
predicts." Teresa chapter strata at median L 3,768–14,602;
Aquinas articles at median L≈3,284; Augustine chapters at median
L over a thousand; Francis witness lives at median L over 1,200 —
all 100%, all occupancy-expected. Small unbanded strata (n=5–16)
prove almost nothing and are reported as record.

The informative cells are the short-dose and fine strata, where
collisions can actually occur: Teresa's Maxims (n=67, median L=73)
and Castle paragraphs (n=426, median L=555); John's maxims (n=358,
median L=146) and Canticle paragraphs (n=416, median L=539);
Aquinas function segments (n=4,963); Catherine's paragraph strata;
the cuneiform line cell itself. A 100% at median L=73 across 67
statements discriminates; a 100% at median L=14,602 across 32
chapters mostly confirms the corpus was counted.

The calibration rule: a pass is evidence in proportion to how easily
it could have failed. Bands should be set where failure is possible
— shorter statements, finer strata, larger n — or the stratum
should be labelled witness/record, as tonight's builds mostly did.
The failures in this study are, by that measure, the most
informative cells of the night.

## 9. Source traps and declared gaps

Three traps were caught before counting. Catherine: the queue's own
source item was the 1907 "new and abridged edition," title page
verified in the scan — fetched, identified, rejected; built from
the 1896 full Thorold, 148 chapters. Peers translations: the Way
of Perfection text on CCEL claims public domain against a 1946
copyright, and Peers's John of the Cross (1934–35) carries a CCEL
"uncopyrighted" claim that is not credible — excluded everywhere,
Lewis and Stanbrook used instead. Thérèse: Taylor translates
Pauline's 1898 edited Histoire, not the autographs; chapters and
paragraphs are editorial; Ms B sits last as chapter XI in Taylor's
printed order — pinned as printed, traps declared in the manifest.
Each trap, uncaught, would have produced clean-looking pins over
the wrong text. The freeze discipline — edition identified from the
source itself, rights verified, traps printed — is what caught
them.

Declared gaps, named and not substituted: Teresa's Escorial first
redaction (73 chapters) and Stanbrook complete Letters (1919–24,
not cleanly machine-readable; Dalton's 60-letter selection counted
and declared); Catherine's Prayers (no clean public-domain English;
Italian original public domain, later build); Augustine's
Enchiridion and short works; John's Spanish originals; Francis's
de la Warr 1907 (frozen, segmentation not verifiable from OCR, not
counted); Aquinas Supplement and Latin stratum; the wedge-element
column (§4). A gap printed is a build queued; a gap silently filled
with a copyrighted or abridged text is a false kernel.

OCR witness limits run through the saints builds: IA OCR strata pin
the OCR witness, not a corrected text. John's maxims recovered 356
of 365 numbered starts, 9 merged into predecessors and named;
Teresa's Maxims 47 and 55 merged likewise (67 of 69 segmented);
Foundations chapter boundaries inside two very long segments
(L=54,547 and 56,661) flagged for re-check against print before
any mint; Catherine's first count exposed OCR-mangled running heads
as a repeated paragraph class — cleaner amended, recount reported,
first count superseded and declared. None of this was hand-repaired
into invisibility; all of it is in the manifests, which is where a
gate can rule on it.

## 10. The fence, still unresolved

One question tonight's builds kept meeting and no build could
settle: when does editorial structure count as a natural statement?
The pool fence excluded Seg-marked hymns (editorial segmentation)
while admitting rubric divisions. Thérèse was counted on editorial
chapters and paragraphs, declared. Augustine's chapter division is
editorial tradition, declared. Catherine's Dialogue numbering is
editorial (Gigli/Thorold), declared. And Faustina's Diary — 1,828
numbered paragraphs — turns out to be editorial numbering too: she
numbered neither pages nor entries; the editions imposed the
numbering and the English edition split long paragraphs. It sits
between Kesh (the composition marks itself) and the Seg hymns
(editorial segmentation): a stable, universally cited numbering
whose segmentation follows her writing without cutting across it.

The builds handled this consistently — declare the structure's
provenance, never claim self-marking where it is editorial — but
the ruling itself is David's and remains open. It matters because
the fence is load-bearing: it is what stopped the Kesh count, what
kept the pool honest, and what will decide whether Faustina's
paragraphs can be statements. A fence applied case-by-case without
a stated rule becomes taste; tonight's record is the evidence base
for stating the rule.

## 11. Synthesis: where the calibration lives

Five laws, each bought with a failure above.

1. Dose governs. Uniqueness is set by statement length and table
   richness against corpus size and refrain load. Short statements
   in a sparse table saturate (King List lines, Burmese verses);
   long statements saturate the ceiling (saints chapters). The
   informative regime is between, and bands must be priced from
   measured dose, not neighbouring kernels.
2. Length and richness substitute. Either lever alone repaired the
   King List; together they saturated and became indistinguishable.
   Factorials must be sized so the cells can still separate, or the
   interaction is unmeasurable by construction.
3. Identity is witness, and still fails bands. Refrains, repeated
   sayings, and editorial duplication pin together correctly.
   Report equivalence classes beside uniqueness; price refrain load
   into fine-stratum bands; never repair a refrain away.
4. The fence is the method. Gate stops, excluded texts, poison
   rules, and declared secondaries are not obstacles to the result;
   they are what make the result a measurement instead of a
   demonstration. Every repair declared before it is measured.
5. A pass is evidence in proportion to how easily it could have
   failed. Weak-evidence passes are witness and record, labelled
   as such. The failures are the calibration: each one repriced a
   band, a unit, a table, or a fence.

## 12. Open failures and the next test for each

| Open failure | Next test |
|---|---|
| Wedge-element derivation blocked (0/196) | Openly licensed traced wedge dataset at full coverage; bands already declared stand |
| Physical-table richness unshown (OGSL is catalogue order) | Same as above; until then richness claims stay labelled non-physical |
| Kesh single-composition test unrun (n=10) | Pooled test done; single-composition claim stays unmade |
| Pool coverage 37/76 primary; cross-stratum collisions untested | Declared merged-stratum test if David rules it; stratum labels until then |
| Partial legibility in edition units understates damage | Completeness measure from edition apparatus, declared before use |
| Catherine Lite band failed on refrain | Equivalence-class reporting beside uniqueness; refrain-priced bands for fine strata |
| Overshoot bands (reign-entry, Francis) | Declare expected median L and n beside every band |
| Editorial-structure fence unruled (Faustina, Thérèse, Augustine, Seg hymns) | David's ruling on tonight's evidence base |
| Pali P3 segmentation failure (K8) | Declared verse-joining rule, Talitha/David ruling |
| OCR witness limits (maxims merged, Foundations boundaries) | Re-check against print before mint; corrected-text strata as later versions |
| Declared gaps (Escorial, Stanbrook letters, Catherine prayers, Enchiridion, Spanish John, de la Warr) | Each a queued build when a clean source is frozen |
| Licence/provenance gate (cuneiform CC0 vs ETCSL CC BY-NC-SA; IA snapshot freeze) | Talitha's ruling; mint held until then |

Nothing in this list is repaired by editing a README. Each item is
either a ruling, a source, or a count — declared before it is
measured, failures beside passes, as tonight was run.

## Appendix — sources verified

Cuneiform: push-staging/cuneiform-k14 (declaration and results),
cuneiform-analysis, cuneiform-v2 (declaration and results),
cuneiform-ogsl (results), cuneiform-kesh (structure gate),
cuneiform-pool (survey), cuneiform-pool-count (results),
cuneiform-partial (results). Saints: saint-francis, saint-therese,
saint-teresa-avila, saint-aquinas, saint-john-cross,
saint-catherine, saint-augustine (README and declaration in each).
Kernel history: STEWARD-K4-FAILURE-STUDY-2026-12-09.md; kernel8
Pali README; tonight-pipe summary 2026-12-10 (Burmese); Esperanto
40.05% as cited in the cuneiform declaration from prior kernels.
Faustina structure and rights: SAINTS-NASB-SOURCE-SURVEY-2026-12-12.
One rounding corrected: DIŠ share is 24% in the analysis (the gate
packet rounded to 25%); this study uses 24%. No other number in the
tasking inventory failed verification.
