# The FHIR Steward — Stage 1: HL7 FHIR R4 (v4.0.1)

**No patient data; no clinical claims; no endorsement claim.** Read VERDICT.md first.

| Path | What it is |
|---|---|
| `VERDICT.md`, `PIN-RECORD.md`, `CENSUS-RULES.md`, `BUILD-REPORT.md`, `build.log` | Verdict; pins; rules; the gate run. |
| `source/` | definitions.json.zip, examples-json.zip, version.info, the FHIRPath engine wheels. |
| `generator/` | `census1.py` (invariants), `census2.py` (Quantities), `ucum.py`, `summarize.py`. |
| `census/` | `census1.tsv` (count of record), `census2.tsv`, `run1-census1.tsv` (disclosed first run), `census-summary.tsv`, `CENSUS.md`. |
| `essence/`, `orders/` | The UCUM pin; the scope. |
