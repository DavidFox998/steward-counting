# Changelog — Steward (Lean package)

All notable changes to the `steward` Lean package. Versions are
cited by their Zenodo version DOI; the concept DOI
10.5281/zenodo.25467837 resolves to the latest minted version.
Measured, never relabelled Proved; limits print beside passes.

## [Unreleased] — v0.3.0 prep (2026-12-27, staged, NOT tagged, NOT minted)

Everything below landed after v0.2.0 and is **not** covered by
DOI 10.5281/zenodo.25501297. The package version in
`lakefile.toml` and `CITATION.cff` still reads `0.2.0`; the bump
to `0.3.0`, the `steward-v0.3.0` tag, and any mint await David's
word and a Talitha gate rerun (steps:
`Steward/docs/V0.3.0-PREP-2026-12-27.md`). Do not cite this
section as a release.

### UCUM next phase (2026-12-27)

- SpecialSocket registry (complete + unique-id gate, fail-closed
  apply-by-id) with five-socket synthetic demonstrator registry;
  affine/log composition sockets (Cel->[degF]->K and
  [pH]->B->1 fixture chains, codes must meet, compound fence
  untouched).
- Batch streaming state machine with proved resume law,
  checkpoint digest binding stats + seen hashes, tamper refusal;
  memory policy printed, no throughput claimed, cross-process
  ChainState serialization still open.
- JSON Schema files for all nine batch schemas (shape only,
  Lean authoritative), API stability note, CI example builds,
  Python packaging prep (`pyproject.toml`, unpublished).
  Ledger: `Steward/docs/UCUM-NEXT-PHASE-2026-12-27.md`.
  Audit 583, StewardBench 85 tasks (max 340).

### UCUM accuracy drive (post-v0.2.0)

- Atom coverage against the pinned official essence (v2.3,
  SHA-256 `950c302a…d0784` in `Steward.UCUM.essencePin`, table
  never bundled): 320/320 atoms parse; convert-to-self 259/320,
  61 fenced by design (affine/log/special). Atom coverage is
  not expression coverage.
- Compound measurement over the declared generated universe of
  272,382 expressions: parse 228,186 (83.77%) after the rules
  audit; canonical/round-trip/idempotent 228,186/228,186 of
  parsed; pair failures fully classified, residual other=0.
  83.77% is subset admission against a declared universe
  (nonsense combinations included), not a UCUM-validity claim.
- Conformance corpus: 180 authored expected-outcome cases,
  180/180. Seeded expression fuzz: seed 20261222, N=20,000,
  invariant failures 0 (admitted 11,535, refused 8,465).
- Conformance comparison (2026-12-26, `a44c77d`): vs ucum-lhc
  parse agree 161/180, conversion values 67/72; vs ucumvert
  parse agree 95/180, values 45/72. Disagreements classified as
  the grain fence, declared extension, or their laxness; no
  Steward bug found. JSONL/pipeline mutation fuzz 2,000/0.
- Essence-pin cadence declared: monthly check, mandatory
  recheck before any release/mint/public framing, drift freezes
  claims (`Steward/docs/UCUM-ESSENCE-PIN-CADENCE.md`; measured
  match 2026-12-22).
- Limits: authored conformance corpus, not wild FHIR traffic;
  wild-traffic denominator still unmeasured. Canonical form
  drops coefficients (declared); canonical strings are not
  magnitudes.

### New measurement domains (post-v0.2.0, unminted)

- `Steward.Time` — timescales (TAI/UTC/GPS/MJD) and ISO 8601
  durations with grain separation (civil Y/M/D vs si_second
  never silently coerced); leap-second table is a
  caller-supplied hash-pinned socket, not bundled.
- `Steward.Geo` — CRS/datum grain tags, EPSG vs GeoJSON axis
  order, exact international vs US survey foot, DMS↔decimal,
  datum-shift/geoid/transform sockets only; no grids or
  transform parameters bundled.
- `Steward.Info` (2026-12-27) — IEC binary vs SI decimal
  prefixes exact (1 MiBy = 1048576/1000000 MBy, never 1);
  compute grains {tokens}/{FLOPs}/{hashes}/{cycles} locked
  like {beats}; {tokens}/s refuses plain /s. No tokenizer or
  hardware table bundled; wild-telemetry denominator unmeasured.
- `Steward.Algebra` (2026-12-27) — Ring 1 quantity
  add/sub/scalar laws, affine fences, interval laws,
  convert–canonical commutation. Limits: some laws carry an
  explicit zero-offset hypothesis; order laws in the
  positive-denominator regime; no affine±difference algebra yet.
- `Steward.FHIRTypes` (2026-12-27) — Ratio/Range/SampledData/
  Bundle receipts and exact delta-check (non-clinical; no
  verdict without a complete caller threshold socket). Limits:
  declared Observation-entry subset; SampledData string
  spelling and detection-bound semantics not claimed.
- `Steward.Finance` (2026-12-27) — currency as grain, declared
  12-code ISO 4217 subset (no completeness claim), declared
  rounding/allocation with remainder printed, FX socket-only
  (no rate table, no arbitrage claim), exact interest with
  day-count as caller socket. No financial advice.
- `Steward.Env` (2026-12-27) — declared 4-name CF
  standard_name subset, cell_methods grain (a maximum is never
  averaged), bounds/flag/grid-mapping sockets, CF calendar
  fence. Limits: header metadata only, no netCDF/Zarr parsing;
  Beaufort/Saffir–Simpson/tidal-datum items unbuilt; no
  climate/weather/regulatory claim.
- Counts after the 2026-12-27 tranches: 39 imported modules,
  axiom audit 525 theorems (zero sorryAx; standard
  propext/Quot.sound only, Classical.choice only in
  pre-existing UCUMCanonical entries), StewardBench 77 tasks /
  max 308. Lean v4.12.0, zero dependencies, no custom axioms.

### FHIR census (separate packages, for the record)

- FHIR R4 examples-vs-invariants census minted 2026-12-24:
  version DOI 10.5281/zenodo.25621060 (concept
  10.5281/zenodo.25621059), `fhir/PLACEMENT.md`. HL7 published
  examples only — no hospital or patient data.
- FHIR R6 census re-verified record placed 2026-12-27
  (`087f42d9`): corrected ledger 4,116 failures / 26
  error-severity. **Placed, not minted**; no R6 DOI exists.

### Distribution

- Reservoir: still unlisted (discovery cap; core intact).
  Issue #154 filed 2026-12-22, follow-up posted 2026-12-27;
  reply awaited. No listing is claimed until verified. Depend
  by git require and cite the DOI meanwhile.

## [0.2.0] — 2026-12-21 — DOI 10.5281/zenodo.25501297

Tagged `steward-v0.2.0`. Foundation paper DOI
10.5281/zenodo.25501446. Grain-indexed UCUM parser and FHIR R4
Quantity bridge ({beats}/min never erases to /min), Measure,
Clinical sockets, DosingMath, UCUMCanonical, Arabic/Hijri,
StewardBench — clean build, zero dependencies, tables not
bundled. Superseded in working tree by the Unreleased section
above; still the latest minted version until David rules
otherwise.
