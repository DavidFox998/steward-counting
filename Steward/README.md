# Steward — canonical Lean package

Operation No Quarter, Phases 2–3. The importable form of Steward Counting:
cite it by importing it, and by its DOI.

```lean
import Steward
```

## Cite this exact version

> Fox, David J. (Entangled Technologies LLC). *Steward Counting:
> Psalter as Theorem*, version 1.0.1. Zenodo.
> DOI: [10.5281/zenodo.25201011](https://doi.org/10.5281/zenodo.25201011).
> GitHub: DavidFox998/steward-counting.

Full package/DOI list: `CITE-STEWARD.md` at the repository root.
Attribution form required on redistribution: root `NOTICE`.

## Modules

- `Steward.Core` — pins (`Pin`, `pairPin`, `litePin`), declared grain
  (`Grain`), claim labels (`ClaimLabel`: proved / measured / cited /
  declared), receipts (`Receipt`) with provenance and failures printed.
- `Steward.Psalter.Tunes` — all 150 Genevan tunes declared as
  (MIDI pitch, ticks) pairs, namespace `StewardPsalter` preserved from
  the minted kernel. Interval sequences, rhythm, transposition
  invariance proved.
- `Steward.Psalter.Contrafactum` — complete contrafactum census:
  20 collision classes, 44/150 members, 106 unique, 126 distinct
  interval sequences, completeness proved in-kernel.
- `Steward.Corpus` — pinned sources, rights rows, witnesses, canonical
  unit addresses, readings, and no-repair apparatus entries.
- `Steward.Census` — partition/append census laws and exact density.
- `Steward.Receipt` — receipt validation; Measured is never relabelled
  Proved.
- `Steward.Corpus.Alignment` — paired/source-only/target-only alignment
  operations with projection completeness theorems.
- `Steward.Corpus.TEI` — TEI `app`/`lem`/`rdg` bridge; no lemma is
  invented when no preferred witness is declared.
- `Steward.LordsPrayer` — first data package: four-witness census,
  Greek/NASB/KJV marker strata, hinge splits, failures printed.
  NASB wording is excluded; derived positions only, Lockman fence
  explicit. DOI 10.5281/zenodo.25459162.

## Build and audit

Toolchain pinned: `leanprover/lean4:v4.12.0`. No dependencies.

From the repository root (the Reservoir package root):

```bash
lake build                             # clean, ~37 s on the build machine
lake env lean Steward/Audit.lean       # axiom audit
lake env lean Steward/examples/Example.lean
```

This folder also carries its own `lakefile.toml`, so it builds
standalone from inside `Steward/` with the same commands minus the
`Steward/` prefix.

Audit result (2026-12-20 Phase 3): audited theorems depend on no
axioms or only standard `propext`/`Quot.sound`. No `sorryAx`, no `sorry`, no `native_decide`,
no axiom declarations, no `:= True` sockets.

Theorem index: `THEOREM-INDEX.md`. Dataset card: `DATASET-CARD.md`.

## Documentation

Modules carry doc comments throughout, ready for doc-gen4. The doc-gen4
dependency is deliberately not vendored in this package (it would break
the zero-dependency, pinned-toolchain build); generate docs from a
downstream project that requires both `steward` and `doc-gen4`, or see
the theorem index.

## Licenses and fences — read before reuse

- Code: Apache-2.0. Papers/data/docs: CC BY 4.0 where rights allow.
  Root `LICENSE`, `NOTICE`, `LICENSE-MATRIX.md` govern.
- Declared tune data: 109 KLCCL edited scores (CC0) + 41 frozen
  Goudimel tenor transcriptions (**CC BY-NC-SA, licence note at
  Talitha's gate**). That carve-out travels with the data; this package
  does not relicense it.
- Nothing here claims ownership of scripture, the Genevan tunes as
  historical material, mathematical facts, or subject matter. What is
  protected is the original expression: this encoding, selection,
  arrangement, proofs, and documentation — with attribution as above.
- Held items (K7/K8/K12/K13, cuneiform, NASB95, NABRE, Leningrad
  unminted) are not in this package and are not citable releases.
  See root `LICENSE-MATRIX.md`.

## Reservoir

The repository root carries the Reservoir package files
(`lakefile.toml` with name `steward`, version, keywords, description,
homepage, license; `lean-toolchain`; `lake-manifest.json`), and its
`Steward` library points at this folder via `srcDir`, so archive
paths are unchanged and `import Steward` resolves from the root.
Depend on it by git require (see root `README.md`) and cite the DOI.
