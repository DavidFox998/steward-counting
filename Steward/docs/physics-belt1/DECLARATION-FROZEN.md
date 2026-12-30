# Steward Physics Toy — Declaration Frozen 2026-12-29

Frozen on David's word 2026-12-29 18:49 PST: "Freeze the declaration and build belt 1."
Source packet: `~/workspace/proactivity/physics-toy-2026-12-29/PHYSICS-TOY-CONTINUATION.md`

## Strata, declared before grading
1. **Exact (proof-decided):** ideal harmonic oscillator m=1 kg, k=4 N/m.
   Energy E = ½v² + 2x² is conserved — a theorem about the model, never the world.
   Belt 1 formalizes the quarter-period exact step (y,v) ↦ (v,−y), y=2x,
   and its iteration, in integer milli-units, zero dependencies.
2. **Measured:** samples rounded to grain 0.001 (m, m/s), rounding rule
   nearest, sample times declared in the packet table. Residuals printed
   beside the declared rounding bound; pass/fail against bound, never repaired.
3. **Bin (person-decided):** damping = 0; forces in = spring only;
   m, k taken as declared parameters, not measured.
   Owner: David (froze declaration 2026-12-29). Expiry: per-model-version;
   adding damping is a new declared model, versioned, never a silent repair.
4. **Wrong-if:** a measured residual exceeding its rounding bound FAILs the
   ideal model for that run, printed, not absorbed into a fitted term.
5. **Strata never merge:** "energy is conserved" (theorem, ideal) ≠
   "energy was conserved in this run" (measurement, bounded).

## Limits beside the numbers
- Samples computed from the ideal model, not a real spring: ledger shape,
  not a physical result. Denominator 5 samples, bin beside it.
- Belt 1 proves conservation for the quarter-period step and iteration,
  and the integer perturbation (rounding-bound) lemma shape; the analytic
  half-milli bound over reals is belt 2 territory, printed not claimed.
- Nothing pushed, no DOI, no external claim.
