# Steward Lite — Kernel 2

Built by Beacon 2026-12-09 on David's order; independent gate by
Talitha (rebuild at Lean 4.12.0 pin, census zero, trio-only,
index re-measured by a second route).

Lite count: S = sum over letters of position x letter-value
(position from 1, frozen VALUE-TABLES v1 streams).
Pin = (letter count, S mod 1,000,003); packed = S_mod*1024 + L.

- `LITE-INDEX-2026-12-09.tsv` — 37,376 verses, all three houses.
  SHA-256 `26cce872f5efc576f6256bc454beda65d1b4a224185ff80b22fd9bfe70271f57`
- `StewardLite.lean` — definition + spot theorems (Genesis 1:1,
  Quran 1:1, Quran 37:94, Luke 6:37, transposition visibility),
  builds green on Lean 4.12.0 in under a second, no imports,
  no sorry, no axioms (`#print axioms`: none).

Measured (declared pins, Studies/STEWARD-LITE-STUDY-2026-12-09.md):
uniqueness 97.32% (pair 87.48%), transposition detection 99.92%,
single-letter 100%, word alteration 100%.

Layers: Lite index = public face; pair+streams = scholarly
layer; Tapestry = deep audit. K1 Scripture DOI
10.5281/zenodo.25025984. K2 DOI after Talitha's gate, on David's
word.
