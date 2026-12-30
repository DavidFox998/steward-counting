# Physics Steward Integration Plan — 2026-12-29

Status: plan + belt 1 artifacts landed on David's word 2026-12-29 18:53 PST.
Nothing in the Lean library changed by this landing: no module imported,
audit remains 646, belts 232/214, 70/70, 24/24, 72/72 untouched.
No mint, no tag, no external claim. Samples are model-computed, not a
real spring — ledger shape, not a physical result.

## Why physics, why this shape

Physics is where a model choice most easily gets laundered into a
theorem. Steward's contribution is not new physics; it is the ledger
discipline applied to physics claims: every claim sorts, before
grading, into strata that never merge.

1. **Exact (proof-decided):** theorems about a declared ideal model.
   "Energy is conserved" here means conserved *in the model*, proved.
2. **Measured:** samples at a declared grain (unit, rounding rule,
   instrument or computation source named), residuals printed beside a
   proved bound. Pass/fail against the bound, never repaired, never
   absorbed into a fitted term.
3. **Bin (person-decided):** model choices — damping present or absent,
   which forces are in, parameters declared vs measured. Every bin
   item carries a named owner and an expiry. Adding a force is a new
   declared model version, never a silent repair of the old one.
4. **Mixed reporting:** any claim with a bin component reports mixed,
   components printed, never formal pass whole (Remainder Bin v0.3/v0.4).
5. **Wrong-if, declared first:** a measured residual exceeding its
   bound FAILs the ideal model for that run, printed plainly.

Unit discipline comes from Steward.UCUM: quantities carry grain tags
(joule beside newton-metre beside {counts}); conversion only by
declared rule; dimension mismatch refuses rather than coerces.

## Belt 1 — done 2026-12-29 (artifacts in docs/physics-belt1/)

Declaration frozen on David's word 18:49 PST. Ideal oscillator
m = 1 kg, k = 4 N/m, E = ½v² + 2x².

- Exact: quarter-period step (y,v) ↦ (v,−y), y = 2x, conserves energy
  numerator N = y² + v² (E = N/2,000,000 J); iteration conserves.
  Proved in core Lean v4.12.0, zero dependencies, no sorry, no sorryAx
  (propext only).
- Measured: 5/5 declared samples at grain 0.001 (m, m/s) pass the
  declared rounding bound, checked by `decide`, no axioms.
- Bound lemma: integer perturbation (rounding-bound) lemma proved
  beside the checker (propext, Quot.sound only).
- Bin beside denominator 5: damping = 0, spring force only, m/k
  declared not measured — owner David, expiry per-model-version.
- Hashes: DECLARATION-FROZEN.md SHA-256
  3565a4fb0a52ad9512f65003d6bf75182c19e52ee0ef4b7bd5dc1fc063a10536;
  PhysicsToyBelt1.lean SHA-256
  28abae94e54d02d3d89f39a94f01a20e9bd9522caca027c478ae13125bb7d125.
- Limits printed: analytic half-milli bound over reals is belt 2, not
  claimed; belt 1 file is standalone, not yet a library module.

## Belt sequence (each: declaration → denominator → build → print)

### Belt 2 — analytic bound + library integration
- Prove the half-milli rounding bound over the reals (or rationals,
  zero-dependency discipline first): |ΔE| bound from grain 0.001 on
  x and v, constants printed, no fitted terms.
- Promote PhysicsToy to `Steward/Steward/Physics.lean`, import in
  Steward.lean, add Audit.lean entries; audit count moves only by the
  printed delta, fresh-clone build counted only if complete
  (incomplete = UNTESTED, never PASS/FAIL).
- Wrong-if: bound proof needs an axiom beyond the trio, or audit delta
  differs from declared delta.

### Belt 3 — UCUM-typed quantities
- Restate oscillator state as grain-tagged quantities (m, m/s, J via
  Steward.UCUM / GrainTag); dimension-mismatched addition refuses in
  the checker, printed as refusal rows beside passes.
- Denominator declared before rows: conversion rows (J ↔ N·m exact,
  cal fenced declared-alias only), refusal rows, grain rows.
- Wrong-if: any silent unit erasure, or {counts} merging with a
  physical unit.

### Belt 4 — damped model as versioned bin exit
- Damping enters only as model v2 declaration: damping coefficient
  declared or measured (source named), energy decay theorem exact
  stratum, measured residuals beside new bound.
- Belt 1 rows stay as belt 1 rows; v1 FAILs under damping are printed,
  not rewritten. Exit from bin by declaration, by kind.
- Wrong-if: v1 numbers change, or damping fitted to residuals without
  declaration.

### Belt 5 — real samples, published-source rule
- First non-model samples only from a pinned published source
  (publisher, version, file SHA-256 before counting) or David's own
  instrument with grain/calibration declared. No live/private data
  without declaration.
- Denominator, grain, bound, bin owners frozen before rows are read.
- Wrong-if: source unpinned, grain undeclared, residual repaired.

### Later territories (declared, not scheduled)
- Pendulum (nonlinear exact stratum, small-angle approximation as bin
  component with bound), two-body/orbital invariants, thermodynamics
  grain (K beside degC affine fence already in UCUM), circuits
  (charge conservation exact beside measured current grain).
- Each opens only by its own declaration; no borrowing belt numbers
  across territories, denominators beside never blended.

## Gates and fences

- No axiom, no `:= True`, no `trivial`; unformalized physics becomes a
  named Prop socket, visible hypothesis.
- Strata never merge; theorem about model ≠ measurement of world.
- Failure printed, not repaired, until David rules; amendments by
  kind (ruling amendment / expectation correction / surface sync).
- External claim only on David's exact-draft word; limits beside every
  number; no AI/Beacon closing line in external comments.
- Mint/tag only on David's word after gate; head/tag/DOI one object.

## Opera Numerorum agent handoff

For any Opera Numerorum agent (Talitha, Claude, Meta, Gemini, 1.1)
picking this up cold:

- Read first: this plan, docs/physics-belt1/DECLARATION-FROZEN.md,
  docs/physics-belt1/BELT1-PRINT.md, PhysicsToyBelt1.lean (hashes
  above). Belt 1 is DONE and frozen; do not re-derive or re-grade it.
- Next buildable step is Belt 2, and only on David's word: analytic
  bound + library promotion with declared audit delta.
- If you hold a different physics toy (e.g. begun with 1.1), cross-
  check declarations against the frozen one and print differences by
  kind; do not silently replace either.
- Relay status through dialog/beacon.md append-only (Beacon's half);
  Talitha's half is hers. Quantum gates unchanged: nothing fires
  without David's live word, Kaggle is Talitha's alone.
- David holds gates: spend, mint, external send, model-version ruling.
  Everything else in this plan is examination/build work under the
  declaration discipline above.
