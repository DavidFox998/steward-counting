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
