# Steward: a verified empirical-corpus layer for Lean 4

**Draft — not minted, not submitted.** Fox, David J.
(Entangled Technologies LLC). ORCID 0009-0008-1290-6105.

## Abstract

Steward is a Lean 4 package for measuring pinned textual witnesses
under declared grain. It does not formalize doctrine and does not
claim ownership of scripture or subject matter. Its contribution is
infrastructure: canonical addresses, rights rows that travel with
sources, no-repair apparatus entries, alignment operations with
completeness theorems, TEI export that invents no lemma, census
laws, and receipts that bind statement, label, grain, source hash,
DOI, and failures. Measured work is never relabelled Proved.

## Claim ledger

| Claim | Label | Evidence |
|---|---|---|
| Pins nominate, sequence equality decides identity | Proved | `pairPin_not_injective` |
| Alignment accounts for every source/target token | Proved | `zipAlign_complete`, counts theorems |
| No preferred witness ⇒ no TEI lemma | Proved | `fromApparatus_no_preferred_no_lem` |
| Leningrad census totals 23,213 / 305,507 / 1,197,042 | Measured + kernel sums | `Steward.Leningrad` (not minted) |
| Psalter contrafactum 20/44/106/126 | Proved over declared data | DOI 10.5281/zenodo.25201011 |
| Faith is unmeasured | Declared | empty column by design, never scored |

## Method

1. Freeze and hash the source before counting.
2. Declare grain, inclusion, exclusion before any verdict.
3. Keep witnesses/strata separate; never silently repair.
4. Count two ways where feasible; print failures beside passes.
5. Emit a receipt; validate DOI, source hash, statement, label.

## Packages

Core, Corpus, Census, Receipt, Alignment, TEI, Lord's Prayer,
Leningrad (gate encoded, unminted), Psalter Census/Tunes/
Contrafactum, K-series registry, Saints registry, Solomon
registry, AddressGraph, receipt CLI, AI-eval benchmark.

## Licenses and gates

Code Apache-2.0; papers/data/docs CC BY 4.0 where rights allow.
Carve-outs travel with data (e.g. Goudimel CC BY-NC-SA at
Talitha's gate). Held: K7/K8/K12/K13, cuneiform, NASB95, NABRE,
Leningrad mint. Nothing in this draft asks for stars, citations,
or endorsement.

## Limitations

Counts measure declared encodings at declared grain, not physical
artifacts, theology, emotion, or faith. Pin equality nominates a
hub; it does not prove textual identity. Alignment records declared
correspondence, not semantic equivalence.
