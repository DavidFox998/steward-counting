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
