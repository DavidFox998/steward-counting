# UCUM essence-pin cadence

Declared 2026-12-22 on David's pick (essence-pin cadence was
scrutiny item 5, equipment A5, center Ring 0 item 8). Every UCUM
coverage number in this repository is measured against one pinned
official essence instance. `main` moves; the hash is the pin.
This document is the cadence that keeps the pin honest. It is a
measurement discipline, not a claim: a check that has not run
proves nothing, and a fetch failure is never a pass.

## The pin

- Source: official `ucum-essence.xml` (UCUM Organization),
  https://raw.githubusercontent.com/ucum-org/ucum/main/ucum-essence.xml
- Version 2.3, revision-date 2026-12-08
- Bytes: 84,949
- SHA-256:
  `950c302aa4c2f5cc9409da6f94130874093b934f67af8bcd2a05f1e8c76d0784`
- Recorded in code as `Steward.UCUM.essencePin`; denominator and
  coverage counts in `docs/UCUM-MEASUREMENT-2026-12-21.md`.
- License fence: the essence table is never bundled, stored, or
  transcribed in this repository, and no derivative table is
  published (UCUM License v1.2). The checker streams the official
  instance through SHA-256 and keeps only hash, byte count, and
  root version/revision-date metadata.

## Measured receipt — 2026-12-22

Re-fetched from the canonical source on 2026-12-22 (two fetches:
direct stream and `scripts/check_ucum_essence_pin.py`):

- Fetched bytes: 84,949 — equal to pin
- Fetched SHA-256:
  `950c302aa4c2f5cc9409da6f94130874093b934f67af8bcd2a05f1e8c76d0784`
  — equal to pin
- Fetched root: version 2.3, revision-date 2026-12-08 — equal
  to pin
- Status: **match**, checker exit 0. No drift; no re-pin, no
  recount, coverage claims unchanged.

## Cadence

- **Monthly scheduled check.** UCUM essence revisions are rare
  (the pinned revision is dated 2026-12-08 and UCUM versions move
  on a scale of years), so daily polling would spend attention
  for no measurement gain, while an unbounded gap would let a
  silent upstream change stale every coverage denominator.
  Monthly bounds the staleness window to one month at negligible
  cost. Silence on match; report only drift or fetch failure.
- **Mandatory check before any release, mint, or public
  framing** of UCUM numbers, regardless of when the monthly
  check last ran. No coverage number leaves the house against a
  pin that has not been re-verified that day.
- **Mandatory check after any UCUM version announcement** or
  essence revision notice, whenever it arrives.
- The checker is `scripts/check_ucum_essence_pin.py` (stdlib
  only, no stored table). Exit codes: 0 match, 1 drift,
  2 fetch/parse failure (pin status unknown, not a pass).
  Receipt is JSON, `claimLabel: Measured`, `tableStored: false`.
  Tests: `scripts/test_check_ucum_essence_pin.py` (synthetic
  bytes only; no essence content in fixtures).

## Drift response

On exit 1 (drift), in order, never silently:

1. **Freeze claims.** Every coverage number measured against
   the old pin is labelled stale from that moment; nothing
   public posts, no mint, no release against the old
   denominator.
2. **Re-measure.** Declare the new denominator grain, recount
   atoms and the compound universe against the new instance,
   print failures beside passes, diff the ledger.
3. **Talitha independent gate** on the recount before the hold
   lifts.
4. **Re-pin only on David's word**, exact package: new hash,
   bytes, version, revision-date recorded in
   `Steward.UCUM.essencePin`, this document, and the measurement
   doc in the same push.

On exit 2 (fetch failure): retry once; if it persists, report
the failure plainly with the last verified match date. Unknown
is printed as unknown.

## Stop condition

The monthly schedule runs while Steward UCUM coverage numbers
are maintained. David can stop or retime it by word; a re-pin
updates the checker constants and this document together, never
one without the other.
