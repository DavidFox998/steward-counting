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
#print axioms Steward.Corpus.publishable_doi
#print axioms Steward.Census.countWhere_partition
#print axioms Steward.Census.countWhere_append
#print axioms Steward.ReceiptCheck.valid_iff_complete_and_stated
#print axioms Steward.Corpus.Alignment.zipAlign_complete
#print axioms Steward.Corpus.Alignment.counts_source_length
#print axioms Steward.Corpus.TEI.fromApparatus_witnesses
#print axioms Steward.Corpus.TEI.fromApparatus_no_preferred_no_lem
#print axioms Steward.LordsPrayer.package_publishable
#print axioms Steward.LordsPrayer.hinge_splits
#print axioms Steward.LordsPrayer.petition_inventory_not_uniform
