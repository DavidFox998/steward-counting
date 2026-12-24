# Study note: Law Steward U.S. Constitution module, 2026-12-21, revision 2 (Claude 1.1)

## Revision 2: regenerated on the corrected census

- Corrected `us-census.json` verified before building: 100,760 bytes, SHA-256
  `fedd9ccc33236005297ec7fd454a1af1bf0622bb5ca061ca31924a0bc782b4a2` (matches the command). Corrected census document
  in `generator/` (SHA-256 `f47db942…`, see SHA256SUMS).
- **Diff against the first build's census: exactly 21 tokens**, position 1 of each Article section (I §§1–10, II §§1–4,
  III §§1–3, IV §§1–4), "Section" → "Section.". No other token, unit, count or label changed.
- Generator unchanged. Generated modules: `Articles.lean` changes in those 21 tokens and its header hash; `Amendments.lean`,
  `Totals.lean` and `Quote.lean` change only in the header hash line.
- **Totals unchanged:** 74 units, body 7,403, Preamble + Articles 4,358, Amendments 3,045, titles 68, longest Art. II §1
  665, shortest unit Am. XIII §2 13. The corrected census document now carries the shortest line as proved here.
- `body-tokens.txt` (43,397 bytes, SHA-256 `ec7b2479…79a0`) equals the census tokens joined by newlines with no final
  newline. Checked; not redistributed.
- Three examples added: Art. I §1 opens "Section." "1." as printed, the unstopped "Section" is refused there, and
  Amendment XIV §1 keeps the unstopped "Section".
- Results: `lake build` exit 0, no warnings; 134 of 134 theorems axiom-free; sorry and native_decide 0; the generator re-run
  reproduces all four generated modules byte for byte.

The sections below are the first build's note, kept as the record of what the gate saw.


Build and return only. Nothing contacts Jenna Norden or her office, nothing is minted, no tree but this one is touched.

## Gate figures

| figure | gate | proved |
|---|---|---|
| units | 74 | 74 (`unitCount_eq`) |
| body | 7,403 | 7,403 (`bodyTotal_eq`) |
| titles | 68 | 68 (`titleWords_eq`) |
| Preamble + Articles | 4,358 | 4,358, with every heading equal: Preamble 52, I 2,266, II 1,022, III 369, IV 328, V 143, VI 154, VII 24 |
| Amendments | 3,045 | 3,045 |
| longest unit | Art. II §1 = 665 | 665, no unit longer (`longest`) |
| shortest | "Amendment VIII = 16" | **see below** |

**One gate line does not hold against the census of record.** The census document says "Shortest: Amendment VIII,
16 words". Its own token lists give **Amendment XIII §2 = 13** ("Section 2. Congress shall have power to enforce this
article by appropriate legislation."). Amendment XV §2 is 14. Amendment VIII is 16, the shortest **whole amendment**,
not the shortest unit. The package proves what the data says: `shortest` (XIII §2 = 13, no unit shorter) and
`eighth_amendment` (Amendment VIII, 16 words, quoted whole). It does not prove the gate line as worded.
Talitha's call: amend the line, or say which reading was meant.

## Independent check of the census against the pin (for the gate, not a change)

The full PDF word stream (PyMuPDF, line-end hyphens joined) was aligned against the 7,403 census tokens. Every token
appears in order. The only differences:

- **21 tokens normalised.** The PDF prints the Article section headings as "Section." (with a full stop:
  "Section. 1. All legislative Powers …"). The census tokens are "Section" (no full stop) in all 21 Article sections
  (I §§1–10, II §§1–4, III §§1–3, IV §§1–4). The Amendments print "Section", and the census matches. Counts are
  unaffected: still 2 words per heading. A quotation that includes an Article section heading will read "Section 1."
  rather than the printed "Section. 1.". The census rule says "as printed, with or without the period after 'Section'",
  so this looks like a normalisation in the extraction. **Not changed here:** the token lists are the data of record.
  Talitha's call whether to restore the printed form.
- "two-thirds" (Amendment XXV §4): the census keeps the hyphen as declared. This is agreement, not a difference.
- The census document gives `body-tokens.txt` with SHA-256 `b6c9a6ec…0dc2`. That file was not among the three provided,
  so its hash was not checked. Joining the census tokens with newlines or with spaces gives other hashes.

## Design calls

- No unit exceeds 665 words, so every list is a single literal proved by `decide`, with `maxRecDepth 20000` as in the
  Washington build. No chunking is needed, and so no `len_append`.
- Totals are composed by `rw` from the unit theorems. Longest and shortest are proved over `unitLengths`, which is
  rewritten to its numeric value from the 74 unit theorems.
- **Titles.** The census of record carries the title count (68), not title tokens. The package proves the count
  structurally: the 34 headings (Article I–VII, Amendment I–XXVII, as named by the census unit labels) × 2 words.
  No title spelling is invented.
- **Quotation keys** are the census unit labels as given ("Article II §1", "Amendment XIV §1", "Amendment VIII").
- **Workspace:** its own package (`LawStewardUS`), its own lakefile, no dependency on the Washington package.

## Results

- `lake build`: exit 0, no warnings (`build.log`).
- Tactic census: 0. Two text hits for "admit" (Art. I §9 "to admit,"; Art. I §10 "admit of delay.").
- `#print axioms`: 131 of 131 theorems axiom-free (`audit-axioms.out`).
- The generator re-run reproduces all four generated modules byte for byte.
