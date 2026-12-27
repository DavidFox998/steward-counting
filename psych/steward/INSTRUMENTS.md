# Part E (1) — the instrument shelf

Each instrument has its own pin and its own Lean definitions (`Steward/Instruments.lean`). Its scoring rule is a
definition; its total range is a theorem over **every** possible response sheet. Item wording is not reproduced.

| Instrument | Scoring source (pinned file, SHA-256 in `sources/PINS.sha256`) | PROVED |
|---|---|---|
| PHQ-9 | *PHQ and GAD-7 Instructions*, Pfizer (`phq-instructions.pdf`): nine items 0–3, total 0–27, cutpoints 5/10/15/20; the difficulty item is not scored | total ≤ 27 for every sheet; 0 and 27 attained; the cutpoints; bands monotone in the score |
| GAD-7 | the same manual: seven items 0–3, total 0–21, cutpoints 5/10/15 | total ≤ 21; 0 and 21 attained; the cutpoints |
| PCL-5 | VA National Center for PTSD, PCL-5 page (`va-ptsd-checklist.html`) and standard form (`PCL5_Standard_form.pdf`); public domain: 20 items 0–4, total 0–80, clusters B 1–5, C 6–7, D 8–14, E 15–20 | total ≤ 80; each cluster's maximum; the four clusters sum to the total |
| AUDIT | Babor et al., WHO/MSD/MSB/01.6a, 2nd ed. 2001 (`who-audit-2001-WHO_MSD_MSB_01.6a.pdf`, WHO Regional Office for Africa copy): questions 1–8 score 0–4, questions 9–10 score 0/2/4, zones 0–7, 8–15, 16–19, 20–40 | total ≤ 40; 0 and 40 attained; the zone bounds |
| C-SSRS | Columbia, *Frequent Screener with triage points* and *Screener Self-Report – Recent* (2026 PDFs) | triage key and routing, as structure (`PROTOCOL.md`, `Steward/Crisis.lean`) |
| AIMS | Guy 1976, ECDEU manual, form 117 (`ecdeuassessmentm1933guyw_djvu.txt`) | 12 items in 7 + 3 + 2 groups; the form states no total, so none is defined |
| **DMRS-SR-30** | Di Giuseppe et al. (2020), *Front. Psychiatry* 11:870 (`PMC7479239.xml`, CC BY) | **STOPPED** (see `STOP-NOTES.md`) |

**Left out by design, because the platform never diagnoses or recommends treatment:**
- the PCL-5 page's provisional-diagnosis rule and its 31–33 cut-off;
- the AUDIT manual's interventions per zone (only the zone numbers and ranges are kept);
- any label the PHQ manual does not give: scores below 5 are "below mild".

**A source not used:** VA's `PCL_Scoring_Information.pdf` scores the old 17-item PCL for DSM-IV (1–5), not the PCL-5.
It was fetched, recognised as the wrong instrument, and discarded.

**Rights.** PHQ-9 and GAD-7 are free to use (Pfizer). PCL-5 is public domain. AUDIT is WHO's and may be reproduced for
non-commercial use. C-SSRS is Columbia's (Research Foundation for Mental Hygiene); free use is subject to Columbia's
terms, and no wording is reproduced. Every file in `sources/` is a copy for the gate only, held from publication.
