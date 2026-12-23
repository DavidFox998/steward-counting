# UCUM Steward Center — complete build-out list

Stored 2026-12-21 on David's word ("Let's make a new list of
things we need to complete to build out UCUM Steward center"),
after Steward.Geo landed. This supersedes nothing: the
equipment list and UCUM scrutiny list of the same day remain
the wider ledger; this list is the UCUM center itself, ordered
center-out — parser and semantics first, then the rings that
depend on them, then distribution. An item is built only when
it lands, builds clean, is audited, and is read back.

House rules bind every item: no axiom / `:= True` / `trivial` /
sorry / native_decide; declare grain and denominator before any
verdict; failures beside passes; Measured never relabelled
Proved; zero dependencies unless David rules otherwise; UCUM
essence table never bundled or transcribed (License v1.2);
terminology tables (SNOMED/LOINC/ICD/CPT/RxNorm) never bundled;
mint/send/post only on David's word per exact package/draft;
Lean Zulip out, FHIR chat allowed; public UCUM framing held
until the accuracy gate clears and Talitha's independent gate
runs. David, 2026-12-21: "We can't be releasing things that
aren't perfectly accurate."

## Where the center stands (measured, 2026-12-21)

- Essence pinned: ucum-essence.xml v2.3 (2026-12-08),
  SHA-256 950c302a…; denominator declared: 24 prefixes +
  7 base + 313 non-base = 344 atoms, 320 units+base.
- Atom coverage 320/320 parse, typed parse, canonicalize,
  idempotent; convert-to-self 259/320, 61 fenced by design;
  base 7/7, prefixes 24/24.
- Compound universe 272,382 generated expressions: parse
  228,186 = 83.77% after the rules audit; canonical /
  round-trip / idempotent 228,186/228,186 of parsed;
  pair-failure residual 0 — the refused remainder is UCUM
  §22 special-unit compounding, correctly refused.
- Modules at the center: Measure, UCUM (grain-indexed),
  UCUMCanonical, SpecialSocket, FHIR, FHIRUCUM, Clinical,
  DosingMath; rings: Time, Geo, Adapter.GeoJSON, Adapter.CF,
  Pipeline, Batch + steward-receipt CLI (exit 0/1/2),
  steward_gate.py, CI gate installed (9d98ebd).
- Audit 197 theorems, no sorryAx; StewardBench 54 tasks,
  max 216; build clean, zero dependencies, Lean v4.12.0.
- v0.2.0 minted (DOI 10.5281/zenodo.25501297) BEFORE coverage
  was measured: it is a clinical-expression subset and is
  never described as full UCUM. Everything since is
  post-v0.2.0, unminted.

## Ring 0 — parser and semantics (the center proper)

1. **Canonical general proof.** Round-trip/idempotence is a
   measured count, not a theorem. Prove canonicalForm
   re-parses to itself for every admitted expression, or
   characterize the exact admitted subclass and print it.
   Exit: theorem in audit set, no sorryAx. (Highest value:
   turns the 228,186 count into a guarantee.)
2. **Parser soundness/completeness statement.** State, as
   theorems or printed limits, what parse admits vs the
   UCUM grammar (§§3–15, 21–27, 49): every admitted string
   is a UCUM term under the declared extensions (attached
   coefficient), and every UCUM term over the 320 atoms
   either parses or fails for a classified reason with
   residual 0. Exit: classified-failure theorem or recount
   harness in CI.
3. **Compound-angle DimVec decision.** rad exponents in
   compounds are family-fenced, not carried. Decide carry
   vs fence, encode, recount the universe, print either way.
4. **Metric-set recount receipt.** The declared metric set
   (which atoms take prefixes) changed counts twice during
   the rules audit. Give it its own recount against the
   pinned essence normative column, kernel-decided.
5. **Annotation-grain sync theorem.** One grain map across
   Measure, UCUM, FHIRUCUM, Pipeline, Batch counted-
   annotation list; theorem that the maps agree on the
   declared set, sync failure printed if they drift.
   Counted grains ({beats}, {cells}, {verses}) never erase;
   substance annotations ({creatinine}) declared per map.
6. **SpecialSocket audit + registry.** Every socket: pin,
   declarer, domain, refusal behaviour, Measured label.
   Registry format so teams contribute sockets by the paper
   §11 route; completeness gate kernel-decided; compound
   fence untouched (Cel/s unparseable and unsocketable).
   First contributed-socket demonstrator end-to-end.
7. **Affine/log composition sockets (declared, optional).**
   Cel, [degF], [pH], B, Np stand alone by §22. If a team
   needs e.g. temperature-difference rates, that is a
   declared socket with named domain — never compound
   algebra. Design note + one demonstrator, or print the
   refusal as final.
8. **Essence-pin cadence automation — DONE 2026-12-22.**
   Monthly scheduled check + mandatory pre-release/mint/
   public-framing and post-announcement checks; checker
   `scripts/check_ucum_essence_pin.py` (0 match / 1 drift /
   2 fetch failure, table never stored or bundled). Measured
   2026-12-22: match (84,949 bytes, SHA-256 950c302a…,
   v2.3 2026-12-08). On drift: freeze claims, recount atoms +
   compound universe, diff the ledger, Talitha gate, re-pin
   only on David's word, relay. Never silent. See
   `Steward/docs/UCUM-ESSENCE-PIN-CADENCE.md`.
9. **Kernel-opaque String sweep.** Grep every conformance
   path for startsWith/trim/toLower/splitOn-class operations
   that do not reduce in the kernel; rewrite char-list
   wherever a theorem must decide. Exit: grep receipt in CI.
10. **Fuzz/property harness — UCUM tranche DONE 2026-12-22** (seed 20261222 N=20,000 invariant failures 0; JSONL/pipeline mutations open). Random UCUM expressions,
    mutations of valid codes, JSONL mutations, pipeline-
    chain mutations against parser + gate; seeds and counts
    declared, failures printed with minimal reproducers.

## Ring 1 — conversion and quantity algebra

11. **Commensurate completeness.** Refl/symm/trans and
    round-trip landed; next: conversion factor uniqueness
    theorem (two witnesses give the same factor), and
    convert-then-canonicalize commutes with canonicalize-
    then-convert on the admitted set.
12. **Quantity arithmetic laws.** Add/sub only within
    commensurate grain+dimension; mul/div dimension and
    grain composition laws; uncertainty interval propagation
    laws (containment preserved under conversion). Each a
    theorem, not a test.
13. **Equivalent/arbitrary family algebra.** eq-family and
    [IU]-family exponent behaviour proved generally
    (family carries exponent; arbitrary never converts),
    replacing suite counts where feasible.
14. **DosingMath depth.** Dimensional-cancellation laws
    generally; infusion-rate and per-kg chains as typed
    compositions; fence restated: verifies cancellation,
    recommends and bounds nothing.

## Ring 2 — clinical ring (FHIR and friends)

15. **FHIR R4 depth.** Quantity/Observation kernel widened:
    Ratio, Range, SampledData fences; Bundle transaction
    receipts; terminology socket demonstrator with a
    caller-supplied value set (nothing bundled).
16. **Real-world corpus denominator — conformance tranche DONE 2026-12-22** (180 cases 180/180; wild denominator open). Declared corpus of
    FHIR Observation units / lab panels in the wild, licence
    terms honoured, provenance pinned; parse/convert/
    canonicalize rates as second denominator beside the
    generated universe. No coverage quoted publicly without
    its denominator.
17. **Clinical socket demonstrators.** Reference-range and
    delta-check sockets with synthetic fixtures labelled
    synthetic; provider + declared range or verdict unknown.
18. **UCUMSmoke growth.** 50 clinical + 7 expanded codes
    toward a declared lab/vital panel census; every refusal
    printed with its rule citation.

## Ring 3 — adapters and pipeline ring

19. **Pipeline v2.** Timestamped samples (nonzero
    timescaleShift verifiable), windowAggregate with sample
    set carried and fold recomputed by the gate,
    multi-parent joins with declared semantics, signed
    receipts (key identity as declared socket, no bundled
    keys). v1 refusals stay printed until v2 lands.
20. **GeoJSON depth.** Geometry-type validation (Polygon
    ring closure, Multi* nesting), position arity, foreign-
    member policy declared; extractor parity tests.
21. **CF depth.** standard_name caller socket, grid_mapping/
    bounds/cell_methods receipts, uniform-stride time-axis
    verification, UDUNITS rows added only declared with
    kernel parse checks.
22. **Batch streaming bounds.** Chain-state memory policy,
    duplicate detection across restarts, partial-batch
    resume receipts; throughput count declared (rows/sec on
    a named machine) before any performance claim.
23. **JSON Schema files** for every steward-*-v1 schema,
    generated from Lean definitions where possible; Lean
    parser authoritative where they differ.

## Ring 4 — remaining roadmap domains (feed the center)

24. **Step 3 — Steward.Info.** IEC binary prefixes beside
    SI; {tokens}/{FLOPs}/{hashes}/{cycles} grains;
    {tokens}/s never erases to /s; 1 MiB ≠ 1 MB exact.
25. **Step 4 — Steward.Finance.** ISO 4217 currency grains
    (USD + EUR refuses), exact minor units, declared
    rounding, day-count sockets, FX only as pinned mapping
    sockets. No bundled rates, no advice.
26. **Step 5 — Steward.Env.** Beaufort/Saffir–Simpson ordinal
    fences, {psu} salinity grain, tidal datum locks,
    SensorThings/CF sockets; thresholds caller-declared.
27. **Step 8 — Steward.Spec.** Declared-threshold contracts
    (population/source pin/declarer); pass/violation/
    unknown all printed; mismatch yields unknown, never a
    silent pass.
28. **Arabic completion.** Root/pattern socket demonstrator,
    observational-calendar authority fence examples; no
    corpus bundled. (Scripture-measurement adapter already
    ties {verses}/{letters}/{tokens} into the same grain
    discipline — keep it compiling against every center
    change.)

## Ring 5 — proof, bench, and paper surface

29. **StewardBench growth with the center.** Every ring item
    lands with bench tasks in the same push; counts swept
    through README, THEOREM-INDEX, DATASET-CARD, benchmark
    README, ROADMAP in that push. Adversarial tasks
    (relabel, grain erasure, datum drift, tampered hash)
    beside positive ones.
30. **Compound paper completion.** papers/UCUM-COMPOUND-
    PAPER updated as items land (canonical proof result,
    corpus denominator, socket registry); PDF rebuilt,
    hash recorded; team contribution instructions kept
    current.
31. **API stability note.** Which names/signatures are
    stable for importers (import Steward.UCUM narrow
    surface), deprecation policy, versioning rule tied to
    schema versions.
32. **Examples that compile in CI.** Quickstart, scripture
    adapter, UCUMSmoke, TimeSmoke, GeoJSON/CF/Pipeline
    examples run on every push; a broken example is a
    failed build, printed.

## Ring 6 — distribution (held until accuracy gate)

33. **Talitha independent gate.** Her build/audit on her
    side; result relayed before the hold lifts. (Gate for
    everything below.)
34. **Reservoir recheck** 2026-12-22 10:03 PT; listing
    claimed only when verified; stars/license/manifest
    gates re-verified at claim time.
35. **Prebuilt steward-receipt binaries** (Linux/macOS) on
    the next release, checksums pinned, so Python users
    need no Lean install.
36. **Python packaging.** steward_gate installable,
    version-locked to schema versions; PyPI decision is
    David's.
37. **First-wave remainder**, exact-draft approval per
    target: FHIR chat #implementers, awesome-lean PR,
    ORCID works, Regenstrief form, GitHub topics,
    StewardBench index, Reddit/HN in David's words, arXiv
    decision. NLM case CAS-1757858-F6N7C3 reply watch;
    Friedman/Che/Wang/UCUM-email replies awaited, no
    follow-up without David's word.
38. **Next tag/mint.** v0.3.0 only after accuracy gate +
    Talitha's run, on David's word, exact package; Zenodo
    new version under concept DOI 25467837; release notes
    state coverage with denominators, never bare percents.
39. **Codegeist** go/no-go (deadline 2026-12-22 noon PT,
    David's call).

## Held gates (not center equipment — do not build past)

Leningrad exact-package approval + six adoptions; K7/K8/
K12/K13/K14 licence gates (Talitha); bishop letters held;
NASB95/NABRE private; Faustina fence ruling (David);
Friedman reply watch; quantum fire-207 guardrail (David's
live word, Kaggle Talitha's alone); Law Steward is Claude's
lane; standalone UCUM mint only if an adopter asks by name
(center stays inside Steward — grain discipline is the
product, splitting forks it).

## Suggested order

Ring 0 items 1–5 first (accuracy), 33 in parallel on
Talitha's side, then Ring 1, Ring 2 item 16 (corpus
denominator) before any public number, Ring 4 domains as
David picks, Ring 6 only when the gate clears. David rules
the order; this list is the ledger, not the schedule.
