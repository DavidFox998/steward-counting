# UCUM scrutiny list — 2026-12-21

Note for Beacon and Talitha, on David's order. Public framing
hold stands: nothing public posts about the UCUM layer until
the measurements land and David rules. This list is what we
scrutinize before moving on; there is much to build, and each
item is a count or a proof, not prose.

## Where the number stands

Compound universe 272,382 generated expressions (declared
denominator, nonsense combinations included): parse 228,186
= 83.77%. The remaining 44,196 (16.23%) are, in the pair
strata, exactly affine/logarithmic/special units in compounds,
which UCUM §22 refuses — correct refusal, not missing
functions. Revisit means re-measure after any parser change
and keep the residual classified at zero; it does not mean
admit compounds UCUM forbids. Teams that need a special
function use the declared socket route (paper §11,
`Steward.SpecialSocket`), never compound algebra.

## Scrutiny list

1. **Canonical general proof — CLOSED 2026-12-21.**
   `canonicalFormPure_idempotent` is a theorem for every
   admitted expression (fenced kinds return the original;
   linear kinds via the render-parse inverse: normalize,
   digit, coefficient, base, assembly), with the locked
   subclass statement as corollary. Audit 229 theorems, no
   sorryAx; recount unchanged 228,186/228,186 pure
   idempotent. Semantic round-trip stays narrower (multiple
   annotations concatenate; grain identity not claimed), and
   Harness kind/family counters added 2026-12-22:
   kindRoundtrip = familyRoundtrip = 228,186/228,186.
   Parser soundness/completeness stated and proved
   2026-12-22 relative to the declared grammar
   (`parseUnitExpr_sound/complete`,
   `canonicalFormPure_sound/complete`,
   admission = locked subclass); UCUM-wide completeness
   remains coverage counts, not those theorems.
2. **Expression coverage beyond the generated universe —
   conformance denominator landed 2026-12-22.** Authored
   180-case expected-outcome corpus (lab/vitals/dosing/env/
   grain/fence/grammar/prefix/coeff) 180/180 after fixing
   Measure.convert grain erasure; seeded fuzz seed 20261222
   N=20,000, admitted 11,535, invariant failures 0. Ledger:
   `docs/UCUM-CONFORMANCE-FUZZ-2026-12-22.md`. Wild FHIR
   traffic remains a different, unmeasured denominator.
3. **Compound angle DimVec — DECIDED 2026-12-22: keep the
   fence.** Angle family exponent carried in family
   (`deg2` = `deg^2`), rad never converts to 1/deg (no pi
   in exact rationals), DimVec.rad stays 0 through the
   printed lossy bridge. Receipts:
   `angle_family_fence_decision`, `angle_dimvec_fence`.
   Reprice: declared exact-pi socket only.
4. **Special-function sockets — AUDITED 2026-12-22.**
   Completeness decomposition proved generally
   (`complete_source_special`, `complete_target_parses`,
   `complete_pin_canonical`), receipt provenance proved
   (`apply_some_complete`: success implies complete, output
   is exactly declared `eval`, fields are declared
   provenance), eval-`none` refusal proved, arbitrary/
   equivalent sources and unparseable target refused by
   decide. Printed limit: `eval` is caller-declared; kernel
   verifies provenance/refusal plumbing, never function
   truth; domain is declared text plus eval refusal, no
   separate domain predicate. No bundled tables.
5. **Essence pin freshness — CADENCE LANDED 2026-12-22.**
   Pinned essence v2.3 (2026-12-08, SHA-256 950c302a…).
   Re-fetched 2026-12-22: 84,949 bytes, hash/version/
   revision-date all equal to pin, match. Monthly scheduled
   check plus mandatory checks before any release/mint/public
   framing and after any UCUM version announcement; checker
   `scripts/check_ucum_essence_pin.py` (exit 0 match /
   1 drift / 2 fetch failure, table never stored). Drift
   response: freeze claims, re-measure, Talitha gate, re-pin
   only on David's word. Full text:
   `docs/UCUM-ESSENCE-PIN-CADENCE.md`.
6. **License fence.** Essence table not bundled/transcribed;
   definitions independent. Any expansion tranche re-checks
   UCUM License v1.2 §3(a) vs §1.3 interoperation before code.
7. **Prefix/metric set drift — recount receipt landed
   2026-12-22** (`metric_set_recount`: 91 codes, nodup, all
   in unitTable, boundary k[IU] in / kmin, k[in_i], Kim out /
   KiBy in). Essence column not transcribed (license);
   receipt catches internal drift.
8. **Annotation grain unification — sync fixed 2026-12-22.**
   Batch gate previously fell back to physical for unknown
   annotations; now every nonempty annotation is its own
   grain, matching both maps. Receipt:
   `annotation_grain_sync`.
9. **Kernel-opaque String operations — SWEPT 2026-12-22.**
   Grep of Steward/, tools/, examples/ for
   startsWith/trim/toLower/splitOn: library hits are comments
   only (char-list implementations); sole code hit is
   `line.trim` in tools/ReceiptCLI.lean (runtime CLI input
   handling, no kernel-decided claim). Re-grep on new code.
10. **Batch schemas — AUDITED 2026-12-22.** All 8 batch
    schemas: exact keys, exit 2 outranks 1 within a line and
    across the batch, Measured locked, annotation grain on
    both sides of a conversion, strict time/delta, exact CF
    spellings, calendar-aware epochs, empty batch exit 2.
    Ledger: `docs/BATCH-ADAPTER-HONESTY-2026-12-22.md`.
    Schema changes are versioned, never edited in place;
    this audit tightened v1 acceptance where v1 passed what
    it claimed to refuse, failures printed.
11. **Adapter honesty — AUDITED 2026-12-22.** GeoJSON legacy
    CRS refused even with a bridge pin (pin ≠ transform);
    CF bare `1e-3` not psu; elevation subset m/[ft_i]/[ft_us]
    only; no extractor defaults, z/depth/bbox refused rather
    than dropped, CF table rows all reachable. Widening any
    of these is a declared tranche with recount.
12. **Benchmark/doc counts.** StewardBench 42/max 168 and audit
    161 as of this push; every count sweep touches README,
    THEOREM-INDEX, DATASET-CARD, benchmark README, ROADMAP in
    the same push (roadmap Step 10 rule).
13. **Reservoir listing.** Not listed at 2026-12-21 10:03 PT
    check; recheck 2026-12-22. No listing claimed until seen.
14. **Independent gate — PASS 2026-12-22.** Talitha, fresh
    clone at 9b917620: build 37/37, census zero
    sorry/native_decide, audit 352/352 no sorryAx, essence
    pin match. Bench/Python not re-run by her. Distribution
    still needs David's word per exact package/draft.
15. **Mint/version discipline.** Post-v0.2.0 work is unminted;
    v0.3.0 tag/mint only on David's word, exact package.
