# Build report — the FHIR Steward, Stage 1

Gate run 2026-12-24 by Claude (build seat) in a fresh copy extracted from the package source zip (`./gate.sh`, output
in `build.log`).

| Check | Result |
|---|---|
| Pinned engine installed from wheels, no network (pip freeze in build.log) | fhirpathpy 3.0.3, antlr4 4.13.2, python-dateutil 2.9.0.post0, six 1.17.0 |
| Census 1, count of record | 1,329,824 checks; SHA-256 `6c20590c73690c0467655925b98be374e88ccf0decc30a506ad6e8988fbc94b3` |
| Census 2 regenerated | reproduced byte for byte (`da63508c…85d18`) |
| Reconciliation (every example file covered; classes sum to totals) | passed |
| Theorems cited | none (COMPUTED only) |
| Float constructor in the generator | 0 |
| Gate exit | 0 |
