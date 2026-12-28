# Belt-5 repair — movement by kind (2026-12-28)

David ruling 2026-12-28 after belt-5 examination 68/72
(`BELT5-EXAMINATION-2026-12-27.md`, steward-counting
6c36ffe1, measured on 79a57998). Belt-5 **68 -> 72/72**,
movement printed by kind, never blended:

- **2 expectation corrections, no code, no behavior change.**
  - T1.1 `lm/m2/sr -> cd/m2`: explicit same-tag cancellation
    (lm solid-angle^1, sr solid-angle^-1, identical canonical
    `lm.m-2.sr-1` to T1.8) was already allowed; the fence
    expectation was the finding. Silent `lx -> cd/m2` is a
    different canonical, tagged, and stays fenced.
  - T4.10 `msph -> sr`: essence v2.3 verbatim
    `isMetric="no" class="misc"` for sph; parser right,
    prefixed-sph scalar ruling amended. Prefixed sph refuses,
    same family as prefixed `[car_Au]` (the only two tagged
    entries absent from metricCodes, both essence no/misc).
- **2 code repairs, T6 only.** Partial same-tag cancellation
  reduces algebraically: equivalent-family exponents sum per
  family (`reduceFamilies` in Measure.lean), so
  `Gy2/Gy -> Gy` (family `Gy^-1*Gy^2` -> `Gy`,
  absorbed-dose^1) and `Gy/Gy2 -> /Gy` (family `Gy*Gy^-2`
  -> `Gy^-1`, absorbed-dose^-1), value 1, tag exponent intact.
  Distinct families keep every factor sorted; a fully
  cancelled family renders empty while kind stays equivalent,
  so it still fences against linear.

Theorems: `belt5_expectation_corrections` and
`belt5_partial_cancellation` (GrainTag.lean), the latter also
pinning `Gy2/Gy -> Sv = none` (tag not dropped).

## Scores, passes beside fails, internal beside external

| territory | examination | after |
|---|---:|---:|
| T1 nested compounds | 11/12 | 12/12 |
| T2 arbitrary parsed | 12/12 | 12/12 |
| T3 inverse paths | 12/12 | 12/12 |
| T4 prefixed compounds | 9/10 | 10/10 |
| T5 cross-tag chains | 16/16 | 16/16 |
| T6 cancellation abuse | 8/10 | 10/10 |
| **Belt-5 total** | **68/72** | **72/72** |

Belt-3 frozen internal 232/236 beside external 214/236
(8a515cb5) unchanged; belt-4 70/70 and addendum 24/24
unchanged (their theorems build in the full build).

## Wrong-if, checked

Silent `lx -> cd/m2` opens: no, fenced (theorem-pinned).
`msph` parses: no. Prefixed `[car_Au]` parses: no.
`Gy/Gy^-1` tag lost or exponent wrong: no, absorbed-dose
^1 / ^-1 pinned, cross-tag `Gy2/Gy -> Sv` fenced.
Prior pass regresses: no, belt-5 script 72/72, full build
clean 45/45. Expectation correction accompanies behavior
change: no — T1.1/T4.10 behavior identical to examination
raw rows; only expectations and ruling text changed.

Audit 644 -> 646 (+2 belt-5 theorems, zero sorryAx,
no axioms). Re-measure script and raw output:
`your_files/belt5-repair-2026-12-28/` (measure.lean, raw.txt).
