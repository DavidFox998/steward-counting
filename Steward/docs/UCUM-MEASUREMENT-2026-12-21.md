# UCUM measurement block — 2026-12-21

Measured before any further public framing. Failures printed
beside passes. This file records counts, not claims.

## The pin

- Source: official `ucum-essence.xml` (UCUM Organization),
  https://raw.githubusercontent.com/ucum-org/ucum/main/ucum-essence.xml
- Root attributes: version 2.3, revision-date 2026-12-08
- Bytes: 84,949
- SHA-256:
  `950c302aa4c2f5cc9409da6f94130874093b934f67af8bcd2a05f1e8c76d0784`
  (identical across two fetches; `main` is a moving branch,
  the hash is the pin)
- Recorded in code as `Steward.UCUM.essencePin`.
- License fence: UCUM Copyright Notice and License v1.2
  (December 2026, Regenstrief Institute). The essence table
  is **not bundled** in this repository and no derivative
  table is published. We interoperate with an unmodified
  official instance and cite URL + version + hash + counts.

## The denominator (declared grain)

One atom = one top-level essence element by `Code`:

| Grain | Count |
|---|---|
| Prefixes | 24 |
| Base units | 7 |
| Non-base units | 313 |
| Units + base | 320 |
| All atoms | 344 |

21 of the 313 non-base units are special (`isSpecial=yes`).
An atom count is not a count of valid expressions: UCUM
expressions compose atoms with prefixes, exponents, and
annotations, so expression coverage is a different, larger
grain and is not claimed here.

## Coverage, measured against the pin

Each of the 320 unit/base atom codes was fed, alone, to the
declared subset (kernel-evaluated, 2026-12-21):

| Check | Result |
|---|---|
| `Measure.parseUnit` parses | 36 / 320 |
| Typed `UCUM.parseUnitExpr` parses | 36 / 320 |
| Converts to itself (`convertValue`) | 32 / 320 |
| `canonicalFormPure` canonicalizes | 36 / 320 |
| Canonical form idempotent | 36 / 320 |
| Base units parse | 6 / 7 (`rad` outside subset) |
| Prefixes recognized (prefix + `m` parses) | 12 / 24 |

The 4 parse-but-never-convert atoms are the fenced kinds by
design: `[pH]`, `[IU]`, `[arb'U]`, `B` (logarithmic/arbitrary).

Missing prefixes, printed: `Y Z E P T a z y Ki Mi Gi Ti`
(the subset carries G M k h da d c m u n p f).

Honest reading: atom coverage is **36/320 = 11.25%**. The
subset was built for clinical/lab expressions (50-code smoke
suite + 7 expanded spellings, all kernel-checked), not for
the full UCUM atom table. Any public statement must carry
this denominator or name the clinical-expression grain
instead. "UCUM implementation" without the subset qualifier
is not accurate and is not claimed.

## What else the block closed

- **Mol fence**: amount-bearing linear units carry
  `ScaleKind.linearAmount`; `Commensurate` requires
  `same_amount`. mol never converts to a plain count;
  mol/L converts to mmol/L. (`mol_scale_is_amount`,
  `mol_fenced_at_bridge`)
- **DimVec group laws**: `mul_comm`, `mul_assoc`,
  `mul_inv_cancel`, `pow_add`, `pow_mul`, `div_eq_mul_pow`.
- **Commensurate composition**: `refl`, `symm`, `trans`,
  `convert_trans_value`, worked `glucose_roundtrip`.
- **Grain maps unified**: every nonempty annotation is its
  own counted grain in both `MeasureGrain` and
  `ClinicalGrain`; neither falls back to physical.
  ({creatinine}, {1.73_m2} included.)
- **Pure canonical entry**: `canonicalFormPure` applies no
  FHIR spelling repairs; `/min` and the BSA decimal spelling
  are `none` there.
- **Receipt renderer**: `renderDimVec` prints UCUM syntax
  (`m^-3.g`), not a structure dump.
- **Inner lakefile**: `Steward/lakefile.toml` now carries the
  same v0.2.0 UCUM/FHIR description and keywords as the root
  (was stale Psalter-only v0.1.0 text).

## Still open, printed

- Canonical round-trip/idempotence is kernel-decided over
  the declared 38-code suite (and now measured idempotent
  over the 36 parseable atoms); a general parser proof is
  future work.
- Atom coverage 36/320 is the measured boundary. Expanding
  it is new work under the same license fence, not a
  relabeling of this count.
- Independent gate on Talitha's side: build/audit log from
  this block is relayed with it.

## Coverage tranche test — 2026-12-21 (later)

Test expansion, measured the same way against the same pin.
Definitions were stated from SI/IEC and exact customary
definitions independently; the essence table was not transcribed
into the repository (license fence above: a transcribed/partial
table risks the §3(a) derivative/modification bar, while software
interoperating with an unmodified official instance is carved
out in §1.3). Codes were used locally only to recount.

Added: all 12 missing prefixes (SI Y/Z/E/P/T/a/z/y and IEC
Ki/Mi/Gi/Ti), `rad`/`sr` and angle kinds fenced by family
(rad never converts to plain `1`; deg/gon/arcminute/arcsecond
convert only within the deg family — rad↔deg is irrational and
is not approximated), SI derived F/S/Wb/T/H/lm/lx/kat, kind-fenced
Bq/Gy/Sv, ha/ar/t/bar/[atm]/[eV], exact customary
[yd_i]/[mi_i]/[nmi_i]/[oz_av]/[gal_us]/[qt_us]/[pt_us]/[foz_us],
cgs dyn/erg/Gal/P/St/Mx/G with Oe fenced, cal_IT/[cal]/[Btu_IT],
a_j/a_g/[ly]/[AU], [ppm]/[ppb]/[pph]/[ppt], bit/By/Bd,
affine [degR], logarithmic Np, arbitrary [iU].

| Check | Before | After |
|---|---|---|
| Parse | 36 / 320 | **86 / 320 = 26.875%** |
| Typed parse | 36 / 320 | 86 / 320 |
| Converts to itself | 32 / 320 | 80 / 320 |
| Canonicalizes / idempotent | 36 / 320 | 86 / 320 |
| Base units | 6 / 7 | **7 / 7** |
| Prefixes | 12 / 24 | **24 / 24** |

Still open, printed: 234/320 atoms remain outside the subset;
canonical general proof remains suite-only; typed DimVec for
compound angle expressions does not yet carry rad exponents
(atom `rad` parses and is family-fenced at Measure layer).
No public framing changes on this test alone.

## Coverage tranches 2–3 — 2026-12-21 (later still)

Continued expansion, same pin, same declared grain, definitions
stated independently (international inch/pound, US survey foot
1200/3937 m, imperial gallon 4.54609 L, grain = lb/7000,
conventional British inch 2.539998 cm, pied 32.48 cm, printer
point 0.013837 in, cal/Btu variant conventions, m[H2O]
convention). Essence table not transcribed or bundled; codes
used locally only to recount.

Tranche 2 (customary): international/US-survey/British lengths
and areas, US/British/metricated volumes, avoirdupois/troy/
apothecaries weights, typesetting. Circular mil (pi/4 mil^2,
irrational) is arbitrary-fenced, never approximated.

Tranche 3: dimensionless (10*, 10^, [pi] family-fenced,
[ppth]/[pptr]), time (a_t/a/mo_s/mo_j/mo_g/mo), constants as
family-fenced equivalents ([c]/[h]/[k]/[eps_0]/[mu_0]/[e]/
[m_e]/[m_p]/[G]/[g], pc irrational-fenced, u conventional),
cgs remainder (Bi/Gb/sb/Lmb/ph/Ci/R/RAD/REM, kind fences kept:
Ci converts only as activity, RAD only as Gy, REM only as Sv),
heat ([degRe] affine, cal/Btu variants, [HP], tex/[den]),
clinical (m[H2O]/m[Hg]/inch variants, [diop], %[slope],
[Ch], [S] Svedberg, g%; arbitrary clinical/homeopathic/
potency units parse and receipt, never convert; B[...]
levels logarithmic-fenced), misc (st/Ao/b/att/mho/[psi]/
circ/sph/[car_m]/[car_Au]/[smoot]/[Torr]/bit_s, NTU/FNU/
Shore arbitrary-fenced).

Parser repairs declared: digits admitted inside brackets only
(`m[H2O]`, `[CCID_50]`; trailing exponent outside brackets is
still an exponent), and whole-expression exact atoms whose
spelling contains grammar characters (`10*`, `B[10.nV]`,
`[m/s2/Hz^(1/2)]`) parse as the declared atom alone; compound
use of such spellings remains outside the subset, printed.

| Check | Tranche 1 | Tranches 2–3 |
|---|---|---|
| Parse | 86 / 320 | **320 / 320 = 100%** |
| Typed parse | 86 / 320 | **320 / 320** |
| Converts to itself | 80 / 320 | **259 / 320** |
| Canonicalizes / idempotent | 86 / 320 | **320 / 320** |
| Base units | 7 / 7 | 7 / 7 |
| Prefixes | 24 / 24 | 24 / 24 |

Honest reading: every pinned atom now parses, typed-parses,
canonicalizes, and canonicalizes idempotently. 61/320 atoms do
not convert even to themselves — the fenced kinds by design
(logarithmic, arbitrary, and family equivalents converting
only within family where a same-family target exists; the
self-convert check is the strictest reading). Atom coverage
is not expression coverage: compound spellings of grammar-
character atoms, general canonical proof (still suite +
measured-idempotent over all 320 atoms), and compound angle
DimVec rad exponents remain open, printed. No public framing
changes on this alone; the measurement block now has its
denominator and its numerator.

Correction pass (independent review): `D` is the debye
(1/(c·10^21) C·m), not diopter; `[mesh_i]` lineic 1/in;
`[PRU]`/`[wood'U]` linear resistance (ratio 50/3);
`[p'diop]`/`%[slope]` tangent-fenced; `[drp]` metric drop
1 mL/20; `[hnsf'U]` dimensionless index; `[MET]` linear
3.5 mL/min/kg; retired `[hp'_*]` logarithmic-fenced;
`[HPF]`/`[LPF]` dimensionless 1/100 by convention; `[S]`
linear Svedberg. Self-convert recount 259/320.

## Compound-gap fixes — 2026-12-21 (later still)

The compound measurement over 272,382 generated expressions
(`paper/UCUM-COMPOUND-STUDY-2026-12-21.md`) named its
boundaries; the safe ones are fixed and recounted on the same
declared universe: parse 196,898 (72.28%) → **240,015
(88.11%)**, canonical/round-trip/idempotent 240,015/240,015
parsed, convert exact-1 140,450/140,450. Pair-stratum failures
are now affine (2,624) and logarithmic (8,932) only, in both
product and quotient; grammar-atom, fenced-denominator,
multi-fenced, and residual-other counts are all 0.

Fixes: arbitrary/equivalent factors at any nonzero exponent,
denominator included (`L/[IU]`, `m/eq`), with the equivalent
family carrying the exponent (`eq^-1`) so dimensionless kinds
cannot convert across powers; multiple fenced factors compound
with composite family identity (`deg*rad`), arbitrary dominating
and never converting; bracketed spellings are literal in the
splitter (`[m/s2/Hz^(1/2)].s`); the number-ten atoms `10*`/`10^`
are factors (`10*.m`, `m/10^`). Affine/logarithmic compounding
stays refused: special non-ratio units stand alone. Exponent 0
on a fenced factor stays refused — it would erase the fence.
General canonical proof and compound angle DimVec rad exponents
remain open, printed. No public framing change; hold stands.

## Prefix/special accuracy pass — 2026-12-21 (later still)

Accuracy first, even where the parse rate drops. Prefixes now
combine only with a declared metric set defined independently
by category in `Steward.Measure` (`metricCodes`, 70 atoms: SI
base/derived, SI-accepted/metric use, cgs family, clinical
metric, information), not transcribed from the essence table;
`kmin`, `kh`, `k[in_i]`, `k[IU]` are refused. Special units
(UCUM section 22) take part in no product, quotient or power;
they may be scaled by a prefix where declared (`mCel`, `kCel`,
`dB`, `dB[SPL]`, `cNp`; not `d[pH]`, not `m[degF]`) or by a
numeric/dimensionless factor (`2Cel`, `2.Cel`, `Cel/2`,
`20.dB`, `%.Cel`), the scale multiplying the factor and never
the affine origin (0 mCel = 273.15 K). `[degR]` is a ratio
scale, reclassified linear: `J/[degR]` compounds, no prefix.
`[p'diop]`, `%[slope]`, `bit_s` and `[m/s2/Hz^(1/2)]` are
special units, reclassified from equivalent: they stand alone
or scalar-scaled (the earlier `[m/s2/Hz^(1/2)].s` example is
superseded — it is now refused, printed). Zero coefficients
are refused.

Same declared universe, recount: parse 240,015 (88.11%) ->
**229,199 (84.14%)** of 272,382 generated; canonical/
round-trip/idempotent 229,199/229,199 parsed; convert exact-1
137,405/137,405. Pair failures: product 12,873 = 1,893 affine
+ 8,596 logarithmic + 2,384 special; quotient 13,146 = 1,932
+ 8,778 + 2,436; residual other = 0 in both. The remaining
boundary is largely correct refusal, not a gap. Full paper:
`papers/UCUM-COMPOUND-PAPER-2026-12-21.md` (+ PDF). No mint,
no public framing change; hold stands.
