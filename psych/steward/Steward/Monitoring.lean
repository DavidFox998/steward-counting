/-! # Monitoring checklists: what the pinned guidelines say, as census objects

Each item gives the measure as the guideline words it, the cadence, the recommendation number, and any condition the
recommendation attaches. Whether a checklist applies to a person is the doctor's act. The checklists say what the
guideline says, never what anyone should take.

Sources (files and hashes in `MONITORING.md`):
- NICE CG178, *Psychosis and schizophrenia in adults: prevention and management* (published 12 February 2014, last
  updated 4 September 2026), recommendations 1.3.6.1 and 1.3.6.4.
- NICE CG185, *Bipolar disorder: assessment and management* (published 24 September 2014, last updated
  2 September 2025), recommendations 1.10.14–1.10.33.
- AIMS: Guy (1976), ECDEU Assessment Manual, form 117 (`Steward.Instruments.AIMS`). NICE names no particular movement
  scale; AIMS is on the shelf for when a protocol calls for it. -/
namespace Steward.Monitoring

/-- Cadence points: at start; n weeks; n months; every k months from month m; after a dose change; weekly until stable;
every appointment; regularly and systematically; not routinely (only on stated grounds). -/
inductive When where
  | atStart | week (n : Nat) | weeklyFor (n : Nat) | month (n : Nat) | everyMonths (k m : Nat)
  | weekAfterDoseChange | weeklyUntilStable | everyAppointment | regularly | notRoutinely
  deriving DecidableEq, Repr

structure Item where
  source : String
  measure : String
  cadence : List When
  condition : String := ""
  deriving Repr

def antipsychotic : List Item := [
  ⟨"CG178 1.3.6.1", "weight (plotted on a chart)", [.atStart], ""⟩,
  ⟨"CG178 1.3.6.1", "waist circumference", [.atStart], ""⟩,
  ⟨"CG178 1.3.6.1", "pulse and blood pressure", [.atStart], ""⟩,
  ⟨"CG178 1.3.6.1", "fasting blood glucose or glycosylated haemoglobin (HbA1c)", [.atStart], ""⟩,
  ⟨"CG178 1.3.6.1", "blood lipid profile and prolactin levels", [.atStart], ""⟩,
  ⟨"CG178 1.3.6.1", "assessment of any movement disorders", [.atStart], ""⟩,
  ⟨"CG178 1.3.6.1", "assessment of nutritional status, diet and level of physical activity", [.atStart], ""⟩,
  ⟨"CG178 1.3.6.4", "response to treatment, including changes in symptoms and behaviour", [.regularly], ""⟩,
  ⟨"CG178 1.3.6.4", "side effects of treatment, and impact on functioning", [.regularly], ""⟩,
  ⟨"CG178 1.3.6.4", "the emergence of movement disorders", [.regularly], ""⟩,
  ⟨"CG178 1.3.6.4", "weight (plotted on a chart)", [.weeklyFor 6, .week 12, .month 12, .everyMonths 12 12], ""⟩,
  ⟨"CG178 1.3.6.4", "waist circumference (plotted on a chart)", [.everyMonths 12 0], ""⟩,
  ⟨"CG178 1.3.6.4", "pulse and blood pressure", [.week 12, .month 12, .everyMonths 12 12], ""⟩,
  ⟨"CG178 1.3.6.4", "fasting blood glucose or HbA1c, and blood lipid levels", [.week 12, .month 12, .everyMonths 12 12], ""⟩,
  ⟨"CG178 1.3.6.4", "adherence", [.regularly], ""⟩,
  ⟨"CG178 1.3.6.4", "overall physical health", [.regularly], ""⟩]

def lithium : List Item := [
  ⟨"CG185 1.10.14", "weight or BMI", [.atStart], ""⟩,
  ⟨"CG185 1.10.14", "urea and electrolytes including calcium", [.atStart], ""⟩,
  ⟨"CG185 1.10.14", "estimated glomerular filtration rate (eGFR)", [.atStart], ""⟩,
  ⟨"CG185 1.10.14", "thyroid function", [.atStart], ""⟩,
  ⟨"CG185 1.10.14", "full blood count", [.atStart], ""⟩,
  ⟨"CG185 1.10.14", "ECG", [.atStart], "for people with cardiovascular disease or risk factors for it"⟩,
  ⟨"CG185 1.10.15", "plasma lithium level", [.week 1, .weekAfterDoseChange, .weeklyUntilStable], ""⟩,
  ⟨"CG185 1.10.19", "plasma lithium level", [.everyMonths 3 0], "for the first year"⟩,
  ⟨"CG185 1.10.20", "plasma lithium level", [.everyMonths 6 12],
    "after the first year; every 3 months instead for the six groups the recommendation lists"⟩,
  ⟨"CG185 1.10.21", "weight or BMI", [.everyMonths 6 0], "more often on the stated evidence"⟩,
  ⟨"CG185 1.10.21", "urea and electrolytes including calcium", [.everyMonths 6 0], "more often on the stated evidence"⟩,
  ⟨"CG185 1.10.21", "estimated glomerular filtration rate (eGFR)", [.everyMonths 6 0], "more often on the stated evidence"⟩,
  ⟨"CG185 1.10.21", "thyroid function", [.everyMonths 6 0], "more often on the stated evidence"⟩,
  ⟨"CG185 1.10.24", "symptoms of neurotoxicity (paraesthesia, ataxia, tremor, cognitive impairment)", [.everyAppointment], ""⟩,
  ⟨"CG185 1.10.26", "early signs of mania and depression", [.regularly], "during dose reduction and for 3 months after lithium is stopped"⟩]

def valproate : List Item := [
  ⟨"CG185 1.10.29", "weight or BMI", [.atStart], ""⟩,
  ⟨"CG185 1.10.29", "full blood count", [.atStart], ""⟩,
  ⟨"CG185 1.10.29", "liver function tests", [.atStart], ""⟩,
  ⟨"CG185 1.10.32", "plasma valproate level", [.notRoutinely], "only on evidence of ineffectiveness, poor adherence or toxicity"⟩,
  ⟨"CG185 1.10.33", "weight or BMI", [.month 6, .everyMonths 12 6], ""⟩,
  ⟨"CG185 1.10.33", "liver function tests", [.month 6, .everyMonths 12 6], ""⟩,
  ⟨"CG185 1.10.33", "full blood count", [.month 6, .everyMonths 12 6], ""⟩,
  ⟨"CG185 1.10.34", "sedation, tremor and gait disturbance", [.regularly], "in older people"⟩]

theorem counts : antipsychotic.length = 16 ∧ lithium.length = 15 ∧ valproate.length = 8 := by decide
theorem every_item_has_a_cadence :
    (antipsychotic ++ lithium ++ valproate).all (fun i => !i.cadence.isEmpty) = true := by decide

end Steward.Monitoring
