# Law Steward — Layer 1: Washington court rules (v3)

Lean 4 package (`CourtRules/`) carrying the census of the
Washington court rules as theorems — the regenerated v3 package,
built against the corrected v3 census (rule numbers are labels; ER
Comment blocks are notes — the correction this package embodies).
It supersedes the first court-rules package, which was built
faithfully against the census as first issued. The full record is
in `GATE-VERDICT.md`.

- **Package of record:** `law-steward-court-rules-2026-12-22-v3.zip`,
  SHA-256
  `6cd211861504ed8e559c1414875cb06286c08931ac46f532872d9858b70f9605`
- **Census of record:** bundled census files byte-identical to the
  corrected v3 gate files (census `dfa55cd7…`)
- **Theorems:** 3,336 — 3,336/3,336 "depend on no axioms"; sorryAx
  nowhere
- **Figures proved:** statewide 600 rules; body 227,518; titles
  2,214; history 7,567; notes 9,363; Superior combined body 31,674;
  Superior individual body 32,038 (the two printings apart, neither
  governing); District body 2,613
- **Forbidden tactics in sources:** sorry 0, native_decide 0
- **Toolchain:** Lean v4.12.0
- **Gate:** PASS, 2026-12-22 (Talitha)
