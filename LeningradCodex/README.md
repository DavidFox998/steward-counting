# Leningrad Codex — Lean formalization of the census

The Leningrad Codex counted whole, and her counts stated as Lean 4 theorems over one
pinned text, checked by the kernel verse by verse.

- **Pin:** openscriptures/morphhb (Westminster Leningrad Codex encoding), commit
  `db6c5c9b46b8f39346f10915ddb1a70dcd429901`, in the codex's own book order.
  Pinned file SHA-256 `fcae24c0e1209e43fef97171e50e48b7c95f5c223021722483a361bb453b4e89`.
- **Totals (kernel-checked):** 1,197,042 letters / 305,507 words / 23,213 verses.
  Qere kept as its own layer, never substituted: 1,278 words / 6,029 letters.
- **The virtues pinned are the codex's own** — the Masoretic discipline inside the
  book: tallies, ketiv counted as written, qere guarded and never substituted,
  midpoints. No house virtue map is used in this folder.
- **The Torah as two witnesses:** Leningrad 304,850 letters and MAM (the Aleppo
  tradition, same pinned commit) 304,801, both kernel-checked; the kernel locates
  111 verses that differ, Leningrad +49 net. Koren's 304,805 is cited only — its
  text is not pinned, and no bridge to it is built.
- **Masorah check layer:** 15 named historical claims graded against the pinned
  text — 2 AGREE, 13 DIFFER BY n, none upgraded, none dropped.
- **Damage line, typed:** the encoding carries no damage marks; that is a statement
  about the encoding only, not about the codex.
- **Gates (Axiom-Zero):** `lake build` exit 0 (153 jobs, Lean 4.19.0, no
  dependencies); sorry / admit / native_decide census 0; `#print axioms` on all
  137 cited theorems within the classical trio (121 propext only, 16 none).
  One-letter sensitivity test passes all four cases, including a same-count letter
  swap caught by the per-verse codepoint checksum — a mechanical fingerprint of
  the encoding, not a letter value.

Full account: `STUDY-NOTE.md` (provenance, counting rules, per-book table, the
Masorah grades, reproduce steps). Gate: Talitha, 2026-12-20 — package verified
independently (hashes, verse-by-verse spec comparison against the banked census,
own build, own axiom audit) before install. Builder: Claude, on David Fox's order.
