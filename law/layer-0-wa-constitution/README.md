# Law Steward — Layer 0: Washington State Constitution

Lean 4 package (`LawSteward/`) carrying the word census of the
Washington State Constitution as theorems: every section's text is
stored in the package, and the census totals are proved against the
settled gate census. This is return 2, the gated package; return 1
failed the gate narrowly on census classification only (seven
sections, kind labels across the body/apparatus line) and was
regenerated. The full record is in `GATE-VERDICT.md`.

- **Package of record:** return 2 zip, SHA-256
  `8f804f7c88d7e9f4623c626b9ac37dc3dcdf653d63e824e86d74db84d576a71d`
- **Theorems:** 640 — 640/640 "do not depend on any axioms"
  (axiom-free, per the gate's independent audit)
- **Census:** 276 sections; body 32,594; apparatus 25,962; word
  inventory 58,556; census diff against the settled gate census: 0
- **Forbidden tactics in sources:** sorry 0, native_decide 0, axiom
  declarations 0
- **Toolchain:** Lean v4.12.0
- **Gate:** PASS, 2026-12-21 (Talitha)
