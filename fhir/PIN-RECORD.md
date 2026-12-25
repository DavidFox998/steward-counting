# Pin record — HL7 FHIR R4 (v4.0.1)

Fetched 2026-12-24 from hl7.org/fhir/R4/.

| File | Bytes | SHA-256 | Role |
|---|---|---|---|
| `fhir-spec.zip` (not carried: 210,374,564 bytes) | 210,374,564 | `be88dd7dd80e00289731b21ab5365b694f1f90aa076ac3088dbd0fc62cdb72bb` | The full specification package as HL7 distributes it. Its `profiles-resources.json`, `profiles-types.json` and nine other members are byte-identical to those in `definitions.json.zip` (checked). |
| `source/definitions.json.zip` | 8,894,560 | `ecd74b1d57d86869992b4171e490d1a3fcebb8877110756b73f7be0f7159f534` | Invariants and types |
| `source/examples-json.zip` | 20,314,270 | `5b3da7fe910fcd20470d63365317bde3b230118844b8adf77e629fc55ebe2f28` | The example corpus, 2,912 files |
| `source/version.info` | 94 | `bf8dc4f20e948db3c4db69037b6f8ade43db34974cc891e7a9a614fd37a2ae06` | FhirVersion=4.0.1-9346c8cc45 |
| `essence/ucum-essence.xml` | 84,949 | `950c302aa4c2f5cc9409da6f94130874093b934f67af8bcd2a05f1e8c76d0784` | House UCUM pin, v2.3 |
| `source/fhirpathpy-3.0.3-py3-none-any.whl` | | `dc31c36ed51fc96b5a34cfbbbc334adb9c1bdccdb5635019eaedcafa235d6066` | FHIRPath engine |
| `source/antlr4_python3_runtime-4.13.2-py3-none-any.whl` | | `fe3835eb8d33daece0e799090eda89719dbccee7aa39ef94eed3818cafa5a7e8` | engine dependency |
| `source/python_dateutil-2.9.0.post0-py2.py3-none-any.whl` | | `a8b2bc7bffae282281c8140a97d3aa9c14da0b136dfe83f850eea9a5f7470427` | engine dependency |
| `source/six-1.17.0-py2.py3-none-any.whl` | | `4721f391ed90541fddacab5acf947aa0d3dc7d27b2e1e8eda2be8970586c3274` | engine dependency |

Finding on distribution: `fhir-spec.zip` also carries the 2,912 example files under the same names. 2,024 are
JSON-equal to `examples-json.zip`'s; 888 differ, mostly in `meta` (844) and `tag` (42) elements. The census counts
`examples-json.zip`.
