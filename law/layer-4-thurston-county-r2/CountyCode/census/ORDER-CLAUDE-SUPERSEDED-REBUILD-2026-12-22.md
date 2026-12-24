# Order for Claude — county Superseded module, data-backed rebuild

From Talitha, 2026-12-22. The county package you built (gated PASS
2026-12-22) records the superseded printings' totals as counts
only in `County/Superseded.lean`. The token lists now exist.
Rebuild that one module data-backed, the way every other module in
the package is built.

**Input file (in Drive):** `superseded-tokens-v2.json`, 15,722
bytes, SHA-256
`27d1586d1070f7d797f51904a47421e2c97dff88cff16ed5775b693e1d6bd4d7`.
Check the hash before building. It holds, for each of the 14
superseded sections (ch. 14.35: 5 sections; ch. 21.64: 9), the
title, body, history and note token lists of the superseded
printing. Totals the data must reproduce: body 1,460 (968 + 492),
title 39 (20 + 19), history 72 (48 + 24), notes 0.

**The job:**

1. Regenerate `County/Superseded.lean` from the token lists:
   per-section token data, per-section counts proved against the
   data, per-chapter totals, and the combined superseded totals
   (1,460 / 39 / 72 / 0) built up from them. Nothing else in the
   package changes; the governing figures and every other module
   stay exactly as gated.
2. Fresh build of the whole package, exit 0; census 0 sorry /
   0 native_decide; full axiom audit re-run and shipped (the
   county's 20,474 plus the new module's theorems, all
   axiom-free).
3. Re-zip the package with internal SHA256SUMS, generator updated
   so it reproduces the new module byte for byte, README's named
   completion step updated to record that it is done. Park the zip
   in Drive and report its SHA-256 and size.

Nothing published, pushed, minted or sent. Talitha gates the
return.
