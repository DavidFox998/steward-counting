# Louis de Montfort — True Devotion kernel (staged, not pushed)

Steward counting is an exhibition of machinery from a P vs NP problem, not a solution claimed; saints' writings belong to everyone.

## Freeze provenance
- *A Treatise on the True Devotion to the Blessed Virgin*, trans. Frederick William Faber, 2nd ed., London: Burns and Lambert, 1863 (title page in frozen file). TAN ©1941/2010 version not used.
- Tasked URL https://archive.org/stream/TreatiseTrueDevotionBlessedVirgin/TreatiseTrueDevotionBlessedVirgin_djvu.txt returned the IA HTML shell; frozen bytes fetched 2026-12-13 from https://archive.org/download/TreatiseTrueDevotionBlessedVirgin/TreatiseTrueDevotionBlessedVirgin_djvu.txt
- Frozen copy (work dir, not staged): ~/workspace/saints-tail-work/LouisDeMontfort/source.txt, 326,281 bytes, SHA-256 827631b5c7a74968a021509e65ec1edcc6692d8d17b3e53481977d11b70e7e6e. PD basis: 1863 publication, pre-1931.

## Statement rule and declared gap
No continuous numbered-paragraph marking exists in Faber 1863 (that numbering is modern editorial). Fallback per DECLARATION.md: leaf sections of the edition's Contents, n=13. Dose large (L 2,979–38,859 letters/section) — declared; uniqueness at this dose is a coarse witness, not a fine test.

## Results vs bands
n=13 (<20): **unbanded record** (Beacon's n>=20 bands — pair 85–100%, Lite 95–100% — do not apply).
- Pair pin: 13/13 distinct, 100.00% unique, max class 1, no collisions.
- Lite pin: 13/13 distinct, 100.00% unique, max class 1, no collisions.
Counted two independent ways (primary script from frozen source; separate recount from cleaned statement files against counts.tsv) with exact agreement on every (L, T, S mod 1000003).

## Cleaning log
Excluded: front matter (title, Contents, Translator's Preface, French Preface), publisher's catalogue after "THE END", each statement's top heading. Stripped inside statements: 271 "Digitized by Google" OCR lines/variants, 187 running-head lines (incl. OCR variants, all-caps short-line rule), 173 standalone page numbers. Body OCR errors counted as-is, uncorrected — declared measurement limit.

## Lean spots
Spots.lean (Lean 4.12.0, core only, lean-toolchain pinned): Lite pins for formula-consecration, part1-2-2-characters, manner-communion, part2-preliminary recomputed by `decide` over a1z26 value lists (chunked 128, chained by a proved go_append lemma). Verified 2026-12-13: all four theorems and both lemmas "does not depend on any axioms". No sorry, no axiom declarations.

## Files
DECLARATION.md (declared before counting), README.md, counts.tsv (13 rows), Spots.lean, lean-toolchain. Each <200KB.
