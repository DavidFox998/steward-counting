# Thérèse of Lisieux — Declaration Before Counting

**Declared:** 2026-12-12 23:55 PST, before any pin was computed.
**Build:** Saints series #1, ordered by David 2026-12-12 ("Let's do the
Saints. As much as we can."), queue approved by David 2026-12-12
("This is a perfect order of things").
**Framing:** steward counting is an exhibition of machinery from a
P vs NP problem, not a solution claimed in hand. The saints belong
to everyone.

## Corpus and freeze

- *The Story of a Soul (L'Histoire d'une Âme): The Autobiography of
  St. Thérèse of Lisieux, With Additional Writings and Sayings*,
  ed./trans. Rev. T. N. Taylor (London: Burns, Oates & Washbourne,
  1912; 8th ed. 1922). Poems trans. Susan L. Emery.
- Frozen source: Project Gutenberg #16772 plain text,
  https://www.gutenberg.org/files/16772/16772.txt , downloaded
  2026-12-12, 606,452 bytes,
  SHA-256 `41918d65ddbc5d0e903a478735df86c732359b3407002836f4ee9968c767e773`.
  Gutenberg release 2005-09-28, last updated 2009-01-03; electronic
  edition prepared by David McClamrock from the 1922 8th edition, as
  stated in its own Note to This Electronic Edition.
- Public domain: printed 1912/1922, pre-1931 US line; Gutenberg
  distributes it as public domain in the US. CCEL mirror of the same
  edition records "Rights: Public Domain" (queue survey,
  SAINTS-SERIES-QUEUE-2026-12-12.md §1).

## Traps declared, not repaired

1. **Taylor translates Pauline's 1898 edited text, not the
   autographs.** *Histoire d'une âme* (1898) was edited by her
   sister Pauline (Mother Agnès). Chapter divisions and titles are
   editorial; manuscript boundaries are unmarked; wording differs
   from the manuscripts in places. This kernel pins Taylor's printed
   text, declared as such. It does not pin Thérèse's hand.
2. **Editorial structure fence.** Chapters and paragraphs are
   editorial segmentation, not self-marking. David approved the
   queue with this printed; the fence ruling is recorded here as
   accepted for this build, not assumed silently.
3. **Order.** Taylor/1898 places Ms B last as ch. XI "A Canticle of
   Love," after Ms C as ch. IX–X. Critical order is A (I–VIII),
   B (IX), C (X–XI). This kernel pins **Taylor's printed order**,
   declared.
4. **Selection, not completeness.** Taylor prints selected letters,
   8 titled prayer sections, 5 poems, counsels/reminiscences. The
   complete corpus (266 letters, 54 poems, 21 prayers, 8 plays,
   Last Conversations) in English is copyrighted (ICS
   Clarke/Kinney/Kane/Conroy) and excluded. No public-domain
   *Novissima Verba* exists; excluded.
5. **Not her writing, excluded:** Cardinal Bourne's Preface, the
   Prologue (parentage and birth), the Epilogue (final illness and
   death), "Motto of the Little Flower," "My Days of Grace" table,
   dedication, contents, Gutenberg header/footer and licence,
   Taylor's footnotes and editorial notes. Excluded matter is
   counted in the cleaning log, not silently dropped.
6. **Counsels are a witness stratum:** gathered from conversations
   with her novices, recorded by others. Counted separately, never
   merged with her writings.

## Strata and statement units (never merged)

| Stratum | Unit | Expected n | Band |
|---|---|---|---|
| story-paragraphs (primary) | printed paragraph within ch. I–XI | hundreds | pair 85–100%, Lite 95–100% |
| story-chapters | whole chapter, Taylor order | 11 | unbanded, record |
| letters | whole letter (roman-numeral delimited, grouped by recipient as printed) | as printed | unbanded |
| prayers | titled section as printed | 8 | unbanded |
| poems | whole poem (Emery translation) | 5 | unbanded |
| counsels (witness) | unit between `* * *` separators | as printed | unbanded |

Bands are Beacon's, attributed: paragraph stratum pair 85–100%,
Lite 95–100% (long dose expected). Small strata unbanded — near-100%
at n=5–11 proves almost nothing and will be reported as record.

Prayer note: "Various Prayers" is one titled section containing two
short prayers under epigraphs; counted whole as printed, matching
the contents list's 8.

## Table and pins

- Table: a1z26 (a=1 … z=26), declared. Letters a–z only,
  case-insensitive; digits, punctuation, spaces, underscores
  (italics markers), and footnote reference brackets contribute
  nothing. Accented letters do not occur in this ASCII edition
  ("oe" for œ as printed).
- Pair pin: (L, T), L = letter count, T = sum of values.
- Lite pin: (L, S mod 1,000,003), S = Σ position × value,
  positions 1-based over the letter sequence.
- Uniqueness = distinct pins ÷ n. Max class = largest collision
  class. Refrain/formula collisions read as identity where genuine.

## Cleaning rules, declared

- Gutenberg header/footer, licence, title pages, contents,
  dedication: stripped.
- Chapter title lines: stripped (titles are editorial).
- Footnote blocks (rule line, `[n]` paragraphs, rule line) at
  chapter/section ends: stripped and counted. Inline `[n]`
  references: removed.
- Letter headings (recipient group, roman numeral, date line,
  "J.M.J.T.", parenthetical editorial datings): stripped; salutation
  and body counted. The single Jeanne Guérin letter keeps its
  printed place inside the Marie Guérin group.
- Prayer titles: stripped. Italic editorial headnotes inside a
  prayer section: retained as printed, declared.
- Poem subtitles, epigraphs, date lines, and the closing editorial
  NOTE: stripped; poem body counted.
- Counsels: editorial introduction before the first separator
  stripped; separator lines stripped.
- `* * *` separator lines inside chapters: stripped, not a
  paragraph.
- Paragraph = blank-line-delimited block as printed, line wraps
  joined. Verse quotation blocks count as printed paragraphs.

## Verification

Counted two ways by independent implementations; exact agreement
required, zero pin mismatches. Lean spot pins (~5) by `decide`,
Lean 4.12.0, `#print axioms` none, no sorry, no axiom.

Mint waits on Talitha's gate and David's word, as with every kernel.
