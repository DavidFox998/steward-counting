# Julian of Norwich — *Revelations of Divine Love* (steward-counting kernel)

Steward counting is an exhibition of machinery from a P vs NP problem, not a solution claimed. Julian's writings belong to everyone.

## Freeze provenance
- Edition: Grace Warrack (ed.), Methuen & Company, London, **1901** (title page in frozen file: "A version from the MS. in the British Museum … London 1901").
- Source: Project Gutenberg #52958, https://www.gutenberg.org/files/52958/52958-h/52958-h.htm
- Downloaded 2026-12-13; frozen copy `~/workspace/saints-tail-work/JulianOfNorwich/source.htm` (604,586 bytes, not staged — over the 200KB staging limit).
- SHA-256: `c615d17913a68bab580735e0b223ef40494ceae0b66f6ca2876f1577a652947a`
- PD basis: edition published 1901, before 1931; work recorded 1373.
- Declaration written before counting: see `DECLARATION.md` (2026-12-13 08:43 UTC).

## Results vs bands (Beacon's bands)
Statement = chapter as printed (CHAPTER I–LXXXVI). **n = 86.** Total counted letters 210,398; L range 679–17,343 (Chapter LI, the lord-and-servant chapter, is by far the longest).

| Pin | Distinct | Uniqueness | Max class | Band | Verdict |
|---|---|---|---|---|---|
| Pair (L,T) | 86/86 | 100.00% | 1 | 85–100% | **PASS** |
| Lite (L, S mod 1000003) | 86/86 | 100.00% | 1 | 95–100% | **PASS** |

Collisions: **none** in either pin — no collision examples exist to report. Honest note on dose: at chapter length, L alone is already distinct for all 86 chapters (86 distinct lengths), so uniqueness here is carried largely by length; the pins are not stress-tested by this corpus. No refrain/formula identity arises.

## Cleaning log (exact, per DECLARATION.md)
- Stripped everything before CHAPTER I (title page, Contents, Notes on Manuscripts and Editions, Note as to two Julians, Introduction Parts I–III) and after Chapter LXXXVI body (Postscript by a Scribe, Glossary).
- 86 chapter headings stripped (marking); 17 group headings stripped (16 Revelation headings + "Anent certain points…"; verified no body text sits between a group heading and the next chapter).
- 86 centered scribe-title paragraphs stripped (one per chapter; probably an early scribe's per the Postscript, not Julian's).
- File-wide strip counts: 275 page-number spans, 391 footnote-anchor links, 391 footnote bodies.
- Bracketed editorial insertions inside body text counted as printed (part of the Warrack reading text).
- Accented letters: none occurred in counted text (folding rule declared, never invoked).

## Verification
- Counted two independent ways: (1) `html.parser`-based extraction; (2) separately written regex/balancing extraction. Letter streams and all pins agreed **exactly** for all 86 chapters.
- Lean spot checks: `JulianSpots.lean` (4 shortest chapters by L, selection declared in file), Lean 4.12.0 core-only, Lite pins recomputed by `decide`. Verified 2026-12-13: `lean JulianSpots.lean` exit 0; chapters 84, 29, 26, 85 each report "does not depend on any axioms".
- No sorry, no axiom declarations.

## Files
- `DECLARATION.md` — pins, statement rule, cleaning rules, bands, declared before counting.
- `counts.tsv` — per-chapter id, title, L, T, S mod 1000003, pair pin, Lite pin.
- `JulianSpots.lean`, `lean-toolchain` (`leanprover/lean4:v4.12.0`).
- This README. Frozen source held outside staging (see above); nothing pushed.
