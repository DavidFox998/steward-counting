# Declaration — Julian of Norwich, *Revelations of Divine Love*

**Declared:** 2026-12-13 08:43 UTC, before counting. **Builder:** Beacon (subagent, saints tail batch). **Order:** David, 2026-12-12, "as much as we can."

## Work and edition (frozen)
- Julian of Norwich (1342/43–after 1416), *Revelations of Divine Love*, recorded anno Domini 1373.
- Edition: Grace Warrack (ed.), "A version from the MS. in the British Museum," Methuen & Company, London, **1901** (title page in frozen file).
- Source: Project Gutenberg #52958, https://www.gutenberg.org/files/52958/52958-h/52958-h.htm
- Downloaded 2026-12-13. Frozen copy: `~/workspace/saints-tail-work/JulianOfNorwich/source.htm` (not staged; >200KB).
- SHA-256: `c615d17913a68bab580735e0b223ef40494ceae0b66f6ca2876f1577a652947a`; size 604,586 bytes.
- PD basis: edition published 1901, before 1931; underlying work 14th century. Gutenberg header in file.

## Statement rule (the work's own marking)
One statement = one **chapter** as printed, CHAPTER I–LXXXVI, expected n=86. The sixteen Revelation headings are group markers between chapters, not statements.

## Table and pins (house standard)
- Letters a–z only, case-folded; accented letters folded to base letter (declare: any occurrence logged); all other characters ignored. Values a1z26 (a=1 … z=26).
- Pair pin = (L, T): L = letter count, T = sum of values.
- Lite pin = (L, S mod 1000003): S = Σ i·value, i 1-based position in the letter stream.
- Uniqueness % = distinct pins / n × 100. Max class = largest collision group.

## Cleaning rules (exact)
Counted: body paragraphs under each CHAPTER heading, in printed order, including bracketed editorial insertions inside body text as printed (e.g. "[had]", "[moment]") — they are part of the Warrack reading text.
Stripped, with counts logged in README:
1. Gutenberg header/footer and everything before CHAPTER I (title page, Contents, Notes on Manuscripts, Note as to two Julians, Introduction Parts I–III).
2. Everything after CHAPTER LXXXVI body (Postscript by a Scribe, Glossary, "[THE END.]").
3. CHAPTER headings and Revelation group headings themselves (marking, not statement).
4. The centered scribe-title paragraph immediately under each chapter heading (86 such paragraphs; per the Postscript these chapter titles are probably an early scribe's, not Julian's).
5. Page-number spans (`pagenum`, "[Pg N]"), footnote anchor links (`[n]`), and footnote bodies (`div.footnote`).
HTML tags/entities resolved to text before letter extraction.

## Bands (Beacon's bands, attributed as such)
n ≥ 20: pair uniqueness 85–100%, Lite uniqueness 95–100%. n < 20: unbanded record. Expected n=86, so banded.

## Verification
Counted two independent ways (two separately written scripts; second recounts from an independently extracted letter stream) with exact agreement required. Lean 4.12.0 core-only spot checks (3–5 chapters) recompute Lite pins by `decide`, `#print axioms` must report no axioms. No sorry, no axiom declarations.

## Framing
Steward counting is an exhibition of machinery from a P vs NP problem, not a solution claimed. Julian's writings belong to everyone.
