# Next phases after Steward.Info — 2026-12-27

David's word Dec 27 11:37 PST: "Let's do it." Four sequenced
tranches built in the clone, each clean, zero dependencies, no
sorry/axiom/`:= True`/native_decide, post-v0.2.0 and unminted.
Measured, never relabelled Proved. Failures and limits printed
beside passes.

## Tranche 1 — Ring 1 algebra (`Steward.Algebra`, 952 lines)

Quantity add/sub same annotation/dim, linear or same-family
equivalent; affine add refused, affine sub yields a declared
linear difference unit (synthetic, not a UCUM code); scalar
mul/div fenced; DosingMath combine/divide/cancel general laws;
interval add/sub/subset/containment/width laws; convert–canonical
commutation. Audit +46, Bench 61→65 (max 260).
Limits: addQ toBase/commutativity carry explicit zero-offset
hypothesis; order laws in positive-denominator regime; no
affine±difference algebra yet.

## Tranche 2 — Ring 2 FHIR fences (`Steward.FHIRTypes`, 1,083 lines)

Ratio (dimensionless only same dim+annotation, else declared
rate), Range (ordering after conversion, containment refusal
not false), SampledData (period linear-time, dimensions divide
data, reconstruction), Bundle receipts (counts add over
same-type append, transaction atomicity issue printed), delta-
check (exact delta, percent nonzero-baseline non-affine,
non-clinical: no verdict without complete caller threshold
socket). Audit +34 → 447, Bench 65→69 (max 276).
Limits: declared Observation-entry subset; SampledData string
spelling and detection-bound semantics not claimed.

## Tranche 3 — Step 4 Finance (`Steward.Finance`, 1,075 lines)

Currency as grain, declared 12-code ISO 4217 subset (minor
exponents 2, JPY 0, KWD 3; no completeness claim); `Money c`
same-currency by typing, runtime cross-currency refused;
declared rounding modes exact to minor, idempotent; allocation
shares+remainder = original; FX socket-only (declarer/pin/date,
no table bundled), inverse roundtrip, triangle only under its
own declaration, no arbitrage claim; simple/compound interest
exact with day-count as caller socket. Audit +36 → 483,
Bench 69→73 (max 292).

## Tranche 4 — Step 5 Env (`Steward.Env`, 1,130 lines)

Declared 4 standard_name subset with grain-locked codes
({psu}, ug{PM2.5}/m3, umol{CO2}/mol; bare ppm does not parse,
[ppm] annotationless — neither declared); cell_methods grain
(no averaging a maximum); bounds interval laws; flag/grid-
mapping sockets (no datum shift); CF calendar fence reused;
vertical up/down fence; typed add same name+cell+calendar.
Audit +42 → 525, Bench 73→77 (max 308), 39 imported modules.
Limits: header metadata only, no netCDF/Zarr parsing; CRS text
grain, no transform; Beaufort/Saffir–Simpson/tidal-datum items
remain unbuilt; no climate/weather/regulatory claim.

## Verification

Full `lake build` clean each tranche; `lake env lean
Steward/Audit.lean` 525 lines, zero sorryAx; new theorems depend
on no axioms or only propext/Quot.sound (Classical.choice only
in pre-existing UCUMCanonical entries). Bench ledger split
tasksA/tasksB at 77 entries (elaborator heartbeats, order
preserved, no override).

Next on ledger: signed receipts / chain resume (design rulings),
SpecialSocket registry, wild-traffic denominator, v0.3.0 mint
on David's word only.
