# SCOPE — The FHIR Steward

*Written 2026-12-24, on David's order. A steward treatment of HL7 FHIR, the medical data-exchange standard — the standard UCUM already lives inside. Pin the specification, census its own published examples, and gate the one claim that matters: that a record says what it claims to say.*

## 1. The artifact and the pin

**HL7 FHIR R4** (v4.0.1), the published specification, pinned as published — the full specification package as HL7 distributes it, SHA-256 recorded at fetch. Inside it, the census corpus is the specification's **own published example resources** (the worked examples HL7 ships with the standard, several thousand across all resource types) and its **published invariants** — the formal constraints the standard states for its own resources (the XPath/FHIRPath expressions printed in the spec).

FHIR is an HL7 standard, used here under HL7's terms for the specification; the steward publishes counts and verdicts about the pinned artifact, not the specification's text. Trademark belongs to HL7; nothing in the return presents the steward as HL7 or as endorsed by HL7.

## 2. The shape

- **Census 1 — the examples against the invariants.** Every published example resource is checked against every invariant the standard states for its resource type. The census prints: examples total, invariants total, checks passed, checks failed — every failure named by example ID and invariant key. The expected finding, stated in advance so it cannot be retrofitted: a mature standard's own examples should pass its own invariants; where they do not, that is the measurement, printed, not smoothed.
- **Census 2 — the UCUM gate.** Every `Quantity` appearing in the example corpus carries a UCUM code. Each code is gated against the house UCUM steward (essence v2.3 pin): valid code, valid unit, dimension as expected. The census prints quantities total, gated clean, and every failure named. This is where the two stewards join: FHIR is the largest deployed carrier of UCUM on earth, and its quantities have never been counted against the units standard they cite.
- **Declared before counting:** both censuses' rules are fixed here, before any example is read. An unreconciled figure is a stop, reported with figures as they stand.

## 3. The abstentions — printed on the face

- **No patient data.** The corpus is the standard's own published examples — synthetic, shipped by HL7 for exactly this purpose. No real record is ever an input.
- **No clinical claims.** The steward measures conformance of data to a data standard. It says nothing about whether any treatment, diagnosis, or value is medically right.
- **No endorsement claim.** A gated count is a measurement of the pinned specification and its examples — not a certification of any vendor's FHIR implementation. Implementations are separate artifacts, each pinnable on its own order.

## 4. The gate

House standard: regeneration byte-for-byte from the pin; build exit 0; cited theorems trio-only; sorry 0; COMPUTED and PROVED classes printed separately and never summed. Return: zip + SHA-256, both censuses' verdict figures, the failure lists by ID, the pin hash.

*Open sockets, named: (1) FHIR R5 as a second unit — a contrafactum pair against R4, same machinery, differences printed; begins only on David's word. (2) A named vendor implementation as a pinned artifact — a different act from measuring the standard, scoped separately if ever ordered. (3) The terminology bindings (SNOMED CT, LOINC) are licensed artifacts — held, exactly as the licensed texts are held elsewhere in this house, until a licence is in hand.*
