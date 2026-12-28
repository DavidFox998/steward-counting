# Plain-path angle enforcement — belt-4 67/70 → 70/70

David ruling 2026-12-27, after belt-4 examination (67/70, failures
printed not repaired) and closure print. Isolated scope, angle/light
only.

## Declaration (locked before building)

- `lm -> cd` fenced in plain conversion, reason: solid-angle tag
  would be erased (lm is cd.sr, not cd alone).
- `cd -> lm` fenced, reason: solid-angle tag would be invented.
- `rad2 -> sr` stays fenced, reason corrected: rad2 is plane-angle
  squared, not solid angle; converting would invent a solid-angle
  tag and erase the plane-vs-solid distinction. (Earlier generic
  reason misattributed rad2 as solid-angle; refusal was correct,
  name on the door wrong.)
- No dose or singleton plain behavior touched; equivalent-family
  mechanism untouched. lm factor bytes unchanged.
- Expected: belt-4 67 → 70, belt-3 internal 232 unchanged,
  external 214 unchanged, lx intact.
- Wrong-if: lx flips, any belt-3/belt-4 pass regresses,
  dose/singleton plain behavior changes, rad2->sr becomes
  convertible, lm factor bytes change, or a new plain-path
  collapse is found and treated without ruling.

## Mechanism note (printed beside the fix, per ruling)

Plain conversion consults no grain tag generally. Dose and
singletons are protected by the equivalent-family mechanism, not
by tag enforcement — mechanism-dependent protection. A future
change to the equivalent-family mechanism reopens this question.
lm/cd was the isolated plain-path collapse: both linear dimJ,
no equivalent-family protection between them.

Enforcement point: `Measure.convertTo` (the code/plain path —
`convertValue` and FHIR `Quantity.convertTo` route through it),
fencing the canonical pair lm/cd in both directions. Raw
`Measure.convert` over arbitrary ParsedUnits is untouched:
`convert_trans` is stated over canonicals generally, and a
canonical-pair fence there falsifies it as stated (arbitrary
canonicals "lm"/"x"/"cd" chain around the fence). That limit is
printed, not hidden; closing the raw path needs its own ruling
on the transitivity statement.

## Result

- Belt-4 re-measured with the frozen examination script:
  **70/70 pass** (T1 23/23, T2 8/8, T3 20/20, T4 5/5, T5 10/10,
  T6 4/4). Diff vs examination run: exactly the lm->cd and
  cd->lm rows flipped FAIL → PASS; rad2->sr reason text now
  correctly attributed.
- Belt-3 internal 232/236, external 214/236 unchanged (no belt-3
  row is lm->cd or cd->lm; scorer collapses grain, pi-pattern).
- lx intact: lx->lm/m2 = 1, lm/m2->lx = 1, ph->lx = 10000,
  theorem-decided (`plain_path_lx_intact`).
- Dose/singleton plain behavior theorem-decided unchanged
  (`plain_path_dose_singletons_untouched`).
- Wrong-if: not wrong on any frozen condition.
- Audit 634 → 637 (+3 plain-path theorems, zero sorryAx).
