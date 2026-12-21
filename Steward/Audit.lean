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

#print axioms Steward.Leningrad.codex_totals
#print axioms Steward.Leningrad.qere_totals
#print axioms Steward.Leningrad.two_witnesses
#print axioms Steward.Leningrad.masorah_grades
#print axioms Steward.Leningrad.not_publishable_until_mint
#print axioms Steward.PsalterCensus.five_book_partition
#print axioms Steward.PsalterCensus.text_census
#print axioms Steward.PsalterCensus.attribution_partition
#print axioms Steward.PsalterCensus.divine_name_total
#print axioms Steward.PsalterCensus.tune_census
#print axioms Steward.PsalterCensus.package_publishable

#print axioms Steward.KSeries.held_not_publishable
#print axioms Steward.Saints.receipt_valid
#print axioms Steward.Solomon.primary_census
#print axioms Steward.AddressGraph.wellFormed_edges_declared
#print axioms Steward.AddressGraph.reachable_trans
#print axioms Steward.Benchmark.automatic_fail_zero
#print axioms Steward.Sha256.verifyPin_sourcePin
#print axioms Steward.ReceiptJson.verifySource_of_pin
#print axioms Steward.Benchmark.task_count
#print axioms Steward.Benchmark.task_ids_unique
#print axioms Steward.Benchmark.max_score
#print axioms Steward.Benchmark.run_automatic_fail_zero

#print axioms Steward.Measure.convert_dim_mismatch
#print axioms Steward.Measure.convert_logarithmic_fenced
#print axioms Steward.Measure.glucose_convert
#print axioms Steward.Measure.temperature_affine
#print axioms Steward.Measure.fenced_units_do_not_convert
#print axioms Steward.FHIR.quantity_wrong_system
#print axioms Steward.FHIR.countValid_append
#print axioms Steward.FHIR.glucose_valid
#print axioms Steward.FHIR.bad_unit_invalid
#print axioms Steward.Arabic.normalize_raw_chars
#print axioms Steward.Arabic.normalize_length_le
#print axioms Steward.Arabic.hijri_roundtrip
#print axioms Steward.Arabic.gregorian_roundtrip
#print axioms Steward.UCUM.glucose_typed_convert
#print axioms Steward.UCUM.verses_not_commensurate_letters
#print axioms Steward.UCUM.canonical_roundtrip_mg_dL
#print axioms Steward.UCUM.receipt_fenced_failure_printed
#print axioms Steward.UCUM.DimVec.mul_dimensionless
#print axioms Steward.Benchmark.category_counts
#print axioms Steward.FHIRUCUM.toTyped_wrong_system
#print axioms Steward.FHIRUCUM.componentsTyped_length
#print axioms Steward.FHIRUCUM.receipt_issues_extend_validation
#print axioms Steward.FHIRUCUM.beats_not_plain_rate
#print axioms Steward.FHIRUCUM.beats_convert_within_grain
#print axioms Steward.FHIRUCUM.cells_not_plain_concentration
#print axioms Steward.FHIRUCUM.glucose_typed_bridge
#print axioms Steward.FHIRUCUM.affine_fenced_at_bridge
#print axioms Steward.Clinical.assess_no_ranges
#print axioms Steward.Clinical.synthetic_within
#print axioms Steward.Clinical.grain_mismatch_unknown
#print axioms Steward.Clinical.incomplete_range_unknown
#print axioms Steward.LocusAdapter.receipt_carries_uid
#print axioms Steward.LocusAdapter.incomplete_socket_adapts_nothing
#print axioms Steward.LocusAdapter.edge_kind_is_alignment
#print axioms Steward.LocusAdapter.example_adapts
#print axioms Steward.Measure.parse_lb_av
#print axioms Steward.DosingMath.cancel_mass_example
#print axioms Steward.DosingMath.concentration_rate_example
#print axioms Steward.DosingMath.beats_do_not_cancel_plain
#print axioms Steward.DosingMath.affine_does_not_combine
#print axioms Steward.DosingMath.parenthesised_outside_subset
#print axioms Steward.DosingMath.divide_returns_rate
#print axioms Steward.UCUMCanonical.canonical_newton
#print axioms Steward.UCUMCanonical.canonical_concentration_dedupe
#print axioms Steward.UCUMCanonical.canonical_beats_not_plain
#print axioms Steward.UCUMCanonical.canonical_fenced_self
#print axioms Steward.UCUMCanonical.canonical_roundtrip_suite
#print axioms Steward.UCUMCanonical.canonical_idempotent_suite
