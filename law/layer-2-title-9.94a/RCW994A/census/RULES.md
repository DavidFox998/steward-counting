# RCW census — rules declared before counting (2026-12-22), as applied to chapter 9.94A (2026-12-23)

Applies per title; each title's census prints under these rules.

## Corpus and units

- Corpus = one title's combined-title PDF at its pin. Units =
  sections, keyed by RCW number (9A.04.020). Chapter apparatus
  (chapter titles, Sections lists, chapter notes) is tallied apart,
  never as body. Repealed sections stand as units as published,
  marked. Page furniture ("Certified on …", "[Title 9A RCW—page N]")
  is never counted.

## Kinds (the house pattern)

- **TITLE WORDS**: the section's caption — the words between the
  section number and the first subsection, as printed ("State
  criminal jurisdiction") — tallied apart.
- **BODY**: the section's operative text.
- **HIST** (apparatus): the trailing bracketed history line
  ("[1975 1st ex.s. c 260 s 9A.04.020.]" and its amended forms).
- **NOTE** (apparatus): reviser's notes standing with the section
  ("Effective date—…: See note following RCW …", "Recodification
  from …", and the like), wherever they stand.
- A word is a whitespace-delimited token as printed; hyphen-broken
  words count as printed (the counts never rejoin).

## Counting

- Two independent extractions of the title PDF must agree per
  section on the canonical token multiset (the court-rules
  standard); disagreements are inspected and ruled, never averaged.
- The section set is verified against the title's own chapter
  Sections lists, as in the county census: listed-not-printed and
  printed-not-listed are printed as findings, not smoothed.

## The Title 9A amendments carry forward

The amendments Title 9A required (below, unchanged, as recorded 2026-12-22) are the rules as applied, and govern
chapter 9.94A: body-bearing headings, reprints governing last, captions by backtracking, a note opening with a bracket,
displaced bracket heads restored, section numbers as labels, and two-ways agreement. Title 9A's one hand-rule
(9A.98.010) is specific to that title and does not apply here.

## Amendments — what chapter 9.94A required (recorded 2026-12-23, Claude)

- **The pin is a combined-chapter PDF.** 9.94A is a chapter of Title 9 taken as its own phase. The pin is the Code
  Reviser's combined-chapter PDF as published, certified 12/7/2026 on every one of its 229 page footers (one date,
  whole chapter). It has no title front matter (0 words). Page furniture is "Certified on …", "Combined Chapter 9.94A
  RCW" and "Page N".
- **Part headings are chapter apparatus.** The chapter groups its sections under eleven all-caps part headings
  (PROSECUTORIAL STANDARDS, SENTENCING, SENTENCING ALTERNATIVES, SUPERVISION OF OFFENDERS IN THE COMMUNITY, RESTITUTION
  AND LEGAL FINANCIAL OBLIGATIONS, SEX OFFENDER TREATMENT, SPECIAL ALLEGATIONS, SEX OFFENDERS, SENTENCING GUIDELINES
  COMMISSION, CLEMENCY, INMATE POPULATION, MISCELLANEOUS).
  - Each prints in the Sections list, and again in the body directly before its part's first section heading.
  - Both printings are chapter apparatus, never section text.
  - In the list they are kept out of the caption stream.
  - In the body, a line exactly equal to a listed part heading, followed directly by a section heading, is removed
    from the body region and counted in apparatus.
  - All eleven print exactly once in the body, each directly before its part's first section.
- **A heading may print its number alone.** The four table sections (9.94A.510, .515, .517, .518) print "RCW 9.94A.5xx"
  on a line of its own, the caption following after the page break. The heading pattern accepts an empty same-line
  caption; the body-bearing test against the listed caption still decides whether a heading starts a section.
- **Displaced caption fragments are restored to reading order.** At a heading printed with its number alone, the
  default extraction can emit one fragment ahead of the caption:
  - "level." at 9.94A.515, the end of its own caption;
  - "(1)" at 9.94A.517, the body's first subsection mark.

  Where the listed caption matches only with the first two non-blank following lines swapped, the swap is restored
  before segmentation and recorded as a finding. The `-layout` extraction reads both in that order. Tokens are the
  default extraction's; only the order the extraction displaced is restored.
- **A headed note's lead may contain hyphens and commas, up to 90 characters.** The 9A note-lead pattern (letters,
  digits, apostrophes and spaces, up to 60 characters, before "—" or ": ") rejected the note after 9.94A.74504's history
  line: "Housing voucher program outcome evaluation and benefit-cost analysis—…". That made the parser take a later
  bracket inside the notes as the history line, and leave the notes in the body. The pattern now admits hyphens and
  commas, up to 90 characters. The classification audit found this: no history-pattern bracket may stand in a body.
  The two-ways check could not, because both extractions apply the same declared kind rules. It is the only section
  the amendment moves.
- **Table text counts in the default extraction's order, named.** Five sections carry tables:
  - 9.94A.510 Table 1, the sentencing grid;
  - 9.94A.515 Table 2, crimes by seriousness level;
  - 9.94A.517 Table 3, the drug offense sentencing grid;
  - 9.94A.518 Table 4, drug offenses by seriousness level;
  - 9.94A.550, the fines ranges.

  Their census token order is the default extraction's order (CENSUS.md describes it), not a reading order. Counts and
  canonical multisets agree with the `-layout` reading; the token order differs there, in these five sections only.
- **Grid cells printed without a space are one token.** The Table 1 grid prints two pairs of adjacent cells with no
  space between them: "32y10m36y" (row XV) and "17y11m20y5m". The PDF's own word boxes read each as one word, and so do
  both extractions. Under the word rule (a whitespace-delimited token as printed) each is one token. They are not split.
## Amendments — what Title 9A required (recorded 2026-12-22)

The rules above were declared before counting. The title forced the
following amendments; each is recorded here so the census can be
re-run under the rules as actually applied (`parse_9a.py`, checked by
`verify_9a.py`).

- **The pin is a bundle of chapter printings.** The combined-title
  PDF bundles chapter printings certified at three dates —
  7/12/2024 (20 chapters), 8/15/2025 (4), 7/15/2026 (8) — each
  chapter uniform at its own date on every page footer. The pin is
  the bundle as published; per-chapter certification dates print in
  the census. A chapter re-certified later is a new pin and a delta
  census, never a silent update.
- **Headings must be body-bearing.** A heading-shaped line
  ("RCW 9A.xx.xxx …") starts a section only when the text following
  it matches the section's listed caption. A heading-shaped
  cross-reference inside another section's body is body text of the
  host section. Title 9A has six: to 9A.40.060, 9A.44.128, 9A.44.130,
  9A.46.060, and 9A.46.110 inside their own chapters, and to
  9A.44.010 inside chapter 9A.86. None is a second printing.
- **Reprints govern last.** When a section prints more than once
  body-bearing, the LAST printing governs and earlier printings are
  counted apart as superseded (the county rule). At this pin every
  one of the 402 sections prints exactly once body-bearing, in
  listed order; superseded is zero, and the machinery stands for
  later titles.
- **Captions are consumed by backtracking against the body.** The
  Sections list is assigned to sections by consuming its
  period-bound segments so that each caption matches its section's
  body heading; a caption whose own text contains a period consumes
  more than one segment (9A.44.902, "Effective date—1979 ex.s.
  c 244."), which keeps 9A.44.903 and 9A.44.904 aligned. Segments
  left over are the chapter's cross-reference apparatus. Caption
  matching ignores punctuation and spacing (the hyphen-strip
  fallback: listed "no-contact" against body "nocontact" at
  9A.44.210); title tokens themselves are counted as printed in the
  default extraction.
- **A note may open with a history-pattern bracket.** The note-lead
  test accepts a bracketed citation as a note opening, beside the
  Reviser's-note and headed-note forms.
- **Displaced bracket heads are restored to reading order.** The
  default extraction emits a history bracket that begins at the end
  of a page-top line after the bracket's own tail line. Where a
  lone bracket-head line follows its tail line, the head is moved
  back before the tail before classification — five sections at
  this pin (9A.46.055, 9A.48.020, 9A.56.360, 9A.68.010, 9A.90.110).
  Tokens and counts are the default extraction's; only the order
  the extraction displaced is restored.
- **9A.98.010 is a named hand-rule.** The section prints no history
  bracket; its post-caption citation ("See 1975 1st ex.s. c 260
  s 9A.92.010.") is body, counted as body, with the default
  extraction's displaced fragment restored to reading order by hand.
  It is the title's only section without a history bracket.
- **The section number is a label, not a word.** "RCW" plus the
  section number at a body-bearing heading (804 tokens) is counted
  in no kind, as in the court-rules census. Chapter heading lines
  (96 tokens), the title front matter (140), and page furniture are
  likewise accounted apart in the conservation check, never counted
  in a kind.
- **Two-ways agreement, as satisfied.** The default and -layout
  extractions agree per section on the canonical token multiset of
  the whole unit and of each kind, 402 of 402, and on every
  chapter's apparatus multiset, 32 of 32 (hyphen-broken words
  rejoined for the comparison only). Kind counts differ between the
  extractions in 17 sections by hyphen tokenization alone (21
  tokens); counts stand from the default extraction. Token order
  differs in the two verdict-form sections (9A.16.046, 9A.16.110),
  where the default extraction reads the form column-major; counts
  and multisets agree, and the order limit is named in the census.
