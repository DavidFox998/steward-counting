# Leningrad Codex — Lean 4 formalization of the census

**Christmas project #2 · build issued by David Fox 2026-12-19 · builder: Claude · gate: Talitha**
**Status:** draft for Talitha's gate. Built and gated locally, then uploaded to Google Drive only. Nothing landed, pushed, minted or sent anywhere else.

The codex's own counts are stated as Lean 4 theorems over one pinned text and re-checked by the kernel, verse by verse. The virtues pinned are the codex's own Masoretic discipline: tallies, ketiv counted as written, qere kept as a parallel layer and never substituted, and midpoints. No house virtue map and no house virtue rows are imported. The instrument adds nothing to the text.

---

## 1. Provenance of this build (read first)

- **Spec rebuilt, not copied.** The census package of 2026-12-19 (`STUDY-NOTE.md`, `per-book.csv`, `verses-wayB.csv`, `wayB.json`, `census_wayB.py`, `verify_twoways.py`) was not available in this build's workspace. The spec was therefore regenerated from the pin by scripts written for this build, and is labelled a rebuild throughout.
- **Same text as the census.** Before any Lean was written, the rebuilt spec was checked verse by verse against the house corpus `morningstar-project/scripture/tanakh/*.tsv` (the census's Way A, at commit `627fd7163b6d95cb3a554232e988b824c99bceff`). All 23,213 verses matched on chapter:verse, letter count, word count and the full consonant string, letter for letter, with **0 mismatches** (`house-check.out`).
- **For the gate.** These files will not hash-match the banked `wayB.json` / `verses-wayB.csv`, because the scripts, the CSV layout and the book order all differ. Compare the numbers verse by verse, not the file hashes.

## 2. The pin

| | |
|---|---|
| Source | openscriptures/morphhb (Westminster Leningrad Codex encoding), commit `db6c5c9b46b8f39346f10915ddb1a70dcd429901` (2026-11-14) |
| Pinned file | `pin/WLC-morphhb-db6c5c9b.tsv`, 23,213 lines, SHA-256 `fcae24c0e1209e43fef97171e50e48b7c95f5c223021722483a361bb453b4e89` |
| Line format | `osisRef ⟶ ketiv layer ⟶ qere layer` (TAB-separated). Each layer holds the verse's `<w>` words in document order, joined by one space, exactly as encoded (points, accents, morphhb's `/` divider, suspended letters). |
| Excluded from both layers | Maqqef, sof pasuq, paseq, petuḥa/setuma marks, and editorial notes. No rule counts them. |
| Extractor | `scripts/make_pin.py` |

**Book order is the codex's own.** The Writings open with Chronicles: … Malachi, 1–2 Chronicles, Psalms, Job, Proverbs, Ruth, Song of Songs, Ecclesiastes, Lamentations, Esther, Daniel, Ezra, Nehemiah. Two witnesses support this:

1. *The Leningrad Codex: A Facsimile Edition* (Eerdmans/Brill, 1998), table of contents: Writings begin with 1 Chronicles at p. 659 and end with Nehemiah at p. 912, followed by the Masorah for the Writings at p. 930 (Open Library record OL16105687W).
2. archive.org, *Leningrad Codex Color Images*: the image run goes … Zechariah, Malachi, masorah, 1 Chronicles, 2 Chronicles, Psalms, Job, Proverbs, Ruth, Song of Songs, Ecclesiastes, Lamentations, Esther, Daniel, Ezra, Nehemiah, masorah and colophons.

BHS keeps Chronicles last (Kahle's choice). That order is the printed edition's, not the codex's. The house order is ours. Neither is used here.

**Book division.** The 39 per-book theorems follow the encoding's split, which is the common currency, the flagship's included. The codex's own units (Samuel, Kings, the Twelve, Chronicles, Ezra–Nehemiah, each one book in the manuscript) are added as rows **proved as sums** over the same pinned verses, never recounted (§6).

## 3. The counting rules (declared in `Leningrad/Count.lean` before any count)

- **Letter.** A codepoint U+05D0–U+05EA (22 letters and 5 finals). Points, accents, `/` and marks are not letters.
- **Word.** One maximal run of non-space characters in a layer, which equals one morphhb `<w>`.
- **Ketiv** is counted as written. **Qere** is a parallel layer with its own totals and is never substituted.
- **Codepoint checksum.** Per verse and per layer, Σ (1-based position × codepoint) over the layer string. *This is a mechanical fingerprint of the encoding, not a letter value.* It carries no meaning. It exists only so that a one-for-one change of any character, which leaves every count unchanged, still fails the kernel.

## 4. The spec: two ways, plus the pin

| Way | Method | Script |
|---|---|---|
| A | Raw-text regex walk over `wlc/*.xml`, no XML parser | `scripts/census_wayA.py` → `spec/verses-wayA.csv` |
| B | ElementTree parse of `wlc/*.xml` | `scripts/census_wayB.py` → `spec/verses-wayB.csv`, `spec/per-book.csv`, `spec/wayB.json` |
| Pin | Re-derived from `pin/WLC-morphhb-db6c5c9b.tsv` | `scripts/verify_twoways.py` |

All three agree on every verse on letters, words, qere letters, qere words and both checksums, with **0 disagreements across 23,213 verses** (`twoways.out`). The house check in §1 adds a fourth, independent agreement on the consonant strings.

`verses-wayB.csv` is the specification the kernel must reproduce. The Lean data take their *text* only from the pin and their *numbers* only from the spec, and each theorem ties the two together.

## 5. What was formalized

| Module | Content |
|---|---|
| `Leningrad/Count.lean` | Rules (§3); `total`, with `total_append` proving that totals over concatenated verse lists are sums of totals |
| `Leningrad/Books/<Book>.lean` + `<Book>/Pnn.lean` | 39 books. For each chapter, `rowsN : textN.map Verse.row = specN` (`decide +kernel`). For each book, `rows_eq_spec` (every verse equals the Python spec, verse by verse) and `total_eq` (book totals). |
| `Leningrad/Codex.lean` | `codex_total`, `torah_total`, the codex units, `qere_layer`, and the damage register line |
| `Leningrad/Witness/MAM/…` | Second witness for the Torah (§8) |
| `Leningrad/Torah.lean` | The two witnesses and the kernel-located difference (§8) |
| `Leningrad/Masorah.lean` | The Masorah check layer: 15 named claims, each graded (§9) |

Psalms was built first, as ordered. Books are split into part-modules of at most ~100 KB of pinned text each, because kernel memory in one Lean process grows with the text checked. With that split the whole project builds on an 8 GB machine.

## 6. Results — per book (kernel-checked, codex order)

| # | Book | Letters | Words | Verses | Qere letters | Qere words |
|---|---|---:|---:|---:|---:|---:|
| 1 | Gen | 78,069 | 20,612 | 1,533 | 74 | 17 |
| 2 | Exod | 63,531 | 16,713 | 1,213 | 64 | 13 |
| 3 | Lev | 44,795 | 11,950 | 859 | 17 | 5 |
| 4 | Num | 63,545 | 16,413 | 1,289 | 43 | 9 |
| 5 | Deut | 54,910 | 14,294 | 959 | 124 | 26 |
| 6 | Josh | 39,807 | 10,051 | 658 | 148 | 32 |
| 7 | Judg | 38,944 | 9,885 | 618 | 95 | 20 |
| 8 | 1Sam | 51,354 | 13,264 | 811 | 353 | 71 |
| 9 | 2Sam | 42,178 | 11,039 | 695 | 414 | 91 |
| 10 | 1Kgs | 50,623 | 13,140 | 817 | 216 | 46 |
| 11 | 2Kgs | 47,837 | 12,281 | 719 | 325 | 73 |
| 12 | Isa | 66,888 | 16,932 | 1,291 | 232 | 56 |
| 13 | Jer | 84,912 | 21,836 | 1,364 | 655 | 140 |
| 14 | Ezek | 74,499 | 18,730 | 1,273 | 682 | 136 |
| 15 | Hos | 9,385 | 2,381 | 197 | 21 | 5 |
| 16 | Joel | 3,872 | 957 | 73 | 4 | 1 |
| 17 | Amos | 8,033 | 2,042 | 146 | 17 | 3 |
| 18 | Obad | 1,119 | 291 | 21 | 5 | 1 |
| 19 | Jonah | 2,700 | 688 | 48 | 0 | 0 |
| 20 | Mic | 5,570 | 1,396 | 105 | 16 | 4 |
| 21 | Nah | 2,252 | 558 | 47 | 20 | 4 |
| 22 | Hab | 2,598 | 671 | 56 | 5 | 1 |
| 23 | Zeph | 2,996 | 767 | 53 | 9 | 2 |
| 24 | Hag | 2,336 | 600 | 38 | 6 | 1 |
| 25 | Zech | 12,432 | 3,128 | 211 | 32 | 6 |
| 26 | Mal | 3,450 | 876 | 55 | 0 | 0 |
| 27 | 1Chr | 44,558 | 10,747 | 943 | 211 | 43 |
| 28 | 2Chr | 54,920 | 13,316 | 822 | 206 | 38 |
| 29 | Ps | 78,833 | 19,587 | 2,527 | 323 | 70 |
| 30 | Job | 31,862 | 8,343 | 1,070 | 262 | 56 |
| 31 | Prov | 26,507 | 6,915 | 915 | 312 | 69 |
| 32 | Ruth | 4,947 | 1,294 | 85 | 55 | 12 |
| 33 | Song | 5,151 | 1,251 | 117 | 17 | 4 |
| 34 | Eccl | 10,969 | 2,987 | 222 | 49 | 12 |
| 35 | Lam | 5,980 | 1,542 | 154 | 104 | 22 |
| 36 | Esth | 12,112 | 3,045 | 167 | 77 | 12 |
| 37 | Dan | 24,291 | 5,919 | 357 | 528 | 116 |
| 38 | Ezra | 15,764 | 3,754 | 280 | 188 | 37 |
| 39 | Neh | 22,513 | 5,312 | 405 | 120 | 24 |
| | **Codex** | **1,197,042** | **305,507** | **23,213** | **6,029** | **1,278** |

Each row is `Leningrad.<Book>.total_eq`, which rests on `rows_eq_spec`: the kernel's re-count of every verse equals the spec. The **codex total** is `Codex.codex_total`, proved as the sum of the 39 book theorems over the concatenated pinned verses, and it closes on **1,197,042 letters / 305,507 words / 23,213 verses**.

### The codex's own units, and the Torah (proved sums, no recount)

| Unit | Letters | Words | Verses | Qere letters | Qere words | Lean theorem |
|---|---:|---:|---:|---:|---:|---|
| Torah | 304,850 | 79,982 | 5,853 | 322 | 70 | `Codex.torah_total` |
| Samuel | 93,532 | 24,303 | 1,506 | 767 | 162 | `Codex.samuel_total` |
| Kings | 98,460 | 25,421 | 1,536 | 541 | 119 | `Codex.kings_total` |
| The Twelve | 56,743 | 14,355 | 1,050 | 135 | 28 | `Codex.twelve_total` |
| Chronicles | 99,478 | 24,063 | 1,765 | 417 | 81 | `Codex.chronicles_total` |
| Ezra–Nehemiah | 38,277 | 9,066 | 685 | 308 | 61 | `Codex.ezraNehemiah_total` |

### Qere layer

`Codex.qere_layer`: the qere layer has its own totals, **1,278 words and 6,029 letters**. It is never substituted into the ketiv count.

### Damage register (typed line, `Codex.damageRegister`)

> The encoding (morphhb/WLC at db6c5c9b) carries no damage marks. This is a statement about the encoding only; it does not state or imply that the codex itself is undamaged.

## 7. Psalms, reconciled with the flagship

*The Psalter as Theorem* (DOI 10.5281/zenodo.25201011). The flagship's figures were read from its source package in `DavidFox998/steward-counting` (`Studies/PSALTER-PUBLICATION-PACKAGE-2026-12-13.md`, `Liturgy/Extremes/RESULTS.md`), because the Zenodo record itself could not be fetched from this build.

| Measure | Flagship | This build | Grade |
|---|---:|---:|---|
| Source file | `Ps.xml` frozen at SHA-256 `f8ca52eb…ec334` | `wlc/Ps.xml` at the pin: same SHA-256 | byte-identical text |
| Verses | 2,527 | 2,527 | AGREES |
| Tokens / ketiv words | 19,587 (main-text `<w>`, note words excluded) | 19,587 | AGREES |
| Excluded note-words / qere words | 70 | 70 | AGREES |
| Letters | not reported | 78,833 | stands on its own (two ways + kernel) |

The census's open Psalms row is closed: there are no differences at any measured type.

## 8. The Torah: two named witnesses, and the 45

The two totals belong to **two witnesses**, not to two counting rules over one text. No "traditional scribal rule" was reconstructed over the Leningrad text.

| Witness | Torah letters | Standing |
|---|---:|---|
| **Leningrad Codex**: the pinned text (morphhb WLC at db6c5c9b) | **304,850** | kernel-checked (`Codex.torah_total`, `Torah.leningrad_letters`) |
| **MAM**: *Miqra according to the Masorah*, the Aleppo-tradition text by Breuer's method, shipped in the same pinned commit as `MAPM/MAPM.xml` and frozen as `pin/MAM-Torah-morphhb-db6c5c9b.tsv` (5,853 lines, SHA-256 `740aedbb50651eaa8384dce93177a4244bb359f3e51f6a66dd51cd7f316d3e65`) | **304,801** | kernel-checked (`Torah.mam_letters`); two ways agree on all 5,853 verses (`scripts/make_pin_mam.py`, regex; `scripts/mam_wayB.py`, XML parser) |
| **Koren / textus receptus** (Torah scrolls) | **304,805** | **cited only, not formalized.** Its text is not pinned here. The figure is cited from the Koren-edition page at codigos.elevalma.com, as checked by Talitha on 2026-12-19, and from Chabad.org, "What Is the Midpoint of the Torah?", which says a Torah scroll contains 304,805 letters. |

**MAM's text-as-written.** Each verse's character data between its milestones, with editorial `<note>`s and the read-not-written qere segments removed. Ketiv readings, ketiv-velo-qere, big/small/suspended letters, paseq and maqaf are kept. The same letter rule (`nLetters`) applies to both witnesses.

**The finding (kernel-checked, `Leningrad/Torah.lean`).**

- `refsGen … refsDeut`: the two witnesses share versification verse for verse across all five books.
- `locateGen … locateDeut`: the kernel locates every verse whose letter count differs between Leningrad and MAM.
- `located_summary`: **111 verses differ. Leningrad exceeds MAM by 49 letters net (113 gross).**
- `two_witnesses`: Leningrad 304,850 = MAM 304,801 + 49.

So the result is **49 letters of measured difference between two pinned witnesses, located verse by verse** (`spec/torah-located-leningrad-vs-mam.csv`). The 45-letter difference between Leningrad and Koren is stated by citation only. Koren's text is not pinned here, so its positions are not located and no bridge is built to 304,805.

The 111 verses, with Leningrad−MAM deltas: Gen.13.8 (+1), Gen.14.22 (+1), Gen.19.16 (-1), Gen.25.3 (+1), Gen.27.31 (+1), Gen.35.5 (-1), Gen.41.35 (-1), Gen.45.15 (+1), Gen.46.9 (+1), Gen.46.12 (+1), Gen.46.13 (+1), Gen.49.13 (+1), Exod.4.3 (+1), Exod.6.14 (+1), Exod.8.15 (+1), Exod.10.25 (+1), Exod.12.4 (-1), Exod.14.13 (+1), Exod.14.14 (+1), Exod.14.22 (-1), Exod.19.11 (+1), Exod.19.19 (+1), Exod.23.22 (-1), Exod.25.22 (-1), Exod.26.24 (+1), Exod.28.28 (-1), Exod.29.22 (-1), Exod.32.34 (+1), Exod.34.24 (+1), Exod.36.13 (-1), Exod.37.3 (+1), Exod.38.10 (-1), Exod.39.13 (+1), Exod.39.35 (-1), Lev.10.1 (-1), Lev.10.13 (-1), Lev.11.4 (+1), Lev.14.10 (+1), Lev.16.8 (+1), Lev.18.29 (+1), Lev.19.4 (+1), Lev.20.6 (+1), Lev.23.20 (+1), Lev.23.38 (+1), Lev.26.45 (-1), Num.1.17 (+1), Num.3.2 (+1), Num.3.42 (-1), Num.3.43 (+1), Num.7.7 (-1), Num.7.23 (+1), Num.9.3 (+1), Num.9.7 (-1), Num.9.17 (-1), Num.10.9 (+1), Num.10.16 (+1), Num.11.26 (+1), Num.13.26 (+1), Num.13.29 (-1), Num.13.32 (+1), Num.15.39 (-1), Num.19.7 (+1), Num.20.17 (+1), Num.21.13 (+1), Num.21.30 (+1), Num.22.5 (+1), Num.22.38 (+1), Num.23.29 (+1), Num.26.24 (+1), Num.32.22 (+1), Num.33.35 (+1), Num.33.36 (+1), Num.33.52 (-1), Num.34.11 (+1), Num.35.19 (+1), Deut.1.15 (-1), Deut.2.23 (+1), Deut.3.5 (+1), Deut.3.25 (+1), Deut.4.3 (-1), Deut.4.42 (+2), Deut.6.21 (+1), Deut.7.16 (-1), Deut.8.2 (-1), Deut.8.3 (-1), Deut.8.12 (+1), Deut.9.15 (-1), Deut.10.11 (-1), Deut.12.20 (+1), Deut.18.22 (+1), Deut.20.1 (+1), Deut.21.15 (+1), Deut.22.14 (+1), Deut.24.13 (-1), Deut.25.7 (+1), Deut.28.18 (+1), Deut.28.49 (+1), Deut.28.52 (+1), Deut.28.58 (+1), Deut.28.59 (+1), Deut.30.9 (+1), Deut.30.18 (-1), Deut.30.19 (+1), Deut.32.7 (+2), Deut.32.24 (+1), Deut.32.27 (+1), Deut.32.34 (-1), Deut.33.12 (+1), Deut.33.19 (+1), Deut.33.25 (+1), Deut.34.11 (+1)

## 9. The Masorah check layer (`Leningrad/Masorah.lean`)

These are the tradition's own tallies and midpoint marks, entered as named historical claims. Each is graded by the kernel against the pinned text as **AGREES**, **DIFFERS BY n**, or **NOT DECIDABLE FROM THIS ENCODING**. None is upgraded and none is dropped. A grade is a fact about *this encoding* (its versification and its `<w>` word division). It is not a verdict on the claim's own text tradition.

Positions are 1-based. For an even count with two middle positions, `DIFFERS BY n` is the distance to the nearer one. For a claimed word pair, it is the distance between the pair's start and the middle pair's start.

| # | Claim | Source | Measured on the pinned text | Grade | Theorem |
|---|---|---|---|---|---|
| 1 | Torah has 5,845 verses | Masoretic sources (L. Blau, JQR 1897; *Jewish Encyclopedia*, "Verse Division", Toy & Margolis) | 5,853 | DIFFERS BY 8 | `c01_torah_verses_masorah` |
| 2 | Torah has 5,888 verses | Talmud, Kiddushin 30a (baraita) | 5,853 | DIFFERS BY 35 | `c02_torah_verses_kiddushin` |
| 3 | Prophets have 9,294 verses | Blau, via *Jewish Encyclopedia* | 9,296 | DIFFERS BY 2 | `c03_prophets_verses` |
| 4 | Writings have 8,064 verses | Blau, via *Jewish Encyclopedia* | 8,064 | **AGREES** | `c04_writings_verses` |
| 5 | Whole Bible has 23,203 verses | Blau, via *Jewish Encyclopedia* | 23,213 | DIFFERS BY 10 | `c05_codex_verses` |
| 6 | Psalms has eight verses more than the Torah (literal reading: 5,896) | Kiddushin 30a | 2,527 | DIFFERS BY 3,369 | `c06_psalms_verses_kiddushin` |
| 7 | Chronicles has eight verses fewer than the Torah (literal reading: 5,880) | Kiddushin 30a | 1,765 | DIFFERS BY 4,115 | `c07_chronicles_verses_kiddushin` |
| 8 | Middle verse of the Torah is Lev 8:8 | Masorah (as reported in the review of R. I. Zilber, *Moriah* 153–154, 1998) | Lev 8:9 (verse 2,927 of 5,853) | DIFFERS BY 1 | `c08_torah_mid_verse_masorah` |
| 9 | Middle verse of the Torah is Lev 13:33 | Kiddushin 30a | Lev 8:9 | DIFFERS BY 159 | `c09_torah_mid_verse_kiddushin` |
| 10 | Middle verse of the Torah is Lev 8:23 | Soferim 9:3 (via *Jewish Encyclopedia*) | Lev 8:9 | DIFFERS BY 14 | `c10_torah_mid_verse_soferim` |
| 11 | The vav of גחון (Lev 11:42) is the middle letter of the Torah | Kiddushin 30a | that vav is letter 157,239 (`gachon_vav`); the middles are 152,425–152,426 of 304,850 | DIFFERS BY 4,813 | `c11_torah_mid_letter` |
| 12 | דרש דרש (Lev 10:16) are the middle words of the Torah | Kiddushin 30a | words 40,921–40,922 (`darosh_darash`); the middle pair is 39,991–39,992 of 79,982 | DIFFERS BY 930 | `c12_torah_mid_words` |
| 13 | Middle verse of Psalms is Ps 78:36 | Masorah (same review) | Ps 78:36 (verse 1,264 of 2,527) | **AGREES** | `c13_psalms_mid_verse_masorah` |
| 14 | Middle verse of Psalms is Ps 78:38 | Kiddushin 30a | Ps 78:36 | DIFFERS BY 2 | `c14_psalms_mid_verse_kiddushin` |
| 15 | The ayin of מיער (Ps 80:14) is the middle letter of Psalms | Kiddushin 30a | that ayin is letter 43,237 (`miyaar_ayin`); the middle is 39,417 of 78,833 | DIFFERS BY 3,820 | `c15_psalms_mid_letter` |

Claims 6 and 7 rest on the literal reading of the baraita's "eight more / eight fewer" against its own 5,888. They are entered in that reading as attributed, not reinterpreted. No claim in this set came out NOT DECIDABLE FROM THIS ENCODING. Claims about the codex's own marginal Masorah marks, as opposed to positions in the text, would grade NOT DECIDABLE, because the encoding does not carry the margins. None was entered, because no such claim was named from a source.

## 10. The anchor's source

The registry's statement that 1,197,042 "matches an independent published census" (`morningstar-project/scripture/REGISTRY.md`) **cannot be named from the record.** The registry names no census, and none was found. Pages that carry the exact total count the same Open Scriptures encoding themselves (Talitha's check, 2026-12-19), so they are not independent witnesses and are not cited as confirmation. **The total stands on the two-way counts and the kernel over the pinned text, on their own.**

## 11. Gates (Axiom-Zero)

| Gate | Result |
|---|---|
| `lake build` | exit 0, 153 jobs (Lean 4.19.0, no dependencies) |
| `sorry` / `admit` / `native_decide` census | **0** occurrences in any `.lean` file; 0 declared axioms |
| `#print axioms` on every cited theorem (`Audit.lean` → `audit.out`) | 137 theorems: 121 depend on `[propext]` only, 16 depend on no axioms. **All within the trio** (`propext`, `Classical.choice`, `Quot.sound`). |
| Proof method | `decide +kernel` (the kernel evaluates the decision procedure) plus `rw`/`simp only` over proved lemmas. The native-code evaluator is never used. |
| One-letter sensitivity test (`scripts/sensitivity_test.sh` → `sensitivity.out`; scratch copy, spec unchanged, only the scratch pin's text edited) | **A.** Delete a ketiv letter (Ps 23:1): `rows23` **fails**, exit 1. **B.** Substitute a ketiv letter, mem→nun (Ps 23:1), which leaves every count unchanged: the checksum makes `rows23` **fail**, exit 1. **C.** Delete a qere letter (Gen 8:17): `rows8` **fails**, exit 1. **D.** Substitute one letter in the second witness (MAM Lev 11:42): MAM `rows11` **fails**, exit 1. **The formalization is not vacuous.** |

History of gate B: before the checksum column was added, case B passed. Counts cannot see *which* letter stands in a place. The checksum (§3) was added on David's ruling of 2026-12-20 to close that gap inside the kernel.

## 12. Limits, stated

- **Encoding, not codex.** Every number is a fact about the pinned encoding: its versification, its `<w>` word division (prefixes joined by `/` stay inside one word), and its ketiv/qere marking. The codex's own margins and any damage are not in the encoding.
- **The checksum** is a fingerprint, not a value. Nothing is read from it.
- **The spec is a rebuild** (§1). Equivalence with the banked census is established verse by verse against the house corpus, not by file hash.

## 13. Reproduce

1. Fetch openscriptures/morphhb at `db6c5c9b46b8f39346f10915ddb1a70dcd429901`.
2. `python3 -I scripts/make_pin.py <morphhb> pin/WLC-morphhb-db6c5c9b.tsv` and `python3 -I scripts/make_pin_mam.py <morphhb> pin/MAM-Torah-morphhb-db6c5c9b.tsv`. Both hashes must match §2 and §8.
3. `python3 -I scripts/census_wayB.py <morphhb> spec`, then `python3 -I scripts/census_wayA.py <morphhb> spec/verses-wayA.csv`, then `python3 -I scripts/verify_twoways.py spec/verses-wayA.csv spec/verses-wayB.csv pin/WLC-morphhb-db6c5c9b.tsv`. Expect 0 disagreements.
4. `python3 -I scripts/mam_wayB.py <morphhb> spec/mam-torah-wayB.csv`.
5. Optional: `python3 -I scripts/check_vs_house.py <morningstar>/scripture/tanakh spec/verses-wayB.csv pin/WLC-morphhb-db6c5c9b.tsv`. Expect 0 mismatches.
6. `python3 -I scripts/gen_lean.py .` and `python3 -I scripts/gen_lean_mam.py .` The generated `.lean` files must match the shipped ones byte for byte; see `SHA256SUMS`.
7. `lake build` (toolchain `leanprover/lean4:v4.19.0`; about 25 min on 2 cores, ≤ 3 GB per Lean process), then `lake env lean Audit.lean`, then `scripts/sensitivity_test.sh . <scratch_dir>`.

## Sources

- openscriptures/morphhb, commit db6c5c9b46b8f39346f10915ddb1a70dcd429901 (WLC encoding; `MAPM/MAPM.xml`, Miqra according to the Masorah).
- *The Leningrad Codex: A Facsimile Edition*, Eerdmans/Brill 1998, table of contents (Open Library OL16105687W); archive.org, *Leningrad_Codex_Color_Images*.
- C. H. Toy & M. L. Margolis, "Verse Division", *Jewish Encyclopedia* (1906), citing L. Blau, "Massoretic Studies", JQR 1897, and C. D. Ginsburg, *Introduction to the Massoretico-Critical Edition* (1897).
- Babylonian Talmud, Kiddushin 30a; Tractate Soferim 9:3.
- Review of R. Isaac Zilber, "On the matter of the number of verses, words and letters in the Torah", *Moriah* 153–154 (1998), at users.cecs.anu.edu.au/~bdm/dilugim/StatSci/anon_middle.pdf.
- Chabad.org, "What Is the Midpoint of the Torah?"; codigos.elevalma.com, Koren-edition page (via Talitha, 2026-12-19).
- *The Psalter as Theorem*, DOI 10.5281/zenodo.25201011; source package in DavidFox998/steward-counting.
- DavidFox998/morningstar-project at 627fd7163b6d95cb3a554232e988b824c99bceff (`scripture/tanakh/*.tsv`, `scripture/REGISTRY.md`).
