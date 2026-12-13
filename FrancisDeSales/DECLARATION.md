# Declaration — Francis de Sales, *Introduction to the Devout Life*

**Declared:** 2026-12-13 08:43 UTC, before counting. **Builder:** Beacon (subagent, saints tail batch). **Order:** David, 2026-12-12, "as much as we can."

## Work and edition (frozen)
- Francis de Sales (1567–1622), *Introduction to the Devout Life* (1609), English translation.
- Edition: Rivingtons translation, "Library of Spiritual Works for English Catholics" (series title in frozen file), dated **1876 by fingerprinting** in the queue survey, with **one citation giving 1885 — flagged**: either date is pre-1931, so the PD basis does not turn on it; the exact year is not printed in the frozen CCEL file and is not asserted here beyond the survey's fingerprinting.
- Source: CCEL, https://ccel.org/ccel/desales/devout_life.all.html
- Downloaded 2026-12-13. Frozen copy: `~/workspace/saints-tail-work/FrancisDeSales/source.html` (not staged; >200KB). CCEL info page also frozen at `~/workspace/saints-tail-work/FrancisDeSales/info.html` (it states no edition year/rights line — logged honestly in README).
- SHA-256 (source.html): `a5001d7a10fd8a92140d0244e9566869d2f59695932a8c1e0f752effdc30a1b7`; size 835,701 bytes.
- PD basis: translation edition 1876 (or 1885 per the one citation), before 1931 either way; underlying work 1609.

## Statement rule (the work's own marking)
One statement = one **chapter within its part**, Parts I–V as printed (expected 24+21+41+15+18 = 119 chapters). Part headings are group markers, not statements. The author's Preface is not a chapter and is excluded (declared, not silently dropped).

## Table and pins (house standard)
- Letters a–z only, case-folded; accented letters folded to base letter (declare: any occurrence logged); all other characters ignored. Values a1z26 (a=1 … z=26).
- Pair pin = (L, T): L = letter count, T = sum of values.
- Lite pin = (L, S mod 1000003): S = Σ i·value, i 1-based position in the letter stream.
- Uniqueness % = distinct pins / n × 100. Max class = largest collision group.

## Cleaning rules (exact)
Counted: body paragraphs under each CHAPTER heading, in printed order.
Stripped, with counts logged in README:
1. CCEL site chrome (head, scripts, navigation) and everything before PART I (series/title headings, Preface by the Author, CONTENTS).
2. Everything after Part V Chapter XVIII body (INDEX and CCEL index pages).
3. PART headings and CHAPTER headings including chapter titles (marking, not statement).
4. Page-break spans (`span.pb`, printed page numbers), footnote reference markers (`sup.Note`), marginal footnote spans (`span.mnote`, containing the editorial scripture-reference notes), and footnote blocks (`div.footnotes`).
HTML tags/entities resolved to text before letter extraction.

## Bands (Beacon's bands, attributed as such)
n ≥ 20: pair uniqueness 85–100%, Lite uniqueness 95–100%. n < 20: unbanded record. Expected n=119, so banded.

## Verification
Counted two independent ways (two separately written scripts; second recounts from an independently extracted letter stream) with exact agreement required. Lean 4.12.0 core-only spot checks (3–5 chapters) recompute Lite pins by `decide`, `#print axioms` must report no axioms. No sorry, no axiom declarations.

## Framing
Steward counting is an exhibition of machinery from a P vs NP problem, not a solution claimed. Francis de Sales's writings belong to everyone.
