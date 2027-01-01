# Celestial holography — the complete plan
### Drawn from the steward count and the Tier-1 scaffolding, 2027-01-01

Prepared for delivery to Pasterski's team with the minted count.
House rules on the face: Axiom-Zero throughout (no axiom beyond
propext / Classical.choice / Quot.sound; zero sorry in anything gated);
physics assumptions enter only as named hypotheses or structure fields,
never as Lean axioms; open items are named sockets, not gaps.

---

## 0. What exists today

**The count (Tier 0, gated).** Sabrina Pasterski, *Lectures on
Celestial Amplitudes*, Eur. Phys. J. C 81 (2021) 1062,
arXiv:2108.04801v1, PDF sha256
f85e4ffe0cc299ebd00dc06cb6171c52d5ffca9232abfb24663c75119f8f1f87 —
counted whole in Lean: **17,689 tokens, 358 chunks of 50, 3,018
distinct**, per-unit counts proved from chunks, paper total proved from
units, kernel-checked (Lean 4.12.0, core only; build exit 0; sorry 0;
axioms within the classical trio). Two independent tokenizers agree per
unit; a whole-text partition check agrees with the sum of units.
Folder: `count/` (gate record in its README).

Identification note: the commissioning brief cited this paper as
arXiv:2109.00978; that ID is an unrelated cs.CV paper. The counted
paper is the one matching author, form, and subject. Named extension
candidates, same scripted pipeline: Pasterski, *A Chapter on Celestial
Holography* (arXiv:2310.04932); Pasterski–Pate–Raclariu, *Celestial
Holography* (Snowmass white paper, arXiv:2111.11392).

**The scaffolding (Tier 1).** A compiling Lean/Mathlib v4.15.0
skeleton stating bricks B1+B2 of the scoping: the celestial sphere and
the Mellin dictionary at definition level, with the programme's
theorems stated where the programme states them and every unproved
item carried as a named socket. Contents and gate lines:
`scaffold/SCAFFOLD-NOTES.md`. [Section 2 below is the map.]

---

## 1. The field, brick by brick — status map

| Brick | Content (lectures) | In scaffolding | Named hypothesis / socket | Out of reach, why |
|---|---|---|---|---|
| Dictionary | Celestial amplitudes = Mellin transforms of momentum-space amplitudes (§4.1) | STATED at definition level | — | — |
| Celestial sphere | S² as Riemann sphere; stereographic coordinates (§2.3) | STATED + anchor lemmas proved | — | — |
| Conformal group | Lorentz group acts as Möbius transformations of the sphere (§2.1, §2.3) | Action DEFINED; identity law proved | composition law (socket, see §2) | full SL(2,ℂ) representation theory in Mathlib is thin |
| Conformal primaries | Wavefunctions φ_Δ with weights (h, h̄) (§2.2–2.3) | DEFINED (`conformalPrimary`, cpow kernel; q(z) proved null) | dimension-sign convention documented on the face; bulk-to-boundary propagator normalization | interacting QFT does not exist in Lean |
| Soft theorems | Weinberg leading/subleading soft photon & graviton factors (§3.2) | NOT in Tier 1 (Tier 2) | factor algebra stateable; amplitude ratios ride on B2 definitions | the S-matrix itself is not a Lean object |
| Soft ↔ Ward | Soft theorems = Ward identities of asymptotic symmetries (§3.1, §3.3) | NOT in Tier 1 (Tier 2) | the correspondence, stated as the programme states it | needs B4 substrate |
| BMS | Supertranslations/superrotations; BMS group (§3.1) | NAMED SOCKET only | `BMSSocket` — the group as data + its stated action | BMS is not in Mathlib; infinite-dimensional group; unpriced (scoping B4) |
| Memory effect | Displacement memory = vacuum transition (§3) | NAMED in plan only | antipodal matching condition, as a hypothesis field | needs BMS + flux formalism |
| Collinear / OPE | Collinear limits as celestial OPEs (§4.3) | NOT in Tier 1 | OPE coefficients as structure data | celestial CFT does not exist as a formal object (B5) |
| Multiparticle | Multiparticle states / conformal partial waves (§4.4) | NOT in Tier 1 | — | rides on everything above |
| Celestial CFT | Existence of the dual 2D CFT | SOCKET, named | — | the field's own open problem; not a theorem anywhere (scoping B5) |

## 2. The scaffolding, brick by brick

Full record: `scaffold/SCAFFOLD-NOTES.md`. Gate, verified twice (builder
and coordinator independently): `lake build` exit 0 on Lean/Mathlib
v4.15.0 (pinned Mathlib rev 9837ca9d65d9de6fad1ef4381750ca688774e608,
prebuilt oleans via `lake exe cache get`, 5,826/5,826 files); sorry and
admit census 0 (no matches anywhere, comments included); no `axiom`
declarations; no `native_decide`; all 17 proved theorems audit to
exactly [propext, Classical.choice, Quot.sound].

**B1 — the sphere (`CelestialHolography/Sphere.lean`, 187 lines).**
Definitions: `CelestialSphere := OnePoint ℂ` (Mathlib v4.15.0 has no
`RiemannSphere` type — grep of the pinned tree, 0 hits; the one-point
compactification is the same object); `celestialInfinity`,
`celestialFinite`; `southPole`, `northPole`; `OnUnitSphere`;
`stereoProj (x,y,z) ↦ ⟨x/(1−z), y/(1−z)⟩`; `stereoInv` (the inverse
formula, via `Complex.normSq`); `mobiusApply` — the Möbius action of an
arbitrary 2×2 complex matrix by cases on ∞ and the pole, defined from
scratch (pinned Mathlib has no Möbius action on `OnePoint ℂ`);
`sl2Apply` via `Matrix.SpecialLinearGroup (Fin 2) ℂ`.
Proved (9): `stereoProj_southPole` (south pole ↦ 0); `stereoInv_zero`;
`stereoProj_stereoInv` — the full round trip, every w : ℂ, no
hypotheses; `stereoInv_onUnitSphere`; `stereoInv_stereoProj` — the
other round trip on its domain (OnUnitSphere p, p 2 ≠ 1);
`mobiusApply_infty`, `mobiusApply_finite` (the defining cases);
`mobiusApply_one`, `sl2Apply_one` (identity-matrix law).

**B2 — the dictionary (`CelestialHolography/Dictionary.lean`, 103
lines).** Definitions: `Momentum` (energy : ℝ, z : ℂ);
`nullDirection z = ![1 + normSq z, 2z.re, 2z.im, 1 − normSq z]`;
`minkowskiDot` (signature +−−−); `conformalPrimary Δ X z =
((−minkowskiDot X (nullDirection z) : ℝ) : ℂ) ^ Δ` via `Complex.cpow`
— convention on the face: this is the lectures' 1/(−q·X)^Δ with the
dimension parameter negated; `celestialTransform f Δ := mellin f Δ`, a
genuine definition from Mathlib's `mellin` (module
`Mathlib.Analysis.MellinTransform` in v4.15.0 — the
`Mathlib/Analysis/Mellin/Transform.lean` path in the scoping is a
later Mathlib layout); `Amplitude n := (Fin n → Momentum) → ℂ`;
`CelestialDictionary n`, a structure whose `mellin_relation` field
states the product Mellin integral over the positive orthant
(product measure, kernel ∏ᵢ ωᵢ^(Δᵢ−1)).
Proved (8): `minkowskiDot_comm`; `minkowskiDot_smul_left`;
`nullDirection_zero`; `minkowskiDot_nullDirection_self` — q(z) is
null, the parametrization's key sanity check; `conformalPrimary_zero_right`;
`conformalPrimary_smul` (homogeneity of the pairing transported through
the definition; extracting a (t:ℂ)^Δ factor is *not* claimed — it needs
a cpow side condition); `celestialTransform_zero`;
`celestialTransform_eq_mellin`.

**Sockets (named, unproved, no sorry):**
1. `MobiusCompositionSocket.composition_law` — Möbius composition =
   matrix multiplication. The proof is a long denominator-vanishing
   case analysis; socketed, with §3 step 3 as its closing move.
2. `CelestialDictionary.mellin_relation` — the dictionary's defining
   relation, carried as a structure field (the scoping's permitted
   route for the multi-particle integral). Convergence/Fubini for the
   product integrand are not claimed in Tier 1.

**Mathlib gaps recorded:** no `RiemannSphere` in v4.15.0; Mellin lives
in `Mathlib.Analysis.MellinTransform`; no Möbius action on
`OnePoint ℂ`; Lorentz-group substrate thin (not needed at Tier 1 —
the SL(2,ℂ) route suffices).

## 3. Sequence and priced next steps

From PRICING.md (rates measured live 2027-01-01; spend on this run
reported in the run record):

1. **Tier 0 extension** — count the two named companion items
   (arXiv:2310.04932; arXiv:2111.11392) with the same pipeline.
   ~$1–3 compute each; the count of the programme's own self-descriptions
   is then complete.
2. **Tier 2 — soft-factor statement layer** (+$20–50 over Tier 1,
   re-priced after Tier 1 landed): Weinberg leading soft photon and
   graviton factors as algebra over the Tier-1 amplitude definitions;
   the soft ↔ Ward correspondence stated with its hypotheses explicit.
3. **Möbius composition law** — close the Tier-1 socket: case analysis
   on the point at infinity; small, self-contained, kernel-checkable.
4. **BMS scoping study** (paper study, no build): what a Lean BMS would
   require (function groups on the sphere, semidirect products,
   supertranslation ideals) and which parts Mathlib already holds.
   Priced as a study, not a build — the build stays unpriced until the
   study lands.
5. **Not priced, not promised:** celestial CFT existence (B5). It is a
   research conjecture. Any future claim about it from this house will
   be at the type the evidence supports.

## 4. What this plan does not claim

No tier proves celestial holography. What exists is: the lectures,
counted and recountable by a stranger; the dictionary, stated where a
kernel can refuse it; and every remaining step named, in order, with
its price or its reason for having none.
