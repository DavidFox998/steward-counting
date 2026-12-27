# steward/ — Parts B–E of Brick 1: the DMRS model, the protocol machinery, the behavioral taxonomies, the instrument shelf, the integration spec

Bank only: nothing published, pushed, minted or sent. The files in `sources/` are copies for the gate, held from
publication (several are third parties' copyright: NICE, WHO, Columbia, Pfizer, Guilford, Epic, HL7).

| Document | Part |
|---|---|
| `MODEL.md` | B: the DMRS hierarchy, ODF, Anna Freud's fifteen, the registers |
| `PROTOCOL.md` | C: medication ledger, UCUM fence, monitoring checklists, crisis structure |
| `BEHAVIORAL.md` | D: DBT modules, ACT hexaflex |
| `INSTRUMENTS.md` | E: the instrument shelf |
| `INTEGRATION-SPEC.md` | E: SMART on FHIR against Epic, with David's taps |
| `STOP-NOTES.md` | every stop, verbatim reason |

Lean package `Steward` (Lean 4 v4.12.0, core only): `Dmrs`, `Odf`, `FreudEmbedding`, `UcumTables`, `Ucum`,
`UcumAgreement`, `FhirCodes`, `Ledger`, `Instruments`, `Crisis`, `Monitoring`, `Behavioral`. The generated modules are
`Dmrs`, `UcumTables`, `UcumAgreement` and `FhirCodes` (`gen/`); the rest are written by hand. Gate: `./gate.sh`.
