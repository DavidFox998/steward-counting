import LawSteward.Quote
/-! Proved quotation examples a defender's desk reaches for. Each is checked by kernel computation (`decide`)
against the pinned text: the cited positions hold exactly the quoted words, punctuation included. -/
set_option maxRecDepth 20000

namespace LawSteward.Examples
open LawSteward

/-- Art. I §3 (Personal Rights): "due process of law." is words 16–19. -/
theorem art1_s3_due_process :
    quote 1 "3" 16 19 = some ["due", "process", "of", "law."] := by decide

/-- Art. I §3 in full: the guarantee, words 5–19. -/
theorem art1_s3_full :
    quote 1 "3" 5 19 = some ["No", "person", "shall", "be", "deprived", "of", "life,", "liberty,", "or",
      "property,", "without", "due", "process", "of", "law."] := by decide

/-- Art. I §22 (Rights of the Accused), its opening: words 7–24. -/
theorem art1_s22_opening :
    quote 1 "22" 7 24 = some ["In", "criminal", "prosecutions", "the", "accused", "shall", "have", "the",
      "right", "to", "appear", "and", "defend", "in", "person,", "or", "by", "counsel,"] := by decide

/-- Art. I §22: the right to know the accusation, words 25–35. -/
theorem art1_s22_accusation :
    quote 1 "22" 25 35 = some ["to", "demand", "the", "nature", "and", "cause", "of", "the", "accusation",
      "against", "him,"] := by decide

/-- Art. I §9 (Rights of Accused Persons): self-incrimination and double jeopardy, words 7–30. -/
theorem art1_s9_self_incrimination :
    verify 1 "9" 7 30 ["No", "person", "shall", "be", "compelled", "in", "any", "criminal", "case", "to",
      "give", "evidence", "against", "himself,", "or", "be", "twice", "put", "in", "jeopardy", "for",
      "the", "same", "offense."] = true := by decide

/-- Art. I §7 (Invasion of Private Affairs or Home Prohibited): words 10–26. -/
theorem art1_s7_private_affairs :
    verify 1 "7" 10 26 ["No", "person", "shall", "be", "disturbed", "in", "his", "private", "affairs,",
      "or", "his", "home", "invaded,", "without", "authority", "of", "law."] = true := by decide

/-- Art. I §14 (Excessive Bail, Fines and Punishments): words 8–20. -/
theorem art1_s14_bail :
    verify 1 "14" 8 20 ["Excessive", "bail", "shall", "not", "be", "required,", "excessive", "fines",
      "imposed,", "nor", "cruel", "punishment", "inflicted."] = true := by decide

/-- Art. I §21 (Trial by Jury): words 6–14. -/
theorem art1_s21_jury :
    verify 1 "21" 6 14 ["The", "right", "of", "trial", "by", "jury", "shall", "remain", "inviolate,"] = true := by decide

/-- A misquotation is caught: Art. I §3 words 16–19 are not "due process of the law." -/
theorem art1_s3_misquote_caught :
    verify 1 "3" 16 19 ["due", "process", "of", "the", "law."] = false := by decide

/-- A citation past the end of the section is refused: Art. I §3 has 19 words. -/
theorem art1_s3_out_of_range : quote 1 "3" 16 20 = none := by decide

end LawSteward.Examples
