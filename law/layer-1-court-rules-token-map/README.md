# Law Steward — Layer 1: court rules token map

Lean 4 package (`TokenMapRules/`) carrying the token map of the
Layer 1 court rules: every token occurrence across the rules,
indexed by unit and position (stream: title+body+hist+note,
positions 1-based, book order CrR, CrRLJ, ER, JuCR, RAP, RALJ, IRLJ,
GR, Superior combined, Superior individual, District). The full
record is in `GATE-VERDICT.md`.

- **Package of record:** zip SHA-256
  `0e95cedef1ab273ddd2c8e02dd954faffa876eac27f6a3fa90a948d549571c75`;
  shipped `token-map-rules.json` SHA-256 `53944068…`
- **Theorems:** 4,110 — every one axiom-free; the gate's own audit
  output is byte-identical to the shipped `audit-axioms.out`
- **Map:** 793 units; 316,403 occurrences; 18,234 distinct tokens;
  the gate's independent reconstruction from the five gated v3
  census files is identical to the shipped map
- **Forbidden tactics in sources:** sorry 0, native_decide 0
- **Toolchain:** Lean v4.12.0
- **Gate:** PASS, 2026-12-23 (Talitha)
