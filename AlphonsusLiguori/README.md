# Alphonsus Liguori — The Glories of Mary kernel (staged, not pushed)

Steward counting is an exhibition of machinery from a P vs NP problem, not a solution claimed; saints' writings belong to everyone.

## Freeze provenance
- *The Glories of Mary*, trans. from the Italian of St Alphonsus Liguori, 2nd American ed., New York: Edward Dunigan and Brother, 1852 (Gutenberg header "Original publication … 1852"; title/copyright pages in frozen file). Chapin ©1962–63/2000 version not used.
- Project Gutenberg #72411; tasked files/72411/72411-8.txt returned 404, frozen bytes fetched 2026-12-13 from https://www.gutenberg.org/cache/epub/72411/pg72411.txt
- Frozen copy (work dir, not staged): ~/workspace/saints-tail-work/AlphonsusLiguori/source.txt, 1,232,145 bytes, SHA-256 18684ebb448fe34ec152f2a0645c1d8bd85cd0d1b2281929467833036e74352f. PD basis: 1852 publication, pre-1931.

## Statement rule
Chapter as marked plus analogous top-level marked units, leaf Contents entries (DECLARATION.md): Chapters I–X, Devout Prayers of Various Saints (attribution stratum: various saints, as printed), Discourses I–IX, Seven Dolors separately, Virtues Sections I–X separately (preamble with Section I), and 10 closing devotional units. n=47. Dose large (L 772–53,150 letters/unit) — declared.

## Results vs bands (Beacon's bands, attributed as such)
n=47 (>=20): pair band 85–100%, Lite band 95–100%.
- Pair pin: 47/47 distinct, 100.00% unique, max class 1, no collisions — **PASS**.
- Lite pin: 47/47 distinct, 100.00% unique, max class 1, no collisions — **PASS**.
Counted two independent ways (primary script from frozen source; separate recount from cleaned statement files against counts.tsv) with exact agreement on every (L, T, S mod 1000003).

## Cleaning log
Stripped: Gutenberg header/license, title/approbation, American Preface, Contents, front matter before Chapter I (Protest, Petition, To the Reader, Introduction, Prayer for a good death — author's but not chapter-marked, excluded by rule), FOOTNOTES + INDEX + all after, 21 lines of END OF FIRST PART / Part Second title block, Reflections group heading, 2 duplicated heading lines at Various Additional Examples. Statement and internal headings counted. Inline footnote markers [n] contribute no letters.

## Lean spots
Spots.lean (Lean 4.12.0, core only, lean-toolchain pinned): Lite pins for little-rosary-immaculate, ejaculations, virtues-07-poverty, virtues-03-charity-neighbor recomputed by `decide` over a1z26 value lists (chunked 128, chained by a proved go_append lemma). Verified 2026-12-13: all four theorems and both lemmas "does not depend on any axioms". No sorry, no axiom declarations.

## Files
DECLARATION.md (declared before counting), README.md, counts.tsv (47 rows), Spots.lean, lean-toolchain. Each <200KB.
