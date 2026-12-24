# Law Steward — Layer 4: Thurston County Code (r2, Superseded rebuild)

Lean 4 package (`CountyCode/`) — the r1 county package rebuilt with
the Superseded chapters carried as token data, completing the step
named at the r1 gate. Among the Lean data modules, only
`County/Superseded.lean` differs from r1; every other generated
module is byte-identical to the gated r1 package. The full record
is in `GATE-VERDICT.md`.

- **Package of record:** `county-code-2026-12-22.zip` (r2), SHA-256
  `579f6cb6764272b3542fd76e24b728669c590e0a7693f201daf0901c08ae4acc`
- **Census of record:** `census.json` `978430dc…`, body tokens
  `0413015b…`, apparatus tokens `5c3b33cf…`, superseded tokens
  `27d1586d…` — all the gated census hashes
- **Theorems:** 20,545 — every one "does not depend on any axioms";
  the gate's audit output is byte-identical to the shipped
  `audit-axioms.out`
- **Superseded data:** 14 sections in 2 chapters; titles 39; body
  1,460; history 72; combined 1,571
- **Forbidden tactics in sources:** sorry 0, native_decide 0
- **Toolchain:** Lean v4.12.0
- **Gate:** PASS, 2026-12-23 (Talitha)
