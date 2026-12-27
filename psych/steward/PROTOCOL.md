# Part C — the psychiatry end: protocol machinery (structures, never the medicine)

## Medication ledger (`Steward/Ledger.lean`, `Steward/FhirCodes.lean`)

- **FHIR shapes.** These come from FHIR R4 4.0.1, using the FHIR Steward's pinned `r4-definitions.json.zip`
  (SHA-256 ecd74b1d…f534).
  - Generated code systems: MedicationRequest status (8 codes) and intent (8 codes), and MedicationStatement status
    (8 codes). Each is proved complete with its count.
  - The required elements of both snapshots are recorded.
  - Epic's R4 endpoint is FHIR 4.0.1 (`INTEGRATION-SPEC.md`), so R4 is the shape the ledger meets.
- **The UCUM fence, as a theorem about the constructor.**
  - A `Dose` carries its unit's validity as a field, so a dose whose unit fails the fence cannot be formed.
  - `fence`: for any string that fails, no dose has that unit.
  - `mkDose_none_iff`: the checked entry point returns `none` exactly when the unit fails.
  - `examples`: "mg" and "mL" enter; the FHIR census's invalid "{delivered dose}" does not.
- **The fence is the gated checker, ported.** `Steward/Ucum.lean` ports the house's gated UCUM checker (`gen/ucum_house.py`,
  the FHIR Steward's `generator/ucum.py`) rule for rule, over the pinned UCUM essence 2.3 (950c302a…0784):
  - tables: 24 prefixes, 7 base units, 313 units, 92 of them metric;
  - **agreement, proved:** on all 83 distinct unit strings in the FHIR R6 census (the house's gated return), plus 23
    probes, the Lean fence gives the gated checker's verdict: 84 valid, 22 invalid, 106 kernel theorems
    (`data/ucum-agreement.tsv`). This is agreement on those strings, not a proof of equivalence on all strings.
- **Doctor-origin orders.** An `Order` (MedicationRequest) carries an `Origin` whose only constructor is a clinician.
  `order_is_clinicians`: every order in the ledger is a clinician's. The platform cannot originate an order.
- **Adherence: four dated events, append-only.** The events are prescribed, taken, refused and changed; a correction is
  a new event naming its target.
  - `append_prefix`, `run_prefix`: the old ledger is an unchanged prefix after any appends.
  - `no_rewrite`: every old position holds the same event afterwards.
  - `correction_keeps_target`: a correction leaves its target in place.
  - `refusal_recorded`: a refusal is recorded exactly like any other event.

## Monitoring checklists (`Steward/Monitoring.lean`; census objects)

Each item gives the measure in the guideline's words, its cadence, the recommendation number, and any condition the
recommendation attaches. `counts` and `every_item_has_a_cadence` are proved.

| Checklist | Source (pinned HTML, SHA-256 in `sources/PINS.sha256`) | Items |
|---|---|---|
| Antipsychotic physical health | NICE CG178 (published 12 Feb 2014, last updated 4 Sep 2026), recs 1.3.6.1 (baseline, 7 bullets as printed) and 1.3.6.4 (9) | 16 |
| Lithium | NICE CG185 (published 24 Sep 2014, last updated 2 Sep 2025), recs 1.10.14, .15, .19, .20, .21, .24, .26 | 15 |
| Valproate | NICE CG185, recs 1.10.29, .32, .33, .34 | 8 |
| AIMS | Guy (1976) ECDEU manual, form 117, p. 534 (`Steward.Instruments.AIMS`) | 12-item instrument |

- **Not used:** the ADA/APA 2004 consensus statement on antipsychotics and metabolic monitoring. diabetesjournals.org
  answered this seat with 403, so it could not be pinned.
- **AIMS:** NICE names no movement scale. AIMS sits on the shelf for when a protocol calls for it, and whether one does
  is the doctor's act.
- **Not encoded:** CG185's valproate safety measures (the MHRA box: pregnancy, people under 55) are prescribing rules,
  not monitoring items, and are named here only.

## The crisis rule, as structure (`Steward/Crisis.lean`)

- `crisis_first`, `crisis_once`: whatever the platform's own ordering of its functions, the surface list begins with
  the crisis resource (988), exactly once.
- **No risk score without routing:**
  - A C-SSRS triage and a non-zero PHQ-9 item 9 exist only inside a `RiskRecord`. A `RiskRecord` carries routing whose
    only constructor is "human professional", and it carries the crisis surface.
  - `screener_routed` and `phq9_item9_routed` prove both.
  - Routing every PHQ-9 item 9 answer above 0 is a **platform rule taken from the order**, not a rule of the PHQ manual.
- **The C-SSRS key:** taken from Columbia's *Frequent Screener with triage points* (2026 PDF, pinned), read from the
  form's colour key:
  - a YES to Q2 is low, to Q3 moderate, and to Q4, Q5 or Q6 high; the form omits Q1;
  - `key` proves the colours; `yes_gives_colour` proves that any YES gives a colour;
  - item wording is Columbia's and is not reproduced.
