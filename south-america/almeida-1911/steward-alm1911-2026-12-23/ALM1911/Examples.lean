import ALM1911.Census

/-! Quotation checks in the desk-tool pattern: a span of a verse (1-based, inclusive) returns exactly the words held there, or the citation is refused. Generated with the census words; do not edit by hand. -/

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

namespace ALM1911.Examples
open ALM1911

/-- Genesis 1:1, whole, as printed (its callers removed, rule R3). -/
theorem q_GEN_1_1 : v_GEN_1_1.quote 1 9 = some ["No", "principio", "creou", "Deus", "os", "céus", "e", "a", "terra."] := by decide

/-- S. João 3:16, whole (28 words), checked word for word. -/
theorem q_JHN_3_16 : v_JHN_3_16.verify 1 28
    ["Porque", "Deus", "amou", "o", "mundo", "de", "tal", "maneira,", "que", "deu", "o", "seu",
    "Filho", "unigenito,", "para", "que", "todo", "aquelle", "que", "n’elle", "crê", "não", "pereça,", "mas",
    "tenha", "a", "vida", "eterna."] = true := by decide

/-- Refusal: S. João 3:16 with one word replaced by an English gloss (word 4) does not check. -/
theorem misquote_JHN_3_16 : v_JHN_3_16.verify 1 28
    ["Porque", "Deus", "amou", "world,", "mundo", "de", "tal", "maneira,", "que", "deu", "o", "seu",
    "Filho", "unigenito,", "para", "que", "todo", "aquelle", "que", "n’elle", "crê", "não", "pereça,", "mas",
    "tenha", "a", "vida", "eterna."] = false := by decide

/-- Oséas 11:5, printed inside the paragraph of 11:4, stands as its own verse (rule R4). -/
theorem q_HOS_11_5 : v_HOS_11_5.quote 1 3 = some ["Não", "voltará", "para"] := by decide

/-- Refusal: a span past the end of Genesis 1:1 is refused. -/
theorem out_of_range_GEN_1_1 : v_GEN_1_1.quote 9 10 = none := by decide

end ALM1911.Examples
