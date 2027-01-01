# CelestialHolography: the steward count of Pasterski's *Lectures on Celestial Amplitudes*, with Tier-1 scaffolding and the complete plan

Built 2027-01-01 on David's order ("put all her lectures into steward
count, tag mint release, build the scaffolding well enough to draw the
complete plan and get it to her team"). Installed in this repository
2027-01-01 and tagged `celestial-holography-steward-2027-01-01`. The
Zenodo mint and the letter to Pasterski's team are Talitha's next
steps, not part of this installation.

## Contents

| file | what it is |
|---|---|
| SCOPING.md | The scoping this run executed against |
| PRICING.md | The pricing (measured yardstick: the 2027-01-01 Vedānta burst) |
| count/ | **Tier 0, the steward count** (see below) |
| scaffold/ | **Tier 1, bricks B1+B2** (see below) |
| PLAN.md | **The complete plan**: every brick of the field mapped to what exists, what is a named hypothesis, what is out of reach and why, with sequence and priced next steps. This is the document that goes to Pasterski's team with the minted count |
| SHA256SUMS | SHA-256 of every other file in this package |

## Tier 0 — the steward count (`count/`)

Pasterski, *Lectures on Celestial Amplitudes*, EPJC 81 (2021) 1062,
arXiv:2108.04801v1, PDF sha256
f85e4ffe0cc299ebd00dc06cb6171c52d5ffca9232abfb24663c75119f8f1f87
(the source PDF is carried in `count/`, as SamarraStudy carries its
evidence).

**17,689 tokens · 358 chunks of 50 · 3,018 distinct** — front 163 ·
§1 821 · §2 4,032 · §3 3,901 · §4 5,177 · §5 557 · Ack 89 · Refs 2,949.
Counted two independent ways (two tokenizers asserted equal per unit,
plus a whole-text partition check); chunk count verified two ways.

Gate (Lean 4.12.0, core only, Seyfried pattern): `lean AuditBuild.lean`
exit 0; sorry census 0; no native_decide; `#print axioms` — unit counts
[propext], `paper_count` [propext, Quot.sound], chunk anchors
axiom-free. Record: `count/README.md`, `count/gate-build.log`.

Token map: `count/token-map.json` (+ `.tsv`) — every token with its
coordinates (global index, unit, chunk, and the Lean definition name
of its chunk), verified against the Lean census chunk-for-chunk by
`count/verify_token_map.py` (19/19 checks PASS, including a fresh
re-tokenization and a direct parse of the Lean file: 358/358 chunks
and 716/716 anchors match).

## Tier 1 — the scaffolding (`scaffold/`)

Lean/Mathlib v4.15.0 project (pinned Mathlib rev 9837ca9d…e608): the
celestial sphere as `OnePoint ℂ` (pinned Mathlib has no
`RiemannSphere` — gap documented) with stereographic projection and
both round trips proved; the Möbius action defined from scratch,
identity law proved, composition law a named socket; the Mellin
dictionary — `celestialTransform := mellin`, conformal primary
wavefunctions, `CelestialDictionary` with the product-Mellin relation
as a named field. 17 theorems, every one audited to exactly the
classical trio (propext, Classical.choice, Quot.sound); sorry 0; no
axiom declarations; no native_decide. Record:
`scaffold/SCAFFOLD-NOTES.md`. The `.lake/` build tree is not carried
here: it is reproducible from the pinned sources via
`lake exe cache get` + `lake build`.

## Identification fault, on the face

The commissioning brief named the paper "Lectures on Celestial
Holography", arXiv:2109.00978. That ID is Sioros & Nymoen's Dynamic
Time Warping paper (cs.CV) — verified against arXiv directly before
counting anything. The counted paper is Pasterski's SAGEX lectures,
arXiv:2108.04801. The exact title "Lectures on Celestial Holography"
is Raclariu's (arXiv:2107.02075). Extension candidates for the count,
same pipeline: Pasterski's *Chapter on Celestial Holography*
(arXiv:2310.04932) and the Pasterski–Pate–Raclariu white paper
(arXiv:2111.11392).

## Spend

$0. No boxes rented; both builds ran on the house VM. (PRICING.md
budgeted $1–3 for Tier 0 and $25–60 for Tier 1 in rented compute;
local capacity sufficed.)

## How to verify

`sha256sum -c SHA256SUMS` from inside this folder.
