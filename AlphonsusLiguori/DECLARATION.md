# Declaration — Alphonsus Liguori, The Glories of Mary (steward counting kernel)

Declared: 2026-12-13T08:43Z, before counting.

## Work and edition (freeze)
- Saint/work: St Alphonsus Liguori (Alfonso Maria de' Liguori), *The Glories of Mary*, translated from the Italian.
- Edition: second American edition, New York: Edward Dunigan and Brother, 1852 (title page and copyright entry 1852 in the frozen file; Project Gutenberg header: "Original publication: New York: Edward Dunigan and Brother, 1852"). The Chapin ©1962–63/2000 version is NOT used.
- Source: Project Gutenberg #72411. The tasked files/72411/72411-8.txt URL returned 404; frozen bytes fetched 2026-12-13 from https://www.gutenberg.org/cache/epub/72411/pg72411.txt
- Frozen copy: ~/workspace/saints-tail-work/AlphonsusLiguori/source.txt (not staged; >200KB rule), 1,232,145 bytes, SHA-256 18684ebb448fe34ec152f2a0645c1d8bd85cd0d1b2281929467833036e74352f.
- PD basis: edition published 1852, pre-1931, verified from the Gutenberg header and the edition's own title/copyright pages inside the frozen file.

## Statement rule
Chapter as marked, extended to the book's analogous top-level marked units so the whole printed work is counted, leaf entries of the edition's Contents:
- Part I: Chapters I–X (sections and EXAMPLE subheads inside a chapter are part of that chapter's text) — 10
- Some Devout Prayers of Various Saints to the Holy Mother — 1 (attribution stratum declared: prayers of various saints, as printed; not pure Liguori voice)
- Part II: Discourses I–IX — 9
- Reflections on each of the Seven Dolors: First–Seventh Dolor separately (Contents subdivides) — 7
- Of the Virtues of the Most Holy Mary: Sections I–X separately (Contents subdivides; the Virtues preamble is counted with Section I) — 10
- Various Practices of Devotion; Various Additional Examples; Novena of Meditations (Purification); Meditations for various feasts; Prayers for every day of the week; Little Rosary of the Seven Dolors; Little Rosary of the Immaculate Mary; Various Prayers to Mary; Ejaculations to the Most Holy Mary; Acclamations in Praise of Mary — 10
Expected n=47 (>=20, banded).

## Table and pins (house standard)
Letters a–z only, case-folded; accents folded to base letter (NFKD), æ→ae, œ→oe declared (e.g. MARIÆ→mariae); all other characters ignored, including inline footnote markers [n]. Values a1z26.
Pair pin = (L, T); Lite pin = (L, S mod 1000003), S = sum over positions i (1-based) of i·value.
Uniqueness % = distinct pins / n × 100. Max class = largest collision group.

## Cleaning (exactly this, counts logged in README)
- Stripped: Project Gutenberg header and license/footer; title/approbation pages; Preface to the American Edition (editorial); Contents; front matter before Chapter I (Protest of the Author, Petition, To the Reader, Introduction, Prayer to obtain a good death — author's, but not chapter-marked units; excluded by the statement rule, declared).
- Stripped: FOOTNOTES section and INDEX at the end (editorial apparatus; footnote text is mostly Latin citations), and everything after.
- Stripped furniture lines: "END OF THE FIRST PART." + Part Second title block; "REFLECTIONS ON EACH OF THE SEVEN DOLORS…" group heading; duplicated heading lines at Various Additional Examples (one kept).
- Statement heading lines themselves are counted as part of the printed unit (clean Gutenberg text); internal headings (SECTION, EXAMPLE, DEVOTION, day names) counted.
- Illustration captions: none inside the counted range (the two [Illustration] lines are in front matter).

## Bands (Beacon's bands, attributed as such)
n>=20: pair uniqueness 85–100%, Lite uniqueness 95–100%.

Framing: steward counting is an exhibition of machinery from a P vs NP problem, not a solution claimed; saints' writings belong to everyone.
