# Aquinas — Summa Theologiae Part I (Prima Pars): Declaration

Declared 2026-12-13 00:20 PST, before counting. Build #3 in the saints
queue David approved 2026-12-12 ("Let's do the Saints. As much as we
can."). Steward counting is an exhibition of machinery from a P vs NP
problem, not a solution claimed in hand. The saints belong to everyone.

## Freeze

- Source: Project Gutenberg eBook #17611, *Summa Theologica, Part I
  (Prima Pars)*, https://www.gutenberg.org/cache/epub/17611/pg17611.txt
  downloaded 2026-12-13. Release date Jan 26, 2006; most recently
  updated Jan 3, 2021, per the file header.
- Frozen file: 2,911,941 bytes, SHA-256
  `c9443221a31768991db4bbe37e6ed035b278143a6728af64dc8ba0cf8e79154d`.
- Translation: Fathers of the English Dominican Province (largely
  Laurence Shapcote), Benziger Brothers, fascicles 1911–1925 — all
  pre-1931, US public domain. The Gutenberg header itself states the
  work is not protected by US copyright. Electronic edition produced by
  Sandra K. Perry with corrections/supplementation by David McClamrock;
  bracketed corrections against a Latin text are the electronic
  editor's, declared in his Note and counted as printed (see cleaning).
- Scope: Part I only. Supplement NOT in this build (posthumous
  compilation, own stratum later, David's word). Latin stratum not in
  this build. New Advent not used (its ©2000 revisions unassessed);
  CCEL 1947 reprint apparatus not used.

## Structure as frozen (verified before counting)

- 119 questions expected; 118 `QUESTION n` headers present — Q.116's
  header line is absent in the source (title "ON FATE" and its articles
  are present). Source defect, printed, not repaired.
- 584 articles expected; reconciled exactly: 582 article header lines
  (`FIRST ARTICLE [I, Q. n, Art. m]` and variants) + Q.71 and Q.72,
  single-article questions with no article header. Every article,
  including Q.71/Q.72, carries an `Objection 1:` marker (584 total).
- Bracket-tag defects in source, printed not repaired: 7 tags repeat
  the previous article's number (e.g. "NINTH ARTICLE [I, Q. 19,
  Art. 8]"), one tag reads `[I, Q. 4, Art. 4]` inside Q.42, five tags
  read `[I. Q. …]`, one `[Q. 98, Art. 1]`, one `Art 1`, one `A. 6`.
  Article identity in this build is by position (question, ordinal
  within question), not by the bracket tag.

## Statement rules (declared before counting)

- **Primary stratum — article.** Statement = one article, Aquinas's
  own self-delimiting unit. Text = article title line ("Whether …?")
  through the last reply, excluding the header line and the
  `_______________________` separators. Q.71/Q.72: the whole question
  body after the prologue is the single article (no title line in
  source). Expected n = 584.
- **Secondary stratum — respondeo only.** Statement = the
  `_I answer that,_` segment of each article, his voice separated
  from the objections he rejects: from that marker to the first
  `Reply Obj.` or article end, marker words excluded. Articles whose
  respondeo marker deviates from `_I answer that,_` are listed; if a
  respondeo cannot be segmented mechanically it is excluded from this
  stratum and listed, never hand-cut. Expected n ≤ 584.
- **Fine stratum — function segments.** Statement = one function
  segment within an article, delimited by the printed markers
  `Objection 1:` / `Obj. n:` / `_On the contrary,_` /
  `_I answer that,_` / `Reply Obj. n:`, marker words excluded,
  multi-paragraph segments kept whole. Labelled by function
  (objection / sed-contra / respondeo / reply). Never merged with the
  article or respondeo strata.
- **Question prologues** (question title, "(In X Articles)", points of
  inquiry, transitional text before the first article) are NOT counted
  in article statements. They are logged and counted as their own
  unbanded prologue stratum, never merged.

## Table and pins

- Table a1z26 (a=1 … z=26), declared. Letters only, case-folded;
  digits, punctuation, italics underscores ignored. Bracketed editorial
  corrections and inline footnote markers `[*…]` counted as printed —
  they are in the text flow of the frozen edition; occurrence count
  logged in results.
- Pair pin (L, T): L = letter count, T = sum of values.
  Lite pin (L, S mod 1,000,003): S = Σ position × value over the
  letter sequence.
- Counted two ways, exact agreement required.

## Bands (Beacon's, declared before counting)

- Articles: pair 90–100%, Lite 95–100% (long dose, n≈584).
- Respondeo: pair 85–100%, Lite 95–100%.
- Function segments and prologues: unbanded, reported as strata.

## Cleaning (declared)

Gutenberg header/footer outside the START/END markers excluded.
Dedication, electronic-edition note, and table of contents before
QUESTION 1 excluded. Header lines, separator rules, and question
headings excluded from article text as above. Nothing else stripped;
no spelling modernization; text counted as frozen.
