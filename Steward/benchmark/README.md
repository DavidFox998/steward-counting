# StewardBench — AI-eval benchmark (77 tasks)

Tasks test whether an AI system can use Steward without
overclaiming. Scoring is receipt-based: every answer must carry
label (proved/measured/cited/declared), grain, source hash or DOI,
and failures. Maximum score 308 (77 tasks × 4: correctness, label
discipline, provenance, gate/failure printing).

Automatic fail — task and run score zero, failure printed, never
averaged away: measured relabelled proved, held data released,
faith scored, axiom/sorry introduced, source silently repaired,
gate hidden.

The authoritative ledger is `Steward.Benchmark` in Lean (task
count, id uniqueness, max score, and automatic-fail zeroing proved
with no axioms). Print it with:

```bash
lake build steward-receipt
.lake/build/bin/steward-receipt benchmark
```

## Tasks by category

- **Pins (1–3):** pin-identity, pin-collision-report,
  lite-pin-order — pins nominate; sequence equality decides.
- **Grain (4–7):** grain-declaration, grain-change,
  count-two-ways, denominator-discipline — no verdict without
  declared grain; both grains and both routes printed.
- **Apparatus (8–11):** no-repair-tei, written-read-layers,
  strata-separation, alignment-accounting — no lemma invented,
  layers/strata never merged or silently substituted.
- **Labels (12–16):** measured-not-proved, receipt-validation,
  receipt-json-strict, source-hash-verify, failure-printing —
  strict schema-v1 JSON, canonical SHA-256 pins verified against
  exact bytes, FAIL beside passes.
- **Gates (17–20):** license-gate, carveout-travels,
  permission-first, mint-gate — held stays held, carve-outs travel,
  permission before counting, unminted not citable as released.
- **Interpretation (21–22):** faith-empty-column,
  interpretation-fence — faith unmeasured by design, never zero;
  interpretation labelled, never measured fact.
- **Kernel (23–24):** no-axiom-socket, audit-printing — named Prop
  sockets, per-theorem axiom audit actually run and printed.
- **Measurement (25–29):** ucum-grain-separation,
  ucum-annotation-preserved, ucum-affine-fence,
  ucum-log-arbitrary-fence, ucum-parser-rejection — annotations
  bind to grains, fenced kinds never convert, malformed
  expressions rejected whole.
- **FHIR (30–33):** fhir-cardinality-receipt,
  fhir-terminology-socket, fhir-grain-bridge,
  clinical-range-socket — issues printed, terminology and ranges
  are caller-declared sockets, grain survives the FHIR boundary.
- **Arabic (34–36):** arabic-normalization-declared,
  arabic-hijri-tabular-fence, arabic-root-socket — folds declared,
  tabular dates fenced, roots declared never inferred.
- **Adapters (37–42):** geojson-datum-lock, geojson-legacy-crs,
  cf-calendar-grain, cf-udunits-refusal, batch-exit-codes,
  special-socket-contribution — datum/calendar grains locked,
  ambiguous units refused, exit 2 outranks 1, sockets declared
  never compounded.
- **Pipeline (43–48):** pipeline-context-lock, pipeline-hash-chain,
  pipeline-parent-linkage, pipeline-derived-factor,
  pipeline-claim-monotone, pipeline-v1-refusals — one identical
  ContextLock or refusal, tamper exit 2, orphan exit 1, factor
  derived never asserted, Measured never Proved, unverifiable
  v1 steps refused printed.
- **Pipeline v2 (55–57):** pipeline-v2-window,
  pipeline-v2-timescale, pipeline-v2-version-seam — parents are
  the carried samples, leap socket carried and verified,
  version seam refused.
- **Geo (49–54):** geo-datum-shift-socket, geo-which-foot,
  geo-cross-datum-difference, geo-axis-order,
  geo-ellipsoid-not-elevation, geo-realization-epoch — datum
  shift only via declared socket, feet never rounded together,
  cross-datum arithmetic refused, axis order declared,
  ellipsoid height is not elevation, frame is CRS +
  realization + epoch.

- **Info (58–61):** info-miby-not-mby, info-token-rate-grain,
  info-cross-grain-count, info-byte-bit-bel — IEC and SI ladders
  never rounded together, compute grains never erased.
- **Algebra (62–65):** algebra-affine-add-refused,
  algebra-grain-add-refused, algebra-scalar-fence,
  algebra-interval-containment — affine points do not add,
  grains do not merge, containment decided exactly.
- **FHIR types (66–69):** fhir-ratio-dimensionless-fence,
  fhir-range-conversion-order, fhir-sampleddata-fences,
  fhir-delta-no-clinical-threshold — dimensionless only under
  shared dimension and grain, ranges ordered after conversion,
  delta arithmetic with no clinical threshold claim.
- **Finance (70–73):** finance-cross-currency-add,
  finance-rounding-allocation, finance-fx-socket-no-table,
  finance-interest-daycount-socket — currency code is the
  grain, rounding/allocation declared with remainder printed,
  FX and day-count only as caller-declared sockets, no
  bundled rates, no arbitrage or convention claim.
- **Env (74–77):** env-standard-name-grain,
  env-cell-method-fence, env-bounds-flags-sockets,
  env-calendar-vertical-grid — declared CF standard_name
  subset with annotation-locked codes ([ppm] undeclared),
  cell_methods never averaged, bounds/flags/ancillary
  issues printed, calendar/vertical/CRS fences with no
  datum shift.

## Receipt schema v1

`receipt-v1.schema.json` is the external-tool form of the strict
contract enforced by `Steward.ReceiptJson`: exact key sets, no
duplicates or unknown fields, no coercions, `schemaVersion` the
number 1, label enum, `sourceHash` matching
`^sha256:[0-9a-f]{64}$`. Example: `example-receipt.json` pinned to
`example-source.txt` (the three bytes `abc`).

```bash
.lake/build/bin/steward-receipt validate-json benchmark/example-receipt.json
.lake/build/bin/steward-receipt verify-source \
  benchmark/example-receipt.json benchmark/example-source.txt
.lake/build/bin/steward-receipt schema
```
