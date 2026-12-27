# GATE REPORT — Psychological Steward, Brick 1 — Talitha, 2026-12-27

**VERDICT: PASS, both trees.** Return received via Drive folder
`steward-psychological-brick1-2026-12-27` (created by the build seat;
no folder existed for this order). Zip 14,960,857 bytes, SHA-256
`b0f9f19f08fddd3a4c5041710b8a0404ed8b0e406cdecd0f7ab712940695d6dc` —
matches the builder's stated hash; the three Drive parts each match
the JOIN note's hashes; the zip's internal SHA256SUMS (102 files)
checks clean.

## Gate results (run fresh on Talitha's bench, both trees)

**freud/ (Part A — Anna Freud census)**
- Pins: 4 OCR/metadata files match; the scan PDF is pinned by hash
  (see Sources) and fetch-verifiable from the Internet Archive.
- Regeneration: all 23 derived files reproduced byte for byte
  (census, token map, Lean tree).
- Build: exit 0 (419s).
- Axiom audit: 271 listed, 271 printed — **271 axiom-free**, 0 trio,
  0 outside the trio, 0 ofReduceBool. Sorry files 0; native_decide 0.
- Token map: 46,252 entries (+ header), verified by line count and by
  byte-for-byte regeneration. **RIGHTS HOLD stands** (Baines
  translation): built and held, not published. Counts carry no hold.
- The printed book governed over the order where they differ
  (regression first in the printed list; "turning against the self";
  "Denial in Phantasy"; "Objective 'Pain'"; "altruistic surrender") —
  printed on the face of the return, as ruled.

**steward/ (Parts B–E)**
- Pins: all 20 source files match.
- Regeneration: all 7 generated files reproduced byte for byte.
- Build: exit 0 (60s).
- Axiom audit: 174 listed, 174 printed — **33 axiom-free, 141
  trio-only, 0 outside the trio, 0 ofReduceBool.** Sorry 0;
  native_decide 0.
- DMRS partitions proved; ODF ∈ [1,7] proved; monotonicity proved.
  Anna Freud embedding register: 8 of 15 identified in the DMRS 30,
  7 not identified, each with its reason printed (incl. the refusal
  to match "altruism" to "altruistic surrender" on the word alone,
  and "denial in phantasy" flagged as a name-only match).
- UCUM fence: agrees with the house gated checker on all 106 tested
  unit strings (84 valid / 22 invalid) — agreement on those strings,
  stated as such, not a universal proof. The dose constructor carries
  the fence as a theorem.
- Ledger: clinician-only order origination and append-only adherence
  proved as structure; crisis rule structural (988 first; no risk
  score without its routing record).
- Instruments: PHQ-9, GAD-7, PCL-5, AUDIT score ranges proved;
  C-SSRS triage key encoded; diagnostic cutoffs and treatment
  recommendations deliberately excluded by the builder.
- Five stop notes stand as filed (DMRS-SR-30 scoring key; DBT skill
  names; CBT forms; Vaillant placements; ADA/APA 2004) — now also
  carried in the Companion Guide per David's order.

**Totals: 445 theorems** (271 + 174), every one trio-or-less, zero
sorry, zero native_decide.

## Sources

Part A — the Freud census (witness and counted text):
- Anna Freud, *The Ego and the Mechanisms of Defence*, trans. Cecil
  Baines (Hogarth Press, 1937) — Internet Archive item
  `a-freud-1937-ego`, https://archive.org/details/a-freud-1937-ego
  - Scan PDF SHA-256 `167d74452b121c6e3e90c5647285bf046db361cc8becd0ecc29e4c5ccd59e61a` (hash pin; fetch-verifiable)
  - OCR text `A_Freud_1937_Ego_djvu.txt` SHA-256 `14cb4cac…f387` (the counted witness)
  - OCR XML `A_Freud_1937_Ego_djvu.xml` SHA-256 `1f1f3148…a5b8`
  - IA metadata + page-number map, pinned in `freud/sources/PINS.sha256`

Parts B–E (all 20 pinned in `steward/sources/PINS.sha256`, hashes
verified at the gate):
- Di Giuseppe & Perry (2021), DMRS hierarchy, *Front. Psychol.*
  12:718440, CC BY — DOI 10.3389/fpsyg.2021.718440; Europe PMC full
  text `PMC8555762.xml` SHA-256 `e9f0b5a4…f647` + publisher PDF.
- Di Giuseppe et al. (2020), DMRS-SR-30, *Front. Psychiatry* 11:870,
  CC BY — `PMC7479239.xml` (source of Stop Note 1).
- Feliu-Soler et al. (2018), ACT hexaflex, *J Pain Res* 11:2145–2159,
  CC BY-NC 3.0 — `PMC6174685.xml`.
- UCUM essence `ucum-essence.xml` SHA-256 `950c302a…0784` — the same
  pin as the UCUM/FHIR Stewards' gated tree.
- HL7 FHIR R4 (4.0.1) definitions `r4-definitions.json.zip` SHA-256
  `ecd74b1d…9f534` — the same pin as the FHIR Steward.
- House FHIR R6 Census-2 table `fhir-r6-census2.tsv` (the UCUM
  agreement test set).
- Epic on FHIR: R4 capability statement `fhir-epic-r4-metadata.json`,
  SMART configuration `fhir-epic-smart-configuration.json`,
  open.epic.com FHIR interface page — https://fhir.epic.com/
- NICE CG178 (psychosis & schizophrenia; updated 2025-09-02) and
  CG185 (bipolar; updated 2026-09-04), recommendations pages —
  https://www.nice.org.uk/guidance/cg178 · /cg185
- ECDEU Assessment Manual (Guy, 1976; AIMS), IA OCR text — public
  domain.
- PHQ-9 / GAD-7 instruction manual (Pfizer) `phq-instructions.pdf`.
- PCL-5 standard form (VA National Center for PTSD) + VA page —
  https://www.ptsd.va.gov/professional/assessment/adult-sr/ptsd-checklist.asp
- C-SSRS screener + triage (Columbia), 2026 PDFs.
- WHO AUDIT manual (2001, WHO/MSD/MSB/01.6a), WHO AFRO copy —
  https://www.afro.who.int/sites/default/files/2017-06/english_0.pdf
- Guilford Press DBT skills handouts 2e contents page (module
  structure only — source of Stop Note 2).

## Standing state after the gate

- Nothing published, pushed, minted, or sent — the return is banked
  in Drive and gated locally. Tag / release / mint proceed on David's
  word, then the held email (Governor via Kopriva; Sagara, Pickett,
  McLaughlin, Adams; Friedman; Che) fires with the record line filled
  and this guide enclosed. Pickett's address still to verify.
- The Freud token map remains under its rights hold in any release
  set: counts and structure publish; the map does not, until the
  rights position is defined.
