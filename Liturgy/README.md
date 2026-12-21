# Liturgy — the Psalter census series

A series of censuses of the Psalter, each built 2026-12-13 under a declaration fixed before counting, one folder per declared question: divine names, genre, vocabulary, verb stems, word fields, parallelism, refrains, seams, assignments, and more. Source throughout: Westminster Leningrad Codex (WLC) 4.20 text via the Open Scriptures Hebrew Bible (morphhb), frozen 2026-12-13 (SHA-256 `f8ca52eb…ec334`; WLC text public domain).

At this level: `PsalterLiturgy.lean` (the series' shared formalisation), `DuplicatesSelah.lean` with `RESULTS-DUPLICATES-SELAH.md` (duplicate verses and the Selah census), `RESULTS.md` (series results), and `AUDIT-2026-12-13.md` — an independent audit of the whole series by fresh extraction, not reusing the builds' code. Each subfolder carries its own declaration, extraction, data, Lean formalisation and results.
