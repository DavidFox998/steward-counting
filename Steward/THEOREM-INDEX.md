# Theorem index — Steward package v0.1.0

21 theorems. Build: Lean v4.12.0, `lake build` clean.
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
