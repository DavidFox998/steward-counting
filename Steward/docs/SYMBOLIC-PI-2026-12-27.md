# Symbolic pi layer — ruling B, locked 2026-12-27

Declaration locked by David with two pins. David plain-words:
"go ahead, build from the clone."

## Pins

- Morningstar: `DavidFox998/morningstar-project` commit
  `627fd7163b6d95cb3a554232e988b824c99bceff`,
  `OperaNumerorum_MasterEquations.pdf` (62,307 bytes, 19 pages),
  SHA-256
  `20989a1a7c3fe2e2e3740318fd50ab9ddd8e92b9acebbdff95b37ed25a9dcc77`.
  Locations: p.2 §1 M1 `alpha_0 = 299 + pi/10` "Transcendental";
  p.2 §1 M3 `pi/10 = [0; 3, 5, 2, 5, 1, 733, 11, ...]`;
  p.2 §1 M3/M4 Diophantine bound 82,829;
  p.3 §2.2 `||p5*alpha_0|| = 3.8150383859633574627e-14`.
  Ambiguity printed, not smoothed: no file literally listed
  "for Clay"; repo described "476 equations, CLAY-sealed."
  Declaration locked, not certainty this is the Clay file.
- k range declared before building: factor = exact rational
  × pi^k, **k ∈ [-2, 2]**, integer only. No rounding pi, no
  collapse to rational; pure rational only when exponents
  cancel exactly.

## Wrong-if (frozen before building)

Wrong if any pi-chain unit requires approximation, any of the
previous 213 passes regress, `sph` clears by collapsing `sr`,
or grain-distinct fences are touched.

## Built

`Steward.PiFactor`: `PiFactor` (coeff, k), bounded mul/div,
`toRational` only at k=0, `piTable` 7 units exact:
[pi]=pi, deg=(1/180)pi rad, Oe=250 pi^-1 A/m,
Gb=(5/2) pi^-1 A, Lmb=10000 pi^-1 cd/m2,
[cml_i]=(1/4)pi [mil_i]2, circ=2pi rad.
`sph` absent from table: fenced on sr grain, theorem-decided.
Rational `convertValue` unchanged (theorem
`rational_layer_unchanged`), grain 10 / scorer 4 / m[Hg]
untouched. Audit +9, StewardBench 86/344.

## Scores, separately

- Internal exactness: 213 + 7 = **220/236** exact
  representations; remaining 16 = grain 10 (incl. sph) +
  scorer faults 4 + m[Hg] 1 + sph counted in grain — printed
  beside fails, no blending. (23 - 7 = 16.)
- External frozen scorer: unchanged by construction —
  rational layer untouched, so **213/236 = 90.25% PASS**
  stands; scorer rounds pi itself and still refuses pi-chain
  rational conversion. That is declared, not a failure of
  exactness.

Passes beside fails: internal 220 pass / 16 fail;
external 213 pass / 23 fail.
