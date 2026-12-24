import LawStewardUS.Quote
/-! Proved quotations a defender's desk reaches for, checked by kernel computation (`decide`) against the census
of record: the cited positions hold exactly the quoted words, punctuation included. -/
set_option maxRecDepth 20000

namespace LawStewardUS.Examples
open LawStewardUS

/-- Amendment IV: the search-and-seizure guarantee, words 1–24. -/
theorem fourth_amendment :
    verify "Amendment IV" 1 24 ["The", "right", "of", "the", "people", "to", "be", "secure", "in", "their", "persons,",
      "houses,", "papers,", "and", "effects,", "against", "unreasonable", "searches", "and", "seizures,", "shall",
      "not", "be", "violated,"] = true := by decide

/-- Amendment V: self-incrimination, words 70–83. -/
theorem fifth_self_incrimination :
    verify "Amendment V" 70 83 ["nor", "shall", "be", "compelled", "in", "any", "criminal", "case", "to", "be", "a",
      "witness", "against", "himself,"] = true := by decide

/-- Amendment V: due process, words 84–96. -/
theorem fifth_due_process :
    quote "Amendment V" 84 96 = some ["nor", "be", "deprived", "of", "life,", "liberty,", "or", "property,",
      "without", "due", "process", "of", "law;"] := by decide

/-- Amendment VI: speedy and public trial, words 1–16. -/
theorem sixth_speedy_trial :
    verify "Amendment VI" 1 16 ["In", "all", "criminal", "prosecutions,", "the", "accused", "shall", "enjoy", "the",
      "right", "to", "a", "speedy", "and", "public", "trial,"] = true := by decide

/-- Amendment VI: the right to counsel, words 73–81. -/
theorem sixth_counsel :
    quote "Amendment VI" 73 81 = some ["to", "have", "the", "Assistance", "of", "Counsel", "for", "his", "defence."] := by decide

/-- Amendment VIII, whole: 16 words. -/
theorem eighth_amendment :
    quote "Amendment VIII" 1 16 = some ["Excessive", "bail", "shall", "not", "be", "required,", "nor", "excessive",
      "fines", "imposed,", "nor", "cruel", "and", "unusual", "punishments", "inflicted."] := by decide

/-- Amendment XIV §1: due process, words 64–68. -/
theorem fourteenth_due_process :
    quote "Amendment XIV §1" 64 68 = some ["without", "due", "process", "of", "law;"] := by decide

/-- Amendment XIV §1: equal protection, words 69–82. -/
theorem fourteenth_equal_protection :
    verify "Amendment XIV §1" 69 82 ["nor", "deny", "to", "any", "person", "within", "its", "jurisdiction", "the",
      "equal", "protection", "of", "the", "laws."] = true := by decide

/-- Article I §9: habeas corpus, words 57–68. -/
theorem habeas_corpus :
    verify "Article I §9" 57 68 ["The", "Privilege", "of", "the", "Writ", "of", "Habeas", "Corpus", "shall", "not",
      "be", "suspended,"] = true := by decide

/-- A misquotation is caught: "cruel or unusual" is not what Amendment VIII says. -/
theorem eighth_misquote_caught :
    verify "Amendment VIII" 12 15 ["cruel", "or", "unusual", "punishments"] = false := by decide

/-- A citation past the end of a unit is refused: Amendment VIII has 16 words. -/
theorem eighth_out_of_range : quote "Amendment VIII" 15 17 = none := by decide

/-- An unknown unit is refused (Amendment VIII has no sections). -/
theorem unknown_unit : quote "Amendment VIII §1" 1 2 = none := by decide

/-- Article I §1 opens with its section heading as printed ("Section." with the full stop; corrected census). -/
theorem art1_s1_heading : quote "Article I §1" 1 4 = some ["Section.", "1.", "All", "legislative"] := by decide

/-- The unstopped form is refused for an Article section heading. -/
theorem art1_s1_heading_unstopped : verify "Article I §1" 1 2 ["Section", "1."] = false := by decide

/-- Amendment section headings print without the stop, and are kept so. -/
theorem am14_s1_heading : quote "Amendment XIV §1" 1 2 = some ["Section", "1."] := by decide

end LawStewardUS.Examples
