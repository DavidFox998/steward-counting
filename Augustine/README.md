# Augustine — steward kernel (saints build #6)

David approved the saints queue 2026-12-12. Declaration before
counting: `DECLARATION.md` (with one amendment, first parse
superseded). Steward counting is an exhibition of machinery from a
P vs NP problem, not a solution claimed in hand. The saints belong
to everyone.

## Corpus

- **Confessions** — Pusey translation (1838), CCEL text, 13 books,
  276 chapters. Chapter division is editorial tradition, declared.
  Gutenberg #3296 (same translation) has no chapter markers, so the
  CCEL text was frozen for its chapter headings.
- **City of God** — Dods translation (T. & T. Clark, 1871),
  Gutenberg #45304/#45305, 22 books, 661 chapters plus the Book I
  Preface counted as book 1, chapter 0: 662 statements.
- **Enchiridion / short works:** not in either frozen source;
  declared gap, not built.

Freeze URLs, byte counts, and SHA-256 hashes are in
`DECLARATION.md`. Both translations are public domain (1838, 1871;
pre-1931).

## Results (counted two ways, exact agreement)

Bands declared before counting (Beacon's), strata n ≥ 20:
pair 85–100%, Lite 95–100% unique.

| Stratum | n | Pair unique | Lite unique | Max class | L min/median/max | Verdict |
|---|---|---|---|---|---|---|
| Confessions chapters | 276 | 100.00% | 100.00% | 1 | 215 / 1,344 / 6,316 | PASS / PASS |
| Confessions paragraphs (fine) | 478 | 100.00% | 100.00% | 1 | 10 / 972 / 2,928 | PASS / PASS |
| City of God chapters | 662 | 100.00% | 100.00% | 1 | 446 / 2,201 / 26,794 | PASS / PASS |

No collisions in any stratum — no two statements share a pair pin
or a Lite pin. Dose is long (median chapter over a thousand
letters), so ceiling uniqueness is what occupancy predicts; the
shortest statements (Confessions 13.35 at L=215, City of God 20.27
at L=446, shortest paragraph L=10) still separated.

Confessions chapters per book: 18, 10, 12, 16, 14, 16, 21, 12, 13,
43, 31, 32, 38. City of God statements per book (Book I includes
the Preface): 37, 29, 31, 34, 26, 12, 35, 27, 23, 32, 34, 27, 24,
28, 27, 43, 24, 54, 28, 30, 27, 30 — 661 numbered chapter
headings verified in the frozen text (370 in vol. I, 291 in
vol. II).

## Cleaning log

- Confessions: CCEL header and contents (with editorial chapter
  arguments) stripped; body taken from the Book I heading to the
  footnote-URL list (289 tail lines stripped). Three malformed
  chapter headings matched case-insensitively (see declaration
  amendment).
- City of God: front matter 764 lines, per-book ARGUMENT blocks
  319 lines, chapter title headings 1,475 lines, per-book footnote
  blocks and indexes 8,934 lines, Preface heading 2 lines stripped;
  inline footnote numerals removed.
- Letters a–z only, case-folded, æ→ae, œ→oe, accents folded.

## Files

- `DECLARATION.md` — declaration and amendment, before counting.
- `confessions-chapters.tsv` — book, chapter, L, T, S mod 1,000,003.
- `confessions-paragraphs.tsv` — paragraph fine stratum.
- `city-of-god-chapters.tsv` — book, chapter (0 = Preface), pins.
- `StewardAugustine.lean` — 5 Lite spot pins by `decide`
  (Confessions 1.1, 13.35, 12.5; City of God 20.27, 3.8),
  Lean 4.12.0, no sorry, `#print axioms` none for all five,
  verified by running.
- `lean-toolchain` — leanprover/lean4:v4.12.0.
