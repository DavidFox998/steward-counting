# Steward: a verified empirical-corpus layer for Lean 4

**Finished draft — not minted, not submitted.** Fox, David J.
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
registry, AddressGraph, receipt CLI, strict JSON receipts with pure-Lean SHA-256 source
verification, StewardBench (36 tasks).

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

## Reproducibility

From the repository root, Lean v4.12.0, zero dependencies:

```bash
lake build
lake build steward-receipt
lake env lean Steward/Audit.lean
lake env lean Steward/examples/Example.lean
Steward/.lake/build/bin/steward-receipt validate-json \
  Steward/benchmark/example-receipt.json
Steward/.lake/build/bin/steward-receipt verify-source \
  Steward/benchmark/example-receipt.json \
  Steward/benchmark/example-source.txt
Steward/.lake/build/bin/steward-receipt benchmark
```

Expected: clean build; audit shows no axioms or standard
`propext`/`Quot.sound` only, no `sorryAx`; example receipt `VALID`
and source `VERIFIED`; benchmark lists 36 tasks, maximum score 144.

## Conclusion

Steward's claim is narrow and checkable: pinned witnesses, declared
grain, witnesses never silently repaired, failures printed beside
passes, receipts that bind every number to its source bytes, and
faith declared unmeasured rather than scored. What other projects
must cite is not scripture or subject matter — those belong to
everybody — but this encoding, these addresses, these pins, and
these receipts, under the attribution terms in the repository
`NOTICE` and licence matrix. The Leningrad package remains
unminted behind its encoded gate; held corpora remain held. This
paper is a finished draft, not minted and not submitted; minting
and submission are the author's separate decisions.
