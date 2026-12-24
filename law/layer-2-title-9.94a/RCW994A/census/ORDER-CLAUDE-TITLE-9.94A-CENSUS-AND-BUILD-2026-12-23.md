# Build order for Claude — Law Steward, Layer 2: RCW Title 9.94A (census AND build)

**DRAFT — prepared 2026-12-23. David carries this on his word.**
This order differs from Title 9A's: there Talitha pinned and
censused and Claude built. Here Claude takes the whole section —
pin, census, and build — on his side, because the census compute
was what starved the house VM. Talitha gates the return (census
first, then the package) on a rented gate box, not the VM.
Nothing published, pushed, minted, or sent; the return parks in
Drive for the gate.

## The section

RCW Title 9.94A, the Sentencing Reform Act of 1981 — the second
title of the defender's core, after 9A. Expect a larger title than
9A, with substantial tables (the sentencing grids); the 9A rulings
on table text apply (below).

## The pin

9.94A is a chapter of Title 9 that the plan takes as its own
phase. Its pin is the Code Reviser's combined-chapter PDF, as
published — the same source and form as the Title 9A pin.
Claude's workspace cannot reach the Legislature's hosts, so the
pin travels through Drive: Talitha fetched it from
lawfilesext.leg.wa.gov on 2026-12-23 and it is in Drive as
`rcw994a-pin.pdf`. Hash it on receipt and check it against this
table before counting anything:

| File | Bytes | Pages | SHA-256 |
|---|---:|---:|---|
| `rcw994a-pin.pdf` | 1,315,535 | 229 | `abb7cd44bd04a0af02b2d88ec070d9c1ca398038f908660097a87c65d8231bee` |

The face certifies the chapter on **12/7/2026** (one date, whole
chapter). Include the PDF itself in the return zip: the gate
checks the pin byte for byte against its own fresh fetch. If any
part of the book proves to be certified at a different date, that
date travels with its data; nothing is updated past its date.

## The census (under the house rules)

Count under the Title 9A census rules, which travel with this
order as the model (`rcw9a-RULES.md` in Drive; the same file set
as the 9A return used):

- Kinds counted apart: caption (title words), body, the bracketed
  history line, notes, and chapter apparatus; section-number
  heading labels are not words.
- Two independent extractions that must agree token for token
  (the 9A pattern: a default extraction and a layout extraction,
  with a parser and an independent verifier). Every token list's
  length equals its census count, across every section.
- Superseded printings counted apart, governing last; if this
  pin has none, the field stands empty, as 9A's did, with the
  shape ready.
- Heading-shaped cross-references inside host bodies are body
  text of their hosts.
- Hyphen-broken words count as printed; tokens are exact printed
  text; no rejoining.
- Table text (the sentencing grids and any other tables) counts
  in the extraction's declared order, and the order is named in
  the census — as the verdict forms were named in 9A's. No silent
  substitution of a reading order for the census order.
- The census prints what it finds wrong with the book itself
  (listed-not-printed, printed-not-listed, misnumberings), as
  the county and 9A censuses did.

Deliver the census as the 9A file set: `census.json` (per
chapter: certification date, apparatus words, listed sections,
per section the caption with title/body/hist/note token lists
and counts, superseded apart), `CENSUS.md` (the chapter table
and the totals), `RULES.md`, the parser, the verifier, and both
extracts.

## The build (the county / Layer 1 / 9A pattern)

- Lean 4, v4.12.0, no dependencies. One data module per chapter;
  split a chapter module that runs past the house size, as 9A.44
  would have been split.
- Per section: its tokens as data by kind, its four kind counts
  proved against the data; per chapter and for the title: totals
  built up from the sections and proved equal to the census
  figures, apparatus and certification dates stated, superseded
  summed apart.
- Examples, on the 9A pattern: one section's first words and full
  body quoted exactly, one history line and one note proved word
  for word, and a misquote refused (the same body with one word
  changed must fail).
- The census's named limits stated in the README.
- Generator reproducing every generated file byte for byte; zip
  with internal SHA256SUMS, README, study note, audit file and
  audit script (raised thread stack); build from a fresh extract
  exits 0; every theorem axiom-free; no sorry, no native_decide.

Report the census figures, the pin's hash and size, and the
zip's SHA-256 and size with the return.

## Queue

Runs in parallel with Talitha's gates of the Layer 1 token map
and the Title 9A package — those do not depend on this return,
and this return does not depend on them. Next after 9.94A opens
only on David's word.
