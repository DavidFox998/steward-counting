import RV1909.Census

/-! Quotation checks in the desk-tool pattern: a span of a verse (1-based, inclusive) returns exactly the words held there, or the citation is refused. Generated with the census tokens; do not edit by hand. -/

set_option maxRecDepth 20000
set_option maxHeartbeats 1000000

namespace RV1909.Examples
open RV1909

/-- Génesis 1:1, whole, as printed. -/
theorem q_GEN_1_1 : v_GEN_1_1.quote 1 10 = some ["EN", "el", "principio", "crió", "Dios", "los", "cielos", "y", "la", "tierra."] := by decide

/-- San Juan 3:16, whole (30 words), checked word for word. -/
theorem q_JHN_3_16 : v_JHN_3_16.verify 1 30
    ["Porque", "de", "tal", "manera", "amó", "Dios", "al", "mundo,", "que", "ha", "dado", "á",
    "su", "Hijo", "unigénito,", "para", "que", "todo", "aquel", "que", "en", "él", "cree,", "no",
    "se", "pierda,", "mas", "tenga", "vida", "eterna."] = true := by decide

/-- Refusal: San Juan 3:16 with one word replaced by an English gloss (word 8) does not check. -/
theorem misquote_JHN_3_16 : v_JHN_3_16.verify 1 30
    ["Porque", "de", "tal", "manera", "amó", "Dios", "al", "world,", "que", "ha", "dado", "á",
    "su", "Hijo", "unigénito,", "para", "que", "todo", "aquel", "que", "en", "él", "cree,", "no",
    "se", "pierda,", "mas", "tenga", "vida", "eterna."] = false := by decide

/-- Salmos 23:1 opens with its superscription, inside verse 1, as both witnesses give it (rule R4). -/
theorem q_PSA_23_1_first : v_PSA_23_1.quote 1 3 = some ["Salmo", "de", "David."] := by decide

/-- Refusal: a span past the end of Génesis 1:1 is refused. -/
theorem out_of_range_GEN_1_1 : v_GEN_1_1.quote 10 11 = none := by decide

end RV1909.Examples
