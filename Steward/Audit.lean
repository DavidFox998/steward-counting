/- Axiom audit. Run: lake env lean Audit.lean
   Expected: every theorem depends on no axioms, or only the
   standard Lean axioms (propext, Classical.choice, Quot.sound)
   where the proof route uses them. No sorryAx anywhere. -/
import Steward

#print axioms Steward.pairPin_not_injective
#print axioms Steward.litePin_separates
#print axioms StewardPsalter.psalter_length
#print axioms StewardPsalter.intervals_transpose
#print axioms StewardPsalter.contrafactum_36_68
#print axioms StewardPsalter.census_class_count
#print axioms StewardPsalter.census_completeness
