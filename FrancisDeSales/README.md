# Francis de Sales — *Introduction to the Devout Life* (steward-counting kernel)

Steward counting is an exhibition of machinery from a P vs NP problem, not a solution claimed. Francis de Sales's writings belong to everyone.

## Freeze provenance
- Edition: Rivingtons translation, "Library of Spiritual Works for English Catholics" (series title in frozen file), dated **1876 by fingerprinting** in the queue survey, with **one citation giving 1885 — flagged**. The frozen CCEL file prints no edition year, and the CCEL info page (also frozen, see below) states no year or rights line; the date rests on the survey's fingerprinting. Either 1876 or 1885 is pre-1931, so the PD basis does not turn on it.
- Source: CCEL, https://ccel.org/ccel/desales/devout_life.all.html
- Downloaded 2026-12-13; frozen copy `~/workspace/saints-tail-work/FrancisDeSales/source.html` (835,701 bytes, not staged — over the 200KB staging limit). Info page frozen at `~/workspace/saints-tail-work/FrancisDeSales/info.html` (31,192 bytes, SHA-256 `c9523321a5215b74c633ee33dfc87cf2c6fc197c3795f8775a897add6ce66b19`).
- SHA-256 (source.html): `a5001d7a10fd8a92140d0244e9566869d2f59695932a8c1e0f752effdc30a1b7`
- PD basis: translation edition 1876 (or 1885), before 1931 either way; work first published 1609.
- Declaration written before counting: see `DECLARATION.md` (2026-12-13 08:43 UTC).

## Results vs bands (Beacon's bands)
Statement = chapter within part, Parts I–V (24 + 21 + 41 + 15 + 18). **n = 119.** Total counted letters 350,047; L range 434–10,151.

| Pin | Distinct | Uniqueness | Max class | Band | Verdict |
|---|---|---|---|---|---|
| Pair (L,T) | 119/119 | 100.00% | 1 | 85–100% | **PASS** |
| Lite (L, S mod 1000003) | 119/119 | 100.00% | 1 | 95–100% | **PASS** |

Collisions: **none** in either pin — no collision examples exist to report. Honest note on dose: L alone is distinct for 117 of 119 chapters, so uniqueness is carried largely by length; only two chapters share a length, and T separates them. No refrain/formula identity arises. The author's Preface is excluded by the statement rule (declared in DECLARATION.md), not silently dropped.

## Cleaning log (exact, per DECLARATION.md)
- Stripped CCEL site chrome and everything before Part I (series/title headings, Preface by the Author, CONTENTS) and after Part V Chapter XVIII (INDEX and CCEL index pages).
- 5 part headings and 119 chapter headings including chapter titles stripped (marking).
- File-wide strip counts: 358 page-break spans, 213 footnote-reference markers, 213 marginal footnote spans (editorial scripture-reference notes), 6 footnote blocks.
- Accented letters: none occurred in counted text (folding rule declared, never invoked).

## Verification
- Counted two independent ways: (1) `html.parser`-based extraction; (2) separately written regex/balancing extraction. Letter streams and all pins agreed **exactly** for all 119 chapters.
- Lean spot checks: `FrancisDeSalesSpots.lean` (4 shortest chapters by L, selection declared in file), Lean 4.12.0 core-only, Lite pins recomputed by `decide`. Verified 2026-12-13: `lean FrancisDeSalesSpots.lean` exit 0; P5-CH9, P3-CH41, P5-CH6, P2-CH3 each report "does not depend on any axioms".
- No sorry, no axiom declarations.

## Files
- `DECLARATION.md` — pins, statement rule, cleaning rules, bands, declared before counting.
- `counts.tsv` — per-chapter id (part-chapter), title, L, T, S mod 1000003, pair pin, Lite pin.
- `FrancisDeSalesSpots.lean`, `lean-toolchain` (`leanprover/lean4:v4.12.0`).
- This README. Frozen source held outside staging (see above); nothing pushed.
