# Census rules — the FHIR Steward, Stage 1 (HL7 FHIR R4, v4.0.1)

**No patient data; no clinical claims; no endorsement claim.** FHIR® is HL7's trademark. This steward is not HL7 and is
not endorsed by it.

Declared before counting. One correction was made after a first run, disclosed in rule 3.

1. **Corpus.** The 2,912 files of `examples-json.zip`, HL7's published R4 example set. Each file is a resource. Every
   resource nested in one counts as its own instance: Bundle entries, contained resources, Parameters resources, at
   any depth.
2. **Invariants.** The `constraint[]` entries in the snapshot of each core resource StructureDefinition (kind resource,
   derivation specialization) in `profiles-resources.json` (inside `definitions.json.zip`). Each invariant is evaluated
   at every node its element path selects, with %resource = the instance and %rootResource = the file's root.
3. **Engine.** fhirpathpy 3.0.3 with its R4 model, pinned by wheel hash with its dependencies. It is a third-party
   evaluator, so its errors are reported as UNEVALUATED and never as pass or fail.
   **Disclosed correction:** the first run typed each node by its element path. That run produced 6,340 ext-1 FAILs and
   others. All of them were engine artifacts: given a node typed by path, the engine does not resolve choice elements
   such as Extension.value[x], so a valid `valueString` read as absent. The counted run types a node by its datatype
   when the element has exactly one complex datatype, and by its path otherwise. Both runs are kept:
   `census/run1-census1.tsv` holds the first and is not the count.
4. **Verdicts.** A check is one (instance, invariant) pair.
   - PASS: every node gives [true].
   - FAIL: some node gives [false] and none errs.
   - NONBOOLEAN: some node gives neither [true] nor [false] (for example, empty), and none gives [false] or errs.
   - UNEVALUATED: some node raised an engine error.
   - NOT-APPLICABLE: the path selects no node.
   - NO-DEFINITION: the instance's type has no core definition.
5. **Quantities (census 2).** Every JSON object typed Quantity, SimpleQuantity, Age, Count, Distance, Duration or
   MoneyQuantity by the R4 snapshots, found by walking each example by its type's definitions, including datatypes,
   extensions and nested resources. Verdicts:
   - NO-CODE, NO-SYSTEM, NOT-UCUM (a system other than http://unitsofmeasure.org).
   - For UCUM codes: VALID or INVALID against the house essence v2.3, and DIMENSION-MISMATCH where the datatype fixes a
     dimension (Duration and Age: time; Distance: length; Count: 1).
6. **Reconciliation.** Census 1 must cover every example file, and every verdict class must sum to its total, or the
   build stops.
