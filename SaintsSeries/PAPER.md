# Steward Counting — The Saints Series

## Declared-grain pin kernels over public-domain editions of fourteen saints' writings, with failures printed beside passes

**David Fox (Opera Numerorum), with Beacon (AI agent, disclosed)**
20 December 2026 · Draft prepared for a Zenodo deposit; **not yet minted**
Source repository: `github.com/DavidFox998/steward-counting`, main head at
inventory `5f1ac209`. Companion: *Failures Study* (2026-12-13).
Related minted work: Psalter flagship, DOI 10.5281/zenodo.25201011.

---

## Abstract

We count fourteen saints' corpora under one declared discipline. For each
saint a public-domain edition was frozen by SHA-256 before counting, a
statement grain was declared (chapter, paragraph, article, letter, poem, or
the edition's own marked unit), and every statement was pinned two ways:
the pair pin *(L, T)* — letter count *L* and letter-value total
*T = Σvᵢ* under a declared value table — and the Lite pin
*(L, S mod 1,000,003)*, where *S* is the declared weighted letter sum.
Uniqueness of each pin within its stratum was counted by two independent
routes and required to agree exactly; Lean 4 spot kernels recompute selected
pins by `decide` with no axioms and no `sorry`. Bands were declared before
counting (typically pair 85–100% unique, Lite 95–100% for strata with
*n ≥ 20*; smaller strata are unbanded record). The series is 14 folders,
112 files, counted two ways (live per-folder sum and local staging agree).

Most chapter-dose strata sit at 100% uniqueness under both pins. That is
printed as what it is: at chapter length, occupancy alone predicts
separation, so a ceiling pass confirms the apparatus runs and the corpus is
covered; it does not stress the pins. The informative results are where
dose is fine or structure repeats: Aquinas function segments (n = 4,963;
pair 98.59%, Lite 99.84%), Catherine's letters paragraphs, where the Lite
band **fails** (85.68% against a 95–100% band; one salutation-refrain class
of 67), and Francis's writings, where the pair pin **fails by overshoot**
(99.09% against a declared 70–95% band — the band was set for a smaller
effective dose than the median 321 letters actually counted). Collisions,
where they occur, are almost always identity — a repeated refrain carrying
one pin, which is the pin working, not failing. No theological claim is
made. A pin witnesses and measures; it does not interpret, authenticate, or
judge.

## 1. What Steward counting is

Steward counting came out of a P vs NP problem. It is an exhibition of
machinery working toward a valid solution, not a solution claimed in hand.
The machinery is a discipline for turning a text into checkable numbers
without smuggling interpretation into the count:

1. **Declaration before counting.** Corpus, edition, licence basis, grain
   (the unit counted: verse, chapter, paragraph, article, word token, note),
   inclusion and exclusion rules, value table, and the bands that will count
   as pass or fail are written down and frozen before any number is taken.
   A verdict then measures the material, not the unit chosen for it after
   the fact.
2. **Freeze by hash.** The exact source text is fixed by SHA-256. If the
   source changes, the count is a new count. Frozen snapshots are never
   quietly re-based.
3. **Pins.** Each statement receives a pin: *(L, T)*, its letter count and
   the sum of its letters' values under the declared table, and a Lite pin
   *(L, S mod 1,000,003)*. A pin is a fingerprint for locating and comparing
   statements — a hub key — not a meaning. Two statements sharing a pin are
   a collision class to be inspected, not a conclusion.
4. **Count two ways.** Every headline number is produced by two independent
   routes (for example a regex-split extraction and a separately written
   line-based state machine; or a Python count and a Lean kernel) and the
   routes must agree exactly. Disagreement halts the build; it is never
   averaged away.
5. **Kernel check.** Where a claim is finite and decidable, it is stated in
   Lean 4 and proved by computation (`decide`), with `#print axioms`
   reporting no axioms. House rule: no `axiom`, no `:= True`, no `trivial`,
   no `sorry`. Anything not yet formalized becomes a named hypothesis,
   visible in the statement, never an axiom underneath it. Results are
   labelled **Proved** (kernel-checked), **Measured** (counted, with method
   and uncertainty printed), or **Cited** (taken from a named source), and
   the labels never merge.
6. **Fails beside passes.** Bands are declared in advance precisely so that
   a miss is a result. Failures are printed at the same size as passes,
   with the same tables. A label that would have to change to keep a claim
   alive means math is missing; the response is to fix the math or print
   the fail, not to rename the label.
7. **Strata never merge.** Different editions, translations, grains, or
   traditions are counted as separate strata and compared, never pooled
   into a single number that hides which witness said what.
8. **Permission and licence first.** Only public-domain editions or
   explicitly licensed texts are counted for publication; modern
   translations under copyright are excluded by name in each declaration.
   Sensitive traditions are not counted without permission. Where a licence
   question is open, the work is held, not minted.

The same discipline produced the minted K-series kernels (Qur'an inside K1,
DOI 10.5281/zenodo.25025984; Aramaic, Ge'ez, Coptic, Sanskrit, Esperanto,
Toki Pona) and the Psalter flagship (DOI 10.5281/zenodo.25201011), a
kernel-checked structural census of all 150 Psalms including the 150
Genevan tunes. The Saints series applies the identical pipe to a new
corpus class: prose and poetry by named historical authors, in translation,
at editorial grains (chapter/paragraph) rather than canonical ones (verse).
That change of grain is itself part of the experiment, and its cost —
weaker evidence at chapter dose — is printed in §5.

## 2. Corpus and declarations

Fourteen folders, 112 files live in the repository at inventory, each
folder containing `DECLARATION.md` (written before counting), `README.md`
(results, collisions, honest reading), a Lean kernel, `lean-toolchain`,
and counts TSV(s) carrying pins — not full texts. Frozen sources are hashed
in the declarations and are not redistributed.

| Saint | Edition counted (all public domain) | Excluded by name |
|---|---|---|
| Francis of Assisi | Robinson OFM, Dolphin Press 1906 (writings); witness lives: Howell 1908 (Celano), Temple Classics 1904 (Bonaventure), Salter 1902 (Three Companions), Okey/Steele 1908 (Little Flowers / Mirror) | FA:ED / Omnibus modern translations |
| Thérèse of Lisieux | Taylor 1912/1922, Gutenberg #16772 | modern translations |
| Teresa of Ávila | Lewis 1904; Stanbrook/Zimmerman 1913–1921; Dalton 1902 (letters) | Peers; Kavanaugh/Rodríguez |
| Thomas Aquinas | Dominican Fathers, Benziger 1911–1925, Gutenberg #17611, *Summa* I only | — (remaining parts are queue, §7) |
| John of the Cross | Lewis/Zimmerman 1906–1919 | Peers |
| Catherine of Siena | Thorold 1896 full *Dialogue* (1907 abridged edition rejected); Scudder 1905 letters | abridged CCEL/IA text |
| Augustine | Pusey 1838 (*Confessions*); Dods 1871 (*City of God*, Gutenberg #45304/#45305) | — |
| Julian of Norwich | Warrack 1901 | — |
| Francis de Sales | Rivingtons 1876 (1885 citation flagged; pre-1931 either way) | — |
| Louis de Montfort | Faber 1863 | modern numbered-paragraph editions |
| Alphonsus Liguori | Dunigan 1852, Gutenberg #72411 | — |
| Richard Rolle | Comper 1914/1920 (CCEL "Public Domain") | — |
| Walter Hilton | Cressy 1659 / Dalgairns 1870 lane | Clark/Dorward 1991 |
| Brother Lawrence | Revell pre-1931 (1895 per survey, flagged) | — |

Two edition flags are printed rather than resolved silently: the Brother
Lawrence Revell date (1895 per survey) and the Francis de Sales Rivingtons
citation (1876 vs 1885). Both are pre-1931 on either reading, so the
public-domain basis holds; the flags stay until the title pages are
re-verified. Witness-life strata for Francis are Internet Archive OCR;
OCR noise and heading segmentation are declared limits of those strata.

Grains are the editions' own: chapters where the edition marks chapters,
paragraphs as a fine stratum where declared, articles and function
segments (objections, sed contra, respondeo, replies) for Aquinas, poems,
letters, maxims, and hour sections for Francis's *Office of the Passion*.
Editorial division is declared as editorial wherever it is editorial —
chapter and paragraph boundaries in these editions are tradition and
typesetting, not authorial units, and the counts inherit that.

## 3. Method in brief

For each stratum: extract statements at the declared grain by two
independent routes; require exact agreement of letter streams and pins;
compute pair and Lite uniqueness, maximum collision class, and length
distribution; compare against the bands declared in that saint's
`DECLARATION.md`; spot-check selected Lite pins in Lean 4.12.0 by
`decide`, `#print axioms` none. Cleaning (stripped headings, running
heads, OCR artefacts, apparatus paragraphs) is logged per work with counts
— for example 86 scribe-title paragraphs stripped in Julian, 40 letter
headings in Thérèse, 271 "Digitized by Google" lines in Montfort — so the
distance between the frozen page and the counted stream is itself a
number, not an invisible editorial hand.

## 4. Results

Headline stratum per saint; full strata in each folder's README. "Unique"
is distinct pins ÷ n. Bands: pair 85–100%, Lite 95–100% (n ≥ 20) unless a
saint's declaration states otherwise.

| Saint / headline stratum | n | Pair unique | Lite unique | Verdict |
|---|---:|---:|---:|---|
| Francis, writings (Robinson 1906) | 220 | 99.09% (218) | 99.09% (218) | pair **FAIL (overshoot**, band 70–95%); Lite PASS (90–100%) |
| Francis, witness lives (5 strata) | 428 | 100% each | 100% each | unbanded comparison |
| Thérèse, *Story* paragraphs | 528 | 100.00% | 100.00% | PASS / PASS |
| Teresa, all 8 banded strata | 41–426 | 100.00% | 100.00% | PASS / PASS, no collisions |
| Aquinas, *Summa* I articles | 584 | 100.00% | 100.00% | PASS / PASS |
| Aquinas, respondeo only | 580 | 100.00% | 100.00% | PASS / PASS |
| Aquinas, function segments | 4,963 | 98.59% (4,893) | 99.84% (4,955) | unbanded — the informative stratum |
| John of the Cross, 14 strata | 4–416 | 99.16–100% | 99.44–100% | every banded cell PASS |
| Catherine, *Dialogue* chapters | 148 | 100.00% | 100.00% | PASS / PASS |
| Catherine, letters | 60 | 100.00% | 100.00% | PASS / PASS |
| Catherine, *Dialogue* paragraphs | 719 | 99.86% | 100.00% | PASS / PASS |
| Catherine, letters paragraphs | 461 | 85.68% | 85.68% | pair PASS; Lite **FAIL** (band 95–100%) |
| Augustine, *Confessions* chapters / paragraphs | 276 / 478 | 100.00% | 100.00% | PASS / PASS |
| Augustine, *City of God* chapters (+Preface) | 662 | 100.00% | 100.00% | PASS / PASS |
| Julian of Norwich, chapters | 86 | 100.00% | 100.00% | PASS / PASS |
| Francis de Sales, chapters | 119 | 100.00% | 100.00% | PASS / PASS |
| Alphonsus Liguori, marked units | 47 | 100.00% | 100.00% | PASS / PASS |
| Richard Rolle, *Fire of Love* chapters | 42 | 100.00% | 100.00% | PASS / PASS |
| Walter Hilton, Books I / II chapters | 35 / 38 | 100.00% | 100.00% | PASS / PASS |
| Brother Lawrence, conversations + letters | 19 | 100.00% | 100.00% | unbanded (n < 20), record |
| Louis de Montfort, Contents sections | 13 | 100.00% | 100.00% | unbanded (n < 20), record |

Details that matter:

- **Aquinas** is the dose exception that proves the reading rule. Articles
  (584, exactly the expected count for *Summa* I; 119 questions, one
  `QUESTION 116` header line absent in the source with title and articles
  present, reconciled and printed) and respondeo (580; four articles'
  respondeo does not separate under the printed markers) are at ceiling.
  The function segments — objections 99.29%/100.00% (n = 1,967), replies
  99.62%/99.95% (n = 1,843), sed contra 98.43%/99.13% (n = 573), respondeo
  100%/100% — are where collisions actually occur, and Lite separates
  nearly all of them. 2,123,871 letters were counted in articles alone.
- **Catherine's Lite failure is a refrain, printed as a failure.** One
  class of 67 letters-paragraphs is the repeated salutation formula; the
  pin correctly identifies 67 copies of one statement. Excluding that
  class, letters paragraphs are 394/394 unique — but the band was declared
  on the stratum as counted, so the verdict stands: **FAIL**. Identity is
  not confusion; neither is it a pass.
- **Francis's pair failure is an overshoot.** At median L = 321 letters the
  pair pin separates 218 of 220 writings; the only collision is the *Office
  of the Passion* Prime section repeated ×3 across seasons, pin (40, 469).
  The declared 70–95% band assumed a smaller effective dose. The band was
  wrong, the count is right, and both facts are printed. Future declarations
  at this dose should band pair uniqueness at 95–100%.
- **John of the Cross** is the broadest fine-grain pass: Canticle
  paragraphs 415/416 pair (99.76%), Lite 416/416; maxims 355/358 pair
  (99.16%), 356/358 Lite (99.44%), max class 2 — two sayings verbatim,
  identity again. No Lite collision in the chapter/commentary strata.
- **Teresa** has no collision in any of eight banded strata, including
  Castle paragraphs (n = 426, median L = 555) and maxims (n = 67). The
  *Way* counted is the Valladolid redaction (42 chapters); the Escorial
  first redaction (73 chapters) is a named gap, not silently substituted.
- **Length often carries the uniqueness.** Julian: L alone is distinct for
  all 86 chapters. Francis de Sales: L distinct for 117 of 119; T separates
  the one length tie. Brother Lawrence: L distinct for all 19. These are
  printed in each README because a pin that never has to work has not been
  tested by that corpus.

## 5. Honest reading: dose, occupancy, and what a pass means

Uniqueness is a function of dose. A statement of thousands of letters
(chapter medians run from ~1,200 to over 13,000 in the witness lives;
Montfort sections run to 38,859 letters) occupies a pin space so sparsely
that 100% uniqueness is what occupancy predicts for almost any reasonable
fingerprint. Chapter-dose passes therefore witness *coverage and correct
operation* — every statement extracted, pinned, and separated, two routes
agreeing — not discrimination power. The series' evidentiary weight sits
in the fine strata: paragraphs, maxims, function segments, hour sections,
where n is large, L is small, refrains repeat, and collisions can and do
occur. There, the record is: Lite separates nearly everything the pair
pin leaves collided (Aquinas, John, Catherine's *Dialogue*), and the
remaining collisions are verbatim identity (refrains, repeated sayings),
which is the correct behaviour of a fingerprint.

This is also why the companion *Failures Study* (2026-12-13) ships with
the series: it is the calibration record — where the machinery was run
against material chosen to break it, what broke, and what the bands learned.
A series that only published its passes would be advertising; the failures
study is part of the instrument. Its taxonomy, from the 12–13 December
record (saints and the licence-held cuneiform K14 together): two band
misses low, two overshoots, one blocked method (the wedge-element table,
0/196 coverage — no honest derivation, so no count), one gate stop (Kesh
Temple Hymn, n = 10, count refused), one coverage loss (hymn pool primary
37 of 76 marked divisions), refrain-driven identity collisions, a long
tail of weak-evidence ceiling passes, three source traps caught before
counting (the abridged 1907 Catherine, Peers translations, Taylor/Pauline
editing of Thérèse), and declared gaps named rather than substituted.
Two of those kinds — gate stop and source trap — are the discipline
succeeding. Two — overshoot and weak-evidence pass — are calibration
errors in the humans setting bands. The rest are measurements. The
calibration rule that came out of it: bands are set from measured dose —
statement length, value-table richness, refrain load, corpus size — not
borrowed from neighbouring kernels.

## 6. Limits

- Translation strata measure the translators' English as frozen, not the
  saints' Latin, Spanish, Italian, or French. Cross-language comparison
  would need original-language strata, declared separately.
- Editorial grains (chapter, paragraph) are inherited, not authorial.
  Paragraph fine strata mitigate but do not remove this.
- OCR witness strata (Francis lives) carry OCR noise; segmentation dropped
  sub-300-letter fragments as front matter, declared.
- Spot Lean kernels prove selected pins, not whole-corpus uniqueness;
  whole-corpus numbers are Measured (two exact routes), labelled as such.
- Nothing here bears on sanctity, authorship, authenticity, or doctrine.
  Attribution in a folder name is the edition's attribution.

## 7. Ledger

**Made:** 14 saint folders, 112 files, live in steward-counting; failures
study markdown + builder live (its PDF is local, inclusion in the deposit
is David's call). **At gate:** series-vs-per-saint DOI ruling (Talitha's
gate) and David's word to mint; this paper is drafted for that deposit and
nothing is minted yet. **Not made / fenced:** Padre Pio lane; Kolbe and
Stein originals; Faustina (Diary numbering is editorial, English
translation ©1987 — fence ruling is David's, counted nowhere in this
series); Aquinas *Summa* II–III; Teresa Escorial redaction. If the series
mints as one versioned DOI, later saints join as a new version rather than
fragmenting citation across fourteen deposits.

## 8. Reproduction

Repository `github.com/DavidFox998/steward-counting`; each saint folder is
self-contained: read `DECLARATION.md`, re-extract from the frozen source
(SHA-256 in the declaration), recount pins from the TSVs, compare against
README tables; run the folder's Lean kernel with Lean 4.12.0
(`lean <kernel>.lean`) and confirm exit 0 and `#print axioms` none.
Code is Apache-2.0; data and documents CC BY 4.0, as the repository
`LICENSE` states. The underlying public-domain editions remain public
domain; this deposit claims the counting apparatus, declarations, pins,
and reports only.

*Steward witnesses and measures. It does not judge.*
