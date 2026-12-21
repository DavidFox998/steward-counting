/- Steward.UCUM Quickstart — zero dependencies, Lean v4.12.0.
   Add to lakefile.toml:
     [[require]]
     name = "steward"
     git = "https://github.com/DavidFox998/steward-counting"
     rev = "steward-v0.2.0"   -- after the tag is cut; until then pin a commit
   Then: lake update && lake env lean Quickstart.lean -/
import Steward

-- 1. Exact conversion, kernel-checked: 90 mg/dL = 900 g/m3.
#check Steward.UCUM.glucose_typed_convert
#eval Steward.UCUMCanonical.canonicalForm "mg/dL"        -- 1/100.kg.m^-3

-- 2. Grain separation: {beats}/min never erases to plain /min,
--    but converts within grain: 72 {beats}/min = 4320 {beats}/h.
#check Steward.FHIRUCUM.beats_not_plain_rate
#check Steward.FHIRUCUM.beats_convert_within_grain

-- 3. Dimensional cancellation (non-clinical unit arithmetic):
--    5 ug.kg-1.min-1 × pinned 70 kg = 21 mg/h, exact.
#check Steward.DosingMath.cancel_mass_example

-- 4. Honest fences: mEq/L never silently becomes mmol/L;
--    affine/log/arbitrary units parse and receipt, never convert.
#check Steward.Measure.meq_not_mmol
#eval (Steward.UCUM.parseUnitExpr "1{verses}").map Steward.UCUM.UnitExpr.grain

-- 5. Audit: no custom axioms (standard propext/Quot.sound only).
#print axioms Steward.UCUM.glucose_typed_convert
#print axioms Steward.FHIRUCUM.beats_not_plain_rate
