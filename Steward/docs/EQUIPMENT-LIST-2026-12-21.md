# Steward Equipment List — what remains to build after Pipeline

Stored 2026-12-21 on David's word ("Let's make a list of all the
equipment we need to build after this"). This is a build ledger,
not a claim: an item is built only when it lands, builds clean,
is audited, and is read back. House rules bind every item: no
axiom / `:= True` / `trivial` / sorry / native_decide; declare
grain before verdict; failures beside passes; Measured never
relabelled Proved; zero dependencies unless David rules
otherwise; license fences travel; mint/send only on David's
word per exact package/draft; Lean Zulip out, FHIR chat allowed;
public UCUM framing held until the accuracy gate clears.

## Landed 2026-12-21 (the bench we build from)

- Measure/UCUM/FHIRUCUM/Clinical/DosingMath/UCUMCanonical/
  SpecialSocket; UCUM essence pinned (v2.3, sha256
  950c302a…), atom coverage 320/320, compound universe
  272,382 expressions at 83.77% parse after the rules audit
  (the refused remainder is largely UCUM §22 special-unit
  compounding, correctly refused).
- Time (Step 1), Adapter.GeoJSON + Adapter.CF (Step 9 core),
  Batch validate-measure/validate-batch with exit 0/1/2,
  steward_gate.py + unittests, CI gate workflow installed
  (.github/workflows/steward-gate.yml, commit 9d98ebd).
- Pipeline (Step 7 core): ContextLock, claim-join monotonicity,
  window-fold uniform-lock law, steward-pipeline-v1 hash chain
  in validate-batch, build_pipeline_chain in the Python gate,
  StewardBench pipeline category.

## A. Accuracy scrutiny (before any public framing resumes)

1. **Canonical general proof — DONE 2026-12-21.**
   `canonicalFormPure_idempotent` proved for all admitted
   expressions; subclass corollary in audit set (229
   theorems, no sorryAx). Recount unchanged.
2. **Real-world corpus denominator — conformance tranche DONE 2026-12-22** (180 authored expected-outcome cases 180/180, `docs/UCUM-CONFORMANCE-FUZZ-2026-12-22.md`; wild-traffic denominator still open). The 272,382 universe is
   generated; measure parse/convert rates over a declared
   real corpus (FHIR Observation units, LOINC example units
   under their licence terms, CF standard-name units) with
   provenance pins. Second denominator beside the first.
3. **Compound-angle DimVec.** Decide whether rad exponents are
   carried in compound dimension vectors or fenced; encode the
   decision, recount.
4. **SpecialSocket audit.** Every contributed socket: pin,
   declarer, domain, refusal behaviour; compound fence stays
   untouched (Cel/s unparseable and unsocketable).
5. **Essence-pin cadence — DONE 2026-12-22.** Monthly
   scheduled check + mandatory pre-release/mint/public-framing
   and post-announcement checks; checker
   `scripts/check_ucum_essence_pin.py` (0 match / 1 drift /
   2 fetch failure, table never stored or bundled). Measured
   2026-12-22: match (84,949 bytes, SHA-256 950c302a…,
   v2.3 2026-12-08). Drift: freeze, re-measure, Talitha gate,
   re-pin only on David's word. See
   `Steward/docs/UCUM-ESSENCE-PIN-CADENCE.md`.
6. **Annotation-grain sync.** One grain map across Measure,
   UCUM, FHIRUCUM, Pipeline (counted annotations vs substance
   annotations like {creatinine}); kernel theorem that the
   maps agree on the declared set.
7. **Kernel-opaque String grep.** Sweep for String operations
   that do not reduce in the kernel (startsWith class) in
   every conformance path; rewrite char-list where a theorem
   must decide.
8. **Talitha independent gate — PASS 2026-12-22** at 9b917620 (build 37/37, audit 352/352). Her build/audit run on her
   side; result relayed before the hold lifts.
9. **Fuzz/property harness — UCUM-expression tranche DONE 2026-12-22** (seed 20261222, N=20,000, invariant failures 0; JSONL/pipeline-chain mutations still open). Random UCUM expressions, JSONL
   mutations, pipeline-chain mutations against the gate;
   failures printed with seeds, counts declared.

## B. Roadmap domains still to build

10. **Step 2 — Steward.Geo / Datum (full). LANDED
    2026-12-21** on David's B pick: CRS/datum grain tags, axis
    order declared, DMS <-> decimal exact, datum shift only
    via declared pinned socket, survey-foot vs
    international-foot distinct with exact ratio, geoid and
    CRS-transform sockets, realization/epoch locks; adapter,
    Pipeline, Batch (`steward-geo-shift-v1`), Python gate and
    Bench geo category integrated. Remaining depth is item
    17 (GeoJSON geometry) and real transform-socket
    demonstrators with caller-pinned grids.
11. **Step 3 — Steward.Info.** IEC binary prefixes beside SI,
    {tokens}/{FLOPs}/{hashes}/{cycles} grains, {tokens}/s
    never erases to /s; 1 MiB ≠ 1 MB exact.
12. **Step 4 — Steward.Finance.** ISO 4217 currency grains
    (USD + EUR refuses), exact minor units, declared rounding,
    day-count sockets (Act/360, Act/365F, 30/360), FX only as
    pinned MappingSockets. No bundled rates, no advice.
13. **Step 5 — Steward.Env.** Beaufort/Saffir–Simpson ordinal
    fences, salinity {psu} grain, tidal datum locks,
    SensorThings/CF variable sockets; thresholds caller-declared.
14. **Step 8 — Steward.Spec.** Declared-threshold contracts
    (population/source pin/declarer), pass/violation/unknown
    all printed; grain/datum mismatch yields unknown, never
    a silent pass.
15. **Arabic completion.** Root/pattern socket demonstrator,
    observational-calendar authority fence examples; no corpus
    bundled.

## C. Pipeline v2 and adapter depth

16. **steward-pipeline-v2 schema — LANDED 2026-12-22.**
    Timestamped samples, nonzero timescaleShift socket-verified
    (TAI/UTC/GPS, leap socket carried), windowAggregate with
    the sample set carried and parents exactly the sample
    nodes (fold recomputed by the gate), multi-parent join
    semantics declared in docs/PIPELINE-V2-2026-12-22.md.
    Remaining: signed receipts (key identity as declared
    socket, never bundled keys); window sum-only, uniform
    stride not required. v1 refusals stay printed in v1.
17. **GeoJSON depth — PARTLY LANDED 2026-12-22.** Geometry-type
    validation (declared subset, Polygon ring closure, Multi*
    nesting, position arity, junk refused), foreign-member
    policy declared (crs/bbox refused, others pinned not
    receipted), extractor parity tests. Remaining: full
    RFC 7946 geometry semantics beyond position counting.
    Ledger: `docs/BATCH-ADAPTER-HONESTY-2026-12-22.md`.
18. **CF depth.** standard_name table as caller socket,
    grid_mapping / bounds / cell_methods receipts, uniform-
    stride verification of time axes, UDUNITS table growth
    only by declared rows with kernel parse checks.
19. **Batch streaming bounds.** Chain-state memory policy for
    long streams (seen-node index), duplicate detection
    across restarts, partial-batch resume receipts.
20. **JSON Schema files** for every steward-*-v1 schema,
    generated from the Lean definitions where possible, Lean
    parser authoritative where they differ.

## D. Distribution equipment (held until accuracy gate)

21. **Reservoir recheck** 2026-12-22 10:03 PT; claim listing
    only when verified.
22. **Prebuilt steward-receipt binaries** (Linux/macOS) on the
    next release so Python users need no Lean install;
    checksums pinned in the release notes.
23. **Python packaging.** steward_gate as an installable
    package (PyPI decision is David's), version-locked to the
    schema versions it emits.
24. **First-wave remainder** (exact-draft approval per target):
    FHIR chat #implementers post, awesome-lean PR, ORCID
    works entries, Regenstrief contact form, GitHub topics,
    StewardBench index, Reddit/HN in David's words, arXiv
    decision. NLM case CAS-1757858-F6N7C3 reply watch.
25. **Next tag/mint decision.** v0.3.0 after accuracy gate +
    Talitha's independent run, on David's word; Zenodo new
    version under concept DOI 25467837. v0.2.0 remains a
    clinical-expression subset — never described as full UCUM.
26. **Codegeist** go/no-go (deadline 2026-12-22 noon PT,
    David's call; Forge login gate).

## E. Held gates (not equipment — do not build past them)

- Leningrad exact-package approval + six adoptions; K7/K8/
  K12/K13/K14 licence gates (Talitha); bishop letters held;
  NASB95/NABRE private; Faustina fence ruling (David);
  Friedman reply watch (no reply without exact-draft approval);
  quantum fire-207 guardrail (David's live word; Kaggle is
  Talitha's alone); Law Steward is Claude's lane.
