# Interim belt work — 2026-12-27

David asked what to do in the interim (FHIR terminology post
live, replies pending). Three measures, all outside the loop:
belt test 3 scored, S14 elements 8–14 recounted exactly, FHIR
reply check. Nothing posted or sent in this tranche; nothing
to Dr Friedman — our own study, on David's ruling.

## 1. Belt test 3 — FAIL, 197/236 (83.5%), printed as a fail

Belts 1–2 tested HL7 editors' codes (parse 73/74; conversion
170/186). Belt 3 tests every defined UCUM atom against its
essence definition target, scored by an independent
implementation. Not descended from S4 / exceptional primes / p5.

- **Denominator (unauthored):** 313 essence `<unit>` atoms
  (7 base units excluded by construction; 313 + 7 = 320),
  one pair each: (Code, essence `<value Unit>` target).
  Essence v2.3 pinned SHA-256
  `950c302aa4c2f5cc9409da6f94130874093b934f67af8bcd2a05f1e8c76d0784`;
  table not bundled, codes/results only.
- **Scorer (unauthored):** ucum-lhc 8.0.1
  `convertUnitTo(A,1,B)`, admitted iff `succeeded`.
  Steward `convertValue ⟨1,1⟩ A B`, agreement ≤ 1e-6 relative
  (belt 2's grain).
- **Wrong-if, frozen before either side ran** (pre-registration
  SHA-256
  `2e8de736b136694c81cb4303d5412528b4a734ce6181040556d1758ad224f29e`,
  frozen 2026-12-27 17:11 PST; one declared probe pair
  `[lb_av]->g` ran before freeze to verify execution, scored
  like the rest): PASS iff agreement/admitted ≥ 0.90.

**Result: ucum-lhc admitted 236, refused 77. Steward agreed
197/236 = 83.5% < 0.90 → FAIL.** No threshold move, no
exclusion, no re-fit. Robustness: flipping all 3 FACTOR rows
to Steward gives 200/236 = 84.7%, still FAIL — the fail is
refusal coverage in the long tail, where belt 2's clinical
subset (91.4%) was stronger.

Disagreements, named (39):

- **REFUSED 36** (Steward `none`, scorer admitted):
  `[pi] sr lm Bq Gy Sv deg u eV pc [c] [h] [k] [eps_0]
  [mu_0] [e] [m_e] [m_p] [G] [g] ly gf [lbf_av] Oe Gb Lmb
  R RAD REM [cml_i] [Ch] osm circ sph [car_Au] bit` —
  physical constants, the `[pi]` family, derived-SI names
  whose target crosses a grain fence (`sr lm Bq Gy Sv`),
  count/osmole/bit fences. Split: isMetric 44/74 agree,
  non-metric 153/162.
- **FACTOR 3**, each checked against essence:
  `ph->lx` Steward 10000 = essence `1e4`, ucum-lhc inverts;
  `[LPF]->1` Steward 100 = essence, lhc 1;
  `m[Hg]->kPa` Steward exact 133.322387415 vs essence/lhc
  rounded 133.322 (2.9e-6, outside frozen ppm grain — belt
  2's `mm[Hg]` shape). **Zero factor errors against the
  essence**; scorer errors counted against Steward as frozen.

Secondary, unscored: 77 scorer-refused = all 21 special +
45 arbitrary + `mol eq Bd [NTU] [FNU]`, plus 6 Steward
answered where scorer refused (`[acr_ft] [acr_i] [diop]
[mesh_i] D [Torr]`). Both sides refuse `eq->mol`,
`mol->10*23`.

Limits on face: essence is the table Steward was built
against — transcription/fence audit vs ucum-lhc, not wild
traffic. One pair/atom, value=1, definition target only;
prefixes/compounds untested; affine offsets never scored
(scorer refused every special).

Scripts: `scripts/belt_test3.py`, `scripts/belt_test3_lhc.js`.

## 2. S14 elements 8–14 — exact recount: all composite, both conditions fail

Talitha banked this unsmoothed in the Flashlight-loop report;
recount reproduces it exactly, and compositeness is an
additional elementary failure.

**List source:** the only 14-element S14 list in the repos —
`DavidFox998/hodge-abelian-boundaries` @ `918ef710`,
`lean/Defs.lean` (blob `3e659bd4`), `S_14` claimed "14
certified primes from Module 4 (Machine Certificate v1.6),
copied verbatim." No S14 list in `opera-sieve` or
`rh-p5-bridge-14`.

**Two stated conditions** (repo states both, inconsistently):
(1) ‖p·α₀‖ < 1/p — `Defs.lean` header; `morningstar-project`
`Boundary_Theorem.lean` `IsExceptional`. (2) ‖p·α₀‖ <
1/(2 ln p) — the actual `S_alpha_0` predicate in `Defs.lean`,
contradicting its own header. α₀ = 299 + π/10, so
‖p·α₀‖ = ‖p·π/10‖ exactly. `HodgeCFPrimes.lean` concedes
only 2, 3, 19, 191 verified in Lean, 5–7 "computational
certificate," remaining 7 "separate mechanism, not
Diophantine approximation."

Elements 1–7 sanity-check clean: all prime, pass both
(p₅ dist 3.815e-14, p₆ 2.404e-16, p₇ 2.284e-25).

| # | element | prime? | ‖p·π/10‖ | 1/p | dist÷(1/p) | 1/(2 ln p) | dist÷that |
|---|---|---|---|---|---|---|---|
| 8 | 154837899060399532100017991 | No (÷419) | 0.1214431926 | 6.458e-27 | 1.88e25 | 0.008291 | 14.6× |
| 9 | 5041018329913599611229009621 | No (÷3⁴) | 0.3932569759 | 1.984e-28 | 1.98e27 | 0.007839 | 50.2× |
| 10 | 18862166390550560818837358289 | No (÷3) | 0.4385691744 | 5.302e-29 | 8.27e27 | 0.007680 | 57.1× |
| 11 | 459626009549584478734178019503 | No (÷491) | 0.3165371657 | 2.176e-30 | 1.45e29 | 0.007321 | 43.2× |
| 12 | 15293206459157399036476434739 | No (÷11) | 0.0514414856 | 6.539e-29 | 7.87e26 | 0.007704 | 6.7× |
| 13 | 116526970762921198119897013559 | No (÷11) | 0.1361067644 | 8.582e-30 | 1.59e28 | 0.007471 | 18.2× |
| 14 | 3494164289073996361661384853541 | No (÷881) | 0.4013522649 | 2.862e-31 | 1.40e30 | 0.007109 | 56.5× |

Distances 0.051–0.439 match Talitha's banked ~0.05–0.44.
List not even monotone (11 > 12 > 13 in size).
Reproduction: `scripts/s14_recount.py` (mpmath 80 digits,
sympy primality/factorization), rerun independently at
ledger time with identical output.

Cross-checks sharpening the picture:

- `Boundary_Theorem.lean` already excludes element 8
  (S(α₀) = exactly first 7 under condition 1, certifies
  ‖p₈·α₀‖ = 0.12144; recount 0.1214431926 ✓) — but asserts
  `theorem p8_prime : Nat.Prime 154837899060399532100017991
  := by norm_num`, false (419 × 7573 × 17683 ×
  2759556835579171), so that file cannot build as written.
- A different, larger set exists in-repo: `pistus-theoria`
  `repos/sieve-methodology/src/desert_map_summary.tex` lists
  20 exceptional primes under r = p‖pπ/10‖ < 1, p₈ =
  10531012662744699702276055940873441 (35 digits) — verified
  prime, dist 3.391e-35, p·dist = 0.357 ✓. True next
  exceptional prime after p₇; contradicts "exactly seven."
- Three mutually inconsistent in-repo claims: S14 = 14
  "certified primes" (7 composite, all failing), S = exactly
  7 (refuted by desert map p₈), S20 = 20 under condition 1.

No repair attempted here; discrepancy stands as found.
Selection rule / which list is canonical is a ruling.

## 3. FHIR reply check — none found, coverage limits named

As of 2026-12-27 ~17:10 PST (~9 min after mEq follow-up,
~1.5 h after first post): no replies visible via public
search/archive or Gmail notifications (`zulip`/`fhir`/`UCUM`
after 2026-12-26: no messages). Limits: Zulip JS app does
not render via text fetch ("Error loading Zulip"), public
archive `chat-archive.fhir.org` frozen Apr 2022 — silence
there is not evidence. Definitive check needs live browser
on the topic; not claimed here.

## Ledger

Belt thickens by a scored fail: conversion coverage on the
full atom table is weaker than on HL7's clinical subset, and
now the refusals have names. S14's tail is not primes and
satisfies neither stated condition. Both printed beside the
passes, unsmoothed.
