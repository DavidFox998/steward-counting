import RCW994A.Ch.C9_94A

/-! Quotation checks in the desk-tool pattern: a span of a section (1-based, inclusive) returns exactly the words held there, or the citation is refused. Generated with the census tokens; do not edit by hand. -/

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

namespace RCW994A.Examples
open RCW994A

/-- The section constant carries its RCW number and caption. -/
theorem key_9_94A_010 : s_9_94A_010.key = "9.94A.010" ∧ s_9_94A_010.caption = "Purpose" := ⟨rfl, rfl⟩

/-- 9.94A.010 (Purpose), first words. -/
theorem q_9_94A_010_first : s_9_94A_010.quote .body 1 12 = some ["The", "purpose", "of", "this", "chapter", "is", "to", "make", "the", "criminal", "justice", "system"] := by decide

/-- 9.94A.010, the full body (122 words), quoted exactly. -/
theorem q_9_94A_010_full : s_9_94A_010.verify .body 1 122
    ["The", "purpose", "of", "this", "chapter", "is", "to", "make", "the", "criminal", "justice", "system", "accountable", "to", "the", "public", "by", "developing", "a", "system", "for", "the", "sentencing", "of", "felony", "offenders", "which", "structures,", "but", "does", "not", "eliminate,", "discretionary", "decisions", "affecting", "sentences,", "and", "to:", "(1)", "Ensure", "that", "the", "punishment", "for", "a", "criminal", "offense", "is", "proportionate", "to", "the", "seriousness", "of", "the", "offense", "and", "the", "offender's", "criminal", "history;", "(2)", "Promote", "respect", "for", "the", "law", "by", "providing", "punishment", "which", "is", "just;", "(3)", "Be", "commensurate", "with", "the", "punishment", "imposed", "on", "others", "committing", "similar", "offenses;", "(4)", "Protect", "the", "public;", "(5)", "Offer", "the", "offender", "an", "opportunity", "to", "improve", "himself", "or", "herself;", "(6)", "Make", "frugal", "use", "of", "the", "state's", "and", "local", "governments'", "resources;", "and", "(7)", "Reduce", "the", "risk", "of", "reoffending", "by", "offenders", "in", "the", "community."] = true := by decide

/-- Refusal: 9.94A.010 quoted whole with one word changed (word 49, "proportionate" given as "appropriate") does not check. -/
theorem misquote_9_94A_010 : s_9_94A_010.verify .body 1 122
    ["The", "purpose", "of", "this", "chapter", "is", "to", "make", "the", "criminal", "justice", "system", "accountable", "to", "the", "public", "by", "developing", "a", "system", "for", "the", "sentencing", "of", "felony", "offenders", "which", "structures,", "but", "does", "not", "eliminate,", "discretionary", "decisions", "affecting", "sentences,", "and", "to:", "(1)", "Ensure", "that", "the", "punishment", "for", "a", "criminal", "offense", "is", "appropriate", "to", "the", "seriousness", "of", "the", "offense", "and", "the", "offender's", "criminal", "history;", "(2)", "Promote", "respect", "for", "the", "law", "by", "providing", "punishment", "which", "is", "just;", "(3)", "Be", "commensurate", "with", "the", "punishment", "imposed", "on", "others", "committing", "similar", "offenses;", "(4)", "Protect", "the", "public;", "(5)", "Offer", "the", "offender", "an", "opportunity", "to", "improve", "himself", "or", "herself;", "(6)", "Make", "frugal", "use", "of", "the", "state's", "and", "local", "governments'", "resources;", "and", "(7)", "Reduce", "the", "risk", "of", "reoffending", "by", "offenders", "in", "the", "community."] = false := by decide

/-- 9.94A.010, its history line (15 words), word for word. -/
theorem q_9_94A_010_hist : s_9_94A_010.quote .hist 1 15 =
    some ["[2011", "c", "336", "s", "334;", "1999", "c", "196", "s", "1;", "1981", "c", "137", "s", "1.]"] := by decide

/-- A note, word for word: 9.94A.421's (7 words). -/
theorem q_9_94A_421_note : s_9_94A_421.quote .note 1 7 =
    some ["Effective", "date—1981", "c", "137:", "See", "RCW", "9.94A.905."] := by decide

/-- Table 1 (9.94A.510) opens, in the census's declared order (the default extraction's, not a reading order). -/
theorem q_9_94A_510_first : s_9_94A_510.quote .body 1 16 = some ["TABLE", "1", "Sentencing", "Grid", "SERIOUSNESS", "LEVEL", "0", "1", "OFFENDER", "SCORE", "2", "3", "4", "5", "6", "7"] := by decide

/-- Refusal: a span past the end of 9.94A.010's body is refused. -/
theorem out_of_range_9_94A_010 : s_9_94A_010.quote .body 122 123 = none := by decide

end RCW994A.Examples
