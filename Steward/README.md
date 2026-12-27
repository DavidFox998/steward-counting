# Steward — canonical Lean package

Operation No Quarter, Phases 2–3. The importable form of Steward Counting:
cite it by importing it, and by its DOI.

```lean
import Steward
```

## Cite this exact version

> Fox, David J. (Entangled Technologies LLC). *Steward Counting:
> Psalter as Theorem*, version 1.0.1. Zenodo.
> DOI: [10.5281/zenodo.25201011](https://doi.org/10.5281/zenodo.25201011).
> GitHub: DavidFox998/steward-counting.

Full package/DOI list: `CITE-STEWARD.md` at the repository root.
Attribution form required on redistribution: root `NOTICE`.

## Modules

- `Steward.Core` — pins (`Pin`, `pairPin`, `litePin`), declared grain
  (`Grain`), claim labels (`ClaimLabel`: proved / measured / cited /
  declared), receipts (`Receipt`) with provenance and failures printed.
- `Steward.Psalter.Tunes` — all 150 Genevan tunes declared as
  (MIDI pitch, ticks) pairs, namespace `StewardPsalter` preserved from
  the minted kernel. Interval sequences, rhythm, transposition
  invariance proved.
- `Steward.Psalter.Contrafactum` — complete contrafactum census:
  20 collision classes, 44/150 members, 106 unique, 126 distinct
  interval sequences, completeness proved in-kernel.
- `Steward.Corpus` — pinned sources, rights rows, witnesses, canonical
  unit addresses, readings, and no-repair apparatus entries.
- `Steward.Census` — partition/append census laws and exact density.
- `Steward.Receipt` — receipt validation; Measured is never relabelled
  Proved.
- `Steward.Corpus.Alignment` — paired/source-only/target-only alignment
  operations with projection completeness theorems.
- `Steward.Corpus.TEI` — TEI `app`/`lem`/`rdg` bridge; no lemma is
  invented when no preferred witness is declared.
- `Steward.LordsPrayer` — first data package: four-witness census,
  Greek/NASB/KJV marker strata, hinge splits, failures printed.
  NASB wording is excluded; derived positions only, Lockman fence
  explicit. DOI 10.5281/zenodo.25459162.

- `Steward.Leningrad` — Leningrad Codex census data package: 39-book
  table in codex order (23,213 verses; 305,507 written-layer words;
  1,197,042 letters; read layer 1,278 words / 6,029 letters separate),
  codex units, two Torah witnesses (304,850 vs MAM 304,801, located
  difference 111 verses / net +49 / gross 113), Masorah grades
  (2 agree, 13 differ), pin columns with faith the only empty column
  by design. **Not minted**: no DOI, `package.publishable = false`
  proved in-kernel; exact-package approval and six adoptions remain
  David's ruling. morphhb/WLC + MAM attribution lines finalize at mint.
- `Steward.Psalter.Census` — Psalter census package: five-book
  partition (41+31+17+17+44=150; verses 637+495+368+323+704=2,527),
  text census (19,587 tokens, 78,833 letters, qere 70/323 separate),
  doxology ends, tradition-labelled collections, superscription
  attribution partition, divine-name panel (1,269), tune census tied
  to the contrafactum kernel theorems (20/44/106/126).
  DOI 10.5281/zenodo.25201011.

- `Steward.KSeries` / `Steward.Saints` / `Steward.Solomon` —
  registry data packages; held kernels not publishable in-kernel.
- `Steward.AddressGraph` — declared correspondence graph;
  nomination is not identity.
- `Steward.Sha256` + `Steward.ReceiptJson` — pure-Lean SHA-256
  (FIPS 180-4) and strict schema-v1 JSON receipts: exact keys, no
  duplicates/unknown fields/coercions, canonical
  `sha256:<64 lowercase hex>` source pins verified against exact
  bytes. Schema: `benchmark/receipt-v1.schema.json`.
- `Steward.Benchmark` + `steward-receipt` CLI — StewardBench,
  77-task AI-eval ledger (max 308, automatic fail zeroes the run)
  and receipt validation/source verification
  (`lake build steward-receipt` from inside `Steward/`; commands:
  `validate`, `validate-json`, `verify-source`, `sha256`, `schema`,
  `relabel`, `benchmark`, `validate-measure`, `validate-batch`
  streaming JSONL with exit 0/1/2, summary `claimLabel=Measured`).
- `Steward.SpecialSocket` — caller-declared special-function
  sockets (pin/declarer/domain, exact evaluator, domain refusal
  printed, Measured receipts). The compound fence stays: sockets
  never compound a special unit (paper §11).
- `Steward.Geo` — geodesy/datum kernel (roadmap Step 2,
  post-v0.2.0, unminted): CRS grain tags with EPSG vs GeoJSON
  axis order declared, vertical datum kinds (orthometric /
  tidal / ambiguous MSL / ellipsoidal), exact foot definitions
  ([ft_i] 381/1250 m vs [ft_us] 1200/3937 m, ratio
  1500000/1499997), DMS <-> decimal exact, elevation arithmetic
  only within one datum, datum shift / geoid separation / CRS
  transform only via declared pinned sockets (no grids or
  models bundled), realization/epoch frame locks.
  `steward-geo-shift-v1` receipts verify in `validate-batch`.
- `Steward.Adapter.GeoJSON` / `Steward.Adapter.CF` — RFC 7946
  datum-locked features (legacy `crs` refused even with a bridge
  pin; z/depth refused, not dropped) and CF calendar-grain/
  UDUNITS→UCUM headers (bare `1e-3` is not psu; exact spellings,
  calendar-aware epochs). `Steward.Batch` validates their JSONL
  receipts (annotation grain on both sides of a conversion;
  schema exit 2 outranks semantic exit 1 within a line);
  `scripts/steward_gate.py` extracts them from Python pipelines.
  Audit ledger: `docs/BATCH-ADAPTER-HONESTY-2026-12-22.md`.
- `Steward.Pipeline` — ContextLock frame (timescale/grain/leap
  pin + CRS/datum/datum pin + UCUM code/grain), claim-join
  monotonicity, window-fold uniform-lock law, and the
  steward-pipeline-v1/v2 hash-chained DAG verified across
  lines by `validate-batch` (tamper exit 2, broken link/frame
  drift exit 1; unitConvert factor derived, never
  caller-asserted; v1 refuses windowAggregate/nonzero
  timescaleShift printed, v2 carries timestamped samples —
  multi-parent window fold recomputed under one identical
  ContextLock, timescaleShift socket-verified TAI/UTC/GPS).
  `build_pipeline_chain` / `build_pipeline_chain_v2` /
  `build_window_aggregate_node` in `scripts/steward_gate.py`;
  ledger `docs/PIPELINE-V2-2026-12-22.md`.
  Remaining build ledger: `docs/EQUIPMENT-LIST-2026-12-21.md`.
- `docs/FOUNDATION-PAPER-DRAFT.md` — draft, not minted/submitted.

- `Steward.Measure` — verified measurement: exact rational
  magnitudes (no floats), UCUM unit-expression parser (declared
  subset), dimension vectors, affine temperature, logarithmic /
  arbitrary units fenced (never converted), annotations preserved
  in receipts, uncertainty intervals. UCUM terms fence in module.
- `Steward.FHIR` — FHIR R4 Quantity/Observation validation kernel
  on Measure: UCUM-coded quantities convert exactly, required
  fields/cardinality validated with issues printed, Bundle
  traversal, terminology as caller-supplied provider socket
  (SNOMED/LOINC/ICD/CPT/RxNorm not bundled — own licenses).
  Verification kernel, not a clinical product.
- `Steward.FHIRTypes` — Ring 2 FHIR datatype fences
  (2026-12-27, post-v0.2.0, unminted): Ratio dimensionless
  only under shared dimension and grain, otherwise a declared
  rate carrying both codes; Range ordering and containment
  decided after exact conversion to a common unit;
  SampledData period/dimensions/data-divisibility fences;
  Bundle receipts (transaction atomicity printed, batch
  per-entry, Measured); Observation delta-check exact in a
  declared unit, antisymmetric, percent refused on zero or
  affine baselines, thresholds only as caller-declared
  sockets — arithmetic, no clinical claim.
- `Steward.Finance` — Roadmap Step 4 currency grains
  (2026-12-27, post-v0.2.0, unminted): declared ISO 4217
  subset (12 codes; USD/EUR/... minor exponent 2, JPY 0,
  KWD 3; no completeness claim), `Money c` typed by currency
  so cross-currency addition does not elaborate and runtime
  `DynMoney` addition refuses as `none`; exact minor-unit
  rounding under declared modes (half-even, half-away,
  truncate, floor, ceil — receipted, never defaulted),
  equal allocation with the sub-minor remainder printed and
  shares-plus-remainder proved exact; FX only through
  caller-declared sockets (declarer/canonical pin/as-of date,
  no rate table bundled, inverse derived exactly, triangle
  only under its own declaration, no arbitrage claim);
  simple/compound interest exact over declared rate/periods
  with day-count as a declared socket (Act/360 vs Act/365F
  receipts name their convention, neither claimed correct),
  percent/bps exact. No financial advice.
- `Steward.Env` — Roadmap Step 5 CF environmental variable
  grains (2026-12-27, post-v0.2.0, unminted): declared
  standard_name subset (air_temperature K/Cel affine-exact,
  sea_water_salinity {psu}, PM2.5 ug{PM2.5}/m3,
  mole_fraction_of_carbon_dioxide_in_air umol{CO2}/mol —
  bare ppm unparseable and [ppm] annotationless, both
  undeclared so the CO2 grain cannot erase; no CF-table
  completeness claim), cell_methods grain (mean / maximum /
  minimum / point / sum distinct, never averaged together),
  exact bounds with containment/subset laws, flag_values /
  flag_meanings and grid-mapping declaration sockets (CRS
  name is a grain label; no datum shift performed), time
  bounds on CF calendar grains (360_day never aligns with
  Gregorian), vertical positive up/down fence, ancillary
  variables declared in-bundle. Env quantities typed by
  standard name + cell method + calendar; conversion only
  to declared codes through Measure. No climate claim.
- `Steward.UCUM` — grain-indexed typed quantities over Measure:
  UCUM-base DimVec (m, s, g, rad, K, C, cd), UnitExpr/Quantity
  carrying grain in the type, Commensurate conversion witness
  (same grain + same dimension + linear), spec pin and receipt.
  {verses} and {letters} counts cannot convert into each other.
- `Steward.Arabic` — Arabic text kernel + tabular Hijri calendar:
  declared normalization options (nothing folds silently),
  dediacritization, Arabic-Indic numerals, abjad values, token
  addresses, root/pattern declared socket, Hijri↔Gregorian via
  JDN. No corpus text bundled; observational dates fenced.
- `Steward.FHIRUCUM` — grain-aware FHIR × UCUM bridge: FHIR
  Quantity/Observation values become grain-indexed typed
  quantities, so {beats}/min and {cells}/uL cannot convert into
  plain rates/concentrations; annotation and grain printed in
  receipts, affine/logarithmic fences held at the bridge.
- `Steward.Clinical` — reference-range assessment as declared
  sockets only: no range bundled, no clinical claim; missing
  provider/range/provenance or grain mismatch is `unknown`,
  printed.
- `Steward.DosingMath` — dimensional cancellation as pure unit
  arithmetic (non-clinical): per-mass rates cancel against a
  pinned mass quantity, concentration × volume-rate likewise,
  grain- and fence-checked, failures `none`. It verifies units
  cancel; it recommends and bounds nothing.
- `Steward.UCUMCanonical` — semantic canonical form: exact
  normalized coefficient × sorted SI base factors, annotation
  carried, so equivalent units deduplicate (N = kg.m/s2,
  mg/dL = cg/L) while {beats}/min never joins /min and mEq/L
  never joins mmol/L. Round-trip and idempotence kernel-decided
  over a declared 38-code suite.
- `Steward.Time` — timescales and ISO 8601 durations,
  grain-separated (roadmap Step 1, 2026-12-21; post-v0.2.0,
  unminted — not covered by the v0.2.0 DOI): `calendar_civil`
  durations (any date component, whole) never silently coerce
  to `si_second` elapsed seconds; `P1D` refuses to add to
  `PT86400S`, `P1M` is not `PT1M`. TAI/UTC/GPS/MJD are instant
  types with JDN epoch anchors; TAI-GPS = 19 s exact; UTC
  conversion only through a caller-supplied hash-pinned
  leap-second socket (no IERS table bundled; synthetic fixture
  labelled not for real conversion), leap second carried as
  second-of-day in [86400, 86401); civil-to-elapsed only
  through a declared anchor (date, timescale, month-end rule,
  leap socket for UTC). Smoke suite: `examples/TimeSmoke.lean`
  (18 spellings by grain, failures printed).
- `examples/UCUMSmoke.lean` — 50 common clinical lab/vital
  UCUM expressions kernel-checked (parse, grain, canonical
  round-trip), plus the 7 formerly-failing spellings inspected
  and expanded under declared fences (U/L and fL linear;
  mEq/L, osmol/kg quantity-kind fenced, never to mol;
  ug/(kg.min) grouping; [IU]/L compounded arbitrary, never
  converts; mL/(min.1.73_m2) via the declared BSA annotation
  repair), with malformed/outside spellings still printed as
  failures.
- `Steward.LocusAdapter` — neutral external-locus adapter
  (tradition, unit path, uid) to UnitRef through a caller-declared
  mapping socket; no Lean_Scripture code/data bundled, adapted
  edges are declared alignment, never identity.

## Build and audit

Toolchain pinned: `leanprover/lean4:v4.12.0`. No dependencies.

From the repository root (the Reservoir package root):

```bash
lake build                             # clean, ~37 s on the build machine
lake env lean Steward/Audit.lean       # axiom audit
lake env lean Steward/examples/Example.lean
```

This folder also carries its own `lakefile.toml`, so it builds
standalone from inside `Steward/` with the same commands minus the
`Steward/` prefix.

Audit result (2026-12-20 Phase 3): audited theorems depend on no
axioms or only standard `propext`/`Quot.sound`. No `sorryAx`, no `sorry`, no `native_decide`,
no axiom declarations, no `:= True` sockets.

Theorem index: `THEOREM-INDEX.md`. Dataset card: `DATASET-CARD.md`.

## Documentation

Modules carry doc comments throughout, ready for doc-gen4. The doc-gen4
dependency is deliberately not vendored in this package (it would break
the zero-dependency, pinned-toolchain build); generate docs from a
downstream project that requires both `steward` and `doc-gen4`, or see
the theorem index.

## Licenses and fences — read before reuse

- Code: Apache-2.0. Papers/data/docs: CC BY 4.0 where rights allow.
  Root `LICENSE`, `NOTICE`, `LICENSE-MATRIX.md` govern.
- Declared tune data: 109 KLCCL edited scores (CC0) + 41 frozen
  Goudimel tenor transcriptions (**CC BY-NC-SA, licence note at
  Talitha's gate**). That carve-out travels with the data; this package
  does not relicense it.
- Nothing here claims ownership of scripture, the Genevan tunes as
  historical material, mathematical facts, or subject matter. What is
  protected is the original expression: this encoding, selection,
  arrangement, proofs, and documentation — with attribution as above.
- Held items (K7/K8/K12/K13, cuneiform, NASB95, NABRE) are not in
  this package. Leningrad census data is in `Steward.Leningrad`
  with its mint gate encoded (no DOI, not publishable); it is not
  a citable release until David approves the exact package.
  See root `LICENSE-MATRIX.md`.

> **UCUM coverage, measured 2026-12-21:** against the pinned
> official essence (v2.3, SHA-256 in `Steward.UCUM.essencePin`),
> the declared subset parses 36 of 320 unit/base atoms and
> 12 of 24 prefixes. It is a clinical-expression subset, not
> the full UCUM table. Counts and fences:
> `docs/UCUM-MEASUREMENT-2026-12-21.md`.

## Reservoir

The repository root carries the Reservoir package files
(`lakefile.toml` with name `steward`, version, keywords, description,
homepage, license; `lean-toolchain`; `lake-manifest.json`), and its
`Steward` library points at this folder via `srcDir`, so archive
paths are unchanged and `import Steward` resolves from the root.
Depend on it by git require (see root `README.md`) and cite the DOI.
