# Part E (2) — MyChart integration specification: SMART on FHIR patient access, Epic sandbox first

A specification, not code against live systems. No patient data, live or real, is used in this brick. Every step that
needs David's own developer account, signature or domain is marked **HIS TAP**, and everything up to those taps is
prepared here.

## What Epic's sandbox says today (fetched 2026-12-27; pinned in `sources/`)

`fhir-epic-r4-metadata.json`, the capability statement of `https://fhir.epic.com/interconnect-fhir-oauth/api/FHIR/R4`:
- FHIR 4.0.1; software Epic "November 2026" (released 2026-11-09).
- Every resource type the ledger needs is present: Patient, MedicationRequest, MedicationStatement, Observation,
  Appointment, Condition, QuestionnaireResponse, DocumentReference and Communication.

`fhir-epic-smart-configuration.json`:
- authorization endpoint `https://fhir.epic.com/interconnect-fhir-oauth/oauth2/authorize`;
- token endpoint `…/oauth2/token`;
- capabilities include `launch-standalone`, `client-public`, `context-standalone-patient`, `permission-patient`,
  `permission-offline`, `permission-v1`, `permission-v2` and `sso-openid-connect`;
- PKCE method `S256`.

**Difference from the order (printed):** the order names "App Orchard". Epic's documentation today names a different
path, and this spec follows Epic's current terms:
- developers register at **Epic on FHIR** (fhir.epic.com);
- patient-facing apps can have their client IDs distributed automatically, through Epic on FHIR or TEFCA Individual
  Access Services;
- apps connect to each health system through Epic's **User-access Brands Bundle**;
- listing is on **Showroom**, with a Connection Hub listing once there is a first live customer;
- **Vendor Services** is optional.

The order also says that Sea Mar and most Washington systems run Epic. This build did not verify that; the
User-access Brands Bundle, fetched at the production tap, is where to confirm each system.

## The flow: SMART App Launch, standalone patient launch, public client with PKCE

1. The person opens the steward app and chooses their health system (sandbox: Epic's test environment).
2. The app reads `.well-known/smart-configuration` and sends the person to the authorization endpoint with
   `response_type=code`, `client_id`, `redirect_uri`, `scope`, `state`, `aud` (the FHIR base) and
   `code_challenge` (S256).
3. The person signs in to MyChart and approves. **The authorization is the person's.**
4. The app exchanges the code at the token endpoint (with `code_verifier`) and gets an access token and the patient
   context. It gets a refresh token only if `offline_access` is registered and granted.
5. The app reads the read set below and assembles the ledger on the person's side. Keys and storage are theirs
   (Brick 2).

## Read set (what the ledger needs, and nothing more)

| Resource (R4) | Why |
|---|---|
| Patient | identity and context, to label the person's own ledger |
| MedicationRequest | clinician orders: these enter the ledger as the doctor's orders (`Steward.Ledger.Order`, origin clinician) |
| MedicationStatement | what the chart records as taken or not; reconciled against the person's own adherence events |
| Observation | instrument scores and labs the clinic records (e.g. lithium levels, HbA1c), for the monitoring checklists' custody |
| Appointment | the dates the record is prepared for |
| Condition | conditions as the patient sees them in MyChart; displayed, never inferred |

Scopes, SMART v2 form (Epic advertises v1 and v2): `openid fhirUser launch/patient offline_access
patient/Patient.r patient/MedicationRequest.rs patient/MedicationStatement.rs patient/Observation.rs
patient/Appointment.rs patient/Condition.rs`. With Epic, the APIs the app may call are chosen at registration
(HIS TAP 2); the requested scopes must match that selection.

**Doses:** every `dosageInstruction.doseAndRate.doseQuantity` read from the chart passes the UCUM fence before it
enters the ledger. A unit the fence rejects is kept as received and flagged; it is not repaired.

## The share-back (the patient's return path)

The platform writes nothing into the chart. Its return path is a **summary the person sends** through MyChart's own
messaging or document upload, from their own account. The summary format:
- a FHIR R4 `Bundle` of type `document`, with a `Composition` whose sections are:
  - the adherence ledger since the last appointment (events with dates, refusals shown like any other event);
  - instrument scores with their dates (the scores only, no interpretation beyond each instrument's published bands);
  - monitoring items due or done, against the pinned checklist the clinician enacted;
- the same content rendered as a PDF for the message attachment.

The person reviews the summary and sends it; nothing is sent for them. Write-back into the chart stays the clinic's side
of the wall.

## HIS TAPS (David's account, signature or domain)

1. **HIS TAP 1:** create the Epic on FHIR developer account at fhir.epic.com for Entangled Technologies.
2. **HIS TAP 2:** register the app. This means choosing:
   - the app name and the patient-facing audience;
   - standalone launch and public client;
   - the redirect URIs (on David's domain);
   - the APIs (the read set above);
   - whether to allow refresh tokens;
   - the privacy policy and terms-of-service URLs.

   It also means accepting Epic's terms.
3. **HIS TAP 3:** take the non-production client ID for the sandbox.
4. **HIS TAP 4:** host the redirect URI and the app on David's domain.
5. **HIS TAP 5:** mark the app Ready for Production, choose its distribution (automatic, through Epic on FHIR or TEFCA
   IAS), and accept the production terms.
6. **HIS TAP 6 (Brick 3):** list on Showroom, and on Connection Hub after the first live customer.

## Prepared up to the taps

- The read set, the scopes and the flow above.
- The ledger shapes and the UCUM fence (`Steward/Ledger.lean`, `Steward/Ucum.lean`).
- The share-back format.
- A sandbox test plan:
  - Use Epic's published test patient **Camila Lopez** (sandbox FHIR ID `erXuFYUfucBZaryVksYEcMg3`). Her MyChart test
    login is published on fhir.epic.com's *Sandbox Test Data* page; it is not copied here.
  - Read each resource in the read set and check each dose unit against the fence.
  - Assemble a synthetic ledger and render the share-back.
  - Repeat with synthetic records only: the FHIR Steward's pinned example sets.
