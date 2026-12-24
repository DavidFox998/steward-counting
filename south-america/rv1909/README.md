# South America — Reina-Valera 1909 (Spanish)

Lean 4 build of the whole Reina-Valera 1909 Bible: the pinned text
is stored in the package and the census is proved as theorems, one
per verse, chapter and book, with the totals composed in Lean. The
full record is in `GATE-VERDICT.md`; the per-book theorem list is
`THEOREMS-PER-BOOK.md`.

- **Package of record:** `steward-rv1909-2026-12-23.zip`, SHA-256
  `273f53b891525995f18c6d34b5ba79b3dfc48a941c0ae3c75bfee5de4cfa33b4`
- **Theorems:** 35,096 audited — not axiom-free: 0; sorry: 0 tokens
  in sources
- **Counts:** 66 books, 1,189 chapters, 31,084 verses, 703,631 words
- **Witnesses:** the two witnesses agree word for word in all 66
  books; 15 empty verse markers in the eBible copy and 3
  verse-boundary disagreements stand printed in the census
  (boundary_disagreements), unresolved — settling them needs an
  actual 1909 printing. Independence caveat: the GitHub witness is
  almost certainly a conversion of the same eBible file.
- **Gate run:** regeneration reproduced all 143 derived files byte
  for byte from the pinned sources; build exit 0
- **Toolchain:** Lean 4.12.0
- **Gate:** PASS, 2026-12-23 (Talitha)
