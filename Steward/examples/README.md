`Quickstart.lean` — first FHIR/UCUM calls, grain fence, mEq policy pointer (root README).

# Examples

`Example.lean` — a worked example of the `steward` Lean package in use. Run it from the repository root with `lake env lean Steward/examples/Example.lean`.

`UCUMSmoke.lean` — 50 clinical codes + 7 expanded spellings, kernel-checked, failures printed. Run: `lake env lean examples/UCUMSmoke.lean` from `Steward/`.

`UCUMCompound.lean` — systematic compound-expression measurement over a declared generated universe (272,382 expressions: atom pairs/triples, prefixes, exponents, annotations, coefficients), parse/canonical/round-trip/convert rates with failures classified. Compiled exe: `lake build ucum-compound && ./.lake/build/bin/ucum-compound` from `Steward/`. Study: `paper/UCUM-COMPOUND-STUDY-2026-12-21.md`.

`UCUMClinicalCorpus.lean` — clinical real-world corpus denominator measurement: 187 distinct FHIR/LOINC-style expressions (173 clinical + 14 declared hard feed spellings), grouped, kernel-decided parse / pure canonical / idempotence / convert-to-self / fenced counts with failures named. Run: `lake env lean examples/UCUMClinicalCorpus.lean` from `Steward/` (about five minutes; per-group `decide`). Study: `docs/UCUM-CLINICAL-CORPUS-2026-12-22.md`.
