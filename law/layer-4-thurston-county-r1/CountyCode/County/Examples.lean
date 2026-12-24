import County.T01
import County.T05
import County.T15

/-! Quotation checks in the desk-tool pattern: a span of a section (1-based, inclusive) either returns exactly the words held there, or the citation is refused. Generated with the census tokens; do not edit by hand. -/

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

namespace County.Examples
open County

/-- The section constant carries its printed key. -/
theorem key_1_04_010 : s_1_04_010.key = "1.04.010" := rfl

/-- 1.04.010, first words. -/
theorem q_1_04_010_first : s_1_04_010.quote .body 1 6 = some ["The", "auditor", "is", "empowered", "to", "procure"] := by decide

/-- 1.04.010, the full body (41 words). -/
theorem q_1_04_010_full : s_1_04_010.quote .body 1 41 =
    some ["The", "auditor", "is", "empowered", "to", "procure", "a", "county", "seal", "for", "the", "use", "of", "the", "county", "and", "that", "the", "device", "be", "as", "follows:", "\"Thurston", "County", "Washington", "Seal,\"", "round,", "one", "and", "one-fourths", "inches", "in", "diameter", "with", "a", "bust", "of", "Leon", "S.", "R.", "Thurston."] := by decide

/-- 1.04.010, its title words. -/
theorem q_1_04_010_title : s_1_04_010.quote .title 1 1 = some ["Description."] := by decide

/-- 1.04.010, its history note. -/
theorem q_1_04_010_hist : s_1_04_010.quote .hist 1 5 =
    some ["(Order", "of", "December", "7,", "1853)"] := by decide

/-- 5.68.050, the full body as the census holds it (53 words): the printed line-break split "admin- ister" stands as two tokens, and an older ordinance parenthetical printed inside the body text is body here. -/
theorem q_5_68_050_full : s_5_68_050.quote .body 1 53 =
    some ["Pursuant", "to", "a", "contract", "with", "Thurston", "County,", "the", "Washington", "State", "Department", "of", "Revenue", "will", "admin-", "ister", "and", "collect", "the", "excise", "tax", "as", "proscribed", "in", "Section", "4,", "Chapter", "19,", "Laws", "of", "2010", "1st", "Special", "Session.", "(Ord.", "11361", "§", "1,", "1996:", "Ord.", "10635", "§", "3,", "1994:", "Ord.", "10059", "§", "3,", "1992:", "Ord.", "7974", "(part),", "1984)"] := by decide

/-- 15.12.120, the full body (46 words). -/
theorem q_15_12_120_full : s_15_12_120.quote .body 1 46 =
    some ["Users", "shall", "be", "charged", "for", "water", "consumption", "on", "a", "monthly", "basis.", "Water", "consumption", "shall", "be", "charged", "at", "a", "rate", "established", "by", "the", "board", "for", "each", "unit", "of", "one", "hundred", "cubic", "feet", "of", "water", "used.", "Water", "consumption", "rate", "shall", "be", "rounded", "up", "to", "the", "nearest", "whole", "unit."] := by decide

/-- Refusal: a misquote of 1.04.010 ("authorized" for the printed "empowered") does not check. -/
theorem misquote_1_04_010 : s_1_04_010.verify .body 1 4 ["The", "auditor", "is", "authorized"] = false := by decide

/-- The same span, quoted correctly, checks. -/
theorem verify_1_04_010 : s_1_04_010.verify .body 1 4 ["The", "auditor", "is", "empowered"] = true := by decide

/-- Refusal: a span past the end of 1.04.010 (41 words) is refused. -/
theorem out_of_range_1_04_010 : s_1_04_010.quote .body 40 42 = none := by decide

/-- A listed-only section: 5.17.020 carries its list title and an empty body. -/
theorem listed_only_5_17_020 : s_5_17_020.listedOnly = true ∧ s_5_17_020.body = [] ∧
    s_5_17_020.title = ["Distribution", "of", "proceeds", "of", "tax."] := by decide

end County.Examples
