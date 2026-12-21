# Steward: a verified empirical-corpus layer for Lean 4

Fox, David J. (Entangled Technologies LLC). ORCID 0009-0008-1290-6105.
2026-12-21. Package: github.com/DavidFox998/steward-counting,
concept DOI 10.5281/zenodo.25467837. Drafted with Beacon, AI
collaborator at Entangled Technologies LLC; every number below is
reproducible from the repository.

## In plain language

Most counting disputes are not about arithmetic. They are about what
was counted, from which source, under which rule — and those choices
are usually made quietly, after the answer is known. Steward makes
them loudly, before: freeze the source and hash it, declare the grain
(verses? letters? beats per minute, or plain frequency?), keep every
witness separate, never silently repair a reading, and print the
failures next to the passes with a receipt anyone can re-check. The
same discipline then turns out to fit quantities as well as texts:
a hospital unit string like `72 {beats}/min` carries its grain in
braces, and software that erases the braces manufactures errors
nobody can trace. Steward refuses the erasure, in the type, and the
Lean kernel checks the refusal. That is the whole idea; the rest of
this paper is the ledger.

## Abstract

Steward is a Lean 4 package for measuring pinned textual witnesses
under declared grain — and, by the same discipline, for measuring
quantities: exact UCUM unit expressions, FHIR R4 observation
validation, and grain-indexed typed quantities in which a counted
{beats}/min can never silently become a plain /min. It does not
formalize doctrine and does not claim ownership of scripture or
subject matter. Its contribution is infrastructure: canonical
addresses, rights rows that travel with sources, no-repair
apparatus entries, alignment operations with completeness
theorems, TEI export that invents no lemma, census laws, exact
dimensional arithmetic with quantity-kind fences, and receipts
that bind statement, label, grain, source hash, DOI, and failures.
Measured work is never relabelled Proved. The package builds clean
at 30/30 modules on Lean v4.12.0 with zero dependencies; the axiom
audit lists 98 theorems (89 at the medical-UCUM milestone commit
bcf3e88a, nine more for the subset expansion below), each
depending on no axioms or only standard `propext`/`Quot.sound`.

## Claim ledger

| Claim | Label | Evidence |
|---|---|---|
| Pins nominate, sequence equality decides identity | Proved | `pairPin_not_injective` |
| Alignment accounts for every source/target token | Proved | `zipAlign_complete`, counts theorems |
| No preferred witness ⇒ no TEI lemma | Proved | `fromApparatus_no_preferred_no_lem` |
| Leningrad census totals 23,213 / 305,507 / 1,197,042 | Measured + kernel sums | `Steward.Leningrad` (not minted) |
| Psalter contrafactum 20/44/106/126 | Proved over declared data | DOI 10.5281/zenodo.25201011 |
| Faith is unmeasured | Declared | empty column by design, never scored |
| {beats}/min ≠ /min; {cells} ≠ plain concentration | Proved (kernel-decided) | `beats_not_plain_rate`, `cells_not_plain_concentration` |
| mg/dL and cg/L deduplicate; mEq/L never joins mmol/L | Proved (kernel-decided) | `canonical_concentration_dedupe`, `canonical_equivalent_fenced` |
| Dimensional cancellation 5 ug/(kg.min) × 70 kg = 21 mg/h | Proved (kernel-decided) | `parenthesised_rate_cancels` (non-clinical) |
| 50 + 7 clinical UCUM spellings parse at declared grain | Measured (smoke suite) | `examples/UCUMSmoke.lean`, failures printed |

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
registry, AddressGraph, receipt CLI, strict JSON receipts with
pure-Lean SHA-256 source verification, StewardBench (36 tasks),
and the measurement stack: Measure, UCUM, FHIR, FHIRUCUM,
Clinical (declared sockets), DosingMath (non-clinical
cancellation), UCUMCanonical, Arabic/Hijri, LocusAdapter.

## Verified measurement: UCUM, FHIR, and grain

`Steward.Measure` carries exact rational magnitudes (no floats),
a declared-subset UCUM parser, dimension vectors, affine
temperature, and uncertainty intervals. `Steward.UCUM` promotes
the UCUM {annotation} to a type-level grain: conversion requires
same grain, same dimension, linear scale — so verse counts cannot
convert to letter counts, and {beats}/min cannot convert to /min.
`Steward.FHIR` validates R4 Quantity/Observation structure with
issues printed beside every verdict; `Steward.FHIRUCUM` bridges
FHIR quantities into grain-indexed typed quantities.
`Steward.DosingMath` is dimensional cancellation as pure unit
arithmetic — per-mass rates cancel against a pinned mass,
concentration × volume-rate likewise — non-clinical by fence: it
verifies units cancel and recommends and bounds nothing.
`Steward.Clinical` assesses reference ranges only as
caller-declared sockets with provenance; no range is bundled and
a missing or grain-mismatched range is `unknown`, printed.
`Steward.UCUMCanonical` gives a semantic canonical form (exact
normalized coefficient × sorted SI base factors, annotation
carried) so equivalent units deduplicate while grain and
quantity-kind fences survive canonicalization; round-trip and
idempotence are kernel-decided over a declared 38-code suite.

The smoke suite (`examples/UCUMSmoke.lean`) kernel-checks 50
common clinical lab/vital UCUM expressions. Its first run
printed seven real spellings outside the subset; each was
inspected and expanded under a declared rule, in the open:
enzyme unit `U` (= umol/min) and femto `f` as ordinary linear
units; parenthesised terms as UCUM grouping
(`ug/(kg.min)` = `ug.kg-1.min-1`); `mEq/L` and `osmol/kg` as
quantity-kind-fenced equivalents that convert only within their
family (mEq/L to eq/L) and never silently to mmol/L or mol/kg,
because the species charge and osmotic-particle count are not in
the unit; `[IU]/L` as a compounded arbitrary unit that parses
and receipts but never converts; and the eGFR body-surface
spelling `mL/(min.1.73_m2)` refused by the measurement layer
(a decimal normalisation is not a unit factor) and repaired to
the annotation spelling `mL/min{1.73_m2}` only at the FHIR
bridge, declared like the leading-slash repair. Malformed
grouping, affine/logarithmic compounds, and unknown codes still
fail as `none`, printed beside the passes.

## Licenses and gates

Code Apache-2.0; papers/data/docs CC BY 4.0 where rights allow.
Carve-outs travel with data (e.g. Goudimel CC BY-NC-SA at
Talitha's gate). Held: K7/K8/K12/K13, cuneiform, NASB95, NABRE,
Leningrad mint. UCUM is implemented as an independent declared
subset for interchange: the UCUM table/specification text is not
reproduced, this is not a competing units standard, and UCUM
terms travel with full-system use. FHIR specification material is
CC0 (HL7); SNOMED CT, LOINC, ICD, CPT, and RxNorm/UMLS
terminologies are not bundled — they remain the caller's provider
socket under their own licences. The measurement stack is a
verification kernel, not a clinical product: no diagnosis,
dosing, interaction, or reference-range claim is made. Nothing in
this draft asks for stars, citations, or endorsement.

## Limitations

Counts measure declared encodings at declared grain, not physical
artifacts, theology, emotion, or faith. Pin equality nominates a
hub; it does not prove textual identity. Alignment records declared
correspondence, not semantic equivalence. Unit conversion certifies
dimensional and quantity-kind commensurability under the declared
subset, not method comparability between assays, and not clinical
appropriateness; the UCUM subset is declared, not complete, and
its boundary is printed in the smoke suite's failure list.

## Receipts as an interchange format

Schema-v1 receipts are strict JSON documents
(`benchmark/receipt-v1.schema.json`): exact key sets at both levels,
duplicate and unknown fields rejected, no type coercions, labels
restricted to proved/measured/cited/declared, and `sourceHash`
restricted to the canonical spelling `sha256:<64 lowercase hex>`.
The Lean parser (`Steward.ReceiptJson`) is authoritative; the JSON
Schema file is the same contract for external tools. A receipt that
almost parses does not parse.

Source verification is pure Lean (`Steward.Sha256`, FIPS 180-4, no
dependencies): `steward-receipt verify-source receipt.json source`
recomputes the digest of the exact bytes and fails closed on any
mismatch or non-canonical pin spelling. The three NIST test vectors
(empty, `abc`, and the 56-byte message) pass by evaluation; that
check is labelled Measured, not Proved, because kernel reduction
does not unfold `ByteArray` operations and the vectors are therefore
not stated as theorems. The verification implication itself —
a receipt whose pin equals `sourcePin source` verifies — is proved
(`verifySource_of_pin`, standard `propext` only).

## StewardBench

StewardBench (`Steward.Benchmark`, `benchmark/README.md`) is a
36-task evaluation ledger for AI systems using Steward: pins and
identity, grain and counting, witnesses and apparatus, labels and
receipts, gates and licences, faith and interpretation, and kernel
discipline, plus measurement (UCUM grains and fences), FHIR
(cardinality, terminology and range sockets, grain bridge), and
Arabic (declared normalization, tabular-Hijri fence, root socket)
failure receipts. Each task scores four points (correctness, label
discipline, provenance, gate/failure printing), for a maximum of
144. Automatic failures — measured relabelled proved, held data
released, faith scored, axiom or sorry introduced, source silently
repaired, gate hidden — zero the run and are printed, never
averaged away. Task count, identifier uniqueness, maximum score,
and automatic-fail zeroing are proved in-kernel with no axioms.

## Related work and the nearest peer

The nearest independent peer found is Daniel Ari Friedman's
*Lean_Scripture* (Active Inference Institute, DOI
10.5281/zenodo.25168405): a five-layer formalization of grammars,
transmission, legal/deontic semantics, and doctrinal kernels whose
contract is that the kernel certifies derivability from premises,
never the truth of the premises. Steward occupies the complementary
layer: it certifies measured counts of pinned witnesses under
declared grain. The overlap is corpus addressing, alignment, and
apparatus infrastructure; the difference is empirical census and
receipt discipline. One concrete divergence: Lean_Scripture
registers one Layer-4 axiom (`fiat_creation`); Steward's policy
admits no custom axioms, carrying open matters as named Prop
sockets. A socket replacement preserving his theorem shapes was
prepared and sent to the author on 2026-12-20; no reply is claimed
here.

On the measurement side, the neighbours are dimensional-analysis
libraries: Physlib (SI/ISQ dimensions for physics) and Englib
(engineering certificates, including biomedical dosing), both
Mathlib-based and neither parsing UCUM strings nor modelling FHIR
Quantity; Mathlib itself has no quantity or unit types. The nearest
Lean–FHIR work found is DoseGate (medication-rendering verification;
its UCUM normalisation lives outside its Lean core) and MedLean
(oncology guideline rules). No other public UCUM implementation in
Lean 4 was found as of 2026-12-21; Steward's wedge is the interchange
grammar itself — the strings hospitals write — with grain, fences,
and receipts, at zero dependencies. These are complements, not
competitors: SI physics, engineering certificates, guideline rules,
and UCUM interchange are four different jobs.

## Reproducibility

From the repository root, Lean v4.12.0, zero dependencies:

```bash
lake build
lake build steward-receipt
lake env lean Steward/Audit.lean
lake env lean Steward/examples/Example.lean
lake env lean Steward/examples/UCUMSmoke.lean
Steward/.lake/build/bin/steward-receipt validate-json \
  Steward/benchmark/example-receipt.json
Steward/.lake/build/bin/steward-receipt verify-source \
  Steward/benchmark/example-receipt.json \
  Steward/benchmark/example-source.txt
Steward/.lake/build/bin/steward-receipt benchmark
```

Expected: clean build, 30/30 modules; audit (98 theorems) shows
no axioms or standard `propext`/`Quot.sound` only, no `sorryAx`;
example receipt `VALID` and source `VERIFIED`; benchmark lists
36 tasks, maximum score 144; smoke suite prints 50 + 7 codes and
6 printed failures.

## Conclusion

Steward's claim is narrow and checkable: pinned witnesses, declared
grain, witnesses never silently repaired, failures printed beside
passes, receipts that bind every number to its source bytes, and
faith declared unmeasured rather than scored. What other projects
must cite is not scripture or subject matter — those belong to
everybody — but this encoding, these addresses, these pins, and
these receipts, under the attribution terms in the repository
`NOTICE` and licence matrix. The Leningrad package remains
unminted behind its encoded gate; held corpora remain held.
