# Changelog — Steward (Lean package)

All notable changes to the `steward` Lean package. Versions are
cited by their Zenodo version DOI. Concept DOIs: v0.1.0–v0.2.0
sit under 10.5281/zenodo.25467837; v0.3.0 sits under
10.5281/zenodo.25726154 (see the [0.3.0] section for why).
Measured, never relabelled Proved; limits print beside passes.

## [0.3.0] — 2026-12-28 — DOI 10.5281/zenodo.25726155

Everything below landed after v0.2.0 and is **not** covered by
DOI 10.5281/zenodo.25501297. Minted on Zenodo on 2026-12-28 as
version DOI 10.5281/zenodo.25726155 (record 25726155): tag
`steward-v0.3.0` at commit
`3b9dfd5b15b24f477970118c8ab52ea35392d7d3`, gated on that exact
commit before tagging (build exit 0; audit 646, trio-only;
essence pin rechecked the same day). The mint landed under a
new concept DOI, 10.5281/zenodo.25726154: re-authorizing
Zenodo's GitHub app reset the repository linkage, so the
release minted as the first version of a fresh concept instead
of a fourth version of concept 10.5281/zenodo.25467837, which
carries v0.1.0 and v0.2.0. Cite v0.3.0 by its version DOI.
(Steps: `Steward/docs/V0.3.0-PREP-2026-12-27.md`; release
notes: `Steward/docs/V0.3.0-RELEASE-NOTES-2026-12-28.md`.)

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
  Counts at that tranche: audit 583, StewardBench 85 tasks
  (max 340) — superseded by the head ledger below (audit 646,
  StewardBench 89 tasks / max 356).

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
  match 2026-12-22 and rechecked match 2026-12-28: 84,949
  bytes, SHA-256 `950c302a…d0784`, v2.3 rev 2026-12-08, table
  not stored; same-day recheck still required on release day).
- Limits: authored conformance corpus, not wild FHIR traffic;
  wild-traffic denominator still unmeasured. Canonical form
  drops coefficients (declared); canonical strings are not
  magnitudes.

### New measurement domains (post-v0.2.0)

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
- Counts after the 2026-12-27 tranches (historical, superseded
  by the head ledger below): 39 imported modules, axiom audit
  525 theorems, StewardBench 77 tasks / max 308. Lean v4.12.0,
  zero dependencies, no custom axioms.

### Grain-tag belts and head ledger (2026-12-27/28, head `2200c68d`)

- Grain-tag layers, each fenced, within-tag exact and
  across-tag refused by name, never collapsed: dose (Gy/RAD
  absorbed-dose vs Sv/REM dose-equivalent), angle/light (sr
  solid-angle root, lm/sph inherit, sph 4pi exact, lx
  protected), singletons (Bq, osm, [car_Au], bit), symbolic-pi
  exact layer, mercury family ruling C (essence conversion,
  exact value carried beside, difference printed per member),
  plain-path angle fence (lm->cd erased / cd->lm invented
  fenced), tag-carrying conversion (tag derived from canonical;
  a hand-built untagged value cannot launder a tag; prefixes
  scalar except prefixed [car_Au] and prefixed sph fenced,
  both essence isMetric=no/misc; raw `Measure.convert`
  untouched by design — the tag-carrying layer is the fence).
- Signed receipts + chain resume: declared key socket only, no
  key bundled, no crypto/HMAC or collision-resistance claim.
  Published-examples denominator honestly named: R4 VALID
  501/526 UCUM-coded, R6 661/664; wild traffic unmeasured.
- Belts, failures beside passes, internal beside external,
  never blended:
  - Belt-1: 73/74 distinct FHIR-example UCUM codes agree with
    essence (occurrence-weighted R4 522/526, R6 664/664, not
    pooled); sole disagreement `mEq` (essence admits only
    `meq`) settled fenced invalid case variant (UCUM case-sensitive;
    policy in root README, one place).
  - Belt-2: 170/186 = 91.40% conversion agreement vs ucum-lhc
    (wrong-if >=90% frozen before the run); close pass, scorer
    laxness and exact-vs-rounded rows counted against Steward
    where declared, not excluded.
  - Belt-3 frozen: internal 232/236 beside external 214/236;
    remaining internal 4 are declared scorer faults ([k], [G]
    stale constants, ph inverted, [LPF] drops factor 100) —
    Steward matches pinned essence 4/4, genuine bugs 0/4.
    Full scorer file hashes are prefixes only, printed
    MISSING, not smoothed.
  - Belt-4: 70/70 after the plain-path angle fence; addendum
    24/24 theorem-decided.
  - Belt-5: 72/72 at head (68/72 at examination; movement by
    kind: two expectation corrections with no behavior change
    — T1.1 explicit cancellation, T4.10 msph essence
    isMetric=no — and one code repair, partial same-tag
    cancellation family reduction, tag exponent intact).
- Head ledger at `2200c68d` (2026-12-28): 42 imported
  modules, axiom audit 646 `#print axioms` lines (zero
  sorryAx; standard axioms only, Classical.choice only in
  pre-existing UCUMCanonical entries), StewardBench 89 tasks /
  max 356. Lean v4.12.0, zero dependencies, no custom axioms,
  tables never bundled.
- Limits: wild-traffic denominator unmeasured; canonical form
  drops coefficients (canonical strings are not magnitudes);
  annotation concatenation lossy at the Measure layer;
  prefixed [car_Au] fenced unruled; belt denominators are
  declared/frozen sets, not wild traffic.

### FHIR census (separate packages, for the record)

- FHIR R4 examples-vs-invariants census minted 2026-12-24:
  version DOI 10.5281/zenodo.25621060 (concept
  10.5281/zenodo.25621059), `fhir/PLACEMENT.md`. HL7 published
  examples only — no hospital or patient data.
- FHIR R6 census minted 2026-12-28: version DOI
  10.5281/zenodo.25723457 (concept 10.5281/zenodo.25723456);
  corrected ledger 4,116 failures / 26 error-severity.

### Distribution

- Reservoir: still unlisted (discovery cap; core intact).
  Issue #154 filed 2026-12-22, follow-up 2026-12-27;
  discovery-cap PR #159 submitted 2026-12-28 acknowledging
  #133; reply awaited. No listing is claimed until verified. Depend
  by git require and cite the DOI meanwhile.

## [0.2.0] — 2026-12-21 — DOI 10.5281/zenodo.25501297

Tagged `steward-v0.2.0`. Foundation paper DOI
10.5281/zenodo.25501446. Grain-indexed UCUM parser and FHIR R4
Quantity bridge ({beats}/min never erases to /min), Measure,
Clinical sockets, DosingMath, UCUMCanonical, Arabic/Hijri,
StewardBench — clean build, zero dependencies, tables not
bundled. Superseded in the working tree by the [0.3.0] section above;
still the latest minted version until the v0.3.0 tag and mint
land on David's word.
