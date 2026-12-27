# Verdict — the FHIR Steward, Stage 1 (HL7 FHIR R4, v4.0.1)

**No patient data, no clinical claims, no endorsement claim.** The corpus is HL7's own synthetic examples. A gated count
measures the pinned specification and its examples, and certifies no vendor's implementation. FHIR® is HL7's trademark;
this steward is not HL7 and is not endorsed by HL7.

## Census 1 — the examples against the invariants (COMPUTED)

2,912 example files; **16,853 resource instances** (nested resources included); 1,155 (resource type, invariant)
pairs; **1,329,824 checks**:

| Verdict | Checks |
|---|---|
| PASS | 612,062 |
| NOT-APPLICABLE | 702,767 |
| **FAIL** | **14,458** |
| NONBOOLEAN | 271 |
| UNEVALUATED (engine error) | 265 |
| NO-DEFINITION | 1 |

- **By severity: 14,335 of the FAILs are warnings.**
  - dom-6 (a resource should have a narrative): 11,198.
  - The name-pattern warnings: spd-0, vsd-0, csd-0, nsd-0, sdf-0, pdf-0 and tst-0.
- **123 FAILs are error-severity invariants. They are the measurement the scope stated in advance:**
  - **que-2** (Questionnaire linkIds unique): 118. Independently confirmed: a separate walk of each failing
    Questionnaire finds duplicate linkIds in all 118, and finds none in the 79 that pass.
  - **sdf-4** on four logical-model StructureDefinitions (definition, event, fivews, request).
  - **bdl-7** (fullUrl unique within a Bundle): 1, in `dataelements.json`. Independently confirmed: duplicate
    fullUrls such as `…/de-Quantity.value`.
  - Every failure is named by instance and key in `census/census1.tsv`.
- **UNEVALUATED 265** (dom-3's `as` on a collection, ctm-1's `resolve()`) and **NONBOOLEAN 271** are engine limits
  of fhirpathpy 3.0.3. They are printed, not counted as pass or fail.
- **Disclosed correction:** a first run typed nodes by element path and produced 6,340 false ext-1 FAILs, an engine
  artifact (see `CENSUS-RULES.md` rule 3). The counted run types nodes by datatype. The first run is kept as
  `census/run1-census1.tsv`.

## Census 2 — the UCUM gate (COMPUTED)

**1,893 Quantities.**
- VALID UCUM: 501.
- **INVALID: 24.** The codes are `ea`, `mEq` (UCUM spells it `meq`), `mcg` (`ug`), `TAB`, `tbl`, `drop`, `ml/hr`
  (`mL/h`) and `month` (`mo`).
- **DIMENSION-MISMATCH: 1.** An Age coded `b` (barn, an area) in the pedigree example.
- NOT-UCUM: 89. NO-CODE: 1,278, mostly Range bounds and plain counts.

The scope's premise that every Quantity carries a UCUM code does not hold for 1,367 of the 1,893 Quantities (89
NOT-UCUM, 1,278 NO-CODE). Each is named in `census/census2.tsv`.

## Gate and classes

All COMPUTED. No theorem is cited. The gate installed the pinned engine from its wheels with no network, then ran both
censuses in a fresh copy (census 1 is the count of record). It reproduced census 2 byte for byte. See `BUILD-REPORT.md`.

## Open sockets (not begun)

(1) FHIR R5 as a second unit. (2) A named vendor implementation. (3) The licensed terminology bindings (SNOMED CT,
LOINC), held.
