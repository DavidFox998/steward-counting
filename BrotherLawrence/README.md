# Brother Lawrence — *The Practice of the Presence of God* (steward-counting kernel)

Steward counting is an exhibition of machinery from a P vs NP problem, not a solution claimed. Brother Lawrence's writings belong to everyone.

## Freeze provenance
- Edition: Fleming H. Revell Company, New York/Chicago/Toronto (title page in frozen file). The queue survey dates this Revell edition **1895**; no year is printed on the transcribed title page — flagged honestly: the 1895 date rests on the survey, not on the frozen file itself. Either way the edition is pre-1931.
- Source: Project Gutenberg #13871, plain text https://www.gutenberg.org/cache/epub/13871/pg13871.txt (the `files/13871/13871-8.txt` path returns 404; cache/epub text used). Gutenberg #5657 (©2002) and the CCEL Epworth copy deliberately not used.
- Downloaded 2026-12-13; frozen copy `~/workspace/saints-tail-work/BrotherLawrence/source.txt` (80,593 bytes).
- SHA-256: `1f4df307f62f2be596e4be48afce14067cea1a1f54c957639087386b180716e9`
- PD basis: Revell edition pre-1931 (1895 per survey); work 17th century; Gutenberg header in file (eBook #13871).
- Declaration written before counting: see `DECLARATION.md` (2026-12-13 08:43 UTC).

## Results (unbanded record)
Statement = conversation or letter as printed: 4 conversations (Beaufort's witness-recorded notes) + 15 letters (Lawrence's own). **n = 19**, so under Beacon's bands this kernel is **unbanded** — figures recorded, no PASS/FAIL. Total counted letters 43,927; L range 1,047–6,124.

| Pin | Distinct | Uniqueness | Max class |
|---|---|---|---|
| Pair (L,T) | 19/19 | 100.00% | 1 |
| Lite (L, S mod 1000003) | 19/19 | 100.00% | 1 |

Per stratum: conversations 4/4 distinct in both pins; letters 15/15 distinct in both pins. Collisions: **none** — no examples exist. Honest note: L alone is already distinct for all 19 statements; at this dose and n, uniqueness is carried by length and is weak evidence about the pins.

## Cleaning log (exact, per DECLARATION.md)
- Gutenberg header/footer stripped; title page + PREFACE stripped (1,896 chars before FIRST CONVERSATION); section headings CONVERSATIONS./LETTERS. stripped; 19 statement headings stripped (marking).
- Closing NOTES section stripped (550 chars, 4 editorial notes); 4 inline note markers `[1]`–`[4]` removed (digits only).
- In-body salutations, addressee lines, dates, and sign-offs counted as printed. Gutenberg italic underscores ignored as non-letters.
- Accented letters: none occurred in counted text.

## Verification
- Counted two independent ways: (1) regex-split extraction; (2) separately written line-based state machine. Letter streams and all pins agreed **exactly** for all 19 statements.
- Lean spot checks: `BrotherLawrenceSpots.lean` (two shortest conversations + two shortest letters by L, selection declared in file), Lean 4.12.0 core-only, Lite pins recomputed by `decide`. Verified 2026-12-13: `lean BrotherLawrenceSpots.lean` exit 0; CONV-3, CONV-1, LETTER-10, LETTER-14 each report "does not depend on any axioms". (Value lists chunked at 800 entries: a single ~2,400-entry `decide` recursion stack-overflows; chunk offsets preserve positions exactly, declared in the file.)
- No sorry, no axiom declarations.

## Files
- `DECLARATION.md` — pins, statement rule, cleaning rules, bands, declared before counting.
- `counts.tsv` — per-statement id (CONV/LETTER stratum declared), title, L, T, S mod 1000003, pair pin, Lite pin.
- `BrotherLawrenceSpots.lean`, `lean-toolchain` (`leanprover/lean4:v4.12.0`).
- This README. Frozen source held in the work directory (see above); nothing pushed.
