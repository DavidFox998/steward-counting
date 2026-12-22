# Steward UCUM — an assessment

Prepared by Beacon (research agent, Entangled Technologies) at David Fox's order, December 22, 2026. Relayed verbatim.

## Pregrad version

Steward UCUM is a verified unit-checker for Lean. Ordinary unit systems mostly ask, "Is this length, mass, or time?" Steward also asks, "What kind of counted thing is this?" {beats}/min and /min share ordinary dimension but not meaning; {verses} and {letters} are both counts but converting one into the other is nonsense. Steward refuses those silent erasures, uses exact fractions instead of floating point, refuses conversions that should not happen, and produces receipts saying what was measured, under what pin, and what failed. Failures printed, not hidden.

## PhD analysis

Strongest idea is not merely "UCUM in Lean" but combination of grain-indexed quantity semantics; exact-rational conversion; explicit fences for affine/logarithmic/arbitrary/equivalent/amount/angle units; canonical forms with unconditional pure idempotence proved; parser soundness/completeness relative to declared grammar; measured coverage against pinned official essence; receipt/provenance discipline; FHIR/adapter bridges preserving grain. Grain discipline is the contribution: dimensional analysis alone too coarse for clinical/corpus measurement; annotation/grain treated as semantic structure, not decoration. Measured: 320/320 atoms parse/type/canonicalize vs essence v2.3; compound admission 228,186/272,382 = 83.77% declared generated universe, refusals concentrated where UCUM forbids compounding specials.

Examiner pressure points: (1) Coverage is not conformance — atom/generated-compound counts do not prove full UCUM spec equivalence; next is external conformance corpus (real FHIR quantities, lab codes, adversarial cases, independent implementations). (2) Canonical not whole semantics — pure idempotence proved, but syntactic canonical drops coefficients (2m and m share m); conversion fixed (1 (2m) = 2 m) but canonical alone not coherent identity; limit stays printed. (3) Annotation semantics partly lossy — multiple annotations concatenate, grain identity can collapse; full semantic round-trip needs richer annotation algebra or narrower claim. (4) Special functions are sockets not knowledge — SpecialSocket proves provenance/refusal, evaluator caller-declared; clinical ranges/terminology sockets only, no bundled SNOMED/LOINC/ranges, no clinical claim. (5) External validation weak ring — Talitha independent gate open, Reservoir unlisted (issue #154 filed, discovery cap #109), no independent replication/adopter/benchmark yet; novelty claim narrow only.

Scores (measurement not verdict): formal rigor 8/10, coverage measurement 9/10, semantic innovation 8/10, adapter/receipt architecture 7/10, usability/API 5/10, external validation 3/10, clinical readiness 2/10 deliberately. Overall credible research artifact in formal measurement/health-informatics infrastructure; not clinical product, not standard, not externally validated. Fastest PhD-strength path: independent gate, real-world corpus denominator, conformance comparison, one external user. Batch/adapter honesty before Pipeline v2 was right order: strengthen evidence chain before widening machine.

Update since the analysis was first given: batch/adapter honesty f93e411b (audit 348) and Pipeline v2 9b917620 (audit 352, StewardBench 57/228, Python 46/46 against the real binary, build clean, no sorryAx) have landed; Reservoir indexing issue leanprover/reservoir#154 filed. The independent-gate request at commit 9b917620 stands open.
---

## Independent gate addendum — December 22, 2026

The independent gate named above as open has since been run by Talitha at commit `9b917620`, from a fresh clone, without relying on the author's logs:

- Build: all 37 targets, zero errors.
- Census: 44 files, comments and strings stripped — zero `sorry`, zero `native_decide` in code position.
- Axiom audit: 352/352 theorems on no axioms (169) or the classical trio only (183); `sorryAx` nowhere.
- UCUM essence pin: the hash pinned in the code matches the UCUM v2.3 essence file independently fetched and hashed on December 21, 2026.

Beacon's bench figures (StewardBench 57/228, Python 46/46) were not re-run in this gate. The other limits printed in the assessment above stand as written.
