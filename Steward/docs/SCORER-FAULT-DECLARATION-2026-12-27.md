# Scorer fault declaration — belt-3 closure, LOCKED

Date: 2026-12-27. Declaration only. Nothing built.
No conversion behavior changed. Denominator declared: **4 rows**.
These are the 4 remaining internal fails at belt-3 freeze
(internal 232/236 beside external frozen scorer 214/236).
Question declared: are these Steward faults, or scorer faults?
Evidence rule: pinned UCUM essence decides which side is supported.
Essence pin: v2.3, SHA-256
`950c302aa4c2f5cc9409da6f94130874093b934f67af8bcd2a05f1e8c76d0784`,
table not bundled. Scorer: ucum-lhc, frozen belt-3 run;
scorer file hashes in layer ledgers are prefixes only
(pairs.json `93720fd8…`, lhc.json `3241e366…`) — full hashes
MISSING, printed not filled in.

## The 4 rows

### 1. `[k]` — Boltzmann constant
- Essence: `1.380649e-23 × J/K`
- Steward internal: `1380649/10^29 = 1.380649e-23` — essence exactly.
- Scorer: `1.380658e-23`
- Exact disagreement: scorer − essence = `9e-29 J/K`,
  relative `+6.5187e-6` (about 6.5 parts per million high).
- Evidence: essence supports Steward digit for digit; scorer
  carries an older constant value.
- Fault classification: **scorer fault — stale constant table.**
  Not a Steward fault. No behavior change warranted; changing
  Steward to match scorer would move it away from essence.

### 2. `[G]` — gravitational constant
- Essence: `6.67430e-11 × m3.kg-1.s-2`
- Steward internal: `66743000/10^18 = 6.67430e-11` — essence exactly.
- Scorer: `6.67259e-11`
- Exact disagreement: scorer − essence = `-1.71e-14`,
  relative `-2.5621e-4` (about 256 parts per million low).
- Evidence: essence supports Steward digit for digit; scorer
  carries an older constant value.
- Fault classification: **scorer fault — stale constant table.**
  Not a Steward fault. No behavior change warranted.

### 3. `ph` — phot
- Essence: `1e4 × lx`
- Steward internal: `10000/1` — essence exactly.
- Scorer: `0.0001`
- Exact disagreement: scorer value is the reciprocal of essence;
  essence / scorer = `10^8`. Direction inverted, not rounded.
- Evidence: essence supports Steward; scorer returns `1/10000`
  where essence declares `10000`.
- Fault classification: **scorer fault — inverted factor.**
  Not a Steward fault. No behavior change warranted.

### 4. `[LPF]` — low-power field
- Essence: `100 × 1`
- Steward internal: `100/1` — essence exactly.
- Scorer: `1`
- Exact disagreement: essence / scorer = `100`; scorer drops
  the declared factor 100 entirely.
- Evidence: essence supports Steward; scorer returns bare 1.
- Fault classification: **scorer fault — dropped factor.**
  Not a Steward fault. No behavior change warranted.

## Declaration

Denominator 4. Steward matches pinned essence exactly on 4/4.
Scorer disagrees with essence on 4/4: stale constants 2
(`[k]`, `[G]`), inverted factor 1 (`ph`), dropped factor 1
(`[LPF]`). Genuine Steward bugs in this denominator: **0**.

Therefore the 4 remaining internal fails are declared
**scorer faults, not Steward faults wearing scorer clothes**.
Internal 232/236 and external 214/236 stand unblended:
external 22 fails = these 4 scorer faults + 18 rows the
pi/grain-collapsing scorer cannot see (7 pi + 11 grain),
each declared in advance in its layer ledger.

No conversion behavior is changed by this declaration.
Chasing these 4 external points would require Steward to
depart from pinned essence; that is refused by declaration.

LOCKED by David 2026-12-27 23:02 PST. Belt-3 is closed
and frozen at internal 232/236 beside external 214/236.
Belt-5 examination is a separate declaration, candidate
rows only, nothing measured until David locks denominator.
