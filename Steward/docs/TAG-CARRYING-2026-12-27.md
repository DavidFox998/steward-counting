# Tag-carrying conversion — 2026-12-27

David lock, after belt-4 raw-path examination falsified
pair-fencing (hand-built arbitrary `ParsedUnit` "x" gave
lm -> x -> cd) and compound/prefix closure named the
ambiguous forms. Neither-bin rulings locked before building:
prefixed RAD/REM/sph prefix-scalar tag unchanged; prefixed
[car_Au] fenced unruled; bare targets fenced (erase/invent);
same-tag cancellation allowed, untagged ratio; cross-tag
compounds carry both tags, identical set only; lx -> cd/m2
fenced, solid-angle tag would be erased.

## Built

- `Measure.UnitGrain` + `grainTagsOfCanonical`: tag set
  derived from canonical form. Fourteen tagged entries
  (Gy/RAD absorbed-dose, Sv/REM dose-equivalent, sr/lm/sph
  solid-angle, Bq/Ci activity, osm/osmol osmotic-amount,
  [car_Au] gold-fineness, bit/By information) plus derived
  lx/ph solid-angle. Prefixes scalar, tag unchanged, except
  prefixed [car_Au] derives a distinct unruled tag.
  Compounds algebraic with exponent; same-tag cancellation
  drops zero; cross-tag keeps every tag.
- Raw `Measure.convert` consults the derived tag set:
  conversion requires an identical set. Plain `convertTo`
  pair fence removed as redundant; raw and plain agree.
  Equivalent-family mechanism untouched, sanctioned
  crossings Ci<->Bq, By<->bit, osmol<->osm.
- `parseUnit`: same-tag-cancelled compound (Gy/Gy) is a
  linear untagged ratio, no family. Cross-tag compounds
  keep the equivalent fence.
- `convert_success_cases` widened: success carries grain
  tag equality beside the equivalent-family condition.
  `convert_trans` statement unchanged and still proved:
  tag equality composes, so no untagged intermediate
  launders a tag. ~308 untagged entries derive the empty
  set and are untouched.
- `GrainTag.grainFenceReason`: refusal reason by name --
  erased, invented, or mismatched, tags printed.

## Belt-4 addendum, denominator declared before measuring

24 rows, theorem-decided in `Steward.GrainTag`:
direct raw 2 (lm<->cd fenced raw), chain 4 (lm->x, x->lm
fenced, cd->x passes, lm->x->cd none), compound 4
(lx->cd/m2 fenced, lx->lm/m2 passes, osmol/kg->mol/kg
fenced, mosm/kg->osmol/kg passes), cancellation/cross-tag
5 (Gy/Gy->1, Gy/Gy->Sv/Sv pass, Gy/Sv->1, Gy.sr->Sv.sr
fenced, Gy/Gy tag set empty), sanctioned 3 (Ci, By, osmol
exact), prefix 3 (mGy->Gy passes, m[car_Au] fenced unruled,
msph solid-angle), bare 3 (Bq->Hz, bit->1, osm->mol
fenced). Extra printed derivations: mRAD absorbed,
mREM dose-equivalent, m[car_Au] unruled tag, untagged
m->cm passes, ph->lx intact, [car_Au]->[car_m] fenced.

Result: **24/24 pass**. Wrong-if: not wrong on any frozen
condition -- no false fence in compounds, Ci/By/osmol
crossings intact, lx intact, untagged conversion passes,
[car_Au] prefix not silently accepted, no ambiguous form
treated unruled.

## Scores beside each other

- Belt-3 internal **232/236**, external **214/236**,
  unchanged (plain convertValue essence rows byte-identical
  to the d4f8106c output, diff empty; scorer collapses grain,
  pi-pattern).
- Belt-4 **70/70** unchanged; addendum 24/24 above.
- Audit 637 -> 644 (+7 tag-carrying theorems, zero sorryAx).
- Full build clean 45/45. Algebra `Addable` gained the
  grain-tag equality component (lm + cd no longer adds).
