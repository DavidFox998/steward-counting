# Theorem index — Steward package (Phase 3, unminted)

Psalter/Core index plus Phase 3 corpus foundation. Build: Lean v4.12.0, `lake build` clean.
Audit: `lake env lean Audit.lean` — no axioms except
`intervals_transpose` (propext, Quot.sound). No sorryAx.

## Steward.Core (namespace `Steward`)
- `pairPin_length`, `litePin_length`, `pairPin_nil` — pin shape.
- `pairPin_not_injective` — pins nominate; identity is sequence equality.
- `litePin_separates` — lite pin sees order where pair pin does not.

## Steward.Psalter.Tunes (namespace `StewardPsalter`)
- `psalter_length` — 150 tunes declared.
- `intervals_transpose` — interval pin invariant under transposition.
- `contrafactum_36_68` (+`_rhythm`), `contrafactum_60_108` (+`_rhythm`).
- `psalm23_distinct_36`, `psalm23_distinct_60`.

## Steward.Psalter.Contrafactum (namespace `StewardPsalter`)
- `census_class_count` — 20 classes.
- `census_member_count` — 44 members. `census_unique_count` — 106 unique.
- `census_classes_interval_identical` — every class shares one interval sequence.
- `census_rhythm_status`, `census_offsets` — per-class rhythm/offset ledger.
- `census_completeness` — 126 distinct interval sequences over all 150.
- `census_members_distinct` — no psalm counted twice.

## Steward.Corpus / Census / Receipt
- `publishable_doi`, `publishable_sources_pinned`, `sameHub_refl/symm/trans`.
- `countWhere_partition`, `countWhere_append`, `totalReadings_eq_sum`.
- `valid_iff_complete_and_stated`, `measured_not_relabelled_proved`.

## Steward.Corpus.Alignment
- `complete_source_length`, `complete_target_length`.
- `sourceTokens_append`, `targetTokens_append`, `complete_append`.
- `zipAlign_complete` — positional baseline accounts for every token.
- `counts_source_length`, `counts_target_length`.

## Steward.Corpus.TEI
- `fromApparatus_rdgs_length`, `fromApparatus_witnesses`.
- `fromApparatus_no_preferred_no_lem` — no preferred witness, no lemma.
- `rdgToReadings_length`, `rdgToReadings_witnesses`, `toApparatus_unit`.

## Steward.LordsPrayer
- `witness_census`, `petition_inventory_not_uniform` (Greek Luke 5/7).
- `marker_counts`, `thou_us_ratio`, overlaps Greek–NASB/KJV and NASB–KJV.
- `hinge_splits` — Greek/NASB (4,1,7), KJV (4,0,8) FAIL printed.
- `greek_matthew_token_count`, `package_publishable`,
  `greek_nasb_marker_alignment_complete`, `first_entry_tei_no_lem`,
  `census_receipt_valid`.

## Steward.Leningrad (not minted — gate encoded)
- `book_count`, `codex_totals` — 39 books; 1,197,042 / 305,507 / 23,213.
- `qere_totals`, `qere_empty_books` — read layer separate; Jonah/Mal empty.
- `unit_totals`, `torah_verses` — codex units as sums; Torah 304,850.
- `two_witnesses`, `located_difference_consistent` — MAM +49; 111/net/gross.
- `masorah_grades` — 15 claims, 2 agree, 13 differ.
- `faith_only_empty_column`, `pin_columns_partition_scopes`.
- `not_publishable_until_mint`, `census_receipt_incomplete_until_mint`.

## Steward.Psalter.Census
- `five_book_partition`, `text_census`, `doxology_ends_are_book_ends`.
- `collection_counts`, `attribution_partition` (sums to 150).
- `divine_name_total` (1,269), `yhwh_absent_count`, `elohistic_inversion`.
- `tune_census`, `tune_census_completeness` (126 distinct, kernel-tied).
- `package_publishable`, `census_receipt_valid`.

## Operation No Quarter next
- `Steward.KSeries` — 14 kernels, 9 minted, 5 held
  (K7/K8/K12/K13/K14), held not publishable, no DOI.
- `Steward.Saints` — 14 folders/112 files, DOI 25458984,
  headline failures, receipt valid.
- `Steward.Solomon` — primary 1,688/18,018, secondary separate,
  gate ledger, receipt valid, DOI 25460530.
- `Steward.AddressGraph` — declared edges, well-formedness,
  reachability transitivity, nomination ≠ identity.
- `Steward.Benchmark` — StewardBench 57 tasks, max score 228,
  automatic-fail zero (task and run level), ids unique.
- `Steward.Sha256` — pure-Lean FIPS 180-4; NIST vectors pass by
  evaluation (Measured, not stated as theorems);
  `verifyPin_sourcePin` proved (propext).
- `Steward.ReceiptJson` — strict schema-v1 JSON receipts;
  `verifySource_of_pin` proved (propext).
- `steward-receipt` CLI — validate/validate-json/verify-source/
  sha256/schema/relabel/benchmark/validate-measure/validate-batch
  (JSONL streaming, exit 0/1/2, claimLabel=Measured summary).
- `Steward.SpecialSocket` — declared special-function sockets;
  `synthetic_socket_complete`, `special_compound_not_socketed`,
  `apply_label_measured`.
- `Steward.Adapter.GeoJSON` — `legacy_crs_pin_not_transform`,
  `valid_mllw_gauge_verified`, `survey_foot_distinct`,
  `z_with_datum_still_refused_not_dropped` (2026-12-22).
- `Steward.Adapter.CF` — `calendar_360day_fenced_from_gregorian`,
  `bare_1e3_not_psu`, `cf_mappings_parse_ucum`,
  `cf_table_rows_reachable`, `cf_epoch_calendar_aware`,
  `iso_timestamp_strict` (2026-12-22).
- `Steward.Geo` — `survey_foot_distinct`,
  `survey_intl_ratio_exact`, `epsg_order_is_not_geojson_order`,
  `dms_decimal_roundtrip_example`,
  `cross_datum_difference_refused`,
  `mllw_navd88_without_socket_refused`,
  `shift_with_declared_socket_exact`,
  `geoid_socket_exact_example`,
  `crs_transform_without_socket_refused`,
  `realization_mismatch_refused`, `geo_receipt_measured`.
- `Steward.Batch` — `exit_code_schema_outranks_semantic`,
  `batch_measure_pass`, `batch_beats_grain_refused`,
  `batch_relabel_semantic_fail`, `batch_geojson_pass`,
  `batch_cf_pass`, `batch_geo_shift_pass`,
  `batch_geo_shift_no_declarer_refused`, plus the 2026-12-22
  honesty receipts (`batch_beats_erasure_refused`,
  `batch_schema_outranks_label_same_line`,
  `batch_time_wrong_delta_refused`, `batch_cf_pa_pass`,
  `exit_code_empty_batch`; ledger
  `docs/BATCH-ADAPTER-HONESTY-2026-12-22.md`).
- `Steward.Pipeline` — `claim_join_measured`, `claim_join_comm`,
  `compose_preserves_locks`, `windowFold_requires_uniform_lock`,
  `pipeline_claim_monotone`, `westport_tide_pipeline_check`,
  `beats_lock_grain_is_beats`,
  `windowFoldTimestamped_requires_uniform_lock`,
  `window_fold_timestamped_sum`,
  `window_fold_timestamped_refusals`,
  `timescale_shift_socket_verified`; steward-pipeline-v1/v2
  hash chains verified in Batch (Measured by evaluation).
  Audit set 352 theorems
  (2026-12-22), no sorryAx.
- `Steward.UCUM` / `Steward.UCUMCanonical` —
  `valid_annotation_text_is_not_grammar`,
  `canonical_pure_annotation_join_idempotent` (2026-12-21
  annotation-join counterexample regression; pure-path
  recount 228,186/228,186, Measured).

## Steward.Measure / FHIR / Arabic (foundation)
- Measure: `convert_dim_mismatch`, `convert_logarithmic_fenced`,
  `convert_same`, `glucose_convert` (95 mg/dL = 0.95 g/L exact),
  `temperature_affine`, `annotation_preserved`,
  `fenced_units_do_not_convert`, `mismatch_is_none`.
- FHIR: `quantity_wrong_system`, `countValid_append`,
  `glucose_valid`, `glucose_converts`, `bad_unit_invalid`,
  `empty_obs_issues`, `provider_socket_bites`, `bundle_count`.
- UCUM: `glucose_typed_convert` (90 mg/dL = 900 g/m3 typed),
  `verses_not_commensurate_letters`, `canonical_roundtrip_mg_dL`,
  `annotation_promoted_to_grain`, `receipt_fenced_failure_printed`,
  parser validation (`unbalanced_is_none`, `empty_factor_is_none`).
- Arabic: `normalize_raw_chars`, `normalize_length_le`,
  `abjad_muhammad`, `numeral_arabic_indic`, `dediacritize_example`,
  `tokenize_example`, `hijri_epoch`, `hijri_roundtrip`,
  `gregorian_roundtrip`.
- FHIRUCUM bridge: `beats_not_plain_rate`,
  `beats_convert_within_grain` (72 {beats}/min = 4320 {beats}/h),
  `cells_not_plain_concentration`, `glucose_typed_bridge`,
  `affine_fenced_at_bridge`, `logarithmic_fenced_at_bridge`,
  `componentsTyped_length`, `receipt_issues_extend_validation`.
- Clinical sockets: `assess_no_ranges`, `synthetic_within/below/
  above` (synthetic fixture, not clinical guidance),
  `grain_mismatch_unknown`, `incomplete_range_unknown`.
- LocusAdapter: `example_adapts`, `unmapped_tradition_is_none`,
  `receipt_carries_uid`, `edge_kind_is_alignment`.
- DosingMath (non-clinical cancellation): `cancel_mass_example`
  (5 ug.kg-1.min-1 × 70 kg = 21 mg/h), `concentration_rate_example`,
  `beats_do_not_cancel_plain`, `affine_does_not_combine`,
  `parenthesised_rate_cancels`, `divide_returns_rate`.
- UCUM subset expansion (2026-12-21): `enzyme_unit_convert`
  (U = umol/min), `meq_within_family` + `meq_not_mmol`,
  `osmol_family_fence`, `femtoliter_convert`,
  `parenthesised_denominator`, `malformed_parentheses_none`,
  `iu_compound_fenced`, `bsa_decimal_not_a_unit` (Measure) with
  `bsa_repair_declared` (FHIRUCUM bridge).
- UCUM compound-gap fixes (2026-12-21): `fenced_denominator_parses`
  (`L/[IU]`, `m/eq` family `eq^-1`), `equivalent_power_fence`
  (`rad2` ↛ `rad-1`), `multi_fenced_compound`,
  `grammar_atoms_compound` (bracket-literal spellings, `10*`/`10^`
  factors), `special_compound_refused` (affine/log stand alone).
- UCUM prefix/special accuracy pass (2026-12-21): 
  `metric_prefix_fence` (declared metric set only; `kmin`
  refused, `k[IU]` admitted — `[IU]` is metric),
  `ucum_rules_audit` (leading solidus, annotation-alone
  unity, annotation placement, `+` exponent/no caret,
  ASCII-only, decimal/`*` coefficient fences, binary
  prefixes information-only, `kb` refused), `special_prefix_scaling` (`mCel`/`kCel`
  scale value not origin, `dB`/`dB[SPL]` fenced, `d[pH]`
  refused), `coefficient_special_scaling` (`2Cel`, `2.Cel`,
  `Cel/2`, `20.dB`; zero coefficient refused),
  `degR_ratio_not_affine` (`J/[degR]` compounds, no prefix),
  `special_units_fenced` (`[p'diop]`, `%[slope]`, `bit_s`,
  amplitude spectral density stand alone).
- UCUMCanonical: `canonical_newton`, `canonical_concentration_dedupe`
  (mg/dL = cg/L), `canonical_beats_not_plain`, `canonical_fenced_self`,
  `canonical_equivalent_fenced`, `canonical_mmHg`,
  `canonical_roundtrip_suite` + `canonical_idempotent_suite`
  (38 codes, kernel-decided).
- UCUMSmoke (examples/): 50 clinical codes + 7 expanded,
  `smoke_count`, `smoke_expanded`, `smoke_expansion_fences`,
  per-category `smoke_*`, `smoke_failures_printed` (6 malformed/
  outside spellings still `none`).
- Benchmark expansion: `category_counts` (measurement 5, fhir 4,
  arabic 3 beside the original 24).

## Steward.Time (roadmap Step 1, post-v0.2.0, unminted)
- Grains: `duration_grain_names`, `duration_grain_mismatch_refused`
  (civil + elapsed refuses, both orders, all values),
  `addParsed_same_grain`.
- ISO 8601 subset: `parse_grain_separation` (`P1D` civil vs
  `PT86400S` elapsed; `P1M` civil month vs `PT1M` = 60 s),
  `parse_examples`, `parse_failures_printed` (10 outside-subset
  spellings `none`), `duration_render_roundtrip` (mixed-sign and
  non-decimal seconds refuse to render).
- Timescales: `epoch_anchors` (MJD 0, TAI 36204, UTC 41317,
  GPS 44244 via Arabic JDN), `mjd_gregorian_roundtrip`,
  `mjd_days_roundtrip`, `tai_gps_offset_19` (exact, all
  instants), `tai_gps_roundtrip`, `gps_epoch_tai_reading`.
- Leap socket: `utc_without_socket_refused` (all readings),
  `synthetic_socket_complete`, `utc_with_pinned_socket`
  (conversion, leap-second round-trip, out-of-coverage and
  non-leap 86400 refusals), `utc_incomplete_socket_refused`
  (bad pin / unnamed declarer / two-second step). Fixture is
  synthetic, not IERS.
- Civil arithmetic: `civil_month_end_clamp_refuse`,
  `civil_to_elapsed_anchor` (`P1D` = 86400 s TAI-anchored,
  86401 s across the synthetic UTC leap), `civil_to_elapsed_refusals`
  (UTC without socket, MJD anchor, month-end refuse).
- Receipts: `receipt_measured` (Measured, fences printed).
- TimeSmoke (examples/): 18 spellings by grain with render
  round-trip, `smoke_grain_trap`, `smoke_timescales`,
  `smoke_failures_printed` (13 spellings).

## UCUM measurement block (2026-12-21, post-v0.2.0, unminted)

- Essence pin: `essencePin`, `essence_pin_complete` — official
  ucum-essence.xml v2.3 (2026-12-08) SHA-256 recorded, table
  not bundled. Denominator 344 atoms (24 prefixes, 7 base,
  313 units); measured atom coverage 320/320 parse/typed/canonical/idempotent after tranches 2–3 (36/320 before, 86/320 tranche 1), 259/320
  convert-to-self (61 fenced by design), 24/24 prefixes, 7/7 base. See
  `docs/UCUM-MEASUREMENT-2026-12-21.md`.
- DimVec group laws: `mul_comm`, `mul_assoc`, `mul_inv_cancel`,
  `pow_add`, `pow_mul`, `div_eq_mul_pow`.
- Commensurate composition: `refl`/`symm`/`trans`,
  `convert_trans_value`, `glucose_roundtrip`.
- Mol fence: `mol_scale_is_amount`, `mol_fenced_at_bridge`.
- Grain maps unified: `grain_maps_unified`.
- Pure canonical: `canonical_pure_no_clinical_repairs`;
  renderer `render_dimvec_examples`.
- Compound measurement (2026-12-21): `examples/UCUMCompound.lean`
  generated universe 272,382 expressions; after the compound-gap
  fixes parse 240,015 (88.11% of generated, nonsense combinations
  included by declaration; 196,898 = 72.28% before), then after
  the prefix/special accuracy pass parse 229,199 (84.14% harness
  basis points) — the drop is false admissions refused
  (non-metric prefixes), not lost coverage;
  canonical/roundtrip/idempotent 229,199/229,199 parsed, convert
  exact-1 137,405/137,405 converted, pair failures affine/
  logarithmic/special only (residual other=0). Measured, not
  proved; study `paper/UCUM-COMPOUND-STUDY-2026-12-21.md`,
  paper `papers/UCUM-COMPOUND-PAPER-2026-12-21.md` (+ PDF).
