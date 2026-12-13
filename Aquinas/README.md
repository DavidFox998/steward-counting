# Aquinas — Summa Theologiae Part I (Prima Pars)

Build #3 in the saints queue David approved 2026-12-12. Declaration
written before counting: `DECLARATION.md` (2026-12-13 00:20 PST).
Steward counting is an exhibition of machinery from a P vs NP problem,
not a solution claimed in hand. The saints belong to everyone.

## Freeze

Project Gutenberg eBook #17611, *Summa Theologica, Part I*, downloaded
2026-12-13 from https://www.gutenberg.org/cache/epub/17611/pg17611.txt —
2,911,941 bytes, SHA-256
`c9443221a31768991db4bbe37e6ed035b278143a6728af64dc8ba0cf8e79154d`.
Translation by the Fathers of the English Dominican Province, Benziger
Brothers, fascicles 1911–1925: pre-1931, US public domain. Supplement
not in this build (posthumous compilation, own stratum later). Latin
stratum not in this build.

## Structure as frozen

119 questions, **584 articles** — exactly as expected. Reconciled:
582 article header lines + Q.71 and Q.72, single-article questions
with no article header. Source defects printed, not repaired: Q.116's
`QUESTION 116` header line is absent (title and articles present);
7 bracket tags repeat the previous article's number; one tag reads
`[I, Q. 4, Art. 4]` inside Q.42; five `[I. Q. …]`, one `[Q. 98, …]`,
one `Art 1`, one `A. 6`. Article identity is by position.

## Results (counted two ways, exact agreement, zero pin mismatches)

| Stratum | n | Pair unique | Lite unique | Band | Verdict |
|---|---|---|---|---|---|
| Articles | 584 | 584 (100.00%) | 584 (100.00%) | pair 90–100, Lite 95–100 | PASS / PASS |
| Respondeo only | 580 | 580 (100.00%) | 580 (100.00%) | pair 85–100, Lite 95–100 | PASS / PASS |
| Function segments | 4,963 | 4,893 (98.59%) | 4,955 (99.84%) | unbanded | — |
| Question prologues | 119 | 119 (100.00%) | 119 (100.00%) | unbanded | — |

Max collision class: articles 1, respondeo 1, prologues 1; function
segments pair 5, Lite 4. Article dose: L min 1,218 / median 3,283.5 /
max 11,296 letters; 2,123,871 letters counted in articles. Respondeo
dose: L min 163 / median 1,125.5 / max 8,320.

Honest reading: at this dose (median article ≈ 3,300 letters) ceiling
uniqueness is what occupancy predicts; the article and respondeo
passes confirm separation, they do not stress the pins. The
informative stratum is the function segments, where collisions occur
and are mostly identity: the largest pair class (5) is the sed-contra
refrain "Suffices the authority of Scripture" (Q.69 A.1, Q.70 A.1,
Q.70 A.2, Q.71 A.1, Q.72 A.1 — same statement, same pin, correct).
By function: objections pair 99.29% / Lite 100.00% (n=1,967); replies
99.62% / 99.95% (n=1,843); sed contra 98.43% / 99.13% (n=573);
respondeo 100% / 100% (n=580).

## Exclusions and caveats, printed

- Respondeo stratum n=580, not 584: four articles' respondeo does not
  open with the printed marker `_I answer that,_` (Q.68 A.2 "I answer
  with Augustine…", Q.74 A.3, Q.91 A.4, Q.108 A.8 — genuine textual
  variants). Excluded per declaration, never hand-cut. In the function
  stratum their respondeo text is absorbed into the preceding segment.
- 11 articles have no sed-contra segment under the printed markers
  (listed in the build log; e.g. Q.10 A.1, Q.39 A.8).
- Bracketed editorial corrections and 115 inline footnote markers
  `[*…]` counted as printed, per declaration.
- Question prologues counted as their own stratum, never merged with
  articles.

## Files

- `DECLARATION.md` — declaration before counting.
- `summa1-articles.tsv` — 584 article pins (L, T, S mod 1,000,003).
- `summa1-respondeo.tsv` — 580 respondeo pins.
- `summa1-functions-1.tsv`, `summa1-functions-2.tsv` — 4,963 function
  segment pins.
- `summa1-prologues.tsv` — 119 prologue pins.
- `StewardAquinas.lean` — 5 spot Lite pins by `decide` (3 articles,
  2 respondeos), Lean 4.12.0, `#print axioms` none for all five,
  verified by running. `lean-toolchain` pins v4.12.0.

Table a1z26 declared; pair pin (L, T), Lite pin (L, S mod 1,000,003),
S = Σ position × value.
