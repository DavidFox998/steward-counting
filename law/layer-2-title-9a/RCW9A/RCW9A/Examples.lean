import RCW9A.Ch.C9A_04
import RCW9A.Ch.C9A_16
import RCW9A.Ch.C9A_98

/-! Quotation checks in the desk-tool pattern: a span of a section (1-based, inclusive) returns exactly the words held there, or the citation is refused. Generated with the census tokens; do not edit by hand. -/

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

namespace RCW9A.Examples
open RCW9A

/-- The section constant carries its RCW number and caption. -/
theorem key_9A_04_030 : s_9A_04_030.key = "9A.04.030" ∧ s_9A_04_030.caption = "State criminal jurisdiction" := ⟨rfl, rfl⟩

/-- 9A.04.030 (State criminal jurisdiction), first words. -/
theorem q_9A_04_030_first : s_9A_04_030.quote .body 1 12 = some ["The", "following", "persons", "are", "liable", "to", "punishment:", "(1)", "A", "person", "who", "commits"] := by decide

/-- 9A.04.030, the full body (216 words), quoted exactly. -/
theorem q_9A_04_030_full : s_9A_04_030.verify .body 1 216
    ["The", "following", "persons", "are", "liable", "to", "punishment:", "(1)", "A", "person", "who", "commits", "in", "the", "state", "any", "crime,", "in", "whole", "or", "in", "part.", "(2)", "A", "person", "who", "commits", "out", "of", "the", "state", "any", "act", "which,", "if", "committed", "within", "it,", "would", "be", "theft", "and", "is", "afterward", "found", "in", "the", "state", "with", "any", "of", "the", "stolen", "property.", "(3)", "A", "person", "who", "being", "out", "of", "the", "state,", "counsels,", "causes,", "procures,", "aids,", "or", "abets", "another", "to", "commit", "a", "crime", "in", "this", "state.", "(4)", "A", "person", "who,", "being", "out", "of", "the", "state,", "abducts", "or", "kidnaps", "by", "force", "or", "fraud,", "any", "person,", "contrary", "to", "the", "laws", "of", "the", "place", "where", "the", "act", "is", "committed,", "and", "brings,", "sends,", "or", "conveys", "such", "person", "into", "this", "state.", "(5)", "A", "person", "who", "commits", "an", "act", "without", "the", "state", "which", "affects", "persons", "or", "property", "within", "the", "state,", "which,", "if", "committed", "within", "the", "state,", "would", "be", "a", "crime.", "(6)", "A", "person", "who,", "being", "out", "of", "the", "state,", "makes", "a", "statement,", "declaration,", "verification,", "or", "certificate", "under", "chapter", "5.50", "RCW", "which,", "if", "made", "within", "the", "state,", "would", "be", "perjury.", "(7)", "A", "person", "who", "commits", "an", "act", "onboard", "a", "conveyance", "within", "the", "state", "of", "Washington,", "including", "the", "airspace", "over", "the", "state", "of", "Washington,", "that", "subsequently", "lands,", "docks,", "or", "stops", "within", "the", "state", "which,", "if", "committed", "within", "the", "state,", "would", "be", "a", "crime."] = true := by decide

/-- Refusal: 9A.04.030 quoted whole with one word changed (word 10, "person" given as "individual") does not check. -/
theorem misquote_9A_04_030 : s_9A_04_030.verify .body 1 216
    ["The", "following", "persons", "are", "liable", "to", "punishment:", "(1)", "A", "individual", "who", "commits", "in", "the", "state", "any", "crime,", "in", "whole", "or", "in", "part.", "(2)", "A", "person", "who", "commits", "out", "of", "the", "state", "any", "act", "which,", "if", "committed", "within", "it,", "would", "be", "theft", "and", "is", "afterward", "found", "in", "the", "state", "with", "any", "of", "the", "stolen", "property.", "(3)", "A", "person", "who", "being", "out", "of", "the", "state,", "counsels,", "causes,", "procures,", "aids,", "or", "abets", "another", "to", "commit", "a", "crime", "in", "this", "state.", "(4)", "A", "person", "who,", "being", "out", "of", "the", "state,", "abducts", "or", "kidnaps", "by", "force", "or", "fraud,", "any", "person,", "contrary", "to", "the", "laws", "of", "the", "place", "where", "the", "act", "is", "committed,", "and", "brings,", "sends,", "or", "conveys", "such", "person", "into", "this", "state.", "(5)", "A", "person", "who", "commits", "an", "act", "without", "the", "state", "which", "affects", "persons", "or", "property", "within", "the", "state,", "which,", "if", "committed", "within", "the", "state,", "would", "be", "a", "crime.", "(6)", "A", "person", "who,", "being", "out", "of", "the", "state,", "makes", "a", "statement,", "declaration,", "verification,", "or", "certificate", "under", "chapter", "5.50", "RCW", "which,", "if", "made", "within", "the", "state,", "would", "be", "perjury.", "(7)", "A", "person", "who", "commits", "an", "act", "onboard", "a", "conveyance", "within", "the", "state", "of", "Washington,", "including", "the", "airspace", "over", "the", "state", "of", "Washington,", "that", "subsequently", "lands,", "docks,", "or", "stops", "within", "the", "state", "which,", "if", "committed", "within", "the", "state,", "would", "be", "a", "crime."] = false := by decide

/-- 9A.04.030, its history line (22 words), word for word. -/
theorem q_9A_04_030_hist : s_9A_04_030.quote .hist 1 22 =
    some ["[2019", "c", "232", "s", "9;", "1999", "c", "349", "s", "1;", "1981", "c", "187", "s", "2;", "1975", "1st", "ex.s.", "c", "260", "s", "9A.04.030.]"] := by decide

/-- 9A.98.010 whole: caption words, the hand-rule body (its post-caption citation, 8 words), and no history line (none printed). -/
theorem q_9A_98_010_whole : s_9A_98_010.title = ["Acts", "or", "parts", "of", "acts", "repealed"] ∧
    s_9A_98_010.body = ["See", "1975", "1st", "ex.s.", "c", "260", "s", "9A.92.010."] ∧ s_9A_98_010.hist = [] ∧ s_9A_98_010.note = [] := by decide

/-- A note, word for word: 9A.16.030's (8 words). -/
theorem q_9A_16_030_note : s_9A_16_030.quote .note 1 8 =
    some ["Effective", "date—1979", "ex.s.", "c", "244:", "See", "RCW", "9A.44.902."] := by decide

/-- Refusal: a span past the end of 9A.98.010's body is refused. -/
theorem out_of_range_9A_98_010 : s_9A_98_010.quote .body 8 9 = none := by decide

end RCW9A.Examples
