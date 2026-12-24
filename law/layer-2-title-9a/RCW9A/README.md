# Law Steward, Layer 2: RCW Title 9A (Washington Criminal Code)

*Built for the Thurston County Public Defense desk. Not delivered, not published, nothing minted. Gated by Talitha
before anything else happens.*

## The instrument

Title 9A at its pin is held in Lean 4 as data, one module per chapter. Each section is a unit with its RCW number, its
caption, and four token lists:
- its caption words;
- its body;
- its history line;
- its notes.

The Lean kernel proves the census against that data: every section's four counts, every chapter's totals, and the
title's totals. A quotation is checked by position: a span of a section either returns exactly the words held there,
or the citation is refused. The package records what the pinned title prints, where, and how much. It claims nothing
about meaning.

## The pin

- The Code Reviser's combined-title PDF for Title 9A, as published, in `source/`: `rcw-title-9a.pdf`, 3,695,582 bytes,
  265 pages, SHA-256 `1fff8b12ab6c4335d8ec613671b2c55d7dd2a865ad35c04355b0805590a855c8`.
- It is included so the gate can verify it byte for byte. Nothing is extracted from it here.
- **The pin is a bundle of chapter printings certified at three dates:**
  - 7/12/2024: 20 chapters;
  - 8/15/2025: 4 chapters (9A.36, 9A.40, 9A.44, 9A.72);
  - 7/15/2026: 8 chapters (9A.04, 9A.16, 9A.48, 9A.56, 9A.60, 9A.82, 9A.83, 9A.88).
- Each chapter carries its own date in the data (`certifiedOn`, proved per chapter), and the three counts are proved
  (`certified_7_12_2024` and its two siblings). No chapter is updated past its date. A chapter re-certified later is a
  new pin and a delta census; for a case, the pin is chosen by the offense date.

## The census of record (Talitha, 2026-12-22), in `census/`

| File | SHA-256 |
|---|---|
| `census.json` | `280e570acd959a88f217a766332948ebeaf2e2782782e18cefad107c2fa9ee2f` |
| `CENSUS.md` | `574de80b994fc28d17a33da8aa46617c9226e0cefb1393ea7e2cae0f9a16640c` |
| `RULES.md` | `9c570c4f02fc2a0fde550285c4fdfff574c21d5da7abec28e95123cbb19681f9` |
| `parse_9a.py` | `ab03286d3b97c4ea311bf7bfd9442f8ac236400a353aa5aa686bfb218d722b4c` |
| `verify_9a.py` | `cb7c74fcc6fc98086aeddcd1234d8852c6f52d7197fc3f9a412892354613313e` |
| `extract-default.txt` | `9073a02b5f6c85d8e4759b6913bb16dc46193af1a95620795f9a300e6f17ef7d` |
| `extract-layout.txt` | `7826c4021d49249fae9d9201d2f042bf2d3a9798ab27b04b5086e334ff1f12f2` |

The generator checks all eight hashes, the pin included, and stops on any mismatch.

## Totals (proved, in `RCW9A/Census.lean`)

| | |
|---|---:|
| Body (`total_body`) | **91,209** |
| Title words (`total_title`) | **2,092** |
| History (`total_hist`) | **6,460** |
| Notes (`total_note`) | **12,093** |
| Sections (`total_sections`) | **402** |
| Chapters (`total_chapters`) | **32** |
| Chapter apparatus, as declared (`total_apparatus`) | **2,992** |
| Superseded printings (`superseded_sections`, `superseded_<kind>`) | **0 sections, 0 words** |

Chapter apparatus is a census figure. The census carries no apparatus tokens, so each chapter's declared count is held
in its record and summed; it is not proved against tokens.

| Chapter | Certified | Sections | Title | Body | Hist | Note | Apparatus |
|---|---|---:|---:|---:|---:|---:|---:|
| 9A.04 Preliminary article | 7/15/2026 | 11 | 48 | 3,362 | 306 | 865 | 62 |
| 9A.08 Principles of liability | 7/12/2024 | 4 | 16 | 1,260 | 53 | 129 | 24 |
| 9A.12 Insanity | 7/12/2024 | 1 | 1 | 96 | 12 | 0 | 4 |
| 9A.16 Defenses | 7/15/2026 | 15 | 87 | 3,298 | 203 | 156 | 104 |
| 9A.20 Classification of crimes | 7/12/2024 | 5 | 37 | 1,179 | 93 | 280 | 54 |
| 9A.28 Anticipatory offenses | 7/12/2024 | 4 | 15 | 662 | 55 | 114 | 22 |
| 9A.32 Homicide | 7/12/2024 | 8 | 31 | 855 | 144 | 293 | 53 |
| 9A.36 Assault—Physical harm | 8/15/2025 | 21 | 95 | 4,599 | 366 | 884 | 119 |
| 9A.40 Kidnapping, unlawful imprisonment, custodial interference, luring, trafficking, and coercion of involuntary servitude | 8/15/2025 | 15 | 96 | 4,663 | 212 | 317 | 124 |
| 9A.42 Criminal mistreatment | 7/12/2024 | 16 | 95 | 2,406 | 205 | 513 | 116 |
| 9A.44 Sex offenses | 8/15/2025 | 46 | 337 | 17,658 | 1,122 | 3,010 | 405 |
| 9A.46 Harassment | 7/12/2024 | 16 | 54 | 4,230 | 301 | 437 | 76 |
| 9A.48 Arson, reckless burning, and malicious mischief | 7/15/2026 | 13 | 60 | 1,504 | 217 | 210 | 84 |
| 9A.49 Lasers | 7/12/2024 | 6 | 24 | 798 | 30 | 0 | 32 |
| 9A.50 Interference with health care facilities or providers | 7/12/2024 | 10 | 26 | 934 | 55 | 8 | 44 |
| 9A.52 Burglary and trespass | 7/12/2024 | 15 | 70 | 2,619 | 240 | 142 | 88 |
| 9A.56 Theft and robbery | 7/15/2026 | 52 | 286 | 11,678 | 810 | 1,966 | 422 |
| 9A.58 Identification documents | 7/12/2024 | 4 | 17 | 490 | 20 | 0 | 24 |
| 9A.60 Fraud | 7/15/2026 | 10 | 49 | 2,204 | 175 | 164 | 171 |
| 9A.61 Defrauding a public utility | 7/12/2024 | 7 | 35 | 545 | 35 | 0 | 47 |
| 9A.64 Family offenses | 7/12/2024 | 3 | 5 | 494 | 59 | 78 | 11 |
| 9A.68 Bribery and corrupt influence | 7/12/2024 | 6 | 19 | 945 | 71 | 99 | 136 |
| 9A.72 Perjury and interference with official proceedings | 8/15/2025 | 16 | 67 | 2,183 | 267 | 526 | 98 |
| 9A.76 Obstructing governmental operation | 7/12/2024 | 27 | 161 | 3,286 | 419 | 479 | 199 |
| 9A.80 Abuse of office | 7/12/2024 | 1 | 2 | 65 | 19 | 19 | 7 |
| 9A.82 Criminal profiteering act | 7/15/2026 | 26 | 152 | 8,631 | 496 | 635 | 187 |
| 9A.83 Money laundering | 7/15/2026 | 4 | 9 | 978 | 50 | 28 | 16 |
| 9A.84 Public disturbance | 7/12/2024 | 4 | 9 | 761 | 58 | 198 | 16 |
| 9A.86 Disclosing intimate images | 7/12/2024 | 3 | 11 | 1,175 | 32 | 9 | 18 |
| 9A.88 Indecent exposure—Prostitution | 7/15/2026 | 19 | 122 | 5,336 | 255 | 435 | 152 |
| 9A.90 Washington cybercrime act | 7/12/2024 | 12 | 48 | 2,277 | 73 | 99 | 64 |
| 9A.98 Laws repealed | 7/12/2024 | 2 | 8 | 38 | 7 | 0 | 13 |

## Method, in one paragraph

A word is a whitespace-delimited token as printed in the default extraction. The kinds are:
- **title words:** the section's caption, counted apart;
- **body:** the operative text;
- **history:** the trailing bracketed history line;
- **notes:** reviser's and editorial notes standing with the section.

Section-number heading labels, chapter heading lines, front matter and page furniture are counted in no kind. Talitha
verified the census in four ways:
- the default and `-layout` extractions agree per section on the canonical token multiset, for the whole unit and for
  each kind: 402 of 402 sections and 32 of 32 chapter apparatus sets;
- word conservation closes with residual 0 in both extractions;
- the section set matches the chapters' own Sections lists (402 listed, 402 printed, in order), proved here per chapter
  as `c_<chapter>_listed`;
- the totals were recomputed independently.

`CENSUS.md` and `RULES.md` print all of this.

## Rulings carried, and named limits (from the census, stated, not smoothed)

- **No section is printed twice; superseded is zero.** Six heading-shaped cross-references inside host bodies are body
  text of their hosts, already counted there: to 9A.40.060, 9A.44.128, 9A.44.130, 9A.46.060 and 9A.46.110 in their own
  chapters, and to 9A.44.010 inside chapter 9A.86.
- **The superseded shape stands.** Every `Chapter` record has a `superseded` field, empty at this pin. Its sums are
  proved apart from the governing totals (`supSum`, `supCount`), so a later title's superseded printings enter apart,
  with the last printing governing, without restructuring.
- **9A.98.010** prints no history bracket. Its post-caption citation ("See 1975 1st ex.s. c 260 s 9A.92.010.") is body,
  8 words, by the census's one hand-rule. Its history list is empty, and no bracket is manufactured
  (`q_9A_98_010_whole`).
- **Verdict forms** (9A.16.046, 9A.16.110). Inside those bodies the census's token order is the default extraction's
  column-major order, not reading order. The package holds the census tokens in census order and does not present the
  forms in reading order; a reading-order view would have to be generated from `extract-layout.txt` and named as such.
  Counts and multisets are gated as they stand.
- **Hyphen-broken words are counted as printed** in the default extraction. The counts never rejoin, and tokens are
  exact printed text.
- **Displaced history brackets.** In five sections the default extraction emits a bracket's head after its tail
  (9A.46.055, 9A.48.020, 9A.56.360, 9A.68.010, 9A.90.110). The census restored reading order; tokens and counts are the
  default extraction's.
- **Section numbers are labels.** They are not words and are not in the data. Captions are title words, apart from
  body.
- **The three-date bundle** stands as described under the pin.

## Layout

- `RCW9A/Core.lean`: the structures (`Sec`, `Chapter` with `certifiedOn`, `apparatus`, `listed` and `superseded`), the
  sums, the composition lemmas and the desk tool (`Sec.quote`, `Sec.verify`). Hand-written.
- `RCW9A/Ch/C9A_04.lean` … `C9A_98.lean`: one data module per chapter. The largest, 9A.44, holds 22,127 tokens, well
  under the house module size, so no chapter is split. Lists longer than 1,500 words are held as joined pieces (the
  longest is 9A.44.130's body, 2,851 words).
- `RCW9A/Census/C9A_….lean`: per-section counts and per-chapter totals; the Sections-list match; the certification date;
  the apparatus; superseded zero. `RCW9A/Census.lean` holds the title totals and the date counts.
- `RCW9A/Examples.lean`: the desk-tool checks.

Section 9A.04.030 is the constant `s_9A_04_030`, and its chapter is `c_9A_04`.

## The desk tool (`RCW9A/Examples.lean`)

The examples prove:
- 9A.04.030 (State criminal jurisdiction): its first 12 words, and its full body of 216 words, quoted exactly;
- the same full body with one word changed (the first "person" given as "individual"), refused;
- 9A.04.030's history line, word for word;
- 9A.98.010 whole: caption, hand-rule body, and no history;
- a note word for word: 9A.16.030's "Effective date—1979 ex.s. c 244: See RCW 9A.44.902.";
- an out-of-range citation, refused.

## Audit and build

- sorry 0, native_decide 0, no `axiom` declarations. Every theorem reports `does not depend on any axioms`
  (`audit-axioms.lean`, `audit-axioms.out`; run `./audit.sh`). The word "admitted" occurs six times as text in the
  statutes.
- Toolchain `leanprover/lean4:v4.12.0`, no dependencies. Run `./build.sh`, which takes about 80 seconds (`build.log`).
  The lakefile passes `--tstack=4000000`, as the other packages do.
- To regenerate: `python3 -I generator/build_rcw9a.py .` Re-running reproduces every generated file byte for byte.
