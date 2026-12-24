# Layer 1 census — rules declared before counting (2026-12-22)

Pins: the 600 statewide rule PDFs + 2 Thurston combined PDFs + 91
Thurston Superior individual-rule PDFs, as hashed in
`../source/PIN-MANIFEST.md` (and `../source/LOCAL-Thurston/individual-manifest.json`).

## Corpus and units

- Corpus = the pinned PDFs' text. One unit = one rule (one PDF).
  Thurston local rules are censused as their own books (Superior
  combined, District combined, Superior individual PDFs), never
  merged into the statewide sets.
- The Superior individual PDFs and the Superior combined book are
  two printings of (substantially) one text; they are counted as
  separate books and the census prints both. No figure mixes them.

## Kinds (the house pattern)

- **TITLE WORDS**: the rule's caption line (the line after the rule
  number, e.g. "TIME FOR TRIAL"), tallied apart.
- **BODY**: the rule's operative text.
- **HIST** (apparatus): the trailing bracketed adoption/amendment
  history ("[Adopted effective …; Amended effective …]").
- **NOTE** (apparatus): a "Comment" section following the rule text,
  and any editorial note blocks, wherever they stand.
- Page furniture (folios, running heads) is never counted.

## Counting

- A word is a whitespace-delimited token of the extracted text, as
  printed.
- Two independent extractions per PDF (pdftotext default mode and
  pdftotext -layout) must agree per rule after furniture stripping;
  disagreements are inspected and ruled, never averaged.

## Amendments — what the books themselves required (recorded 2026-12-22)

- **Agreement is on the words read, all kinds together.** The two
  modes sometimes join a rule's caption to its number line, moving
  caption words between TITLE and BODY without changing the text.
  The two-ways check therefore compares the canonical token multiset
  of the whole unit; kind classification comes from the default
  extraction.
- **Hyphen-broken words.** The modes tokenize words split at line-
  break hyphens differently (-layout: "more-than-" + "average";
  default: one glued token). The canonical comparison rejoins
  hyphen-final tokens and strips hyphens. **The counts themselves do
  not rejoin anything**: a word the printing breaks across a line
  counts as the default extraction tokens it — in the county code
  the same convention counted "admin- ister" as two tokens — and
  the rejoining lives only in the two-ways agreement check.
- **The rule's number is a label, not a word (v3).** A rule's own
  number heading ("CrR 3.3", "RULE 13.1", "LGR 15") is its label,
  counted in no kind — the county census's convention. (v2 counted
  1,520 such label tokens as body words across the four books;
  corrected on Claude's catch against the data.)
- **Terminal Comment blocks are notes (v3).** Where a rule's text
  ends with a block opening "Comment" followed by the rule's own
  number (the Evidence Rules' form), the block is NOTE kind. The
  word "Comment" inside operative text (GR 7's "Review and
  Comment") is body, as printed. (v2 left 429 such words in ER
  bodies; corrected on Claude's catch.)
- **Combined books are segmented by rule anchors (v2).** The first
  pass split a combined book at bare heading lines, which let its
  table-of-contents blocks pose as rules and let one segment absorb
  its neighbors where heading formats vary. The governing pass
  anchors on the known rule codes (the 91 of the Superior listing;
  the District's 11 contents rules): a rule's segment runs from its
  body-bearing heading occurrence to the next rule's, and contents
  blocks and front matter count as apparatus. All 91 Superior rules
  and all 11 District rules were found and segmented this way.
- **Combined books are segmented.** A combined local-rules PDF is
  segmented at its rule headings and each segment classified
  separately; heading-only segments (the table of contents) and
  front matter count as apparatus. A segment's "Comment" heading
  line is consumed as a kind marker (one word in the Superior book),
  as unit labels are elsewhere in the house censuses.
- **Ruled extraction artifacts** (counts stand from the default
  extraction in each case): JuCR 7.7 (three form numerals separate
  only in -layout); RAP 1 and RAP 13 (parenthesis attachment in form
  captions); GR 40 (-layout interleaves a two-column page mid-word;
  the default reading is clean).
