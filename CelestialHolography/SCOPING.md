# Celestial holography — scope (2027-01-01)
## What the programme is, as an artifact set
Celestial holography (Pasterski et al.): 4D asymptotically flat scattering
rewritten as a 2D conformal theory on the celestial sphere. Core corpus:
- Pasterski, Lectures on Celestial Holography (arXiv:2109.00978) — the
  field's own textbook-length statement.
- Pasterski–Shao–Strominger, Flat Space Amplitudes and Conformal Symmetry
  of the Celestial Sphere (2016) + the gluon companion — foundations.
- Pate–Raclariu–Strominger et al., Snowmass white paper on celestial
  holography — the programme's self-description.
- The infrared triangle: Weinberg soft theorems (1965), BMS asymptotic
  symmetries (1962), gravitational memory — the part of the dictionary
  that is actually established mathematics.

## Two different products — do not confuse them
(A) STEWARD COUNT of the corpus (the Seyfried move): the review paper
    pinned, token-censused in Lean, counts published with failures on
    the face. Measures the programme; formalizes none of its physics.
(B) FORMALIZATION of the checkable core in Lean. Graded honestly below.

## Formalization bricks, graded
- B1 Celestial sphere geometry: S^2 as Riemann sphere, stereographic
  coordinates, conformal group action (SL(2,C) / Lorentz). Mathlib
  substrate: PARTIAL (Riemann sphere + Möbius exist; Lorentz group thin).
  Grade: FORMALIZABLE NOW, scaffolding-heavy.
- B2 The Mellin dictionary as definitions: conformal primary wavefunctions,
  celestial amplitudes DEFINED as Mellin transforms of momentum-space
  amplitudes. Mathlib has the Mellin transform. Grade: DEFINITIONAL —
  stateable now; the definitions are the deliverable, theorems about
  specific amplitudes are not implied.
- B3 Soft theorems: Weinberg's leading soft photon/graviton factors as
  algebraic statements about amplitude ratios. Grade: STATEMENT-LEVEL
  only — the underlying QFT scattering theory does not exist in Lean;
  what can be built is the factor algebra + the correspondence stated
  as the programme states it, hypotheses explicit (Axiom-Zero: the
  physics enters as named hypotheses, never as Lean axioms).
- B4 BMS group + Ward identities + memory effect: BMS is NOT in Mathlib;
  infinite-dimensional group, supertranslations. Grade: OUT OF REACH at
  sane cost this season — name it as the socket, do not price a build.
- B5 Celestial CFT itself (existence of the dual theory): the field's own
  open problem. Grade: NOT FORMALIZABLE — it is a research conjecture,
  not a theorem anywhere, in any system.

## The honest shape of a first landing
Tier 0 = (A) steward count of the Lectures. Tier 1 = B1+B2: the sphere,
the conformal action, the dictionary as definitions — a gated skeleton
the field does not have in any proof assistant. Tier 2 = B3 statement
layer. B4/B5 are named sockets, unpriced.
