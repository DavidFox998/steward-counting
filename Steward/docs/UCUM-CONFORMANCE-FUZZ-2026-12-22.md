# UCUM conformance corpus + seeded fuzz — 2026-12-22

Coverage is not conformance. This tranche measures expected
outcomes, not admission rates. Denominators declared before
counting; failures printed beside passes. No mint, no public
post; accuracy hold on distribution stands (Talitha's
independent gate at 9b917620 PASS — fresh clone, build 37/37,
audit 352/352 no sorryAx, essence pin match; Bench/Python
not re-run by her).

## Phase 1 — conformance corpus denominator

One case = one independently authored expression with declared
expected outcome: parse/refuse, kind, annotation grain,
canonical form where declared, conversion exact value
(crossEq) or refusal. Provenance per stratum: authored
synthetic-realistic clinical/FHIR-Quantity-shaped, vital,
dosing and environmental expressions, plus adversarial
malformed/fenced cases. No UCUM essence table, no
SNOMED/LOINC table, no copied spec example set bundled.

| Stratum | N | Pass |
|---|---:|---:|
| lab | 28 | 28 |
| vitals | 18 | 18 |
| dosing | 12 | 12 |
| env | 16 | 16 |
| grain | 16 | 16 |
| fence | 24 | 24 |
| grammar | 32 | 32 |
| prefix | 16 | 16 |
| coeff | 18 | 18 |
| **Total** | **180** | **180** |

First run was 174/180. Failures classified: four were wrong
expectations in the corpus itself (60 s = 1 min, 1000 mrad =
1 rad, kg->[lb_av] value undeclared, mm[Hg] exact factor),
two were spelling knowledge ([ppm]/[ppb] are the UCUM atoms;
bare ppm/ppb refused correctly). No parser change from those
six; expectations corrected and same denominator re-measured.

One real bug was found by declaring the grain stratum:
`Measure.convert` alone was annotation-blind —
72 {beats}/min converted to 72 /min at the Measure layer
(the fence lived only in Batch/Pipeline/Python). Fixed in
`Measure.convert` itself: annotation mismatch refuses both
directions. Kernel-decided:
`convert_annotation_fence`, `convert_grain_erasure_refused`,
`convert_annotation_eq_of_success`; `convert_canonical_self`
now takes the annotation hypothesis explicitly. Audit
352 -> 355.

Printed limits: authored corpus, not wild FHIR traffic;
180 cases is a denominator, not UCUM-wide conformance proof.
Annotation concatenation limit case is in the corpus
(`m{a.}.s{.b}` -> annotation `a..b`, canonical `m{a..b}.s`):
grain identity across multiple annotations is not claimed.
Canonical still drops coefficients syntactically (`2m` ->
`2.m` canonical here; factor canonical `m` shared with `m`);
conversion coherence is proved at the convert layer.

## Phase 2 — deterministic fuzz denominator

Declared before running: seed 20261222, N = 20,000,
LCG (1103515245, 12345, 2^31), 20 base expressions,
8 mutation operators (insert-char, delete-char,
replace-char, append-exponent, add-annotation, add-prefix,
add-coefficient, swap-operator). Invariants on every admitted
case: pure canonical idempotence, kind/family/annotation
round-trip through canonical form, grain-erasure conversion
refused when annotation nonempty, linear convert-to-self
succeeds.

Result: admitted 11,535 / 20,000, refused 8,465,
**invariant failures 0**. Refused by operator:
[1966, 1467, 2041, 0, 498, 2008, 485, 0] in operator order
above (append-exponent and swap-operator mutations of these
bases were always admitted). Counts are Measured.

Printed limits: fuzz covers UCUM expressions only; JSONL and
pipeline-chain mutation fuzzing remain open equipment items.
Seeded and reproducible: same seed + N re-runs the same
20,000 expressions (`lake exe ucum-conformance`, exit 1 on
any corpus or invariant failure).
