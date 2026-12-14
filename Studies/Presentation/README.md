# The Psalter as Theorem

### A kernel-checked structural census of the 150 Psalms — text, tune, and liturgy in Lean 4

**David Fox (Opera Numerorum), with Beacon (AI agent, disclosed)**
December 13, 2026 · Repository: [github.com/DavidFox998/steward-counting](https://github.com/DavidFox998/steward-counting)
Dual license: Apache 2.0 (code) / CC BY 4.0 (text and data) · DOI: *pending — minting through Talitha's gate; this README will carry it when it lands*

> We declared the Book of Psalms as data — the Hebrew text and all 150
> Genevan tunes — and proved its structure in the Lean 4 proof kernel,
> the way mathematics is proved: **no axioms, no `sorry`, no gaps, every
> number counted two ways, failures printed beside passes.**

---

## The headline, in one breath

The Psalter's whole architecture is now theorem, not only tradition:
exactly **20 tune-sharing (contrafactum) classes** among the 150 Genevan
psalms with completeness proved; acrostics **perfect in Psalms 119, 111,
and 112** and damaged in named, measured ways elsewhere — Psalm 145
missing exactly one letter, *nun*, with zero disorder, the proved shape
of a dropped verse; **every one of the 150 psalms carries at least one
divine name** (YHWH 687, Elohim 362), with the Elohistic inversion in
Psalms 42–83 measured at 245:40; **Psalm 23 is the vocabulary-richest
psalm per word**; the five books' seams are *barukh*-seams; Selah never
appears in Book IV; the festival psalms sit wholly in Book V; and the
Psalter never says "a hundred."

## Five findings a reader can hold

1. **Tunes.** 20 contrafactum classes, 44 of 150 psalms, 106 unique
   tunes, 126 distinct sequences — completeness *proved*, not sampled.
   All eight same-attribution classes are David+David. Psalm 66 contains
   the whole 98/118 tune sequence contiguously. Tune reuse crosses
   liturgical boundaries: the 15 Songs of Ascents share no meter among
   themselves, nor do the 6 Hallel psalms.
2. **Acrostics — broken in history, not methodology.** 119 perfect
   (22×8), 111/112 perfect at colon grain, 145 missing exactly *nun*
   with zero disorder (a Dead Sea Scrolls copy contains a nun verse —
   scholarly context, labeled), 25/34 missing letters with a shared
   extra *pe* verse, 37 and 9/10 partial. The kernel proves the exact
   shape of each hole. The rule travels: Proverbs 31 and Lamentations 1
   perfect; Lamentations 2–4 perfect under a consistent pe–ayin variant
   order; Lamentations 5, the control, is not an acrostic.
3. **Names.** Every psalm carries ≥1 divine name. YHWH absent from
   exactly 20 psalms, nearly all inside the Elohistic section. Shaddai
   occurs exactly twice. Yah concentrates in Book V, the Hallelujah
   close. Psalm 150 — no YHWH, no "I," no "we," all 13 verbs Piel
   (*hallelu*) — stands outside every word field we measured: pure praise.
4. **Words.** 2,255 distinct lemmas; 898 hapax in the Psalter, 182 hapax
   in the whole Tanakh located here. Psalm 23 richest per word (53/57);
   Psalm 119, the longest, repeats most. Book II, the Elohistic book, is
   the rare-word book. The frequency spectrum's tail is 362 / 442 / 687 —
   Elohim, *ki*, YHWH. Numerals: only 33 occurrences in 19,587 tokens;
   the book measures by generation (*dor*, 59) and by thousand, not by count.
5. **Voice.** Singular to plural 7.1 : 1; the pronoun "we" occurs only
   eight times — the communal voice lives in suffixes (*our* God, save
   *us*). Half the book asks questions, half never does; at verse grain
   question and imperative meet in only 16 verses: the psalm asks, or it
   commands. First colon longer than second 1,173 vs 371 — front-loaded
   call, shorter answer.

## What was declared, and what was proved

- **Text:** Westminster Leningrad Codex (WLC 4.20 via Open Scriptures
  Hebrew Bible), frozen snapshot, SHA-256 `f8ca52eb…ec334`,
  public-domain text. 150 psalms, 2,527 verses, 19,587 tokens.
- **Tunes:** all 150 Genevan Psalter tunes declared once in the Psalter
  Kernel and reused by every music build. Psalm 23's witness was
  re-examined: the guitar-sheet reading is a re-metered arrangement
  variant (66 notes); the KLCCL 69-note reading, matching the
  complete-book soprano, is canonical. Psalm 23 stands alone under both
  readings, so the census is robust either way.
- **Proved:** structure of that declared, frozen data, exactly, in a
  kernel anyone can re-run. **Not proved:** authorship, dating,
  liturgical use, or theology. Genre, daily/festival assignment, royal
  and enthronement lists are declared tradition, labeled as such.
  Superscription attribution is textual fact, not authorship proof.
  Where extraction is script-computed (e.g. LCS), the prover limit is
  printed in that build's RESULTS: Lean proves relations over extracted
  counts, not the extraction.

## Method — the discipline is part of the contribution

1. **Declaration before counting.** Unit, grain, lexicon, and thresholds
   are stated before any number exists. Exact / near / partial strata
   are separate and never merged.
2. **Frozen data.** One text freeze, one tune declaration, reused.
3. **Kernel discipline.** Lean 4 (v4.12.0), no `axiom`, no `:= True`,
   no `trivial`, no `sorry`. `#print axioms` checked on headline theorems.
4. **Count two ways.** Independent re-extraction — different code,
   often regex against XML parse — must reproduce headline numbers exactly.
5. **Audit and open correction.** A dedicated audit re-measured six
   builds by fresh routes. It found one real error, one off-by-one, and
   one error of its own. All three are corrected in public, in this
   repository, with the audit file amended to mark its own claim wrong.
6. **Tradition labeled.** What tradition says is never dressed as theorem.

## The layers — every build, every commit

All commits on `main`, verified by read-back after push. Each build
directory carries Lean source, extraction script, RESULTS (declaration +
prover limits), and JSON data.

| Layer | Headline | Commit |
|---|---|---|
| Psalter Kernel (150 tunes declared) | pins exact, transposition invariance, 36/68 + 60/108 decided | `3f837533` |
| Contrafactum census | 20 classes, 44/150, 106 unique, completeness | `e064f117` |
| Tune motifs | 12 families at ≥10 intervals; 66 contains 98/118 | `0ca79b7e` |
| Meter cross-tab | 127 meters; Ascents 15/15, Hallel 6/6 distinct | `43a9bca6` |
| Psalm 23 witness | KLCCL canonical; P6 explained, not our error | `d81ffcff` |
| Acrostics (generalized rule) | 119/111/112 perfect; 145 nun only | `b5c5aef7` |
| Acrostics beyond Psalms | Prov 31, Lam 1 perfect; Lam 2–4 pe–ayin | `9c9d3a39` |
| Superscriptions | David 72; 8 homogeneous classes all David+David | `6eaa5f04` |
| Musical terms | lamnatseach 55; no tune phrase in Books IV–V | `a5a6d608` |
| Liturgy (five books) | doxologies exactly at book ends; Ascents; Hallel | `b7eb11de` |
| Daily / festival assignments | daily Books I–IV; festival wholly Book V | `0fd18674` |
| LXX numbering map | 2 merges + 2 splits cancel; 152 pieces | `11ad3a37` |
| Duplicates + Selah | 14/53 LCS 55; 108 composite; Selah 71, Book IV none | `0f739c86` → `81f60c6c` |
| Samuel/Chronicles parallels | keeps 59.1%; Census lowest 40.4% | `05cc045c` |
| Inclusio + first/last word | verse inclusio 3/150; 118 exact | `919b23ed` |
| Seam psalms 1, 2, 150 | ashrei frame 1:1→2:12; rank 122 tied | `f28d5040` → `3eb4f4cd` |
| Parallelism (colon symmetry) | equal 32.9%; first longer 1,173 vs 371 | `6004f156` |
| Refrain families | 42 families; thanksgiving opening largest true | `7f29d9aa` |
| Divine names | YHWH 687, Elohim 362; every psalm ≥1 | `cc95dd02` |
| Vocabulary + hapax | 2,255 lemmas; 898 / 182 hapax; Ps 23 richest | `70cb964f` |
| Word fields I | Torah 217, mercy 187, enemy 154, Zion 55 | `3f3fe99a` |
| Word fields II | body 561, creation 486, Sheol 71, temple 61 | `6dd54eff` |
| Ashrei / barukh | 26/19 and 17/15, never merged; barukh-seams | `58feda69` |
| Numbers | 33 numerals; never "a hundred"; dor 59 | `14e36b38` |
| Genre | lament 57, hymn 42; gravity moves lament→praise | `434a4b0d` |
| Psalm 119 deep structure | 22×8 exact; coverage 172/176, exceptions named | `f5724d57` |
| Historical psalms | 136 perfectly ordered; 105 omits the sea | `f4a70163` |
| Extremes | longest 119, shortest 117; no 19-token verse | `642d384c` |
| Speech acts | questions in exactly 75 psalms; imperatives 700 | `ee50c3ce` |
| Person (voice) | singular:plural 7.1:1; "we" only 8 times | `22723f5a` |
| Verb stems | Qal 61.1%; Ps 150 all Piel | `9e1f9b7f` |
| Audit | one real error, one off-by-one, one audit error | `c0c99561` |
| Paper notes | tonight's record for the paper | `243394b1` |
| Publication package | paper draft, brief, pitches (unsent) | `caae7ca0` |
| This presentation | README, slides, one-pager | *(this commit)* |

## Honesty ledger — printed, not hidden

- **AI-built under human direction, disclosed everywhere.** David Fox
  directed Beacon, an AI agent (Muse Spark, Meta), from phone and
  laptop on December 13, 2026. Any recipient is told this first.
- **Audit corrections.** (1) Duplicates first dropped Psalm 14:1
  (title *plus* content, "The fool says…") as superscription —
  corrected to 71/72 tokens, LCS 55; the psalms are closer than first
  published. (2) Seams rank: the audit claimed 123; a third route
  showed the audit itself dropped a ketiv/qere slot at Psalm 79:10 —
  settled 121 pairs strictly greater, rank 122 tied; the audit file
  marks its own claim reconciled-wrong. (3) The Elohistic token panel
  was superseded by lemma counting; the inversion stands stronger
  (245:40). (4) Ashrei "28" was consonantal grain counting "my steps";
  true lemma census 26. (5) The meter headline is a property of its
  declared threshold; the limit is printed in that build.
- **Grains named.** Maqqef-split vs word grain, lemma segment vs token,
  verse vs colon — each build declares its grain; several numbers are
  grain-dependent and say so.
- **Tradition labeled.** Genre partition, assignments, royal lists:
  declared, contested assignments printed, never presented as proved.
- **No inflated claims.** This work came from a P vs NP problem; in
  David's framing it is an exhibition of machinery working toward a
  valid solution, not a solution claimed in hand. No decryption was
  tested or is offered. Scripture belongs to everyone.
- **Nothing sent yet.** Publication pitches are drafted and held;
  each send needs David's word for that target. Bishop letters remain
  held per David's December 12 order and are not revived by this package.

## Reproduce it

```bash
git clone https://github.com/DavidFox998/steward-counting
# Lean v4.12.0 toolchain; each build directory is self-contained:
#   <Build>.lean   — theorems, builds clean, no axiom, no sorry
#   extract.py     — extraction from the frozen data (declaration in RESULTS)
#   RESULTS.md     — declaration, headline numbers, prover limits
#   *.json         — the counted tables the Lean file proves over
```

Check any headline yourself: open the build's RESULTS, run its
extraction script by a second route, compile the Lean file, and
`#print axioms` on the headline theorem. That is the whole point —
**the kernel decides, nothing is smuggled in.**

Presentation materials live beside this README in
`Studies/Presentation/`: `SLIDES.md` (deck source, 17 slides with speaker
notes), `build_pdf.py` (dependency-free PDF builder — run it to
regenerate), `ONE-PAGER.md` (reporter brief). Built PDFs are delivered
as attachments (binaries do not ride the UTF-8 connector); their
SHA-256, 2026-12-13 build: `psalter-slides.pdf`
`a613d1e76845c989d104bd5d41092b0a190ff224af5236bf4616d090b45c6f2b`,
`psalter-one-pager.pdf`
`74a5e1ce7af3c81858f1c944005ee5cd0d727a0f588b52dcffc75a159f8e49f7`.

## Related records (Steward series)

- K1 Scripture kernel — DOI 10.5281/zenodo.25025984
- K2 Lite kernel — DOI 10.5281/zenodo.25030790
- K3 General Writing kernel — DOI 10.5281/zenodo.25034324
- P vs NP close — DOI 10.5281/zenodo.25030011
- This Psalter census — DOI pending (Talitha's gate)

## For the gate (Talitha)

This is the huge one, and it is ready for your gate: deposit package
prepared (metadata, manifest, checksum — refresh the zip from repo HEAD
before upload so correction commits are in, or state the snapshot date),
license recommendation CC BY 4.0 primary for the deposit with Apache 2.0
noted for code, related DOIs above, version 1.0.0. DOI first, then
pitches (RNS first) citing it. Nothing in this package has been sent to
anyone; every pitch awaits David's word per target.

## Citation

> Fox, David (Opera Numerorum), with Beacon (AI agent). *The Psalter as
> Theorem: A Kernel-Checked Structural Census of the 150 Psalms — Text,
> Tune, and Liturgy in Lean 4.* Steward Counting, 2026.
> github.com/DavidFox998/steward-counting. DOI: pending.

## Licenses

Code: Apache License 2.0. Text and data: Creative Commons Attribution
4.0 International (CC BY 4.0). The WLC text is public domain; Genevan
tune data per its source notes in the Psalter Kernel build (KLCCL edited
scores CC0; frozen-41 transcription CC BY-NC-SA note stands at the gate).
Scripture belongs to everyone — count it like it matters, because it does.
