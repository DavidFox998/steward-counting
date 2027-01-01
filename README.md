# Steward Counting

Steward counting is an open-source method for counting in Lean as theorems —
with level-typed facts, pins, and refusals.

**There is no sealed kernel here.** Every theorem, every pin, every corpus
table, every gate report is open to read, to check, and to re-run.
Nothing is hidden. Nothing is trusted from a relay alone.

## Use it in your project (zero dependencies)

Steward needs nothing but Lean v4.12.0 — no Mathlib, no downloads
beyond Steward itself. Add to your `lakefile.toml`:

```toml
[[require]]
name = "steward"
git = "https://github.com/DavidFox998/steward-counting"
rev = "steward-v0.3.0"
```

Then `lake update` and either `import Steward` for everything, or the
narrow surface you need — `import Steward.UCUM` for grain-indexed
units, `import Steward.FHIRUCUM` for the FHIR bridge,
`import Steward.Core` for pins, grain, and receipts.

What it feels like: `72 {beats}/min` converts to `4320 {beats}/h` and
provably refuses to become plain `/min`; `90 mg/dL = 900 g/m3`
exactly, no floats; `mEq` is fenced (see mEq policy below); verse
counts never become letter counts. `Steward/examples/Quickstart.lean`
runs the checks and prints the axiom audit (no custom axioms) in
seconds. Cite the exact version by its DOI: v0.3.0 is
[10.5281/zenodo.25726155](https://doi.org/10.5281/zenodo.25726155)
(concept DOI: [10.5281/zenodo.25726154](https://doi.org/10.5281/zenodo.25726154);
v0.1.0–v0.2.0 sit under concept
[10.5281/zenodo.25467837](https://doi.org/10.5281/zenodo.25467837)).
The foundation paper, *Steward: a verified empirical-corpus layer
for Lean 4*, is
[10.5281/zenodo.25501446](https://doi.org/10.5281/zenodo.25501446).

## Measured belts and limits (head `2200c68d`, audit 646)

Internal beside external, never blended; failures beside passes.
Belt-3: **232/236 internal beside 214/236 external** (remaining 4
are scorer faults — `[k]`/`[G]` stale constants, `ph` inverted,
`[LPF]` drops factor 100; Steward matches pinned essence 4/4).
Belt-4: **70/70**, addendum **24/24**. Belt-5: **72/72**
(movement by kind: two expectation corrections, no behavior
change; one code repair). Audit **646**, zero `sorryAx`.
Essence pin: UCUM v2.3, SHA-256 `950c302a…d0784`, verifiable
via `scripts/check_ucum_essence_pin.py`; table never bundled
in the Lean package. Clone is heavy (full archive) — known
cost, printed, not fixed in this phase. Reservoir: unlisted,
issue #154 open, discovery-cap PR #159 submitted; no listing
claimed. Wild-traffic denominator unmeasured; belt sets are
declared/frozen, not wild traffic. Prefixed `[car_Au]` fenced
unruled; raw `Measure.convert` untouched — protection is
mechanism-dependent, tag-carrying layer is the fence.

### mEq policy (the one place)

UCUM is case-sensitive; essence admits `meq`, not `mEq`.
`mEq` is a fenced invalid case variant, never silently
repaired to `meq` or `mmol/L`. Acceptance only via a declared,
counted alias rule — a separate ruling. Belt-1 sole
disagreement 73/74. Every other mention points here.

## What steward counting does

Counting is done as theorems, not as tables typed by hand.

- A verse is a stream of letter-values.
- `count = stream.length`, `sum = stream.foldl (+) 0`.
- Sum + parse, never sum alone. Count and sum are different functions.
- Every verse is two-way verified before it enters a fold:
  stream length = banked count, stream sum = banked total.
- Enumeration is by fold over the whole corpus, never from hand-entered
  count/sum pairs.

## Levels and houses

- Levels: Letter, Word, Verse, Phrase, Root, Corpus, Map — seven levels,
  pairwise distinct. Level is in the type. A fact at one level is not
  a fact at another.
- Houses: Greek, Hebrew, Arabic — three separate value functions from
  the frozen tables. A Greek letter cannot be fed to the Hebrew function.
  The type forbids it.

## Pins

A pin has five parts, none optional: Level, Corpus, Claim, Falsifier,
Bank record. Declaration before execution. No retrospective pin.

- Copy error vs named source corrects with STALE.
- Edition change forks, no migration.
- Whole-pin STALE, append-only re-verification.

## What is proved here

- Theorem 1a PROVED. Target1b — the 191 separation — proved off the Tapestry.
- Theorem 2a PROVED (Phrase). Target2b PROVED (Root). Target2c PROVED (Root).
  Trap phrase PROVED. Separating pair: Phrase FAIL / Root PASS.
- Theorem 3 PROVED — the level framework itself, kernel-checked.
- Theorems 4–5: as banked in their folders, with gate reports.

## Kernels

One DOI per frozen release; separate kernels, separate DOIs.

| Kernel | Package | DOI |
|---|---|---|
| K1 | Kernels — three scripture corpora | 10.5281/zenodo.25025984 |
| K2 | Lite — positional count index | 10.5281/zenodo.25030790 |
| K3 | General — legal, human-rights and code texts | 10.5281/zenodo.25034324 |
| K4 | Aramaic — Peshitta and Targum Onkelos | 10.5281/zenodo.25149642 |
| K5 | Ge'ez — the 81-book Ethiopic Bible | 10.5281/zenodo.25146003 |
| K6 | Coptic — Coptic Scriptorium sentences | 10.5281/zenodo.25145747 |
| K10 | Esperanto — the Londona Biblio | 10.5281/zenodo.25147374 |
| K9 | Sanskrit — Rigveda and Bhagavad Gita | 10.5281/zenodo.25148151 |
| K11 | Toki Pona — Wikipesija | 10.5281/zenodo.25147769 |

Further kernels (K4 Aramaic, K5 Ge'ez, K7 Slavonic, K8 Pali,
K9 Sanskrit, K10 Esperanto, K11 Toki Pona, K12 Armenian,
K13 Chinese) land in their folders and mint in the order set
by the release plan in `Studies/`.

In memoriam: [Kais Dukes](Studies/IN-MEMORIAM-KAIS-DUKES.md),
builder of the Quranic Arabic Corpus — the cousin work of the
Arabic counting in this repository — died March 2024.

## The Tapestry

237 files, 37,376 verses, every verse in-kernel as a pair theorem
recomputed to Pym. Gate: pair theorems counted two ways at exactly
37,376, sorry 0, no declared axioms.

- `Tapestry/Errors/` — failure log, closed, with full diagnosis.
- `Tapestry/Finals/` — Tapestry record and gate reports, byte-identical copies.

## Corpus

- NT: MorphGNT SBLGNT. Tanakh: morphhb. Quran: delivered Quran text.
- VALUE-TABLES v1, frozen 2026-11-27.
- Pin-index: PIN-INDEX-FULL-2026-12-08.tsv, SHA f465b38e…
  Called Pym — Tapestry Pym pin itself = this banked index.
- Mirror check at the P vs NP close (2026-12-09): this index and the
  Quran 002 pair file (`Tapestry/PairTheorems/Tapestry_Quran_002_p1.lean`,
  SHA 9f3463f7…) verified hash-identical in both this repo and the
  p-vs-np mirror tree on `main`.

## Study collections

- `LeningradCodex/` — a complete census of a pinned digital encoding
  derived from the Leningrad Codex: 23,213 verses, 305,507 words,
  1,197,042 letters (ketiv), the qere counted separately throughout,
  every total a kernel-checked Lean theorem at the encoding's pin.
- `LeningradHerOwnMap/` — the paper of that census, *A Census of a
  Pinned Digital Encoding of the Leningrad Codex, with Declared Lexical
  Distributions in Proverbs*, with its declared analysis layer
  (declarations, scripts, results). Draft for deposit, not yet minted.
- `SamarraStudy/` — the Samarra studies of December 2026: the carved
  stucco census across the Met, V&A and British Museum shelves, and the
  Herzfeld documents catalogue, including the entry (n. 6) recovered
  from the author's corrected page proofs.
- `CelestialHolography/` — the steward count of Pasterski's *Lectures
  on Celestial Amplitudes* (EPJC 81 (2021) 1062, arXiv:2108.04801v1):
  17,689 tokens, 358 chunks of 50, 3,018 distinct, with the full token
  map; gated 2027-01-01 (build exit 0, sorry 0, axioms trio-only or
  less). With it, the Tier-1 Lean/Mathlib scaffolding of the celestial
  dictionary (17 theorems, all trio-only) and the complete plan.
- `Liturgy/` — the Psalter census series: divine names, genre,
  vocabulary, verb stems, word fields, parallelism, refrains, seams,
  assignments and more, each under a declaration fixed before counting,
  with an independent audit of the whole series.
- `Acrostics/`, `Parallels/`, `Superscriptions/` — acrostic structure
  in and beyond the Psalms; the Samuel/Chronicles parallel passages;
  the psalm superscriptions cross-tabulated against the tune census.
- `PsalterKernel/` — the Genevan Psalter kernel: all 150 tunes
  declared in Lean, and the contrafactum census proved complete.
- The language folders (Aramaic, Coptic, Ge'ez, Sanskrit, and the
  rest) hold the steward counting pipe's per-language censuses; the
  minted kernels are tabled under Kernels above.

## How to verify

1. Read the README in the folder you are in. Folder READMEs are the local gate record where present.
2. Check path + hash for every file you use. Hash is single source of truth.
3. Re-run the gate in that folder. Do not trust a relay alone.
4. If a hash differs, stop. Report path + hash + diagnosis.

## What this repo is not

- Not a Clay submission. P vs NP itself lives in the `p-vs-np` repo,
  under its own gate. That repo's close is on its `main` (merge
  `9bdfa46`, 2026-12-09): Stage 1 (Hermite) and Stage 2 (Lindemann)
  complete — π transcendental, trio-only — beside this repo. P vs NP
  itself remains open there; no separation is claimed here or there.
- Not sealed. Not private. Open source, open kernel, open pinning.

## Board

See `Pinning/` for declarations, import, adoption, correction.
See `Theorems/` for each theorem, with its own README and gate.

## License

Dual-licensed, per the LICENSE file at the root: the code
(the Lean files and CI) under the Apache License 2.0; the
data and documents (corpus, Pym, records, documentation)
under CC BY 4.0. Scripture-text rights are per-corpus; see LICENSE-MATRIX.md
and folder records (held/licence carve-outs apply).

## Use as a Lean package (Reservoir)

This repository root is the `steward` Lake package (Operation No
Quarter, Phase 2): root `lakefile.toml`, `lean-toolchain`
(`leanprover/lean4:v4.12.0`), and `lake-manifest.json` make it
indexable by Reservoir and require-able from other Lean projects.
The library sources live in `Steward/` — archive folders and paths
are unchanged; the root lakefile points the `Steward` library at
that folder.

```toml
[[require]]
name = "steward"
git = "https://github.com/DavidFox998/steward-counting"
rev = "steward-v0.3.0"
```

```lean
import Steward              -- all 42 imported modules
import Steward.Core         -- pins, declared grain, claim labels, receipts
import Steward.Psalter.Tunes
import Steward.Psalter.Contrafactum
```

Build and audit from the root:

```bash
lake build
lake env lean Steward/Audit.lean
lake env lean Steward/examples/Example.lean
```

Cite the exact version used, by DOI — see `CITE-STEWARD.md` and
`CITATION.cff` at this root. Steward Lean package v0.3.0
(tag `steward-v0.3.0`):
[10.5281/zenodo.25726155](https://doi.org/10.5281/zenodo.25726155)
(concept DOI:
[10.5281/zenodo.25726154](https://doi.org/10.5281/zenodo.25726154);
v0.1.0–v0.2.0 under concept
[10.5281/zenodo.25467837](https://doi.org/10.5281/zenodo.25467837)).
Foundation paper:
[10.5281/zenodo.25501446](https://doi.org/10.5281/zenodo.25501446).
Psalter flagship:
[10.5281/zenodo.25201011](https://doi.org/10.5281/zenodo.25201011).
Attribution on redistribution: root `NOTICE`.
