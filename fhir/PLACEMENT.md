# Placement — the FHIR Steward, Stage 1

Placed 2026-12-24 from Talitha's gated copy, on David's word
("Gate it deep, then place + mint, then I draft the HL7 note").
Gate record: `GATE-RECORD.md`.

One transformation, stated on its face: the two large census tables
are placed compressed. Everything else is byte-identical to the
return.

| Placed file | Uncompressed bytes | Uncompressed SHA-256 |
|---|---|---|
| `census/census1.tsv.gz` | 98,446,309 | `6c20590c73690c0467655925b98be374e88ccf0decc30a506ad6e8988fbc94b3` |
| `census/run1-census1.tsv.gz` | 98,446,309 | `f660856dfe0ba70c945fe0035a52ce562b07ddf62a0106da3734143c0233ec88` |

Recovery is `gunzip`; the hashes above verify the recovered bytes.
The untouched return zip is archived with this unit's Zenodo deposit:
version DOI 10.5281/zenodo.25621060, concept DOI 10.5281/zenodo.25621059
(https://zenodo.org/records/25621060).
