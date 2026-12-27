# Steward Roadmap — Measurement Domains, Step by Step

Stored 2026-12-21 on David's word, from the Gemini roadmap discussion.
This is a plan, not a claim: nothing below is built until its step lands,
builds clean, and is audited. Failures print beside passes at every step.

## Where we stand (verified 2026-12-21)

- Steward v0.2.0 tagged `steward-v0.2.0` on `e1fb7b24`, minted
  DOI 10.5281/zenodo.25501297 (concept 25467837); foundation paper
  DOI 10.5281/zenodo.25501446. DOI follow-up commit `117163e1`.
- 39 imported modules incl. the Benchmark ledger
  (2026-12-27 count sweep; 30/30 at the 2026-12-21
  writing), Lean v4.12.0, zero dependencies, no custom axioms.
  StewardBench 77 tasks / max 308 (info + algebra + fhir-types
  + finance + env categories added 2026-12-27; 57 / 228 before).
  Audit set 525 theorems (199 at first writing, 355 before the
  2026-12-27 tranches; the earlier 367 omitted Algebra's 46).
- Already built: Core, Corpus, Census, Receipt, ReceiptJson (strict schema,
  canonical `sha256:<64 hex>` pins), pure-Lean SHA-256, Measure (exact
  rationals, UCUM subset parser), UCUM (grain-indexed `UnitExpr γ`,
  `Commensurate` with `same_grain`), FHIR, FHIRUCUM bridge, Clinical
  (declared-range sockets), DosingMath (dimensional cancellation,
  non-clinical), UCUMCanonical, Arabic + tabular Hijri, LocusAdapter,
  AddressGraph, Alignment, TEI, KSeries/Saints/Solomon/Leningrad/Psalter/
  Lord's Prayer packages.
- Reservoir: not listed at the 2026-12-21 10:03 PT check (2 stars, gates
  met); recheck 2026-12-22. No listing claimed until verified.
- Law Steward is Claude's lane (Talitha, 2026-12-21 08:20 PT). Beacon's
  lane is medical UCUM and this measurement roadmap.

## House rules that bind every step

1. No axiom, no `:= True`, no `trivial`, no sorry, no native_decide.
   Unformalized external facts become named sockets / caller-declared pins.
2. Measure before writing; declare grain before any verdict; failures
   printed beside passes; Measured never relabelled Proved.
3. Zero external dependencies (no Mathlib) unless David rules otherwise.
4. License fences travel with the code: UCUM subset is an independent
   implementation (table/spec text not reproduced, not a competing
   standard); FHIR terminologies (SNOMED/LOINC/ICD/CPT/RxNorm-UMLS) not
   bundled; clinical ranges are caller-declared sockets only; held corpus
   material (K7/K8/K12/K13/K14, NASB95, NABRE, Leningrad mint) stays held.
5. Each step: build clean → audit (`#print axioms`, standard
   propext/Quot.sound only) → examples/smoke suite with printed failures →
   push → read-back verify → relay Talitha. Mint/send only on David's word
   per exact package/draft. Lean Zulip is out; FHIR chat is allowed.

## The sequence

Order is dependency-driven: Time and Geo supply the frame locks that
Pipeline, Spec, and the adapters compose; CLI/Python/CI makes every
domain usable by non-Lean pipelines; Bench locks each domain in as
regression coverage as it lands.

### Step 1 — Steward.Time (timescales & ISO 8601)
- Why first: highest universal reuse; builds on JDN round-trips already
  verified in Steward.Arabic (tabular Hijri ↔ Gregorian).
- Build: ISO 8601 durations with grain separation (calendar_civil
  Y/M/D vs si_second fixed elapsed seconds — never silently coerced);
  TAI / UTC / GPS / MJD timescale types; leap-second table as a
  caller-supplied, hash-pinned socket (IERS table not bundled);
  epoch anchors + exact rational offsets; round-trip theorems.
- Fences: observational/religious calendar dates belong to authorities;
  UTC↔TAI conversion refuses without a pinned leap table.
- Exit proof: duration-grain mismatch refused in kernel; TAI−GPS = 19 s
  exact; UTC conversion with pinned table vs refusal without.

### Step 2 — Steward.Geo / Steward.Datum (geodesy & vertical datums)
- Status 2026-12-21: landed — `Steward.Geo` kernel (CRS/datum
  grain tags, EPSG vs GeoJSON axis order, datum kinds, exact
  feet, DMS <-> decimal, same-datum elevation arithmetic,
  datum-shift/geoid/CRS-transform sockets, realization/epoch
  locks); GeoJSON adapter and Pipeline now share the kernel
  types; `steward-geo-shift-v1` in validate-batch +
  `make_geo_shift_receipt`/DMS helpers in steward_gate.py;
  Bench geo category 49-54. Post-v0.2.0, unminted; no grids,
  geoid models, or transform parameters bundled.
- Why: datum collisions are the spatial twin of unit erasure; direct
  utility for NOAA/USGS telemetry and David's coastal work.
- Build: horizontal CRS grain tags (WGS84/EPSG:4326, NAD83/EPSG:4269);
  vertical datum grain tags (NAVD88, NGVD29, MLLW, MSL, MHHW,
  WGS84 ellipsoid); exact rational foot definitions (international foot
  0.3048 m vs US survey foot 1200/3937 m); DMS ↔ decimal degrees exact;
  datum shift only via caller-declared, hash-pinned transform socket.
- Fences: no bundled datum-shift grids; ft[MLLW] − ft[NAVD88] refuses
  without a pinned offset receipt.
- Exit proof: survey-foot vs international-foot quantities do not
  convert silently; MLLW→NAVD88 without socket = printed refusal.

### Step 3 — Steward.Info (IEC information & compute telemetry)
- Status 2026-12-27: landed post-v0.2.0, unminted
  (`Steward/Steward/Info.lean`, ledger
  `Steward/docs/INFO-STEP3-2026-12-27.md`). Exit proof met in
  UCUM spelling: 1 MiBy = 1048576/1000000 MBy exact, never 1;
  {tokens}/s refuses plain /s, converts to {tokens}/min.
- Why: lightweight extension of Measure/UCUM; immediate AI-eval relevance.
- Build: IEC binary prefixes (Ki=2^10, Mi=2^20, Gi…) beside SI decimal
  prefixes as exact rationals; discrete compute grains {tokens},
  {FLOPs}, {hashes}, {cycles} grain-locked like {beats}; rates
  ({tokens}/s) compose with Time's si_second grain.
- Exit proof: 1 MiB ≠ 1 MB in kernel (1048576 vs 1000000 bytes exact);
  {tokens}/s does not convert to plain /s.

### Step 4 — Steward.Finance (ISO 4217 & day-count)
- Status 2026-12-27: landed post-v0.2.0, unminted
  (`Steward/Steward/Finance.lean`, Tranche 3). Declared
  12-code ISO 4217 subset with minor exponents (JPY 0, KWD 3,
  rest 2; no completeness claim); `Money c` typed by currency,
  runtime cross-currency add/sub refused `none`; declared
  rounding modes receipted, allocation remainder printed with
  split-sum proved; FX socket-only (declarer/pin/as-of, no
  table, inverse exact, triangle only under its own
  declaration, no arbitrage claim); interest exact with
  day-count socket, percent/bps exact. Exit proof met:
  cross-currency addition refused; synthetic Act/360 (450)
  vs Act/365F (32400/73) accrual differs and both receipts
  name their declared convention. Bench finance category
  70-73; audit +36 (447 -> 483).
- Build: currency code as non-commensurate grain (USD + EUR refuses);
  exact minor-unit arithmetic with declared rounding/allocation rules;
  basis points exact; day-count conventions (Act/360, Act/365F, 30/360)
  as declared sockets over Measure.Exact + Time dates; exchange rates
  caller-supplied, hash-pinned MappingSockets only.
- Fences: no bundled rate tables; no financial advice; rounding rule
  always declared in the receipt, never defaulted silently.
- Exit proof: cross-currency addition refused; Act/360 vs Act/365F
  accrual differs and both receipts name their convention.

### Step 5 — Steward.Env (environmental / hydrology / meteorology)
- Status 2026-12-27: landed post-v0.2.0, unminted
  (`Steward/Steward/Env.lean`, Tranche 4) as CF depth:
  declared 4-name standard_name subset (air_temperature
  K/Cel affine, sea_water_salinity {psu}, PM2.5
  ug{PM2.5}/m3, CO2 umol{CO2}/mol; bare ppm does not parse
  and [ppm] is annotationless, so neither is declared),
  cell_methods grain (mean/maximum/minimum/point/sum never
  averaged together), exact bounds containment, flag and
  grid-mapping sockets (CRS declared, no datum shift),
  time bounds on CF calendar grains, vertical positive
  up/down fence, ancillary variables declared in-bundle;
  env quantities typed by standard name + cell method +
  calendar, conversion only to declared codes. Exit proof
  met in CF form: mean + maximum refused, 360_day bounds
  never align with Gregorian, mixed CRS flagged unshifted.
  Bench env category 74-77; audit +42 (483 -> 525). The
  ordinal-scale (Beaufort / Saffir–Simpson) and tidal-datum
  items below remain unbuilt — not claimed by this tranche.
- Build: WMO/NOAA-style ordinal scales (Beaufort, Saffir–Simpson) fenced
  like [pH]/dB — parse and receipt, never linear-convert; tidal datum
  readings on Step 2's Geo locks; salinity grain {psu} fenced
  dimensionless; SensorThings/CF-style variable metadata sockets.
- Fences: thresholds (flood stage, water quality) are caller-declared
  sockets (Step 7 pattern), never bundled regulatory values.
- Exit proof: Beaufort 8 does not convert to m/s without a declared
  socket; gauge readings across datums refuse aggregation.

### Step 6 — CLI batch gate + Python wrapper + CI
- Status 2026-12-21: validate-measure/validate-batch, steward_gate.py
  (measure/time/geo/geojson/cf extractors), unittest suite and CI
  gate template (docs/ci/steward-gate.yml: build, audit, Python
  tests, exit 0/1/2; steps verified locally) landed — activation
  needs copy to .github/workflows/ (integration 403 on workflow
  paths); prebuilt binaries still open.
- Build: `steward-receipt validate-measure <file.json>` and
  `validate-batch <bundle.jsonl | ->` streaming JSONL in constant memory;
  deterministic exit codes 0 pass / 1 semantic failure (grain, datum,
  fenced unit, Measured→Proved relabel) / 2 schema-parse error
  (malformed JSON, duplicate/unknown keys, non-canonical pin);
  summary line always echoes `claimLabel=Measured`.
- Schemas: `steward-measure-v1`, `steward-time-v1`, `steward-geo-v1`
  (exact rational magnitude strings "95/1", never floats; canonical
  sha256 pins; explicit grain/datum/timescale fields).
- Python: `scripts/steward_gate.py`, stdlib only (Fraction, hashlib,
  json, subprocess); float inputs rejected at entry; helpers for measure,
  time (explicit offset required, leap-table pin), geo (datum locks,
  survey-foot precision); compact key-sorted JSONL emission.
- CI: drop-in GitHub Actions workflow template (build steward-receipt,
  validate emitted JSONL); prebuilt release binaries considered at the
  next tag so Python users need no Lean install.
- Exit proof: pytest suite over steward_gate.py demonstrating exit
  0/1/2 against the real binary, failures printed.

### Step 7 — Steward.Pipeline (cross-domain provenance)
- Status 2026-12-21: core landed — ContextLock, claim-join
  monotonicity, window-fold uniform-lock law, steward-pipeline-v1
  hash chain in validate-batch (canonical JSON + pure-Lean
  SHA-256 recompute; tamper exit 2, broken link/frame drift/
  relabel exit 1), build_pipeline_chain in steward_gate.py,
  Bench pipeline category. Reconciled: unitConvert factor
  derived from UCUM (parameter must equal it), datumShift is a
  declared offset socket (pin names the transform), and
  windowAggregate / nonzero timescaleShift are refused in v1
  printed (no sample set / timestamp field to verify against).
  Schema v2 landed 2026-12-22: timestamped samples,
  multi-parent windowAggregate (parents are the sample nodes,
  fold recomputed), socket-verified timescaleShift TAI/UTC/GPS;
  ledger docs/PIPELINE-V2-2026-12-22.md. Full remaining ledger:
  docs/EQUIPMENT-LIST-2026-12-21.md.
- Build: ContextLock (timescale + duration grain + leap pin; CRS +
  vertical datum + datum pin; UnitExpr γ) required to combine, difference,
  or window records; PipelineNode DAG with parentHashes (content-addressed
  over canonical receipt JSON via Steward.Sha256, labelled Measured);
  StepOutcome verified/refused with partial receipt and printed reason.
- Laws to prove: frame-lock preservation under composition; windowed
  aggregation requires uniform lock + si_second stride; claim-label
  monotonicity (any Measured/Cited leaf ⇒ pipeline never Proved).
- Schema: `steward-pipeline-v1`/`v2` JSONL; validate-batch verifies parent
  hash linkage across lines (0 clean / 1 broken lock or label / 2 schema).
- Exit proof: coastal gauge example end-to-end (Geo + Time + UCUM →
  signed receipt chain); mid-window datum shift refused.

### Step 8 — Steward.Spec (executable contracts)
- Build: Clinical-socket pattern generalized — caller-declared thresholds
  with population/source pin/declarer, verdicts print diagnostics instead
  of bare false; unknown printed when socket or pin missing.
- Domains: EPA-style water quality, coastal flood stage, engineering
  unit-consistency gates — all as declared sockets, no bundled regulation.
- Exit proof: violation, pass, and unknown all printed with reasons;
  grain/datum mismatch yields unknown, never a silent pass.

### Step 9 — Open-format adapters: GeoJSON + CF Conventions
- Status 2026-12-21: GeoJSON + CF adapters, batch schemas and Python
  extractors landed (legacy crs refused even with bridge pin;
  bare 1e-3 not psu). Uniform-stride verification still open.
- GeoJSON (RFC 7946): exact rational coordinate parsing (NaN/Infinity
  refused), lon/lat bounds in kernel, explicit verticalDatum + UCUM unit
  required for elevation properties, legacy `crs` member refused even
  with a datumBridgePin (a pin names a transform, it does not perform
  one); one Measured receipt per Feature. Batch/adapter honesty audit
  2026-12-22: `docs/BATCH-ADAPTER-HONESTY-2026-12-22.md`.
- CF (NetCDF/Zarr headers): UDUNITS→UCUM deterministic mappings
  ("m s-1"→"m/s", "degree_Celsius"→"Cel", "degrees_north"→"deg",
  psu fenced); ambiguous strings ("level", "sigma", bare "count")
  refused printed; CF calendars (standard, proleptic_gregorian, 360_day,
  365_day/noleap) grain-separated so model time never subtracts from
  observational UTC/TAI; "<unit> since <epoch>" axis parsing with pinned
  epoch + uniform-stride verification.
- Fences: header-driven only — no GDAL/netCDF4, no bundled tables;
  Python loaders extract metadata, steward_gate.py emits JSONL.
- Exit proof: smoke suites with printed refusals, same discipline as the
  50+7 clinical UCUM suite.

### Step 10 — StewardBench multi-domain expansion
- Runs alongside Steps 1–9, not after: each domain adds adversarial
  tasks (datum trap, timescale trap, MiB/MB trap, currency trap,
  calendar-grain trap) requiring zero-axiom receipts; automatic-fail
  zeroing and Proved/Measured separation already proved stay invariant.
- Exit proof per addition: category counts proved, CLI totals updated,
  README/theorem-index/dataset-card counts swept in the same push.

## Distribution (parallel track, exact-draft approvals)

"First wave" means the first batch of distribution actions from the
30-avenue tracker, staged DOI-filled and awaiting David's exact-draft
approval per target — nothing sent yet:
1. FHIR chat #implementers post (chat.fhir.org; allowed — only Lean
   Zulip is out).
2. GitHub release page polish + topics.
3. awesome-lean PR.
4. ORCID works entries (David's account).
5. Regenstrief/UCUM-org and NLM notification emails (separate approvals).
6. Physlib/Englib and DoseGate/MedLean neighbour letters.
7. Reddit / Show HN — David posts in his own words.
8. arXiv submission decision.
9. StewardBench index submission.
Later waves: registries/indexes, HL7/FHIR DevDays, AMIA, QUDT/BIPM,
OpenMRS/HAPI/Firely/Medplum, CPP/ITP artifacts, FRO showcase, DH/scripture
lanes. Tracker: steward-v0.2-mint-2026-12-21/distribution/TRACKER-30-AVENUES.md.
Already out 2026-12-21: "UCUM adapted to Lean4" email to Buzzard,
Rothgang, Commelin, Avigad, Hairer, and Dr. Che (BSD comptometer linked).

## Gates summary

- Reservoir listing: recheck 2026-12-22; claim only when verified.
- Each roadmap step: David's go (autopilot covers Steward pipe builds;
  mints and sends remain per-word / per-exact-draft).
- Next tag (v0.3.0) after Steps 1–3 + 6 land, or on David's word;
  Zenodo new version under concept DOI 25467837.
- Codegeist: deadline 2026-12-22 noon PT, go/no-go still David's
  (Forge login gate); Steward Receipt for Jira plan priced.
- Friedman reply watch; Leningrad exact-package approval; Talitha
  licence gates (K7/K8/K12/K13/K14) — unchanged by this roadmap.
