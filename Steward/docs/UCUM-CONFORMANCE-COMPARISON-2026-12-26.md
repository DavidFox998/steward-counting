# UCUM conformance comparison + JSONL/pipeline fuzz — 2026-12-26

Denominators declared before counting. Failures beside passes.
No essence/terminology table bundled; corpus expressions are the
authored 180-case set from `UCUM-CONFORMANCE-FUZZ-2026-12-22.md`.
No mint, no post, no send.

## Phase 1 — independent implementations, same 180 cases

Implementations (installed locally, no spend):
- `@lhncbc/ucum-lhc` 8.0.1 (NLM/LHC UCUM JavaScript library)
- `ucumvert` 0.6.0 on `pint` 0.26.2 (Python)

Denominator: 180 cases (146 parse-expected, 34 refuse-expected;
72 conversion-value, 22 conversion-refuse) × 2 implementations.
Compared: parse/refuse, conversion value (rel. tol. 1e-9),
conversion refusal.

### ucum-lhc 8.0.1
- Parse agree **161/180**; conversion value **67/72**;
  conversion refuse **10/22**.
- Disagreements classified, none a Steward bug:
  - Grain fence by design (12 conversion refusals they convert):
    annotation erasure (`{beats}/min -> /min`, `g/dL{Hb} -> g/dL`,
    BSA annotation, `{cells}`, `{SpO2}`, `{breaths}`, `{glucose}`),
    kind fence (`deg -> rad`, `dB -> B`, `Bq -> Hz`, `Gy -> Sv`).
    UCUM treats annotations as ignorable; Steward grain discipline
    refuses — that refusal is the contribution, printed.
  - Declared coefficient extension (ours parse, theirs refuse):
    `2m`, `2Cel`, `10*3m`, `Cel/2`, `1000g`, `60s`, `2kg`,
    `10*0m`. Attached coefficients are a printed Steward
    extension, not claimed as UCUM.
  - Their laxness (theirs parse, ours refuse): `2{beats}`,
    `3{beats}`, `m{}`, `kmin`, `k[in_i]`, `Kim`, `kb`, `d[pH]` —
    prefix/metric/annotation rules audited 2026-12-21 refuse these.
  - Their table limits: `mEq/L`, `osmol/kg` refused by ucum-lhc
    ("mEq is not a valid UCUM code"); `ha -> m2` not convertible
    there. Steward parses/converts both within family fences.
  - Precision: `mm[Hg] -> kPa` theirs 0.133322 (rounded),
    ours exact 0.133322387415.

### ucumvert 0.6.0 / pint 0.26.2
- Parse agree **95/180**; conversion value **45/72**;
  conversion refuse **17/22**.
- Dominant class: their grammar subset — pint expression syntax,
  not UCUM grammar. Annotations, bracketed atoms (`[IU]`, `[degF]`,
  `[lb_av]`, `[ft_i]`), suffix exponents (`m2`, `kg.m/s2`),
  leading solidus, `.` products, coefficients all refused there.
  Grain stratum agree 1/16 for this reason alone.
- Their laxness: `Cel/s`, `m/B` (special-unit compounds UCUM
  section 22 refuses), `m^2`, `m//s`, `meter`, empty string,
  `kmin`, `Kim`, `kb`, `kn` parse there.
- Shared fence disagreements: `deg -> rad`, `dB -> B`,
  `rad -> 1`, `Bq -> Hz`, `Gy -> Sv` convert there, refused here
  by kind fence.

Verdict: no Steward bug found by comparison; no code change.
Agreement is highest against the NLM implementation on plain
clinical expressions; every disagreement is fence-by-design,
declared extension, their laxness, or their subset/precision.

## Phase 2 — JSONL / pipeline-chain mutation fuzz

Script: `scripts/ucum_jsonl_fuzz.py`. Denominator declared first:
seed **20261226**, **N=2000** mutated batches; each batch = valid
3-node pipeline chain + 1 measure receipt, one operator per batch
from 12: tamper-hash, break-parent, relabel-proved, grain-erase,
duplicate-node, truncate-line, flip-digit, drop-field,
extra-field, swap-lines, blank-line, unicode-inject.
Invariants: exit in {0,1,2}, no crash/timeout; tamper-hash always
exit 2; grain-erase / relabel-proved / break-parent /
duplicate-node never exit 0.

Result: **invariant failures 0/2000**. Baseline batch exit 0.
Exit distribution by operator: tamper-hash 172×exit2;
break-parent 172×exit2 (hash recompute catches it);
relabel-proved 48×1 + 111×2; grain-erase 154×2;
duplicate-node 150×1; truncate-line 180×2; flip-digit 29×1+161×2;
drop-field 173×2; extra-field 175×2; swap-lines 154×1;
blank-line 160×0 (blank lines skipped, printed);
unicode-inject 161×2.

This closes the printed "JSONL/pipeline-chain mutation fuzz
still open" limit from 2026-12-22.

## Verification
- `lake build` clean; conformance re-run 180/180, expression
  fuzz 20,000/0; compound recount unchanged
  228,186/272,382 (83.77%), residual other=0.
- Audit unchanged at 355 (no Lean code changed).

## Printed limits
- Authored corpus, not wild FHIR traffic; comparison inherits
  that denominator.
- ucumvert comparison measures pint-grammar subset more than
  UCUM semantics; ucum-lhc is the meaningful comparator.
- Annotation-concatenation grain identity not claimed;
  canonical coefficient limit stands.
- One external user still open; exact-draft approval per target,
  no send/post/mint without David's word.
