# Study note: Law Steward build, 2026-12-21, return 2 (Claude 1.1)

Build and return only. Nothing sent to Jenna Norden or anyone else, nothing minted, nothing published, no repository push.

## Gate status, stated plainly

- **Return 2 (this package).** It answers Talitha's gate result of 2026-12-21 on return 1. That gate passed the machinery
  (zip hash, SHA256SUMS 52/52, fresh build exit 0, tactic and axiom census 0, all 640 theorems axiom-free, audit output
  identical) and found **7 sections misclassified**. The word inventory was identical.
- **Corrected in the generator, not by hand.** Re-run from the pin, the census now equals the settled gate census:
  - body **32,594** with the Preamble (32,571 in Articles I–XXXII);
  - apparatus **25,962**;
  - inventory 58,556;
  - titles 95;
  - Certificate 287 as printed (286 words + the heading);
  - Art. XV §1 = 195.
- **Exactly the seven named sections changed label**, and every unit's word list is unchanged, checked token by token
  against return 1:

| section | change | words |
|---|---|---|
| II §41 | current text → Reviser's note | 18 (note now 35) |
| VI §1A | current text → amendment note ([Repealed by AMENDMENT 105 …]) | 16 |
| VI §2 | current text → amendment note ([This section stricken by AMENDMENT 5 …]) | 11 |
| VII §2 | superseded version → Reviser's note (label only; body/apparatus unchanged) | 94 |
| XI §7 | current text → amendment note ([Repealed by AMENDMENT 22 …]) | 16 |
| XII §14 | current text → amendment note ([Repealed by AMENDMENT 67 …]) | 16 |
| XXX §1 | current text → Reviser's note (note now 55) | 12 |

## The generator defects behind them

1. **Bracket look-ahead stopped at a line end.** When a repeal or stricken bracket opens at the end of a printed line
   ("… ELECTIONS. [Repealed" | "by AMENDMENT 105 …"), the amendment pattern was never seen and the bracket fell to the body as
   an editorial bracket. Each unit is now flattened, so look-ahead crosses line ends. (VI §1A, VI §2, XI §7, XII §14.)
2. **A Reviser's note was ended at its next paragraph.** The note's numbered items ("(2) …") and its closing paragraph
   ("The section as printed above reflects the content of both amendments.") start new paragraphs, and the note was being
   closed there. A note now runs through all its paragraphs to the next structural heading. (II §41, XXX §1, VII §2.)
3. **A Reviser's note opening at the left margin was missed.** VII §2's note begins on a line directly after a closing bracket,
   not at a paragraph indent. Notes are now recognised at any line start. (VII §2.)
4. **Certificate:** its words were stored from raw lines before de-hyphenation, so "Consti-|tution" and "thou-|sand" counted
   twice each. It now uses the de-hyphenated words: 286 + heading = 287.

## Changes made in return 1, after the divergence packet

1. The ruling applied: XREF and RNOTE are moved to the apparatus. The Certificate stays excluded (corrected in return 2, above).
2. **Extraction bug fixed:** Art. IX's first heading is printed "SECTION 1." (full stop, no caption). The heading pattern required
   a space after the number, so the unit was labelled "opening". It is now §1. Words and counts were unaffected.

## Liberties and design calls (all stated in the README)

- **Toolchain:** Lean v4.12.0 was installed from the Lean project's official GitHub release
  (`leanprover/lean4`, `lean-4.12.0-linux.tar.zst`), because the workspace refuses `release.lean-lang.org`.
  It is the identical release. `lean-toolchain` names `leanprover/lean4:v4.12.0`.
- **Pin route:** the workspace refuses `leg.wa.gov`, so the pin was taken from David's Drive copy
  (`wa-constitution-official-PIN-5f46f377.pdf`) and checked: hash and size exact.
- **Extraction** is positional (PyMuPDF), not plain text:
  - Page furniture is removed by position (y > 740 pt). Plain text extraction glues the date stamp onto text lines on some
    pages ("the legis12/11/2025 10:40 AM").
  - Line-end hyphenation is joined, so a hyphenated word counts as one word. Two such words cross a page break
    ("ap-|plied", "ap-|pointed") and are joined the same way. Joining removes the hyphen. Where a true compound breaks at its own
    hyphen, the spelling loses the hyphen but the count does not change. The log is `dehyphenations` in `generator/census.json`.
- **Categories:** fonts separate the kinds. Bold is headings, roman is current text, italic is superseded text and the Reviser's
  lines. Italic runs inside current text ("*Provided,*", "*bona fide*", the Art. IV §30 subsection captions) are body.
  Standalone italic lines between sentence breaks are cross-references. The rule is in `extract.py`.
- **Proof design:** body lists are single literals, the largest being 1,332 words (Art. VIII §1). Apparatus lists over 1,500
  words are split into parts. Kernel `decide` was verified up to 2,000 words; at 3,000 words the elaborator's stack overflows.
  `maxRecDepth 20000` is set in each module. Totals are composed by `rw` from the unit theorems.
  Core's `List.length_append` depends on `propext`, so the package proves its own `len_append` by structural recursion.
  The result is that **all 640 theorems depend on no axioms**.
- **Apparatus structure:** each unit's apparatus is a parallel `<id>_apparatus` list in reading order with its own length
  theorem, and article and corpus apparatus totals are proved. The apparatus kinds are not split into separate lists in Lean;
  the per-kind counts are in `CENSUS.md`.
- **Quotation module:** article numbers are Arabic; the Preamble is article 0. Section labels are printed as they are in the
  text. `quote` returns `none` for an unknown unit or an out-of-range citation.

## Results

- `lake build`: exit 0, no warnings (`build.log`).
- Tactic census: `sorry` 0, `admit` 0, `native_decide` 0. A plain `grep` finds two hits, both the word "admit" inside
  Art. II §42's text.
- `#print axioms`: 640 of 640 theorems report "does not depend on any axioms" (`audit-axioms.out`).
- **Reproducibility:** re-running both generator stages from the pinned PDF into an empty directory reproduces `census.json`
  and all 35 generated modules byte for byte.

## Not done (separate gates, or out of this order)

- Delivery to the Thurston County Public Defense desk: not until David's word.
- Landing and minting: not in this order.
