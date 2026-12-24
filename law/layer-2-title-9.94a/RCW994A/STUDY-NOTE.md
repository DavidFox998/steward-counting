# Study note: Law Steward Layer 2, RCW 9.94A, 2026-12-23 (Claude 1.1)

Pin, census and build, all on Claude's side, per the order of 2026-12-23. Build and return only: nothing contacts
Jenna Norden or her office, nothing is published, pushed or minted, and no other tree is touched. Talitha gates the
return on the gate box, the census first and then the package. David carries the verdict.

## The pin

`rcw994a-pin.pdf` from Drive: 1,315,535 bytes, 229 pages, SHA-256 `abb7cd44…1bee`, matching the order's table. It was
hashed before anything was counted, and it is carried in `source/` as `rcw-9.94A.pdf`.
- `pdfinfo` reads it as "Chapter 9.94A RCW" (Antenna House). It prints one harmless syntax warning, about a stream it
  cannot revert, that touches neither the text nor the page count.
- This workspace cannot reach the Legislature's hosts, so this pin is Talitha's fetch, not a first fetch of mine. The
  gate's comparison against its own second fresh fetch is the provenance check.

## The census, in brief

- **The rules:** Title 9A's, with seven amendments the chapter required, recorded in RULES.md:
  - the combined-chapter pin;
  - part headings as apparatus;
  - headings that print the number alone;
  - displaced caption fragments;
  - a wider note-lead pattern;
  - table text in a declared order;
  - grid cells printed without a space.
- **The result:** 165 sections; body 77,483, titles 990, history 5,388, notes 17,934,
  apparatus 1,221, superseded 0. Parser flags: zero.
- **Verification:** the two extractions agree 165 of 165, whole and per kind. Conservation closes with residual 0 in
  both. The section set matches the list in both, and the date agrees.
- **The correction I made against my own first run.** The classification audit found a history-pattern bracket in
  9.94A.74504's body. The 9A note-lead pattern had rejected that section's first note, whose lead contains a hyphen
  and runs past 60 characters, so a later bracket was taken as history and the notes stood in the body. The two-ways
  check could not see it, because both extractions apply the same kind rules. The amended pattern moves that one
  section and no other.

## The build

- **Gate figures against the package:**
  - the totals: `total_body`, `total_title`, `total_hist`, `total_note`, `total_sections` and `total_apparatus`;
  - superseded zero: `superseded_sections` and `superseded_<kind>`;
  - the date: `c_9_94A_certified` and `certified_12_7_2026`;
  - the Sections list: `c_9_94A_listed`;
  - per section, the four counts, `s_<key>_<kind>` (660 theorems).
- **Results.**
  - `./build.sh` exits 0 with no warnings, in about a minute. The fresh build from the extracted zip also exits 0.
  - The audit covers 735 theorems, every one axiom-free.
  - sorry 0 and native_decide 0.
  - The generator reproduces all 10 generated files byte for byte.
- **The split.** All four kinds together hold 101,795 tokens, just past the house module size (about 100,000), so
  the chapter's data and census modules are split into two parts at a section boundary. The order anticipated this.
- **Examples.**
  - 9.94A.010 (Purpose) is quoted: first words, full body, and its history line.
  - The misquote changes word 49 ("proportionate") to "appropriate" across the whole body.
  - 9.94A.421's note is quoted word for word.
  - The opening of Table 1 is shown in its declared census order.
