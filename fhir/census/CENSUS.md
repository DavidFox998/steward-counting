# Census — HL7 FHIR R4 (v4.0.1): the published examples against the published invariants, and their Quantities against UCUM

**No patient data; no clinical claims; no endorsement claim.** The corpus is the specification's own synthetic
examples. A gated count measures the pinned specification and its examples, and certifies no implementation.
FHIR® is HL7's trademark; this steward is not HL7 and is not endorsed by HL7.

Rules: `CENSUS-RULES.md`. Per-check lines: `census/census1.tsv` (SHA-256 `6c20590c73690c0467655925b98be374e88ccf0decc30a506ad6e8988fbc94b3`); per-quantity lines:
`census/census2.tsv` (SHA-256 `da63508c82c5e2091c35aa4008950a6d969edbdbbfcea06315593a0fc2785d18`).

## Census 1 — every example against every invariant of its resource type (COMPUTED)

2,912 example files; **16,853 resource instances** (nested Bundle entries, contained and Parameters
resources included); 1,155 (resource type, invariant) pairs; **1,329,824 checks**:

| Verdict | Checks |
|---|---|
| PASS | 612,062 |
| FAIL | 14,458 |
| NONBOOLEAN | 271 |
| UNEVALUATED | 265 |
| NOT-APPLICABLE | 702,767 |
| NO-DEFINITION | 1 |

FAIL, NONBOOLEAN and UNEVALUATED by invariant key (every check is named by instance and key in `census1.tsv`):

| Key | Severity | FAIL | NONBOOLEAN | UNEVALUATED | PASS | NOT-APPLICABLE |
|---|---|---|---|---|---|---|
| dom-6 | warning | 11,198 | 0 | 0 | 5,576 | 0 |
| spd-0 | warning | 1,393 | 0 | 0 | 7 | 0 |
| vsd-0 | warning | 452 | 0 | 0 | 1,874 | 0 |
| csd-0 | warning | 448 | 2 | 0 | 1,110 | 0 |
| nsd-0 | warning | 436 | 0 | 0 | 728 | 0 |
| sdf-0 | warning | 401 | 0 | 0 | 7,682 | 0 |
| que-2 | error | 118 | 0 | 0 | 79 | 0 |
| pdf-0 | warning | 6 | 10 | 0 | 2 | 0 |
| sdf-4 | error | 4 | 0 | 0 | 8,079 | 0 |
| bdl-7 | error | 1 | 0 | 0 | 68 | 0 |
| tst-0 | warning | 1 | 0 | 0 | 5 | 0 |
| que-0 | warning | 0 | 196 | 0 | 1 | 0 |
| lib-0 | warning | 0 | 21 | 0 | 1 | 0 |
| adf-0 | warning | 0 | 17 | 0 | 3 | 0 |
| bdl-8 | error | 0 | 7 | 0 | 55 | 7 |
| mea-0 | warning | 0 | 5 | 0 | 2 | 0 |
| cid-0 | warning | 0 | 2 | 0 | 0 | 0 |
| ras-2 | error | 0 | 2 | 0 | 3 | 1 |
| cpb-0 | warning | 0 | 1 | 0 | 9 | 0 |
| ees-0 | warning | 0 | 1 | 0 | 0 | 0 |
| esc-0 | warning | 0 | 1 | 0 | 0 | 0 |
| evd-0 | warning | 0 | 1 | 0 | 0 | 0 |
| evi-0 | warning | 0 | 1 | 0 | 0 | 0 |
| evv-0 | warning | 0 | 1 | 0 | 0 | 0 |
| red-0 | warning | 0 | 1 | 0 | 0 | 0 |
| rsd-0 | warning | 0 | 1 | 0 | 0 | 0 |
| rvs-0 | warning | 0 | 1 | 0 | 0 | 0 |
| dom-3 | error | 0 | 0 | 256 | 16,518 | 0 |
| ctm-1 | error | 0 | 0 | 9 | 0 | 0 |

NO-DEFINITION (an instance whose resourceType has no core definition): package-min-ver.json (None).

## Census 2 — every Quantity against the house UCUM essence v2.3 (COMPUTED)

**1,893 Quantities** (SimpleQuantity 1,018, Quantity 804, Duration 36, Age 35):

| Verdict | Quantities |
|---|---|
| VALID | 501 |
| INVALID | 24 |
| DIMENSION-MISMATCH | 1 |
| NOT-UCUM | 89 |
| NO-CODE | 1,278 |

Every INVALID or DIMENSION-MISMATCH Quantity, by name:

- `claim-example-pharmacy-compound.json.item[0].quantity` (SimpleQuantity): code `TAB` — INVALID, unknown unit "TAB"
- `claim-example-pharmacy-medication.json.item[0].quantity` (SimpleQuantity): code `TAB` — INVALID, unknown unit "TAB"
- `document-example-dischargesummary.json.entry[5].resource.dosageInstruction[0].doseAndRate[0].doseQuantity` (Quantity): code `tbl` — INVALID, unknown unit "tbl"
- `list-example-double-cousin-relationship-pedigree.json.contained[5].ageAge` (Age): code `b` — DIMENSION-MISMATCH, L2
- `medicationdispense0309.json.dosageInstruction[0].doseAndRate[0].doseQuantity` (Quantity): code `drop` — INVALID, unknown unit "drop"
- `medicationdispense0313.json.contained[0].ingredient[0].strength.numerator` (Quantity): code `mEq` — INVALID, unknown unit "mEq"
- `medicationdispense0313.json.dosageInstruction[0].doseAndRate[0].doseQuantity` (Quantity): code `mEq` — INVALID, unknown unit "mEq"
- `medicationdispense0318.json.dosageInstruction[0].doseAndRate[0].doseQuantity` (Quantity): code `mcg` — INVALID, unknown unit "mcg"
- `medicationdispense0324.json.dosageInstruction[0].doseAndRate[0].doseQuantity` (Quantity): code `ea` — INVALID, unknown unit "ea"
- `medicationdispense0327.json.dosageInstruction[0].doseAndRate[0].doseQuantity` (Quantity): code `ea` — INVALID, unknown unit "ea"
- `medicationdispense0328.json.dosageInstruction[0].doseAndRate[0].doseQuantity` (Quantity): code `ea` — INVALID, unknown unit "ea"
- `medicationdispense0329.json.dosageInstruction[0].doseAndRate[0].doseQuantity` (Quantity): code `ea` — INVALID, unknown unit "ea"
- `medicationrequest0304.json.dosageInstruction[0].doseAndRate[0].doseQuantity` (Quantity): code `drop` — INVALID, unknown unit "drop"
- `medicationrequest0314.json.dosageInstruction[0].doseAndRate[0].doseQuantity` (Quantity): code `mcg` — INVALID, unknown unit "mcg"
- `medicationrequest0319.json.dosageInstruction[0].doseAndRate[0].rateQuantity` (Quantity): code `ml/hr` — INVALID, unknown unit "hr"
- `medicationrequest0322.json.contained[0].ingredient[0].strength.numerator` (Quantity): code `mEq` — INVALID, unknown unit "mEq"
- `medicationrequest0322.json.dosageInstruction[0].doseAndRate[0].doseQuantity` (Quantity): code `mEq` — INVALID, unknown unit "mEq"
- `medicationrequest0325.json.dosageInstruction[0].doseAndRate[0].doseQuantity` (Quantity): code `ea` — INVALID, unknown unit "ea"
- `medicationrequest0326.json.dosageInstruction[0].doseAndRate[0].doseQuantity` (Quantity): code `ea` — INVALID, unknown unit "ea"
- `medicationrequest0328.json.dosageInstruction[0].doseAndRate[0].doseQuantity` (Quantity): code `ea` — INVALID, unknown unit "ea"
- `medicationrequest0329.json.dosageInstruction[0].doseAndRate[0].doseQuantity` (Quantity): code `ea` — INVALID, unknown unit "ea"
- `medicationrequest0334.json.dosageInstruction[0].doseAndRate[0].doseQuantity` (Quantity): code `ea` — INVALID, unknown unit "ea"
- `medicationrequest0335.json.dosageInstruction[0].doseAndRate[0].doseQuantity` (Quantity): code `ea` — INVALID, unknown unit "ea"
- `visionprescription-example-1.json.lensSpecification[0].duration` (SimpleQuantity): code `month` — INVALID, unknown unit "month"
- `visionprescription-example-1.json.lensSpecification[1].duration` (SimpleQuantity): code `month` — INVALID, unknown unit "month"

NOT-UCUM systems: `http://terminology.hl7.org/CodeSystem/v3-orderableDrugForm` ×76, `http://snomed.info/sct` ×11, `http://terminology.hl7.org/CodeSystem/medicationknowledge-package-type` ×1, `urn:iso:std:iso:11073:10101` ×1.
NO-CODE Quantities carry a value with no code (most are Range bounds and plain counts); they are not failures
of UCUM, but they are not gated either, and the scope's premise that every Quantity carries a UCUM code does not
hold for them. That is printed as measured.
