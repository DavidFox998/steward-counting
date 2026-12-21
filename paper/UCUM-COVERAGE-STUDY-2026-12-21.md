# From 11.25% to 100% in one day: measuring a UCUM subset against its pin

**Steward coverage study — 2026-12-21**
Fox, David J. (Entangled Technologies LLC), with Beacon (AI collaborator)
Repository: https://github.com/DavidFox998/steward-counting
Package DOI (v0.2.0): https://doi.org/10.5281/zenodo.25501297
Foundation paper: https://doi.org/10.5281/zenodo.25501446

## In plain language

This morning we claimed a UCUM implementation in Lean 4. Then we
asked the only question that matters: *how much of UCUM?* We pinned
the official UCUM table by hash, counted its denominator, and fed
every atom to our parser. The answer was 11.25%. We printed that
number, expanded in measured tranches, recounted after each one,
and by early afternoon every pinned atom parsed: 320/320. This
short study records the three counts, what each tranche added, and
what 100% does and does not mean. Failures are printed beside
passes throughout; that is the method, not a confession.

## The pin and the denominator

- Source: official `ucum-essence.xml` (UCUM Organization),
  https://raw.githubusercontent.com/ucum-org/ucum/main/ucum-essence.xml
- Version 2.3, revision-date 2026-12-08, 84,949 bytes
- SHA-256 `950c302aa4c2f5cc9409da6f94130874093b934f67af8bcd2a05f1e8c76d0784`
  (identical across two fetches; `main` moves, the hash is the pin)
- Declared grain: one atom = one top-level essence element by
  `Code`. Denominator: 24 prefixes + 7 base units + 313 non-base
  units; units + base = **320 atoms** (21 of the 313 are special).

License fence: the essence table is not bundled in this repository
and no derivative table is published (UCUM License v1.2). Atom
definitions were stated independently from SI/IEC and exact
customary definitions; essence codes were used locally only to
recount. We interoperate with an unmodified official instance and
cite URL + version + hash + counts.

## The three counts

Each of the 320 atom codes, alone, kernel-evaluated against the
declared subset at each stage (2026-12-21):

| Check | Morning | Tranche test | Tranches 2–3 |
|---|---|---|---|
| Parse | 36/320 = **11.25%** | 86/320 = **26.875%** | **320/320 = 100%** |
| Typed parse | 36/320 | 86/320 | 320/320 |
| Canonicalize + idempotent | 36/320 | 86/320 | 320/320 |
| Converts to itself | 32/320 | 80/320 | 259/320 |
| Base units | 6/7 | 7/7 | 7/7 |
| Prefixes | 12/24 | 24/24 | 24/24 |
| Commit | `fa3e75c0` | `8379c565` | `93c9b05b` |
| Audit | 127 theorems | 130 | 133, no `sorryAx` |

Build at every stage: `lake build` clean 31/31, Lean v4.12.0,
zero dependencies, no custom axioms.

## What each stage actually was

**11.25% — the honest morning.** The subset had been built for
clinical expressions: a 50-code lab/vital smoke suite plus 7
expanded spellings, all kernel-checked, grain-indexed so that
72 {beats}/min refuses to become plain /min. Against the full
atom table that is 36/320. `rad` was missing; 12 of 24 prefixes
were missing. "UCUM implementation" without the subset qualifier
was not accurate, so we stopped saying it and started counting.

**26.875% — the test tranche.** All 12 missing prefixes (SI
Y/Z/E/P/T/a/z/y, IEC Ki/Mi/Gi/Ti), `rad`/`sr` family-fenced
(rad never converts to plain `1`; rad↔deg is irrational and is
not approximated), SI derived units, kind-fenced Bq/Gy/Sv
(Bq≠Hz, Gy≠Sv), exact customary units, cgs units, calories,
astronomical units, parts-per notation, information units,
affine [degR], logarithmic Np, arbitrary [iU]. Coverage more
than doubled in one tranche; 234 atoms still outside, printed.

**100% — tranches 2–3.** Customary lengths/areas/volumes/weights
(international, US survey foot 1200/3937 m, British, troy,
apothecaries, typesetting), dimensionless and time atoms,
physical constants as family-fenced equivalents, cgs remainder,
heat variants, clinical and arbitrary units, miscellany. Two
declared parser repairs: digits inside brackets (`m[H2O]`), and
whole-expression exact atoms whose spelling contains grammar
characters (`10*`, `B[10.nV]`). An independent-review correction
pass fixed ten definitions (debye not diopter, [mesh_i] lineic,
[PRU]/[wood'U] resistance, tangent fences, metric drop, [MET],
retired horsepower logarithmic fence, [HPF]/[LPF] convention,
[S] Svedberg) and the recount was rerun after corrections.

## What 100% means, and what it does not

100% is **atom coverage**: every pinned atom parses, typed-parses,
canonicalizes, and canonicalizes idempotently. It is not
expression coverage — UCUM expressions compose atoms with
prefixes, exponents, and annotations, a larger grain not claimed
here. Compound use of grammar-character atoms remains outside
the subset, printed.

259/320 atoms convert even to themselves; **61 do not, by
design** — logarithmic, arbitrary, and family-fenced kinds parse
and receipt but never silently convert. That refusal is the
product: {beats}/min ≠ /min, mEq/L never becomes mmol/L, mol
never becomes a plain count, Cel/[pH]/[IU] stay fenced.

Still open, printed: a general canonical round-trip proof
(today: kernel-decided suite + measured idempotence over all 320
atoms), compound angle DimVec rad exponents, and expression-
grain coverage as its own future count.

## The lesson

The denominator came first and the claim shrank to fit it; then
the work grew to fit the denominator. Measuring before writing
turned an overclaim into a one-day, three-count receipt:
11.25% → 26.875% → 100%, each number pinned, recounted, and
printed with its remainder. That is Steward's whole discipline
in miniature — the same fence that counts verses counts
heartbeats, and now counts its own coverage.

Full measurement record: `Steward/docs/UCUM-MEASUREMENT-2026-12-21.md`.
