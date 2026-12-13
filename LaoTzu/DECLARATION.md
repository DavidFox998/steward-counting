# Lao Tzu — Declaration Before Counting

**Declared:** 2026-12-13 00:50 PST, before any pin was computed.
**Build:** Tao Te Ching kernel, ordered by David 2026-12-13.
**Framing:** steward counting is an exhibition of machinery from a
P vs NP problem, not a solution claimed in hand. The text belongs
to everyone.

## Corpus and freeze

Two strata, declared separately, never merged:

1. **Chinese original (received text).** Wang Bi recension
   (王弼本), Hua-t'ing Chang exemplar (華亭張氏原本) as transcribed
   at Chinese Wikisource, page 道德經 (王弼本), revision 14096719
   (2026-12-04T21:52:38Z), raw wikitext frozen 2026-12-13 from
   https://zh.wikisource.org/w/index.php?title=道德經_(王弼本)&action=raw
   — 88,656 bytes, SHA-256
   `ca8e149577bd5c81cb95d2a145696754eb5cb90ecc428786e6a9b59318a89a3b`.
   The underlying text is ancient and public domain; the Wikisource
   transcription is CC BY-SA, credited here. 81 chapter headings
   (==一章== … ==八十一章==) present in the frozen text. Wang Bi's
   commentary (405 lines marked `:{{*|…}}`) is stripped and logged;
   appendices after ch. 81 (colophons, Lu Deming's 音義) excluded
   whole. Textquality 75% as declared by the source — transcription
   witness, not a critical edition.
2. **English translation.** James Legge, *The Tao Teh King, or the
   Tao and its Characteristics*, Sacred Books of the East vol.
   XXXIX (1891), Project Gutenberg eBook #216 plain text frozen
   2026-12-13 from
   https://www.gutenberg.org/cache/epub/216/pg216.txt — 80,552
   bytes, SHA-256
   `041568f8dfef3ac6c2deb7699756f9d26d6aa8669647f4ce611b0ed4a95b0db6`.
   Public domain (1891; Gutenberg distributes as US public domain).
   Gutenberg header/footer and title block stripped and logged;
   PART 1 / PART II division lines stripped (ch. 1–37 / 38–81).

## Structure declared

- Statement = chapter, n = 81 in each stratum. The 81-chapter
  division is the received/editorial tradition, not demonstrably
  the author's own marking; declared as such. Legge's numbered
  paragraphs inside chapters are his segmentation and are **not**
  counted as statements; paragraph numerals are stripped as
  apparatus, logged.
- Legge chapter heads appear in variant forms (`Ch. 1. 1.`,
  `N. 1.`, `N.` alone before verse, `N.` + text); heads are
  identified sequentially 1–81 and stripped, logged.
- **Named gaps:** Mawangdui silk manuscripts and Guodian bamboo
  slips (earlier witnesses, different chapter order/division) are
  not built; Heshang Gong recension not built. This kernel pins
  the Wang Bi received text and Legge's rendering of a received
  text, nothing earlier.

## Tables declared

- Chinese stratum: unit = one Han character, punctuation and
  whitespace stripped. Value = Unicode codepoint of the character.
  **This table is declared invented** (house precedent K13
  Chinese): codepoints carry no traditional numeric meaning for
  Han characters; the table is rich but arbitrary, and results
  measure separation under an invented rich table, not a physical
  or traditional quantity. Stroke-count table not used: no clean
  stroke dataset was verified at freeze.
- English stratum: unit = one letter, a1z26, case-insensitive;
  punctuation, numerals, whitespace stripped.

## Pins and bands

- Pair pin (L, T): L = units, T = sum of values.
- Lite pin (L, S mod 1,000,003): S = sum of position × value,
  positions 1-indexed over the unit sequence.
- Counted two ways with independent implementations; exact
  agreement required.
- Bands (Beacon's, attributed): each stratum, chapters n=81,
  pair 80–100%, Lite 90–100%. Short dose, especially Chinese
  chapters; the band is a genuine risk, not a formality.
- Collisions reported with examples; parallel formulae pinning
  together read as identity where genuine, failure printed as
  failure where a band is missed.
