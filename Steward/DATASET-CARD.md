# Dataset card — Genevan Psalter tunes (declared data)

- Content: 150 tunes, (MIDI pitch, ticks) pairs, psalm order.
- Sources: 109 KLCCL edited scores (CC0); 41 frozen Goudimel tenor
  transcriptions (CC BY-NC-SA — licence note at Talitha's gate;
  carve-out travels with the data, not relicensed here).
- Grain declared before counting: exact interval sequence primary,
  rhythm reported per class. Identity by sequence equality; pin
  equality only nominates.
- Known caveat (P6): Psalm 23 eye-transcription variant vs KLCCL
  witness, resolved in the witness study; census is over declared data.
- Cite: DOI 10.5281/zenodo.25201011 (Psalter as Theorem, flagship).
- Failures printed: rhythm separates inside classes [24,62,95,111],
  [98,118], [117,127]; offsets nonzero at 108 (-5), 116 (-1), 127 (-14).

## Lord's Prayer data package (`Steward.LordsPrayer`)

- Content: four-witness census (Greek Mt/Lk, Peshitta Mt/Lk),
  Greek Matthew verse tokens, Greek/NASB/KJV marker positions.
- Grain: word token for census; marker position for geometry.
  Strata never merged; doxology excluded from marker strata.
- Rights: Greek/KJV public domain; Peshitta via ETCBC syrnt (MIT);
  NASB wording excluded, derived positions only, Lockman fence in type.
- Failures printed: petition inventory Greek Luke 5/7; KJV hinge
  (4,0,8); Greek–KJV overlap [35], NASB–KJV overlap [40].
- Cite: DOI 10.5281/zenodo.25459162.

## Leningrad Codex census (`Steward.Leningrad`) — NOT MINTED

- Content: 39-book census table, codex order; codex units; two Torah
  witnesses; Masorah grades; pin columns (faith empty by design).
- Grain: letters U+05D0–U+05EA; words maximal non-space runs = `<w>`;
  ketiv/qere separate, qere never substituted.
- Sources: morphhb/WLC pin SHA-256 fcae24c0…b4e89; MAM Torah pin
  740aedbb…3e65. Hebrew text public domain; morphhb encoding layers
  CC BY 4.0, attribution to Open Scriptures, line to finalize at mint.
- Failures printed: Masorah 2 agree / 13 differ; conduct specificity
  not established; encoding has no margins/damage marks.
- Gate: no DOI; package not publishable in-kernel until David
  approves exact package and mint. Six adoptions unruled.

## Psalter census (`Steward.Psalter.Census`)

- Content: five-book partition, text census, collections,
  attribution, divine names, tune census ledger.
- Grain: psalm/verse/main-text token; exact interval sequence for tunes.
- Sources: WLC Ps.xml freeze f8ca52eb…ec334 (public-domain text);
  tunes 109 KLCCL CC0 + 41 Goudimel CC BY-NC-SA carve-out at
  Talitha's gate, not relicensed.
- Cite: DOI 10.5281/zenodo.25201011.

## K-series / Saints / Solomon registries
- K-series: registry only, no held text. Minted K1-K6, K9-K11;
  held K7/K8/K12/K13/K14 license/provenance gates preserved.
- Saints: DOI 10.5281/zenodo.25458984, 14 folders/112 files,
  pre-1931 PD editions, failures printed.
- Solomon: DOI 10.5281/zenodo.25460530, primary 1,688 verses /
  18,018 tokens, secondary separate, gate ledger printed.

## Receipts and StewardBench
- Receipt schema v1: strict JSON, exact keys, canonical
  `sha256:<64 lowercase hex>` pins; example receipt/source in
  `benchmark/` (source is the three bytes `abc`).
- StewardBench: 57 tasks, max 228, automatic fail zeroes the run.
  Expansion categories: measurement (UCUM grains/fences), fhir
  (cardinality, terminology socket, grain bridge, range socket),
  arabic (declared normalization, tabular-Hijri fence, root socket),
  adapters (GeoJSON/CF/batch/special sockets), pipeline
  (ContextLock, hash chain, derived factor, v1 refusals), geo
  (datum socket, which foot, axis order, geoid fence,
  realization/epoch).
  No held text is included in either.

## Measure / FHIR / Arabic / UCUM foundation (`Steward.Measure`, `Steward.FHIR`, `Steward.Arabic`, `Steward.UCUM`)

- Content: code only, no bundled datasets or corpus text.
- UCUM: independent implementation of a declared grammar subset;
  UCUM table/specification text not reproduced; not a competing
  units standard; UCUM terms travel with full-system use.
- FHIR: R4 subset datatypes/validation; specification CC0 (HL7);
  SNOMED CT / LOINC / ICD / CPT / RxNorm-UMLS terminologies NOT
  bundled (own licenses) — caller-supplied provider socket.
  Verification kernel, not a clinical product; no diagnosis,
  dosing, or interaction claim.
- Arabic: text machinery + tabular Hijri arithmetic; no corpus
  text; observational/religious dates fenced to authorities.
- Failures printed: fenced log/arbitrary units, dimension
  mismatch and unknown codes are `none`; validation issues list
  beside every verdict. Subset expansion 2026-12-21: U, femto,
  parenthesised terms linear/grouping; eq/osm quantity-kind
  fenced (within-family conversion only, never to mol);
  [IU] compounds parse, never convert; BSA decimal denominator
  repaired to annotation only at the FHIR bridge, declared.
- FHIRUCUM bridge (`Steward.FHIRUCUM`): grain-indexed typed FHIR
  quantities; {beats}/{cells} annotations bind to grains, never
  erased. Same terminology/UCUM fences as above.
- Clinical (`Steward.Clinical`): reference ranges are caller-
  declared sockets with provenance; no range data bundled, the
  only fixture is synthetic and labelled not clinical guidance.
- DosingMath (`Steward.DosingMath`): dimensional cancellation
  only — no drug, range, patient, or dosing claim; synthetic
  exact-arithmetic examples. UCUMCanonical
  (`Steward.UCUMCanonical`): semantic canonical form for
  deduplication, grain carried in the string; round-trip
  kernel-decided over a declared suite, not yet a general
  proof. UCUMSmoke: 50 clinical unit expressions checked,
  7 outside-subset spellings printed as failures. Same
  UCUM/FHIR terminology fences as above.
- LocusAdapter (`Steward.LocusAdapter`): neutral locus shape
  (tradition/path/uid) mapped through caller-declared sockets;
  no Lean_Scripture code or data bundled (Friedman, DOI
  10.5281/zenodo.25168405, cited as the neighbouring address
  scheme); unmapped loci print as failures.

## Time (`Steward.Time`) — roadmap Step 1, post-v0.2.0, unminted
- Content: code only, no bundled datasets. ISO 8601 duration
  grammar subset (independent implementation; standard text not
  reproduced), TAI/UTC/GPS/MJD instant types, JDN epoch anchors
  reusing `Steward.Arabic`.
- Fences: `calendar_civil` durations never silently coerce to
  `si_second` elapsed seconds (declared anchor required);
  UTC conversion only through a caller-supplied hash-pinned
  leap-second socket — the IERS table is NOT bundled, and the
  in-module fixture is synthetic, labelled not for real UTC
  conversion; MJD's underlying timescale is caller-declared;
  observational/religious calendar dates belong to authorities.
- Failures printed: grain mismatch, missing/incomplete leap
  socket, out-of-coverage days, malformed durations, and
  month-end refusal are `none` beside the passes.
  Smoke suite `examples/TimeSmoke.lean`: 18 spellings by grain,
  13 failure spellings.
