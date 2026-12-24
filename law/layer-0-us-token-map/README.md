# Law Steward — Layer 0: United States Constitution token map

Lean 4 package (`TokenMapUS/`) carrying the token map of the United
States Constitution: every token occurrence in the text, indexed by
unit and position, with the map's soundness and completeness proved
in Lean. Gated together with the U.S. r2 package in the combined
verdict `GATE-VERDICT-TOKENMAP-AND-US-R2-2026-12-22.md` in this
folder.

- **Package of record:** zip SHA-256
  `aa7cd08c6de66801a6606f4cbeff7f3034f68dbb14347a6afd475aa6e0983bdf`
- **Source pin:** the map's header carries the pin `4d85f1cb…`
  (the Congress.gov Literal Print) and the corrected census hash
  `fedd9ccc…b4a2`; `token-map-us.json` SHA-256 `8363516a…b3e1`
- **Theorems:** 215 — 215/215 "depend on no axioms"
- **Map:** 1,569 distinct tokens, 7,403 occurrences; the gate's
  independent reconstruction from the corrected census is identical
  to the shipped map
- **Forbidden tactics in sources:** sorry 0, native_decide 0
- **Toolchain:** Lean v4.12.0
- **Gate:** PASS, 2026-12-22 (Talitha)
