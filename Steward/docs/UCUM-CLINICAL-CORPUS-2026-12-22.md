# UCUM clinical corpus measurement — 2026-12-22

Measured before any further public framing. Failures printed
beside passes. This file records counts, not claims.

Companion code: `examples/UCUMClinicalCorpus.lean` (from
`Steward/`). Every count and failure list below is
kernel-decided there by per-group `decide` theorems; the
clinical subtotal and whole-corpus counts are derived from
the group theorems by rewriting, not re-measured.

## The denominator (declared grain)

One corpus member = one distinct expression string. The
denominator is **N = 187 distinct strings**, compiled from
clinical UCUM expressions as seen in FHIR/LOINC-style
laboratory, vitals, renal, dosing, and blood-gas usage,
grouped before counting:

| Group | N | Scope |
|---|---:|---|
| chemistry | 36 | electrolytes, metabolites, enzymes, immunoassay |
| hematology | 24 | cell counts, indices, coagulation, urinalysis fields |
| vitals | 27 | pressures, counted rates, temperature, anthropometrics, time bases |
| renal | 25 | eGFR spellings, fluids, urine ratios and timed collections |
| dosing | 28 | weight/surface-area dosing, infusion rates, dose forms |
| blood gas | 15 | [pH], flows, indices, vascular/airway resistance |
| micro/other | 18 | viral load, colony counts, radiation, ECG, audiology |
| hard spellings | 14 | feed spellings that are not strict UCUM (declared) |
| **Total** | **187** | |

The first seven groups (**173**) are the clinical corpus
proper. The hard-spelling group is a declared member of the
denominator, reported as its own row: never silently dropped
to raise the rate, never silently merged to lower it. Both
readings — clinical 173 and whole 187 — are printed
throughout.

The corpus is a superset of the UCUMSmoke suite (50 + 7
expanded spellings): 130 of the 187 strings are new beyond
that suite. Hard spellings required by the commission are
all present: `mEq/L`, `[IU]/L`, `U/L`, `osmol/kg`, `10*3/uL`,
`mm[Hg]`, `{beats}/min`, `mL/min{1.73_m2}`, `ug/kg/min`,
`mg/kg/d`, `[pH]`, `%`.

Distinctness is kernel-decided (`corpus_distinct`):
deduplication by string equality keeps all 187.

## What was measured, per expression

- **parse** — `Steward.Measure.parseUnit` succeeds.
- **pure** — `Steward.UCUMCanonical.canonicalFormPure`
  succeeds: pure UCUM (`validExpr` + `parseUnit` +
  `canonicalOfParsed`), no FHIR spelling repairs.
- **pureIdem** — `canonicalFormPure` of the canonical form
  is the canonical form itself.
- **convertSelf** — `Steward.Measure.convert` of `1·u` to
  `u` itself succeeds. Fenced kinds refuse by design; the
  refusal is counted and named.
- **fenced classification** — parsed kind is not `linear`,
  classified as affine / logarithmic / arbitrary /
  equivalent / special.

## Results

| Group | N | parse | pure | pureIdem | convertSelf | fenced |
|---|---:|---:|---:|---:|---:|---:|
| chemistry | 36 | 36 | 36 | 36 | 29 | 12 |
| hematology | 24 | 24 | 24 | 24 | 24 | 0 |
| vitals | 27 | 27 | 27 | 27 | 27 | 2 |
| renal | 25 | 24 | 24 | 24 | 24 | 1 |
| dosing | 28 | 28 | 28 | 28 | 24 | 6 |
| blood gas | 15 | 15 | 15 | 15 | 14 | 1 |
| micro/other | 18 | 18 | 18 | 18 | 15 | 9 |
| **Clinical subtotal** | **173** | **172** | **172** | **172** | **157** | **31** |
| hard spellings | 14 | 5 | 5 | 5 | 5 | 0 |
| **Whole corpus** | **187** | **177** | **177** | **177** | **162** | **31** |

Honest readings, each with its denominator:

- Clinical corpus proper: parse **172/173 = 99.42%**, pure
  canonical **172/173**, canonical idempotence **172/172**
  canonical forms. The single failure is named below.
- Whole declared denominator, hard spellings included:
  parse **177/187 = 94.65%**, pure **177/187**, idempotence
  **177/177**.
- Convert-to-self: **162/177 parsed = 91.53%** (clinical
  157/172). Every refusal is an arbitrary or logarithmic
  fence — 13 + 2 = 15, named below; the equality of the two
  counts is itself a theorem
  (`convert_refusals_are_the_fences`). Affine (2) and
  equivalent (14) members convert to themselves: they fence
  against other kinds/families, not against themselves.
- Parse and pure counts coincide in every group, and the
  failure name lists coincide exactly: nothing in this
  corpus parses but fails pure canonicalization, and no
  canonical form fails idempotence. That is a measurement
  over this corpus, not a general parser proof (the general
  pure-idempotence theorem is
  `Steward.UCUMCanonical.canonicalFormPure_idempotent`;
  this corpus is the clinical denominator under it).

## Fenced classification (of 177 parsed)

| Kind | Count | Members (by family where applicable) |
|---|---:|---|
| linear | 146 | — |
| equivalent | 14 | eq family 5 (`mEq/L`, `Eq/L`, `mEq/d`, `mEq/h`, `mEq/kg/d`), osm family 3 (`osmol/kg`, `mosm/kg`, `mosm/L`), Gy 2, Sv 2, Bq 2 (`MBq`, `mCi`) |
| arbitrary | 13 | `[IU]` family 8, `[arb'U]` 2, `[USP'U]/mL`, `[CFU]/mL`, `[GPL'U]/mL` |
| affine | 2 | `Cel`, `[degF]` |
| logarithmic | 2 | `[pH]`, `dB` |
| special | 0 | none in this corpus |
| **fenced total** | **31** | 17.51% of parsed |

Fenced canonical forms are the expressions themselves
(`mEq/L` → `mEq/L`, `[IU]/L` → `[IU]/L`), so a fenced unit
can never deduplicate into a linear one. Counted grains
survive canonicalization: `{beats}/min` →
`1/60.s-1{beats}` against plain `/min` → `1/60.s-1`;
`10*3{cells}/uL` → `1000000000000.m-3{cells}`;
`mL/min{1.73_m2}` → `1/60000000.m3{1.73_m2}.s-1`.

Two canonical-form observations, printed as measured:
`mg/g{creatinine}` canonicalizes to `1/1000.1{creatinine}`
(the annotation rides on a dimensionless `1` segment;
idempotent), and `/[HPF]` canonicalizes to `1` — `[HPF]` is
a dimensionless linear unit of factor 1 with no annotation,
so its canonical identity coincides with plain `1` and
`L/L`, while `{cells}/[HPF]` → `1{cells}` keeps its grain.
Canonical identity is coarser than spelling for
dimensionless linear units; that is the declared semantic
form behaving as declared, recorded here so no reader
mistakes it for grain preservation it does not claim.

## Failures, printed by name

Parse failures (10) — identical list for pure canonical
failures; idempotence failures: none.

Clinical corpus proper (1):

- `mL/(min.1.73_m2)` — the eGFR decimal-denominator
  spelling. The pure parser refuses it (a decimal is not a
  unit factor); only the declared FHIR bridge repair
  `Steward.FHIRUCUM.normalizeBSA` admits it, mapping it to
  `mL/min{1.73_m2}`. This measurement is of the pure entry
  points, so it is kept and printed as a failure, not
  repaired here. Both annotation spellings in the same
  group, `mL/min{1.73_m2}` and `mL/min/{1.73_m2}`, parse and
  canonicalize purely.

Hard feed spellings (9 of 14):

- `mmHg`, `IU/L`, `mIU/L`, `mcg/kg/min`, `cells/uL`,
  `units/L`, `bpm`, `mOsm/kg`, `µg/L` (non-ASCII micro
  sign; UCUM is 7-bit ASCII).

The parser was not changed for any of these. If a future
tranche admits a spelling, it does so under a declared rule
and this corpus is recounted on the same denominator.

Hard spellings that parse anyway (5 of 14), printed with
their readings — parse success is not correctness:

- `mg/dl`, `mmol/l` — via the `l` litre alias; same
  canonical forms as `mg/dL`, `mmol/L`.
- `10^3/uL` — via the `10^` atom as a factor; same canonical
  form as `10*3/uL`.
- `mg/24h` — as a numeric coefficient over `h`
  (`mg/(24.h)` reading), canonical `1/150000000.kg.s-1`.
- `K/uL` — as **kelvin** per microlitre, canonical
  `1000000000.K.m-3`. A feed meaning "thousand cells per
  microlitre" would be silently misread by any consumer
  that trusts parse success alone. This is the corpus's
  standing warning: the denominator measures expressions,
  not intentions.

Convert-to-self refusals (15), all fenced by design:
`[IU]/L`, `[IU]/mL`, `m[IU]/L`, `u[IU]/mL`, `k[IU]/L`,
`[arb'U]/mL`, `[arb'U]/L`, `[IU]/h`, `[IU]/d`, `[IU]/kg`,
`[USP'U]/mL`, `[CFU]/mL`, `[GPL'U]/mL` (arbitrary — parse
and receipt, never convert), `[pH]`, `dB` (logarithmic).

## Limits

- **Declared corpus, not a frequency sample.** Each
  expression counts once; nothing is weighted by how often
  any laboratory or device reports it. No rate here is a
  rate over clinical traffic, and the corpus was compiled
  from knowledge of FHIR/LOINC-style usage, not extracted
  from a counted feed. A frequency-weighted denominator is
  different work requiring a pinned, licensed source.
- **Expressions only.** No terminology is bundled: no LOINC
  table, no analyte or observation names, no reference
  ranges, no UCUM essence table. License fences as in
  `Steward.Measure` / `Steward.UCUMCanonical`.
- **One spelling per member.** Distinct strings that denote
  the same unit (`{beats}/min` and `1{beats}/min`,
  `10*3/uL` and `10*9/L`) are distinct denominator members;
  canonical-form deduplication across the corpus was not
  counted here.
- **Convert-to-self is the strictest conversion reading**
  for fenced kinds and the weakest for linear ones: it does
  not measure cross-unit conversion (that is the compound
  study's and the smoke suite's grain), only that each
  parsed unit converts to itself or refuses by fence.
- This denominator is a different grain from the atom
  denominator (320 pinned essence atoms) and from the
  generated compound universe (272,382 expressions) in
  `docs/UCUM-MEASUREMENT-2026-12-21.md` and the compound
  study. Rates across grains are not comparable and are not
  merged here.
- Verification kernel, not clinical guidance. Nothing here
  asserts that any expression is the right unit for any
  observation.

## Reproduction

From `Steward/`:

```
lake env lean examples/UCUMClinicalCorpus.lean
```

The per-group `decide` theorems are the cost
(`canonicalFormPure` evaluated in the kernel, once per
group; whole-corpus counts derived by rewriting). Expect about
five minutes. Printed output ends with the group lines,
`CLINICAL` and `TOTAL` lines, and the four failure lists
exactly as named above. No axiom, no sorry, no
`native_decide`.
