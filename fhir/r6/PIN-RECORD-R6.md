# Pin record — HL7 FHIR R6 build (6.0.0-snapshot1)

Fetched 2026-12-26 from build.fhir.org. Build still serving the same
snapshot as the 2026-12-24 fetch: `buildId=v5.0.0-8174-gd4326992e1`,
`date=20261218223901`, `FhirVersion=6.0.0-snapshot1` (version.info
inside definitions.json.zip).

| File | Bytes | SHA-256 | Role |
|---|---|---|---|
| `definitions.json.zip` | 5,861,749 | `1d6a47e2463b5cc12a2d30c51a71be73f8124ecdb4539b2afc884a34b36f3f9c` | Invariants and types |
| `examples-json.zip` | 15,569,754 | `aafa454aa959202b511f650d03d2a65b30f954db09c11e256834251ad7d1991b` | Example corpus, 2,338 files |
| `ucum-essence.xml` v2.3 | 84,949 | `950c302aa4c2f5cc9409da6f94130874093b934f67af8bcd2a05f1e8c76d0784` | House UCUM pin (not bundled) |

Engine: fhirpathpy 3.0.3 (R5 model, nearest available; no R6 model
exists in the engine). Generator placed at `fhir/generator/`
(census_engine.py, ucum_census.py, classify_ucum.py,
run_parallel.py), regenerated 2026-12-26.

Census outputs: `fhir/census/r6-census2.tsv` (SHA-256
`022fc804432d15de6206afe561b242ce1470e8db1f1602738acf3ac15ba478d8`)
and `fhir/census/r6-census1-error-fails.tsv` are in the repo. The
full census 1 table (516,291 rows, 37 MB) is pinned by hash:
SHA-256 `7e79ad98310a7b6ed950f0d6fe47b44b4fd755f510f6f3799a932870a0e58de4`,
regenerable byte-for-byte from the pins with the placed generator.
