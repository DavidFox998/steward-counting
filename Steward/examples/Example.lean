/- Worked example: import Steward, read the census verdicts.
   Build with: lake env lean examples/Example.lean -/
import Steward

open StewardPsalter

-- 150 tunes declared; 20 contrafactum classes; 44 members; 106 unique.
#check psalter_length
#check census_class_count
#check census_completeness

-- A pin, computed:
#eval Steward.pairPin [1, 4]
#eval Steward.litePin [1, 4]

-- Phase 3 corpus foundation:
#check Steward.Census.countWhere_partition
#check Steward.Corpus.Alignment.zipAlign_complete
#check Steward.Corpus.TEI.fromApparatus_no_preferred_no_lem
#check Steward.LordsPrayer.package_publishable
#eval Steward.LordsPrayer.hingeSplit Steward.LordsPrayer.kjvMarkers

-- Leningrad census package (not minted; gate encoded):
#check Steward.Leningrad.codex_totals
#check Steward.Leningrad.not_publishable_until_mint
#eval Steward.Leningrad.sumBy Steward.Leningrad.BookRow.letters Steward.Leningrad.books
-- Psalter census package:
#check Steward.PsalterCensus.five_book_partition
#check Steward.PsalterCensus.tune_census_completeness
#eval Steward.PsalterCensus.textCensus

-- Operation No Quarter next:
#check Steward.KSeries.held_not_publishable
#check Steward.Saints.receipt_valid
#check Steward.Solomon.primary_census
#check Steward.AddressGraph.reachable_trans
#eval Steward.Benchmark.tasks.length

-- Strict JSON receipts + pure-Lean SHA-256 + StewardBench 36:
#check Steward.ReceiptJson.parseReceipt
#check Steward.ReceiptJson.verifySource_of_pin
#eval Steward.Sha256.vectorsPass
#eval Steward.Sha256.sourcePin "abc".toUTF8
#eval Steward.Benchmark.tasks.length
#eval Steward.Benchmark.maxScore

-- Measure / FHIR / Arabic foundation:
#check Steward.Measure.parseUnit
#check Steward.Measure.glucose_convert
#eval (Steward.Measure.parseUnit "mg/dL").map Steward.Measure.ParsedUnit.canonical
#check Steward.FHIR.glucose_valid
#eval Steward.FHIR.validateObservation Steward.FHIR.structuralOnly Steward.FHIR.badUnitObs
#check Steward.Arabic.hijri_roundtrip
#eval Steward.Arabic.hijriToGregorian ⟨1447, 1, 1⟩
#eval Steward.Arabic.normalize Steward.Arabic.searchOptions "بِسْمِ"
#check Steward.UCUM.parseUnitExpr
#check Steward.UCUM.glucose_typed_convert
#eval (Steward.UCUM.parseUnitExpr "1{verses}").map Steward.UCUM.UnitExpr.grain

-- FHIR x UCUM grain bridge + clinical/locus sockets:
#check Steward.FHIRUCUM.beats_not_plain_rate
#eval (Steward.FHIRUCUM.receiptOf Steward.FHIR.structuralOnly
  Steward.FHIRUCUM.heartRateObs).grain
#check Steward.Clinical.grain_mismatch_unknown
#check Steward.LocusAdapter.example_adapts
#check Steward.Benchmark.category_counts

-- Medical UCUM: dimensional cancellation + canonical form
-- (non-clinical unit arithmetic; see examples/UCUMSmoke.lean):
#check Steward.DosingMath.cancel_mass_example
#check Steward.DosingMath.parenthesised_rate_cancels
#check Steward.Measure.meq_not_mmol
#check Steward.FHIRUCUM.bsa_repair_declared
#check Steward.DosingMath.beats_do_not_cancel_plain
#eval Steward.UCUMCanonical.canonicalForm "mg/dL"
#eval Steward.UCUMCanonical.canonicalForm "1{beats}/min"
#check Steward.UCUMCanonical.canonical_roundtrip_suite

-- Geo / datum kernel (roadmap Step 2): which foot, which datum,
-- which axis order — declared or refused.
#check Steward.Geo.survey_foot_distinct
#check Steward.Geo.survey_intl_ratio_exact
#check Steward.Geo.mllw_navd88_without_socket_refused
#check Steward.Geo.shift_with_declared_socket_exact
#check Steward.Geo.dms_decimal_roundtrip_example
#check Steward.Batch.batch_geo_shift_pass
#eval Steward.Benchmark.tasks.length
#eval Steward.Benchmark.maxScore
