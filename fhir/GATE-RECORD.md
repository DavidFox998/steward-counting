# Gate record — the FHIR Steward, Stage 1 (Talitha's gate, 2026-12-24)

**Verdict: PASS.** Class: COMPUTED only. No theorem is cited in this
unit and none is claimed.

- **Return gated:** `steward-suite-fhir-r4-2026-12-24.zip`, SHA-256
  `d8f8c5b8ad7687a4feb62c9a41a8da1eee9a16bb1d055e1fbf3ec1f0e231320e`
  (verified against its JOIN note at intake); internal SHA256SUMS
  25/25 OK.
- **Pins verified byte for byte** against `PIN-RECORD.md`:
  definitions `ecd74b1d…`, examples `5b3da7fe…`, the engine wheels,
  and the UCUM essence `950c302a…` — the house UCUM v2.3 pin itself.
- **Fresh-copy regeneration** (2026-12-24, `gate.sh`, pinned wheels
  installed with no network; log `TALITHA-GATE-RUN.log`): census 1
  rerun in 2,012 s produced `census1.tsv` at SHA-256
  `6c20590c73690c0467655925b98be374e88ccf0decc30a506ad6e8988fbc94b3`
  — the count of record, exact. `census2.tsv` reproduced byte for
  byte (`da63508c…`); summary `05666622…`; `CENSUS.md` `af17b40e…`.
  Classes reconcile: 2,912 files, 16,853 instances, 1,155 pairs,
  1,329,824 checks; 1,893 Quantities.
- **Independent checks, Talitha's own code** (not the return's
  generator): the que-2 walk of the pinned examples gives **118 FAIL /
  79 PASS**, exact; the barn Age object read directly from
  `list-example-double-cousin-relationship-pedigree.json`
  (`{"value": 74, "unit": "yr", "code": "b"}`); the bdl-7 duplicate
  fullUrls read directly from `dataelements.json` (7 distinct);
  every INVALID UCUM code confirmed absent from the essence, and `b`
  confirmed present — a valid code of dimension L², which is why the
  Age classes DIMENSION-MISMATCH and not INVALID.
