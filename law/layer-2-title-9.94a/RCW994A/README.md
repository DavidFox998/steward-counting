# Law Steward, Layer 2: RCW 9.94A (Sentencing Reform Act of 1981)

*Built for the Thurston County Public Defense desk. Not delivered, not published, nothing minted. Gated by Talitha
before anything else happens: the census first, then the package.*

## The instrument

Chapter 9.94A at its pin is held in Lean 4 as data. Each section is a unit with its RCW number, its caption, and four
token lists:
- its caption words;
- its body;
- its history line;
- its notes.

The Lean kernel proves the census against that data: every section's four counts, and the chapter's totals. A
quotation is checked by position: a span of a section either returns exactly the words held there, or the citation is
refused. The package records what the pinned chapter prints, where, and how much. It claims nothing about meaning.

This return carries the whole section, pin, census and build, done on Claude's side (the order of 2026-12-23).

## The pin

- The Code Reviser's combined-chapter PDF for chapter 9.94A, as published, in `source/`: `rcw-9.94A.pdf`, 1,315,535
  bytes, 229 pages, SHA-256 `abb7cd44bd04a0af02b2d88ec070d9c1ca398038f908660097a87c65d8231bee`.
- Talitha fetched it from lawfilesext.leg.wa.gov on 2026-12-23 and passed it through Drive. It was hashed on receipt
  and matched the order's table. It is included so the gate can check it byte for byte against its own fresh fetch.
- **One certification date, whole chapter:** 12/7/2026, on every one of its 229 page footers. It is held in the
  chapter record and proved (`c_9_94A_certified`, `certified_12_7_2026`).

## The census (`census/`, Claude, 2026-12-23)

The census is the Title 9A file set:

| File | SHA-256 |
|---|---|
| `census.json` | `79e8d8dc49982df92fb45f4442cef96d6b59fb79099873c6d4773077ba0b2456` |
| `CENSUS.md` | `62800f2d36654d1950a3beeac4d9c24275057b91d81e4bcc74936c679fcdec06` |
| `RULES.md` | `18714cbe7a09274e26c6fad7e74b1bdefd687a07d8953c4a837562db3a01737c` |
| `parse_994a.py` | `64e5e98a897e2e39317cce3fd086a3253fe2425ff14464ddaad5b80db019027b` |
| `verify_994a.py` | `96c4a0fe70eee6a9d6ea59f40311e918d437ffcd7b2cc9e5614ac600d9507a4f` |
| `extract-default.txt` | `e130102ea7ac2eee3dd384e1dc1bf68bed5484614386b3b934cfb1e8b5d6bb3a` |
| `extract-layout.txt` | `2df8fc8950fc06a13411482b70482f1631e20e6dccb3ae927369d66486a840d1` |

`verify-output.txt` is the verifier's printed output. The generator checks the census files' hashes, and the pin's,
and stops on any mismatch.

- The parser and verifier are adapted from Talitha's Title 9A ones. The 9A rules govern; this chapter's amendments are
  recorded in `RULES.md`.
- The extractions come from poppler `pdftotext` 24.02 (default and `-layout` modes). Re-running `parse_994a.py` on the
  two extracts reproduces `census.json` byte for byte.

## Totals (proved, in `RCW994A/Census.lean`)

| | |
|---|---:|
| Body (`total_body`) | **77,483** |
| Title words (`total_title`) | **990** |
| History (`total_hist`) | **5,388** |
| Notes (`total_note`) | **17,934** |
| Sections (`total_sections`) | **165** |
| Chapter apparatus, as declared (`total_apparatus`) | **1,221** |
| Superseded printings (`superseded_sections`, `superseded_<kind>`) | **0 sections, 0 words** |

Chapter apparatus covers the chapter title, the Sections list, and the eleven part headings in both their printings.
It is a census figure, held in the chapter record and summed, not proved against tokens: the census carries no
apparatus token lists.

## Method, in one paragraph

A word is a whitespace-delimited token as printed in the default extraction; hyphen-broken words are never rejoined.
The kinds are:
- **title words:** the caption, counted apart;
- **body:** the operative text;
- **history:** the trailing bracketed history line;
- **notes:** reviser's and editorial notes.

Section-number labels, the chapter heading line and page furniture are counted in no kind. The census was verified in
six ways:
- the default and `-layout` extractions agree per section on the canonical token multiset, for the whole unit and for
  each kind: 165 of 165 sections, plus the chapter apparatus;
- word conservation closes with residual 0 in both extractions;
- the section set matches the chapter's own Sections list (165 listed, 165 printed, in order; proved here as
  `c_9_94A_listed`);
- the certification date agrees with the `-layout` footers;
- the totals were recomputed from the token lists;
- a classification audit found no history-pattern bracket in any body and no note phrase in any body.

`census/CENSUS.md` prints all of this.

## Findings and named limits (from the census, stated, not smoothed)

- **No section is printed twice; superseded is zero.** The `superseded` field stands empty in the chapter record, with
  its sums proved apart from the governing totals. A later title's reprints enter there, with the last printing
  governing, without restructuring.
- **Two heading-shaped cross-references are body text of their hosts:** to 9.94A.740 inside 9.94A.171, and to
  9.94A.535 inside 9.94A.537.
- **Part headings.** Eleven all-caps part headings group the sections. They are chapter apparatus, in the Sections
  list and in the body.
- **Table text in a declared order.** Five sections carry tables:
  - 9.94A.510 Table 1, the sentencing grid;
  - 9.94A.515 Table 2, crimes by seriousness level;
  - 9.94A.517 Table 3, the drug offense sentencing grid;
  - 9.94A.518 Table 4, drug offenses by seriousness level;
  - 9.94A.550, the fines ranges.

  Their census token order is the default extraction's order, described in CENSUS.md, not reading order. The package
  holds the census tokens in census order (noted in the data, and shown by `q_9_94A_510_first`). It does not present
  the tables in reading order; a reading-order view would come from `extract-layout.txt`, named as such. Counts and
  multisets agree with the `-layout` reading.
- **Grid cells printed without a space** count as one token each, as printed: "32y10m36y" and "17y11m20y5m" in Table 1.
- **Displaced order, restored.**
  - Caption fragments at 9.94A.515 ("level.") and 9.94A.517 ("(1)").
  - History-bracket heads at 9.94A.520, 9.94A.645, 9.94A.7703 and 9.94A.833.

  Reading order was restored; tokens and counts are the default extraction's.
- **One correction against the census's first run.** At 9.94A.74504, a note lead the 9A pattern did not admit had left
  notes in the body. The amended pattern corrects it, and no other section moved (see CENSUS.md).
- **Hyphen-broken words count as printed.**
- **One date.** The chapter stands as certified 12/7/2026; currency past it is a delta census.

## Layout

- `RCW994A/Core.lean`: the structures (`Sec`, and `Chapter` with `certifiedOn`, `apparatus`, `listed` and
  `superseded`), the sums, the composition lemmas and the desk tool. Hand-written; the same core as the Title 9A
  package.
- `RCW994A/Ch/C9_94A_P1.lean` and `C9_94A_P2.lean`: the section data. All four kinds together hold 101,795 tokens, past
  the house module size, so the chapter is split into two parts at a section boundary.
- `RCW994A/Ch/C9_94A.lean` holds the chapter record. Lists over 1,500 words are held as joined pieces; the longest is
  9.94A.745's body, at 5,707 words.
- `RCW994A/Census/C9_94A_P1.lean` and `C9_94A_P2.lean`: per-section counts. `RCW994A/Census/C9_94A.lean`: the chapter
  totals, the Sections-list match, the date, the apparatus, and superseded zero. `RCW994A/Census.lean`: the totals.
- `RCW994A/Examples.lean`: the desk-tool checks.

Section 9.94A.010 is the constant `s_9_94A_010`, and the chapter is `c_9_94A`.

## The desk tool (`RCW994A/Examples.lean`)

The examples prove:
- 9.94A.010 (Purpose): its first 12 words, and its full body of 122 words, quoted exactly;
- the same full body with one word changed (word 49, "proportionate" given as "appropriate"), refused;
- 9.94A.010's history line, word for word;
- 9.94A.421's note, word for word;
- the opening of Table 1 in census order;
- an out-of-range citation, refused.

## Audit and build

- sorry 0, native_decide 0, no `axiom` declarations. Every theorem reports `does not depend on any axioms`
  (`audit-axioms.lean`, `audit-axioms.out`; run `./audit.sh`). The words "admit", "admits" and "admitted" occur as
  text in the statute.
- Toolchain `leanprover/lean4:v4.12.0`, no dependencies. Run `./build.sh`, which takes about a minute (`build.log`).
  The lakefile passes `--tstack=4000000`, as the other packages do.
- To regenerate the package: `python3 -I generator/build_rcw994a.py .`
- To re-run the census: `python3 -I census/parse_994a.py` and `python3 -I census/verify_994a.py`.
- Re-running reproduces every generated file byte for byte.
