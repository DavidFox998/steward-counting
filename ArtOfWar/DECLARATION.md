# Art of War — declaration before counting

Declared 2026-12-13 00:50 PST, before any pin was computed.
David ordered 2026-12-13: "at least try to add the art of war.
Preferable in its original state." Steward counting is an exhibition
of machinery from a P vs NP problem, not a solution claimed in hand.
Sun Tzu belongs to everyone.

## Corpus and freeze — two strata, never merged

### Stratum A: Chinese original (received text)
- 孫子兵法 (Sunzi Bingfa), received text in traditional characters,
  13 chapters （始計第一 … 用間第十三）, attributed to Sun Wu.
  Chinese Wikisource transcription:
  https://zh.wikisource.org/w/index.php?title=孫子兵法&action=raw
  fetched 2026-12-13, 31,198 bytes,
  SHA-256 `e02e955205f3043b39b7a17f7c00b0042d450652dcde32972e0238303ee8df93`.
- Public domain: the underlying text is ancient (Warring States
  period tradition). The Wikisource transcription itself is
  CC BY-SA; only the ancient text is counted, no modern editorial
  apparatus is reproduced. Wikisource marks the page Textquality 75%.
- Edition declared honestly: this is the received text as transcribed
  on Wikisource, not a critical edition. The Yinqueshan bamboo-slip
  text (1972) and other manuscript variants are a **named gap** —
  no cleanly machine-readable slip text was frozen for this build.
- The appendix section 答話 (dialogue material appended after
  chapter 13) is **excluded** — it is not part of the 13 chapters —
  and the exclusion is logged.

### Stratum B: English translation (Giles 1910)
- *Sun Tzŭ on the Art of War*, translated by Lionel Giles
  (London, 1910). Project Gutenberg #132:
  https://www.gutenberg.org/files/132/132-0.txt
  fetched 2026-12-13, 315,648 bytes,
  SHA-256 `aecff5f85ff1d71cbdfae53909c090cb4248c679c5b3f929b041237bb7`.
- Public domain: published 1910, pre-1931. No modern copyrighted
  translation is used or substituted.
- Giles prints the translation in numbered sections with his
  commentary in bracketed paragraphs interleaved. Only the
  translation sections are counted; commentary is stripped and logged.

## Statement rules (declared before counting)

- **Chinese chapters:** statement = chapter (n=13), boundaries by
  the text's own `== title ==` headings. Chapter division is the
  received text's traditional structure. n=13 is too coarse alone:
  **unbanded record stratum**.
- **Chinese paragraphs (primary):** blank-line paragraphs within
  chapters as printed in the transcription (n=72 by structure
  count). Paragraphing is editorial in the transcription — declared
  as such; the ancient text carries no paragraph marks.
- **Chinese sentences (secondary):** split on sentence-final
  punctuation 。？！ within paragraphs; the punctuation itself is
  modern editorial punctuation, declared. Semicolons ； do not split.
- **English chapters:** statement = chapter (n=13), **unbanded
  record stratum**.
- **English sections (primary):** Giles's numbered sections
  (`N. ` or combined `N, M. ` at paragraph start; 382 by structure
  count). Section numbering is Giles's editorial segmentation —
  declared. Unnumbered continuation paragraphs (including indented
  sub-items and text resuming after a commentary block) belong to
  the current section.
- Strata are never merged; Chinese and English are never merged.

## Cleaning (declared, stripped matter logged in results)

- Chinese: Wikisource header template, category links, and the
  答話 appendix stripped. Inline wiki-link markup replaced by its
  display text. Units counted: CJK characters only
  (U+4E00–U+9FFF and extension blocks if present); punctuation,
  whitespace, and Latin do not count.
- English: Gutenberg header/licence, contents, prefaces,
  introduction, bibliography, chapter headings, and every bracketed
  commentary paragraph stripped and logged. Section numbers stripped.
  Letters counted a–z only, case-folded, accents folded to base
  letters (ŭ→u, œ→oe, æ→ae). Digits and punctuation do not count.

## Tables and pins

- Chinese table: **Unicode codepoint value, declared invented**
  (K13 Chinese precedent). No traditional value table exists for
  this text; codepoint is a declared modern convention, not a
  historical claim.
- English table: a1z26 (a=1 … z=26), declared.
- Pair pin (L, T): L = unit count, T = sum of values.
  Lite pin (L, S mod 1,000,003): S = sum of position × value,
  positions 1-indexed over the unit sequence.

## Bands (Beacon's, declared before counting)

For primary/secondary strata with n ≥ 20:
**pair 80–100%, Lite 90–100%** unique.
Chapter strata (n=13) are unbanded and reported as record.

Counted two ways with exact agreement required. Lean spot pins by
`decide`, no sorry, no axioms.

Amendment 2026-12-13 00:51 PST, after a first parse exposed source
defects; the first parse is superseded and not reported. No statement
rule, table, or band changed.

1. Chinese: two paragraphs contain inline variant templates
   (`{{另|擅|為}}` ch. 6, `{{另|益多也|益多}}` ch. 9). The first
   reading is counted as the text; the alternative reading is logged
   in results, not counted. Paragraph structure count restated:
   n=74, not 72 (the two variant paragraphs were wrongly dropped by
   the first parse's template filter).
2. English: ch. V §9 is printed without its period ("9 There are
   not more than five cardinal tastes…"). A section start is also
   recognised as `N ` without period when N is the next expected
   section number in the chapter.
3. English: ch. XII §10 shares a blank-line block with the preceding
   commentary paragraph. If a bracketed block's tail after the final
   `]` itself begins with a section number, the tail is counted as
   that section; all other bracketed blocks are commentary entire.
