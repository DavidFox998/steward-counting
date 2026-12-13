# Declaration — Brother Lawrence, *The Practice of the Presence of God*

**Declared:** 2026-12-13 08:43 UTC, before counting. **Builder:** Beacon (subagent, saints tail batch). **Order:** David, 2026-12-12, "as much as we can."

## Work and edition (frozen)
- Brother Lawrence (Nicholas Herman of Lorraine, 1614–1691), *The Practice of the Presence of God the Best Rule of a Holy Life*: conversations recorded by M. Beaufort and letters, translated from the French.
- Edition: Fleming H. Revell Company, New York/Chicago/Toronto (title page in frozen file; queue survey dates this Revell edition **1895**; no year printed on the title page as transcribed — flagged in README).
- Source: Project Gutenberg #13871, plain text https://www.gutenberg.org/cache/epub/13871/pg13871.txt (the `files/13871/13871-8.txt` path 404s; cache/epub text used). Gutenberg #5657 (©2002) and the CCEL Epworth copy deliberately NOT used.
- Downloaded 2026-12-13. Frozen copy: `~/workspace/saints-tail-work/BrotherLawrence/source.txt`.
- SHA-256: `1f4df307f62f2be596e4be48afce14067cea1a1f54c957639087386b180716e9`; size 80,593 bytes.
- PD basis: Revell edition pre-1931 (1895 per queue survey); underlying work 17th century; Gutenberg header in file (eBook #13871, released 2004, updated 2024 — transcription dates, not edition dates).

## Statement rule (the work's own marking)
One statement = one **conversation or letter as printed**: FIRST–FOURTH CONVERSATION (4) + FIRST–FIFTEENTH LETTER (15), expected n=19. Conversations are witness-recorded (Beaufort's notes of Lawrence's speech); letters are Lawrence's own. Both strata declared in the TSV ids (CONV/LETTER), counted together as the printed book's statements, with per-stratum figures also reported.

## Table and pins (house standard)
- Letters a–z only, case-folded; accented letters folded to base letter (declare: any occurrence logged); all other characters ignored (including Gutenberg italic underscores `_`). Values a1z26 (a=1 … z=26).
- Pair pin = (L, T): L = letter count, T = sum of values.
- Lite pin = (L, S mod 1000003): S = Σ i·value, i 1-based position in the letter stream.
- Uniqueness % = distinct pins / n × 100. Max class = largest collision group.

## Cleaning rules (exact)
Counted: body text under each conversation/letter heading, in printed order, including in-body salutations, addressee lines (e.g. "_To the Reverend_--"), dates, and sign-offs ("I am, in our LORD, yours, &c.") as printed.
Stripped, with counts logged in README:
1. Gutenberg header (before `*** START OF ... ***`) and footer/license (after `*** END OF ... ***`).
2. Title page and PREFACE (editorial), and the section headings CONVERSATIONS. / LETTERS.
3. The conversation/letter headings themselves (marking, not statement).
4. The closing NOTES section (4 editorial notes after the Fifteenth Letter) and inline note markers `[1]`–`[4]` (digits only; no letters, but removed as editorial).

## Bands (Beacon's bands, attributed as such)
n ≥ 20: pair uniqueness 85–100%, Lite uniqueness 95–100%. n < 20: **unbanded record**. Expected n=19, so this kernel is unbanded; uniqueness figures are recorded without a PASS/FAIL.

## Verification
Counted two independent ways (two separately written scripts; second recounts from an independently extracted letter stream) with exact agreement required. Lean 4.12.0 core-only spot checks (3–5 statements) recompute Lite pins by `decide`, `#print axioms` must report no axioms. No sorry, no axiom declarations.

## Framing
Steward counting is an exhibition of machinery from a P vs NP problem, not a solution claimed. Brother Lawrence's writings belong to everyone.
