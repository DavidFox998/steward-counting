/-
  STEWARD COUNT - Pasterski (2021), counted in Lean 4.

  Source: Sabrina Pasterski, "Lectures on Celestial Amplitudes",
  European Physical Journal C 81 (2021) 1062, arXiv:2108.04801v1
  [hep-th] 10 Aug 2021. Lecture notes for the 2021 SAGEX PhD School in
  Amplitudes, University of Copenhagen. These are Pasterski's lectures
  on celestial holography: the manifestation of asymptotic symmetries
  via soft theorems, their organization into currents in a celestial
  CFT, and the holographic dictionary. arXiv PDF sha256:
  f85e4ffe0cc299ebd00dc06cb6171c52d5ffca9232abfb24663c75119f8f1f87

  Reading (pinned): text extracted from the arXiv PDF in reading order
  (pdftotext); a hyphen at end of line before a lowercase letter joins
  the split word; a TOKEN is a maximal run of Unicode letters or
  digits, case-sensitive; every other character is a separator. Units:
  the front matter, sections 1-5 (each unit begins at the line carrying
  its section number, the title following), the Acknowledgements, and
  the References.

  The counted objects are the token lists below, held in chunks of 50.
  Every chunk carries its length and its first and last token as
  theorems; every unit count is proved from its chunks; the paper
  count from its units. Units with more than 25 chunks group their
  chunks in blocks of 25 for the count proof (an elaboration-memory
  measure only; the counted objects are unchanged). Each proof is
  checked by the Lean kernel: it either checks, or the build refuses.
  A stranger recounts by re-applying the reading above to the pinned
  PDF and comparing, not by trusting this file.

  Toolchain: Lean 4.12.0, core only, no imports, no sorry, no
  native_decide.
-/

-- front matter (title, author, abstract, contents) (163 tokens, 4 chunks)
def front_c1 : List String := ["Lectures", "on", "Celestial", "Amplitudes", "arXiv", "2108", "04801v1", "hep", "th", "10", "Aug", "2021", "Sabrina", "Pasterski", "Princeton", "Center", "for", "Theoretical", "Science", "Princeton", "NJ", "08544", "USA", "Abstract", "Lecture", "notes", "prepared", "for", "the", "2021", "SAGEX", "PhD", "School", "in", "Amplitudes", "hosted", "by", "the", "University", "of", "Copenhagen", "August", "10th", "through", "13th", "Topics", "covered", "include", "the", "manifestation"]
theorem front_c1_len : front_c1.length = 50 := rfl
theorem front_c1_first : front_c1.head? = some "Lectures" := rfl
theorem front_c1_last : front_c1.getLast? = some "manifestation" := rfl
def front_c2 : List String := ["of", "asymptotic", "symmetries", "via", "soft", "theorems", "their", "organization", "into", "currents", "in", "a", "celestial", "CFT", "aspects", "of", "the", "holographic", "dictionary", "a", "literature", "guide", "and", "accompanying", "exercises", "Contents", "1", "Introduction", "1", "2", "Kinematics", "of", "Scattering", "3", "2", "1", "Global", "Symmetries", "3", "2", "2", "Scattering", "States", "in", "Momentum", "Space", "7", "2", "3", "Data"]
theorem front_c2_len : front_c2.length = 50 := rfl
theorem front_c2_first : front_c2.head? = some "of" := rfl
theorem front_c2_last : front_c2.getLast? = some "Data" := rfl
def front_c3 : List String := ["at", "the", "Conformal", "Boundary", "11", "3", "Symmetry", "Enhancements", "3", "1", "Asymptotic", "Symmetries", "3", "2", "Soft", "Theorems", "3", "3", "Ward", "Identities", "14", "14", "18", "20", "4", "The", "Holographic", "Map", "4", "1", "The", "Start", "of", "a", "Dictionary", "4", "2", "Soft", "Limits", "as", "Currents", "4", "3", "Collinear", "Limits", "as", "OPEs", "4", "4", "More"]
theorem front_c3_len : front_c3.length = 50 := rfl
theorem front_c3_first : front_c3.head? = some "at" := rfl
theorem front_c3_last : front_c3.getLast? = some "More" := rfl
def front_c4 : List String := ["Fun", "with", "Celestial", "Amplitudes", "23", "23", "26", "30", "32", "5", "Literature", "Guide", "35"]
theorem front_c4_len : front_c4.length = 13 := rfl
theorem front_c4_first : front_c4.head? = some "Fun" := rfl
theorem front_c4_last : front_c4.getLast? = some "35" := rfl
def front : List String := front_c1 ++ front_c2 ++ front_c3 ++ front_c4
theorem front_count : front.length = 163 := by simp only [front, List.length_append, front_c1_len, front_c2_len, front_c3_len, front_c4_len]

-- 1 Introduction (821 tokens, 17 chunks)
def sec1_c1 : List String := ["1", "Introduction", "Celestial", "Holography", "proposes", "a", "duality", "between", "gravitational", "scattering", "in", "asymptotically", "flat", "spacetimes", "and", "a", "conformal", "field", "theory", "CFT", "living", "in", "two", "dimensions", "lower", "on", "the", "celestial", "sphere", "The", "central", "objects", "in", "this", "program", "are", "Celestial", "Amplitudes", "which", "are", "S", "matrix", "elements", "written", "in", "a", "basis", "such", "that", "they"]
theorem sec1_c1_len : sec1_c1.length = 50 := rfl
theorem sec1_c1_first : sec1_c1.head? = some "1" := rfl
theorem sec1_c1_last : sec1_c1.getLast? = some "they" := rfl
def sec1_c2 : List String := ["transform", "as", "conformal", "correlators", "on", "this", "sphere", "A", "major", "theme", "that", "one", "encounters", "is", "the", "surprising", "extent", "to", "which", "infrared", "physics", "encodes", "infinite", "dimensional", "symmetry", "enhancements", "and", "points", "to", "a", "holographic", "description", "The", "aim", "of", "these", "lectures", "is", "to", "focus", "on", "the", "technology", "from", "scattering", "amplitudes", "that", "is", "used", "to"]
theorem sec1_c2_len : sec1_c2.length = 50 := rfl
theorem sec1_c2_first : sec1_c2.head? = some "transform" := rfl
theorem sec1_c2_last : sec1_c2.getLast? = some "to" := rfl
def sec1_c3 : List String := ["motivate", "this", "duality", "show", "how", "to", "translate", "this", "technology", "into", "the", "celestial", "basis", "and", "then", "demonstrate", "some", "of", "the", "new", "techniques", "we", "gain", "by", "treating", "these", "amplitudes", "as", "correlators", "The", "organization", "of", "these", "lectures", "is", "as", "follows", "After", "discussing", "some", "of", "the", "motivations", "for", "this", "program", "we", "start", "in", "section"]
theorem sec1_c3_len : sec1_c3.length = 50 := rfl
theorem sec1_c3_first : sec1_c3.head? = some "motivate" := rfl
theorem sec1_c3_last : sec1_c3.getLast? = some "section" := rfl
def sec1_c4 : List String := ["2", "by", "setting", "up", "the", "scattering", "problem", "from", "both", "a", "momentum", "space", "and", "a", "spacetime", "perspective", "This", "entails", "a", "review", "of", "the", "global", "symmetries", "single", "particle", "states", "and", "conformal", "compactification", "of", "Minkowski", "space", "In", "section", "3", "we", "explore", "how", "these", "global", "symmetries", "get", "enhanced", "introducing", "the", "notion", "of", "asymptotic", "symmetries"]
theorem sec1_c4_len : sec1_c4.length = 50 := rfl
theorem sec1_c4_first : sec1_c4.head? = some "2" := rfl
theorem sec1_c4_last : sec1_c4.getLast? = some "symmetries" := rfl
def sec1_c5 : List String := ["and", "how", "they", "manifest", "themselves", "as", "soft", "theorems", "in", "quantum", "field", "theory", "This", "leads", "us", "to", "define", "1", "a", "holographic", "map", "from", "S", "matrix", "elements", "to", "conformal", "correlators", "living", "on", "the", "celestial", "sphere", "in", "section", "4", "After", "defining", "the", "map", "for", "single", "particle", "states", "we", "dive", "deeper", "into", "how", "various"]
theorem sec1_c5_len : sec1_c5.length = 50 := rfl
theorem sec1_c5_first : sec1_c5.head? = some "and" := rfl
theorem sec1_c5_last : sec1_c5.getLast? = some "various" := rfl
def sec1_c6 : List String := ["structures", "of", "amplitudes", "are", "encoded", "in", "this", "basis", "We", "close", "with", "a", "review", "of", "recent", "efforts", "as", "well", "as", "a", "guide", "to", "the", "earlier", "literature", "in", "section", "5", "Relevant", "exercises", "accompany", "each", "section", "A", "new", "framework", "for", "scattering", "The", "celestial", "holography", "program", "is", "an", "attempt", "to", "apply", "the", "holographic", "principle"]
theorem sec1_c6_len : sec1_c6.length = 50 := rfl
theorem sec1_c6_first : sec1_c6.head? = some "structures" := rfl
theorem sec1_c6_last : sec1_c6.getLast? = some "principle" := rfl
def sec1_c7 : List String := ["to", "spacetimes", "with", "vanishing", "cosmological", "constant", "On", "the", "one", "hand", "this", "is", "motivated", "by", "the", "success", "of", "AdS", "CFT", "1", "3", "Indeed", "the", "ability", "to", "similarly", "apply", "such", "a", "duality", "to", "answer", "non", "perturbative", "questions", "about", "quantum", "gravity", "as", "well", "as", "have", "a", "top", "down", "stringy", "construction", "of", "celestial", "CFTs"]
theorem sec1_c7_len : sec1_c7.length = 50 := rfl
theorem sec1_c7_first : sec1_c7.head? = some "to" := rfl
theorem sec1_c7_last : sec1_c7.getLast? = some "CFTs" := rfl
def sec1_c8 : List String := ["are", "ultimate", "targets", "However", "it", "can", "also", "be", "viewed", "as", "a", "CFT", "inspired", "take", "on", "the", "amplitudes", "and", "earlier", "S", "matrix", "programs", "4", "6", "if", "we", "have", "an", "intrinsic", "description", "of", "consistent", "celestial", "CFTs", "we", "can", "hope", "to", "use", "CFT", "bootstrap", "style", "machinery", "to", "compute", "and", "constrain", "scattering", "The", "central"]
theorem sec1_c8_len : sec1_c8.length = 50 := rfl
theorem sec1_c8_first : sec1_c8.head? = some "are" := rfl
theorem sec1_c8_last : sec1_c8.getLast? = some "central" := rfl
def sec1_c9 : List String := ["object", "of", "study", "is", "the", "S", "matrix", "The", "advantage", "we", "have", "is", "that", "we", "are", "building", "from", "the", "bottom", "up", "a", "description", "in", "which", "the", "symmetries", "are", "not", "only", "front", "and", "center", "but", "also", "infinite", "dimensional", "The", "impetus", "for", "this", "sub", "field", "was", "the", "keen", "observation", "by", "Strominger", "7", "8"]
theorem sec1_c9_len : sec1_c9.length = 50 := rfl
theorem sec1_c9_first : sec1_c9.head? = some "object" := rfl
theorem sec1_c9_last : sec1_c9.getLast? = some "8" := rfl
def sec1_c10 : List String := ["that", "soft", "theorems", "in", "quantum", "field", "theory", "9", "are", "manifestations", "of", "Ward", "identities", "for", "asymptotic", "symmetries", "10", "12", "Even", "more", "beautifully", "the", "generators", "for", "these", "asymptotic", "symmetries", "looked", "like", "currents", "living", "two", "dimensions", "lower", "on", "the", "celestial", "sphere", "The", "subleading", "soft", "graviton", "theorem", "13", "corresponding", "to", "an", "asymptotic", "Virasoro", "symmetry"]
theorem sec1_c10_len : sec1_c10.length = 50 := rfl
theorem sec1_c10_first : sec1_c10.head? = some "that" := rfl
theorem sec1_c10_last : sec1_c10.getLast? = some "symmetry" := rfl
def sec1_c11 : List String := ["14", "even", "gave", "a", "candidate", "stress", "tensor", "15", "However", "for", "the", "conformal", "Ward", "identity", "to", "take", "the", "standard", "form", "one", "needs", "to", "change", "from", "momentum", "to", "boost", "eigenstates", "16", "18", "This", "story", "will", "be", "the", "focus", "of", "section", "3", "and", "guide", "us", "to", "our", "holographic", "map", "in", "section", "4", "Now"]
theorem sec1_c11_len : sec1_c11.length = 50 := rfl
theorem sec1_c11_first : sec1_c11.head? = some "14" := rfl
theorem sec1_c11_last : sec1_c11.getLast? = some "Now" := rfl
def sec1_c12 : List String := ["the", "S", "matrix", "is", "already", "holographic", "via", "the", "manner", "in", "which", "we", "can", "use", "an", "object", "that", "depends", "on", "shell", "data", "to", "learn", "about", "bulk", "physics", "The", "dictionary", "between", "external", "single", "particle", "states", "and", "quasi", "primary", "operators", "in", "celestial", "CFT", "is", "simply", "an", "integral", "transform", "on", "the", "external", "on", "shell"]
theorem sec1_c12_len : sec1_c12.length = 50 := rfl
theorem sec1_c12_first : sec1_c12.head? = some "the" := rfl
theorem sec1_c12_last : sec1_c12.getLast? = some "shell" := rfl
def sec1_c13 : List String := ["states", "that", "implements", "our", "change", "of", "basis", "boost", "hout", "S", "iniboost", "h", "O", "1", "J1", "z1", "z", "1", "O", "1", "J1", "zn", "z", "n", "iCCFT", "1", "1", "where", "the", "superscripts", "label", "operators", "corresponding", "to", "incoming", "and", "outgoing", "states", "This", "recasting", "has", "interesting", "implications", "In", "section", "4", "we", "will", "focus", "on"]
theorem sec1_c13_len : sec1_c13.length = 50 := rfl
theorem sec1_c13_first : sec1_c13.head? = some "states" := rfl
theorem sec1_c13_last : sec1_c13.getLast? = some "on" := rfl
def sec1_c14 : List String := ["how", "it", "resolves", "soft", "limits", "at", "different", "orders", "in", "ω", "0", "to", "poles", "at", "special", "values", "of", "the", "conformal", "dimension", "where", "celestial", "currents", "appear", "We", "will", "also", "see", "that", "collinear", "limits", "play", "a", "fundamental", "role", "in", "this", "setup", "giving", "the", "OPE", "data", "for", "CCFT", "which", "in", "turn", "is", "highly", "constrained"]
theorem sec1_c14_len : sec1_c14.length = 50 := rfl
theorem sec1_c14_first : sec1_c14.head? = some "how" := rfl
theorem sec1_c14_last : sec1_c14.getLast? = some "constrained" := rfl
def sec1_c15 : List String := ["by", "the", "symmetries", "Furthermore", "celestial", "amplitudes", "probe", "scattering", "at", "all", "energy", "scales", "a", "fact", "which", "inverts", "the", "standard", "Wilsonian", "paradigm", "and", "gives", "an", "interesting", "route", "to", "try", "to", "constrain", "the", "UV", "2", "We", "will", "use", "our", "closing", "section", "to", "survey", "some", "of", "the", "active", "research", "lines", "within", "celestial", "holography", "and"]
theorem sec1_c15_len : sec1_c15.length = 50 := rfl
theorem sec1_c15_first : sec1_c15.head? = some "by" := rfl
theorem sec1_c15_last : sec1_c15.getLast? = some "and" := rfl
def sec1_c16 : List String := ["show", "how", "the", "tools", "we", "are", "using", "and", "developing", "connect", "to", "adjacent", "sub", "fields", "Before", "commencing", "our", "exploration", "of", "celestial", "amplitudes", "we", "should", "point", "out", "other", "helpful", "pedagogical", "references", "on", "this", "topic", "For", "recent", "reviews", "on", "how", "infrared", "physics", "leads", "to", "celestial", "holography", "see", "19", "21", "The", "reviews", "5", "22"]
theorem sec1_c16_len : sec1_c16.length = 50 := rfl
theorem sec1_c16_first : sec1_c16.head? = some "show" := rfl
theorem sec1_c16_last : sec1_c16.getLast? = some "22" := rfl
def sec1_c17 : List String := ["25", "offer", "more", "in", "depth", "coverage", "of", "some", "of", "the", "machinery", "on", "symmetries", "general", "relativity", "and", "amplitudes", "that", "we", "employ", "herein"]
theorem sec1_c17_len : sec1_c17.length = 21 := rfl
theorem sec1_c17_first : sec1_c17.head? = some "25" := rfl
theorem sec1_c17_last : sec1_c17.getLast? = some "herein" := rfl
def sec1 : List String := sec1_c1 ++ sec1_c2 ++ sec1_c3 ++ sec1_c4 ++ sec1_c5 ++ sec1_c6 ++ sec1_c7 ++ sec1_c8 ++ sec1_c9 ++ sec1_c10 ++ sec1_c11 ++ sec1_c12 ++ sec1_c13 ++ sec1_c14 ++ sec1_c15 ++ sec1_c16 ++ sec1_c17
theorem sec1_count : sec1.length = 821 := by simp only [sec1, List.length_append, sec1_c1_len, sec1_c2_len, sec1_c3_len, sec1_c4_len, sec1_c5_len, sec1_c6_len, sec1_c7_len, sec1_c8_len, sec1_c9_len, sec1_c10_len, sec1_c11_len, sec1_c12_len, sec1_c13_len, sec1_c14_len, sec1_c15_len, sec1_c16_len, sec1_c17_len]

-- 2 Kinematics of Scattering (4032 tokens, 81 chunks)
def sec2_c1 : List String := ["2", "Kinematics", "of", "Scattering", "Throughout", "these", "lectures", "we", "will", "be", "considering", "4D", "Minkowski", "space", "for", "which", "we", "have", "a", "2D", "celestial", "sphere", "We", "will", "start", "by", "examining", "the", "scattering", "problem", "from", "both", "a", "spacetime", "and", "momentum", "space", "perspective", "focusing", "on", "the", "global", "spacetime", "symmetries", "and", "how", "they", "act", "on", "the"]
theorem sec2_c1_len : sec2_c1.length = 50 := rfl
theorem sec2_c1_first : sec2_c1.head? = some "2" := rfl
theorem sec2_c1_last : sec2_c1.getLast? = some "the" := rfl
def sec2_c2 : List String := ["celestial", "sphere", "and", "the", "external", "scattering", "data", "This", "requires", "reviewing", "the", "causal", "structure", "of", "Minkowski", "space", "We", "will", "also", "use", "this", "section", "to", "set", "up", "various", "notation", "and", "coordinate", "conventions", "2", "1", "Global", "Symmetries", "Lorentz", "transformations", "in", "R1", "d", "1", "act", "as", "conformal", "transformations", "in", "Rd", "The", "aim", "of", "this"]
theorem sec2_c2_len : sec2_c2.length = 50 := rfl
theorem sec2_c2_first : sec2_c2.head? = some "celestial" := rfl
theorem sec2_c2_last : sec2_c2.getLast? = some "this" := rfl
def sec2_c3 : List String := ["section", "is", "to", "review", "these", "global", "symmetries", "in", "a", "manner", "that", "will", "prepare", "us", "to", "generalize", "to", "asymptotic", "symmetries", "in", "the", "following", "section", "and", "set", "up", "notation", "we", "will", "be", "using", "hereafter", "The", "review", "22", "is", "a", "nice", "resource", "dedicated", "to", "this", "topic", "Isometries", "of", "Minkowski", "Space", "We", "begin", "by"]
theorem sec2_c3_len : sec2_c3.length = 50 := rfl
theorem sec2_c3_first : sec2_c3.head? = some "section" := rfl
theorem sec2_c3_last : sec2_c3.getLast? = some "by" := rfl
def sec2_c4 : List String := ["reviewing", "the", "isometries", "of", "3", "1", "dimensional", "Minkowski", "space", "starting", "with", "the", "line", "element", "in", "Cartesian", "coordinates", "ds2", "ηµν", "dxµ", "dxν", "dX", "0", "2", "dX", "1", "2", "dX", "2", "2", "dX", "3", "2", "2", "1", "The", "infinitesimal", "coordinate", "transformations", "X", "µ", "7", "X", "µ", "ξ", "µ", "that", "preserve", "this", "metric"]
theorem sec2_c4_len : sec2_c4.length = 50 := rfl
theorem sec2_c4_first : sec2_c4.head? = some "reviewing" := rfl
theorem sec2_c4_last : sec2_c4.getLast? = some "metric" := rfl
def sec2_c5 : List String := ["Lξ", "ηµν", "µ", "ξν", "ν", "ξµ", "0", "2", "2", "are", "parameterized", "by", "a", "constant", "four", "vector", "bµ", "and", "antisymmetric", "tensor", "ωµν", "ξ", "µ", "ω", "µν", "X", "ν", "bµ", "ωµν", "ωνµ", "2", "3", "which", "correspond", "to", "infinitesimal", "translations", "and", "Lorentz", "transformations", "Upon", "taking", "Lie", "brackets", "of", "the", "corresponding", "vector", "fields", "Pµ"]
theorem sec2_c5_len : sec2_c5.length = 50 := rfl
theorem sec2_c5_first : sec2_c5.head? = some "Lξ" := rfl
theorem sec2_c5_last : sec2_c5.getLast? = some "Pµ" := rfl
def sec2_c6 : List String := ["i", "µ", "Mµν", "i", "xµ", "ν", "xν", "µ", "3", "2", "4", "we", "see", "that", "these", "generators", "obey", "the", "Poincare", "algebra", "Pµ", "Pν", "0", "Pρ", "Mµν", "i", "ηµρ", "Pν", "ηνρ", "Pµ", "Mµν", "Mρσ", "i", "ηµρ", "Mνσ", "ηµσ", "Mνρ", "ηνρ", "Mµσ", "ηνσ", "Mµρ", "2", "5", "Now", "the", "finite", "versions", "of", "these", "transformations"]
theorem sec2_c6_len : sec2_c6.length = 50 := rfl
theorem sec2_c6_first : sec2_c6.head? = some "i" := rfl
theorem sec2_c6_last : sec2_c6.getLast? = some "transformations" := rfl
def sec2_c7 : List String := ["are", "elements", "of", "the", "Poincare", "group", "O", "1", "3", "R1", "3", "which", "takes", "the", "form", "of", "a", "semi", "direct", "product", "of", "Lorentz", "transformations", "O", "1", "3", "Λ", "GL", "4", "R", "Λ", "ηΛ", "η", "2", "6", "and", "translations", "The", "Lorentz", "group", "is", "the", "subgroup", "of", "Poincare", "which", "stabilizes", "the", "spacetime", "origin"]
theorem sec2_c7_len : sec2_c7.length = 50 := rfl
theorem sec2_c7_first : sec2_c7.head? = some "are" := rfl
theorem sec2_c7_last : sec2_c7.getLast? = some "origin" := rfl
def sec2_c8 : List String := ["It", "has", "four", "disconnected", "components", "related", "by", "parity", "and", "time", "reversal", "to", "the", "proper", "orthochronous", "Lorentz", "group", "SO", "1", "3", "Λ", "O", "1", "3", "det", "Λ", "1", "Λ00", "1", "2", "7", "that", "one", "reaches", "by", "exponentiating", "the", "infinitesimal", "transformations", "above", "The", "following", "isomorphism", "will", "be", "central", "to", "what", "follows", "SO"]
theorem sec2_c8_len : sec2_c8.length = 50 := rfl
theorem sec2_c8_first : sec2_c8.head? = some "It" := rfl
theorem sec2_c8_last : sec2_c8.getLast? = some "SO" := rfl
def sec2_c9 : List String := ["1", "3", "SL", "2", "C", "Z2", "2", "8", "2", "9", "Writing", "a", "generic", "M", "SL", "2", "C", "as", "M", "a", "c", "b", "d", "ad", "bc", "1", "for", "a", "b", "c", "d", "C", "we", "can", "demonstrate", "this", "isomorphism", "as", "follows", "Using", "the", "Pauli", "matrices", "we", "can", "define", "σ", "µ", "ab", "1"]
theorem sec2_c9_len : sec2_c9.length = 50 := rfl
theorem sec2_c9_first : sec2_c9.head? = some "1" := rfl
theorem sec2_c9_last : sec2_c9.getLast? = some "1" := rfl
def sec2_c10 : List String := ["σ", "i", "ab", "σ", "µ", "a", "b", "1", "σ", "i", "a", "b", "2", "10", "which", "let", "us", "map", "4", "vectors", "to", "2", "2", "matrices", "and", "back", "1", "2", "11", "v", "µ", "tr", "vσ", "µ", "2", "The", "intertwining", "properties", "of", "the", "Infeld", "van", "der", "Waerden", "symbols", "imply", "that", "for", "M", "in"]
theorem sec2_c10_len : sec2_c10.length = 50 := rfl
theorem sec2_c10_first : sec2_c10.head? = some "σ" := rfl
theorem sec2_c10_last : sec2_c10.getLast? = some "in" := rfl
def sec2_c11 : List String := ["2", "9", "we", "have", "M", "X", "µ", "σµ", "M", "Λµν", "X", "ν", "σµ", "2", "12", "vab", "vµ", "σ", "µ", "ab", "where", "aa", "bb", "cc", "dd", "ab", "a", "b", "c", "d", "cd", "i", "ab", "a", "b", "cd", "c", "d", "bb", "aa", "cc", "dd", "1", "ad", "a", "d", "bc", "b", "c", "i"]
theorem sec2_c11_len : sec2_c11.length = 50 := rfl
theorem sec2_c11_first : sec2_c11.head? = some "2" := rfl
theorem sec2_c11_last : sec2_c11.getLast? = some "i" := rfl
def sec2_c12 : List String := ["ad", "a", "d", "bc", "b", "c", "bd", "b", "d", "ac", "a", "c", "ac", "a", "c", "bd", "b", "d", "Λµν", "2", "13", "2", "i", "a", "c", "ac", "bd", "db", "i", "a", "d", "ad", "bc", "b", "c", "ad", "a", "d", "bc", "b", "c", "i", "ac", "a", "c", "bd", "b", "d", "cc", "dd"]
theorem sec2_c12_len : sec2_c12.length = 50 := rfl
theorem sec2_c12_first : sec2_c12.head? = some "ad" := rfl
theorem sec2_c12_last : sec2_c12.getLast? = some "dd" := rfl
def sec2_c13 : List String := ["aa", "bb", "cd", "c", "d", "ab", "a", "b", "i", "a", "b", "ab", "cd", "c", "d", "aa", "bb", "cc", "dd", "It", "is", "straightforward", "to", "verify", "that", "this", "satisfies", "det", "Λ", "1", "and", "Λ00", "1", "Note", "also", "an", "invariance", "under", "the", "reflection", "M", "7", "M", "This", "is", "the", "Z2", "quotient", "in", "2"]
theorem sec2_c13_len : sec2_c13.length = 50 := rfl
theorem sec2_c13_first : sec2_c13.head? = some "aa" := rfl
theorem sec2_c13_last : sec2_c13.getLast? = some "2" := rfl
def sec2_c14 : List String := ["8", "4", "Conformal", "Isometries", "of", "the", "Riemann", "Sphere", "Now", "SL", "2", "C", "Z2", "is", "also", "the", "group", "of", "global", "conformal", "transformations", "of", "the", "Riemann", "sphere", "Recall", "that", "conformal", "transformations", "preserve", "angles", "but", "not", "distances", "gAB", "x", "Ω2", "x", "gAB", "x", "2", "14", "Here", "we", "will", "start", "with", "the", "flat", "Euclidean"]
theorem sec2_c14_len : sec2_c14.length = 50 := rfl
theorem sec2_c14_first : sec2_c14.head? = some "8" := rfl
theorem sec2_c14_last : sec2_c14.getLast? = some "Euclidean" := rfl
def sec2_c15 : List String := ["metric", "ds2", "δAB", "dxA", "dxB", "2", "15", "Lξ", "δAB", "A", "ξB", "B", "ξA", "2ω", "x", "δAB", "2", "16", "We", "now", "want", "to", "demand", "where", "Ω", "1", "ω", "and", "upon", "taking", "a", "trace", "we", "see", "that", "ω", "A", "ξ", "A", "Let", "us", "first", "look", "at", "the", "solutions", "one", "would", "get", "if"]
theorem sec2_c15_len : sec2_c15.length = 50 := rfl
theorem sec2_c15_first : sec2_c15.head? = some "metric" := rfl
theorem sec2_c15_last : sec2_c15.getLast? = some "if" := rfl
def sec2_c16 : List String := ["we", "let", "A", "1", "d", "for", "generic", "d", "We", "have", "PA", "i", "A", "DA", "ixA", "A", "JAB", "i", "xA", "B", "xB", "A", "KA", "i", "x2", "A", "2xA", "xB", "B", "2", "17", "which", "obey", "the", "following", "algebra", "D", "KA", "iKA", "D", "PA", "iPA", "KA", "JBC", "i", "δAB", "KC", "δAC", "KB", "KA"]
theorem sec2_c16_len : sec2_c16.length = 50 := rfl
theorem sec2_c16_first : sec2_c16.head? = some "we" := rfl
theorem sec2_c16_last : sec2_c16.getLast? = some "KA" := rfl
def sec2_c17 : List String := ["PB", "2i", "δAB", "D", "JAB", "PA", "JBC", "i", "δAB", "PC", "δAC", "PB", "2", "18", "JAB", "JCD", "i", "δAC", "JBD", "δAD", "JBC", "δBC", "JAD", "δBD", "JAC", "with", "all", "other", "Lie", "brackets", "vanishing", "We", "see", "that", "in", "addition", "to", "translations", "and", "rotations", "we", "have", "dilatations", "which", "generate", "scale", "transformations", "and", "special", "conformal"]
theorem sec2_c17_len : sec2_c17.length = 50 := rfl
theorem sec2_c17_first : sec2_c17.head? = some "PB" := rfl
theorem sec2_c17_last : sec2_c17.getLast? = some "conformal" := rfl
def sec2_c18 : List String := ["transformations", "whose", "exponentiated", "version", "implements", "a", "translation", "on", "the", "inverted", "coordinate", "xA", "xA", "7", "bA", "x2", "x2", "2", "19", "This", "gives", "a", "total", "of", "12", "d", "2", "d", "1", "symmetries", "matching", "the", "number", "of", "generators", "of", "SO", "1", "d", "1", "Indeed", "we", "can", "identify", "the", "Lorentz", "generators", "in", "R1", "d"]
theorem sec2_c18_len : sec2_c18.length = 50 := rfl
theorem sec2_c18_first : sec2_c18.head? = some "transformations" := rfl
theorem sec2_c18_last : sec2_c18.getLast? = some "d" := rfl
def sec2_c19 : List String := ["1", "with", "the", "conformal", "generators", "in", "Rd", "as", "follows", "D", "Md", "1", "0", "PA", "MAd", "1", "MA0", "KA", "MA", "d", "1", "MA0", "JAB", "MAB", "2", "20", "In", "many", "contexts", "it", "is", "natural", "to", "think", "of", "R1", "d", "1", "as", "an", "embedding", "space", "Lorentz", "transformations", "map", "the", "lightcone", "of", "the", "origin"]
theorem sec2_c19_len : sec2_c19.length = 50 := rfl
theorem sec2_c19_first : sec2_c19.head? = some "1" := rfl
theorem sec2_c19_last : sec2_c19.getLast? = some "origin" := rfl
def sec2_c20 : List String := ["in", "R1", "d", "1", "to", "itself", "If", "we", "embed", "Rd", "into", "this", "lightcone", "via", "the", "null", "vector", "q", "µ", "x", "1", "x2", "xA", "1", "x2", "2", "21", "5", "then", "the", "conformal", "transformation", "x", "7", "x", "corresponds", "to", "a", "boost", "q", "µ", "x", "Λq", "µ", "Λq", "2", "22", "up", "to", "rescaling"]
theorem sec2_c20_len : sec2_c20.length = 50 := rfl
theorem sec2_c20_first : sec2_c20.head? = some "in" := rfl
theorem sec2_c20_last : sec2_c20.getLast? = some "rescaling" := rfl
def sec2_c21 : List String := ["the", "Lorentz", "transformed", "q", "µ", "back", "to", "the", "canonical", "section", "q", "12", "q", "0", "q", "3", "1", "The", "embedding", "space", "is", "convenient", "from", "the", "practical", "point", "of", "view", "that", "the", "Lorentz", "transformations", "act", "linearly", "on", "R1", "d", "1", "in", "contrast", "to", "the", "corresponding", "transformation", "of", "the", "xA", "If", "we", "specify"]
theorem sec2_c21_len : sec2_c21.length = 50 := rfl
theorem sec2_c21_first : sec2_c21.head? = some "the" := rfl
theorem sec2_c21_last : sec2_c21.getLast? = some "specify" := rfl
def sec2_c22 : List String := ["to", "d", "2", "it", "is", "natural", "to", "introduce", "the", "complex", "coordinates", "w", "x1", "ix2", "w", "x1", "ix2", "2", "23", "The", "reference", "direction", "embedding", "the", "complex", "w", "plane", "into", "the", "lightcone", "of", "R1", "3", "takes", "the", "form", "q", "µ", "w", "w", "1", "w", "w", "w", "w", "i", "w", "w", "1", "w"]
theorem sec2_c22_len : sec2_c22.length = 50 := rfl
theorem sec2_c22_first : sec2_c22.head? = some "to" := rfl
theorem sec2_c22_last : sec2_c22.getLast? = some "w" := rfl
def sec2_c23 : List String := ["w", "2", "24", "The", "finite", "conformal", "transformations", "are", "the", "Mo", "bius", "transformations", "w", "7", "w", "aw", "b", "cw", "d", "w", "7", "w", "a", "w", "b", "c", "w", "d", "2", "25", "parameterized", "by", "M", "SL", "2", "C", "Z2", "as", "in", "2", "9", "above", "and", "where", "the", "Λ", "appearing", "in", "the", "d"]
theorem sec2_c23_len : sec2_c23.length = 50 := rfl
theorem sec2_c23_first : sec2_c23.head? = some "w" := rfl
theorem sec2_c23_last : sec2_c23.getLast? = some "d" := rfl
def sec2_c24 : List String := ["2", "analog", "of", "2", "22", "is", "given", "by", "2", "13", "We", "see", "that", "the", "point", "w", "d", "c", "gets", "mapped", "to", "infinity", "Adding", "this", "point", "takes", "us", "to", "the", "conformal", "compactification", "C", "the", "Riemann", "sphere", "on", "which", "the", "Mo", "bius", "transformations", "act", "bijectively", "However", "in", "d", "2", "there", "is", "actually"]
theorem sec2_c24_len : sec2_c24.length = 50 := rfl
theorem sec2_c24_first : sec2_c24.head? = some "2" := rfl
theorem sec2_c24_last : sec2_c24.getLast? = some "actually" := rfl
def sec2_c25 : List String := ["a", "richer", "set", "of", "infinitesimal", "transformations", "that", "locally", "preserve", "the", "conformal", "class", "of", "metrics", "In", "the", "coordinates", "2", "23", "the", "metric", "2", "15", "takes", "the", "form", "ds2", "dwdw", "2", "26", "and", "equation", "2", "16", "is", "particularly", "simple", "to", "solve", "We", "find", "ξ", "w", "Y", "w", "ξ", "w", "Y", "w", "2"]
theorem sec2_c25_len : sec2_c25.length = 50 := rfl
theorem sec2_c25_first : sec2_c25.head? = some "a" := rfl
theorem sec2_c25_last : sec2_c25.getLast? = some "2" := rfl
def sec2_c26 : List String := ["27", "where", "we", "demand", "Y", "w", "Y", "w", "for", "real", "diffeomorphisms", "of", "the", "x1", "x2", "plane", "The", "corresponding", "Laurent", "modes", "Ln", "w", "n", "1", "w", "L", "n", "w", "n", "1", "w", "2", "28", "for", "n", "Z", "obey", "two", "copies", "of", "the", "Witt", "algebra", "Lm", "Ln", "m", "n", "Lm", "n", "L"]
theorem sec2_c26_len : sec2_c26.length = 50 := rfl
theorem sec2_c26_first : sec2_c26.head? = some "27" := rfl
theorem sec2_c26_last : sec2_c26.getLast? = some "L" := rfl
def sec2_c27 : List String := ["m", "L", "n", "m", "n", "L", "m", "n", "Ln", "L", "m", "0", "2", "29", "where", "the", "sl", "2", "C", "subalgebra", "is", "spanned", "by", "n", "1", "0", "1", "In", "terms", "of", "the", "standard", "presentation", "of", "the", "Lorentz", "generators", "we", "have", "1", "1", "1", "L", "1", "J1", "iJ2", "iK1", "K2", "L1", "J1"]
theorem sec2_c27_len : sec2_c27.length = 50 := rfl
theorem sec2_c27_first : sec2_c27.head? = some "m" := rfl
theorem sec2_c27_last : sec2_c27.getLast? = some "J1" := rfl
def sec2_c28 : List String := ["iJ2", "iK1", "K2", "L0", "J3", "iK3", "2", "2", "2", "1", "1", "1", "L", "0", "J3", "iK3", "L", "1", "J1", "iJ2", "iK1", "K2", "L", "1", "J1", "iJ2", "iK1", "K2", "2", "2", "2", "6", "2", "30", "where", "we", "have", "introduced", "notation", "for", "the", "boosts", "and", "rotation", "generators", "Ki", "Mi0", "1", "Ji", "ǫijk"]
theorem sec2_c28_len : sec2_c28.length = 50 := rfl
theorem sec2_c28_first : sec2_c28.head? = some "iJ2" := rfl
theorem sec2_c28_last : sec2_c28.getLast? = some "ǫijk" := rfl
def sec2_c29 : List String := ["M", "jk", "2", "2", "31", "which", "we", "will", "use", "in", "the", "following", "section", "From", "the", "way", "that", "we", "ve", "embedded", "the", "Riemann", "sphere", "into", "the", "lightcone", "of", "Minkowski", "space", "one", "might", "not", "expect", "these", "extra", "generators", "to", "be", "considered", "symmetries", "of", "our", "4D", "spacetime", "However", "in", "section", "3", "we", "will"]
theorem sec2_c29_len : sec2_c29.length = 50 := rfl
theorem sec2_c29_first : sec2_c29.head? = some "M" := rfl
theorem sec2_c29_last : sec2_c29.getLast? = some "will" := rfl
def sec2_c30 : List String := ["see", "that", "once", "we", "include", "gravity", "there", "is", "a", "larger", "class", "of", "spacetime", "symmetries", "to", "consider", "called", "asymptotic", "symmetries", "We", "will", "furthermore", "be", "able", "to", "define", "currents", "that", "obey", "these", "infinite", "dimensional", "symmetry", "algebras", "using", "the", "low", "energy", "dynamics", "of", "scattering", "2", "2", "Scattering", "States", "in", "Momentum", "Space", "In", "this"]
theorem sec2_c30_len : sec2_c30.length = 50 := rfl
theorem sec2_c30_first : sec2_c30.head? = some "see" := rfl
theorem sec2_c30_last : sec2_c30.getLast? = some "this" := rfl
def sec2_c31 : List String := ["section", "we", "review", "how", "the", "global", "symmetries", "are", "used", "to", "classify", "the", "single", "particle", "external", "states", "appearing", "as", "external", "states", "in", "the", "momentum", "space", "S", "matrix", "A", "good", "reference", "for", "this", "section", "is", "26", "The", "CCFT", "generalization", "of", "these", "methods", "which", "we", "will", "return", "to", "later", "is", "covered", "in", "27"]
theorem sec2_c31_len : sec2_c31.length = 50 := rfl
theorem sec2_c31_first : sec2_c31.head? = some "section" := rfl
theorem sec2_c31_last : sec2_c31.getLast? = some "27" := rfl
def sec2_c32 : List String := ["We", "will", "also", "use", "this", "as", "an", "opportunity", "to", "set", "up", "our", "spinor", "helicity", "conventions", "which", "follow", "5", "Single", "Particle", "States", "Single", "particle", "states", "are", "irreducible", "representations", "of", "the", "Poincare", "group", "The", "Poincare", "isometries", "should", "be", "unitarily", "realized", "on", "our", "4D", "Hilbert", "space", "1", "If", "we", "start", "with", "a", "state"]
theorem sec2_c32_len : sec2_c32.length = 50 := rfl
theorem sec2_c32_first : sec2_c32.head? = some "We" := rfl
theorem sec2_c32_last : sec2_c32.getLast? = some "state" := rfl
def sec2_c33 : List String := ["with", "four", "momentum", "pµ", "then", "we", "want", "U", "Λ", "pi", "Λpi", "2", "33", "In", "the", "standard", "construction", "the", "single", "particle", "states", "are", "built", "as", "induced", "representations", "of", "the", "little", "group", "which", "stabilizes", "a", "fixed", "reference", "on", "shell", "momentum", "Letting", "pµref", "m", "0", "0", "0", "pµref", "ω", "0", "0", "ω", "ωq"]
theorem sec2_c33_len : sec2_c33.length = 50 := rfl
theorem sec2_c33_first : sec2_c33.head? = some "with" := rfl
theorem sec2_c33_last : sec2_c33.getLast? = some "ωq" := rfl
def sec2_c34 : List String := ["µ", "0", "0", "2", "34", "for", "massive", "and", "massless", "fields", "respectively", "we", "can", "get", "to", "any", "other", "on", "shell", "momentum", "by", "an", "appropriate", "boost", "pµ", "Lµν", "p", "pνref", "2", "35", "Defining", "the", "state", "pi", "U", "L", "p", "pref", "i", "1", "2", "36", "The", "fact", "that", "the", "Poincare", "group", "is", "realized"]
theorem sec2_c34_len : sec2_c34.length = 50 := rfl
theorem sec2_c34_first : sec2_c34.head? = some "µ" := rfl
theorem sec2_c34_last : sec2_c34.getLast? = some "realized" := rfl
def sec2_c35 : List String := ["unitarily", "on", "the", "Hilbert", "space", "implies", "the", "generators", "Pµ", "Ji", "Ki", "are", "Hermitian", "which", "we", "note", "implies", "L", "i", "L", "i", "L", "i", "Li", "2", "32", "7", "we", "see", "that", "U", "Λ", "pi", "U", "Λ", "U", "L", "p", "pref", "i", "U", "L", "Λp", "U", "L", "1", "Λp", "ΛL", "p", "pref"]
theorem sec2_c35_len : sec2_c35.length = 50 := rfl
theorem sec2_c35_first : sec2_c35.head? = some "unitarily" := rfl
theorem sec2_c35_last : sec2_c35.getLast? = some "pref" := rfl
def sec2_c36 : List String := ["i", "2", "37", "where", "L", "1", "Λp", "ΛL", "p", "is", "in", "the", "little", "group", "stabilizing", "pµref", "while", "U", "L", "Λp", "takes", "us", "from", "pref", "i", "to", "Λpi", "reproducing", "the", "right", "side", "of", "2", "33", "We", "thus", "see", "how", "to", "build", "representations", "of", "the", "Lorentz", "group", "from", "representations", "of", "the", "little"]
theorem sec2_c36_len : sec2_c36.length = 50 := rfl
theorem sec2_c36_first : sec2_c36.head? = some "i" := rfl
theorem sec2_c36_last : sec2_c36.getLast? = some "little" := rfl
def sec2_c37 : List String := ["group", "The", "quadratic", "Casimirs", "of", "the", "Poincare", "group", "are", "the", "squares", "of", "the", "four", "momentum", "Pµ", "and", "the", "Pauli", "Lubanski", "pseudo", "vector", "1", "Wµ", "ǫµρσλ", "M", "ρσ", "P", "λ", "2", "2", "38", "Since", "these", "operators", "commute", "with", "all", "of", "the", "Poincare", "generators", "their", "eigenvalues", "will", "label", "our", "irreducible", "representations", "For"]
theorem sec2_c37_len : sec2_c37.length = 50 := rfl
theorem sec2_c37_first : sec2_c37.head? = some "group" := rfl
theorem sec2_c37_last : sec2_c37.getLast? = some "For" := rfl
def sec2_c38 : List String := ["massive", "fields", "the", "little", "group", "is", "just", "the", "rotations", "generated", "by", "the", "Ji", "The", "quadratic", "Casimirs", "evaluate", "to", "P", "2", "m2", "W", "2", "m2", "s", "s", "1", "2", "39", "for", "the", "spin", "s", "representation", "of", "SO", "3", "Meanwhile", "the", "m", "0", "little", "group", "is", "generated", "by", "J3", "J1", "K2", "J2"]
theorem sec2_c38_len : sec2_c38.length = 50 := rfl
theorem sec2_c38_first : sec2_c38.head? = some "massive" := rfl
theorem sec2_c38_last : sec2_c38.getLast? = some "J2" := rfl
def sec2_c39 : List String := ["K1", "L0", "L", "0", "L1", "L", "1", "2", "40", "whose", "algebra", "is", "isomorphic", "to", "the", "symmetries", "of", "the", "2", "plane", "ISO", "2", "The", "quadratic", "Casimirs", "are", "now", "P", "2", "0", "W", "2", "ω", "2", "J1", "K2", "2", "J2", "K1", "2", "ω", "2", "L1", "L", "1", "2", "41", "Excluding", "continuous", "spin"]
theorem sec2_c39_len : sec2_c39.length = 50 := rfl
theorem sec2_c39_first : sec2_c39.head? = some "K1" := rfl
theorem sec2_c39_last : sec2_c39.getLast? = some "spin" := rfl
def sec2_c40 : List String := ["representations", "amounts", "to", "demanding", "that", "the", "states", "transform", "trivially", "under", "the", "translation", "generators", "of", "ISO", "2", "These", "have", "W", "2", "0", "and", "are", "labeled", "by", "the", "U", "1", "rotation", "eigenvalue", "that", "corresponds", "to", "the", "helicity", "ℓ", "In", "what", "follows", "we", "will", "label", "the", "single", "particle", "states", "via", "coordinates", "suited", "to"]
theorem sec2_c40_len : sec2_c40.length = 50 := rfl
theorem sec2_c40_first : sec2_c40.head? = some "representations" := rfl
theorem sec2_c40_last : sec2_c40.getLast? = some "to" := rfl
def sec2_c41 : List String := ["their", "on", "shell", "momenta", "For", "instance", "for", "p2", "m2", "we", "use", "y", "z", "z", "i", "pi", "pµ", "m", "1", "y", "2", "zz", "z", "z", "i", "z", "z", "1", "y", "2", "zz", "2y", "2", "42", "where", "y", "z", "z", "are", "coordinates", "on", "the", "unit", "hyperboloid", "For", "p2", "0", "we", "will", "write"]
theorem sec2_c41_len : sec2_c41.length = 50 := rfl
theorem sec2_c41_first : sec2_c41.head? = some "their" := rfl
theorem sec2_c41_last : sec2_c41.getLast? = some "write" := rfl
def sec2_c42 : List String := ["pµ", "ωq", "µ", "w", "w", "ω", "w", "w", "i", "pi", "2", "43", "suppressing", "the", "spin", "helicity", "and", "mass", "labels", "We", "will", "mainly", "focus", "on", "the", "massless", "case", "in", "what", "follows", "In", "terms", "of", "this", "notation", "and", "restoring", "the", "helicity", "index", "we", "have", "L1", "ω", "0", "0", "ℓi", "L", "1", "ω"]
theorem sec2_c42_len : sec2_c42.length = 50 := rfl
theorem sec2_c42_first : sec2_c42.head? = some "pµ" := rfl
theorem sec2_c42_last : sec2_c42.getLast? = some "ω" := rfl
def sec2_c43 : List String := ["0", "0", "ℓi", "0", "L0", "L", "0", "ω", "0", "0", "ℓi", "ℓ", "ω", "0", "0", "ℓi", "8", "2", "44", "Free", "Field", "Expansions", "In", "the", "free", "theory", "one", "can", "build", "multi", "particle", "states", "from", "tensor", "products", "of", "these", "single", "particle", "states", "The", "Fock", "space", "is", "then", "constructed", "as", "a", "direct", "sum"]
theorem sec2_c43_len : sec2_c43.length = 50 := rfl
theorem sec2_c43_first : sec2_c43.head? = some "0" := rfl
theorem sec2_c43_last : sec2_c43.getLast? = some "sum" := rfl
def sec2_c44 : List String := ["of", "these", "n", "particle", "sectors", "If", "one", "assumes", "the", "interactions", "die", "off", "fast", "enough", "with", "separation", "then", "the", "asymptotic", "initial", "and", "final", "states", "should", "be", "described", "by", "those", "of", "the", "free", "theory", "2", "The", "overlap", "between", "preparing", "a", "fixed", "multi", "particle", "in", "state", "and", "it", "evolving", "to", "a", "fixed", "multi"]
theorem sec2_c44_len : sec2_c44.length = 50 := rfl
theorem sec2_c44_first : sec2_c44.head? = some "of" := rfl
theorem sec2_c44_last : sec2_c44.getLast? = some "multi" := rfl
def sec2_c45 : List String := ["particle", "out", "state", "is", "given", "by", "the", "S", "matrix", "hout", "S", "ini", "ini", "a", "p1", "a", "pm", "0i", "outi", "a", "pm", "1", "a", "pn", "0i", "2", "45", "which", "will", "be", "our", "central", "object", "of", "study", "In", "quantum", "field", "theory", "S", "matrix", "elements", "are", "typically", "computed", "using", "the", "LSZ", "formalism", "starting"]
theorem sec2_c45_len : sec2_c45.length = 50 := rfl
theorem sec2_c45_first : sec2_c45.head? = some "particle" := rfl
theorem sec2_c45_last : sec2_c45.getLast? = some "starting" := rfl
def sec2_c46 : List String := ["from", "Fourier", "transforms", "of", "time", "ordered", "correlators", "and", "taking", "residues", "as", "the", "momenta", "go", "on", "shell", "Its", "derivation", "starts", "by", "extracting", "the", "creation", "and", "annihilation", "operators", "using", "an", "inner", "product", "of", "the", "free", "plane", "wave", "solutions", "and", "the", "field", "operator", "on", "early", "and", "late", "time", "slices", "This", "starting", "point", "will"]
theorem sec2_c46_len : sec2_c46.length = 50 := rfl
theorem sec2_c46_first : sec2_c46.head? = some "from" := rfl
theorem sec2_c46_last : sec2_c46.getLast? = some "will" := rfl
def sec2_c47 : List String := ["be", "used", "to", "generalize", "to", "other", "wavepackets", "for", "the", "external", "scattering", "states", "in", "what", "follows", "We", "will", "go", "through", "the", "ingredients", "needed", "for", "the", "massless", "spin", "1", "and", "spin", "2", "cases", "here", "The", "Maxwell", "and", "Einstein", "Hilbert", "actions", "are", "given", "by", "Z", "Z", "1", "1", "µν", "4", "2", "46", "SEM"]
theorem sec2_c47_len : sec2_c47.length = 50 := rfl
theorem sec2_c47_first : sec2_c47.head? = some "be" := rfl
theorem sec2_c47_last : sec2_c47.getLast? = some "SEM" := rfl
def sec2_c48 : List String := ["2", "d", "x", "gFµν", "F", "SEH", "d4", "x", "gR", "4e", "4κ", "in", "terms", "of", "the", "field", "strength", "Fµν", "µ", "Aν", "ν", "Aµ", "and", "Ricci", "scalar", "Here", "κ", "32πG", "The", "linearized", "source", "free", "equations", "of", "motion", "take", "the", "form", "2Aµ", "µ", "ν", "Aν", "0", "σ", "ν", "hσµ", "σ", "µ", "hσν", "µ"]
theorem sec2_c48_len : sec2_c48.length = 50 := rfl
theorem sec2_c48_first : sec2_c48.head? = some "2" := rfl
theorem sec2_c48_last : sec2_c48.getLast? = some "µ" := rfl
def sec2_c49 : List String := ["ν", "h", "2hµν", "0", "2", "47", "where", "we", "have", "expanded", "gµν", "ηµν", "hµν", "The", "corresponding", "field", "operators", "then", "have", "the", "following", "free", "mode", "expansions", "X", "Z", "d3", "k", "1", "α", "ik", "X", "α", "ik", "X", "A", "µ", "X", "e", "ǫ", "a", "e", "ǫ", "a", "e", "α", "µ", "µ", "α", "3"]
theorem sec2_c49_len : sec2_c49.length = 50 := rfl
theorem sec2_c49_first : sec2_c49.head? = some "ν" := rfl
theorem sec2_c49_last : sec2_c49.getLast? = some "3" := rfl
def sec2_c50 : List String := ["2k", "0", "2π", "α", "2", "48", "X", "Z", "d3", "k", "1", "α", "ik", "X", "α", "ik", "X", "ǫ", "aα", "e", "ǫµν", "aα", "e", "h", "µν", "X", "κ", "2π", "3", "2k", "0", "µν", "α", "where", "for", "momentum", "k", "µ", "ωq", "µ", "we", "use", "the", "polarization", "vectors", "1", "ǫµ", "w", "q", "µ"]
theorem sec2_c50_len : sec2_c50.length = 50 := rfl
theorem sec2_c50_first : sec2_c50.head? = some "2k" := rfl
theorem sec2_c50_last : sec2_c50.getLast? = some "µ" := rfl
def sec2_c51 : List String := ["2", "1", "ǫµ", "w", "q", "µ", "2", "2", "49", "µ", "ν", "and", "ǫµν", "ǫ", "ǫ", "Since", "spinor", "helicity", "variables", "often", "appear", "in", "the", "celestial", "amplitudes", "literature", "let", "us", "briefly", "comment", "on", "our", "conventions", "Using", "2", "11", "to", "go", "from", "four", "vectors", "to", "bi", "spinors", "2", "Long", "range", "interactions", "that", "spoil"]
theorem sec2_c51_len : sec2_c51.length = 50 := rfl
theorem sec2_c51_first : sec2_c51.head? = some "2" := rfl
theorem sec2_c51_last : sec2_c51.getLast? = some "spoil" := rfl
def sec2_c52 : List String := ["this", "are", "tied", "to", "the", "IR", "divergences", "we", "will", "study", "in", "the", "following", "section", "9", "k", "ωq", "µ", "maps", "to", "kaa", "k", "a", "hk", "a", "k", "a", "2ω", "w", "1", "a", "hk", "a", "2ω", "w", "1", "2", "50", "a", "where", "indices", "are", "raised", "and", "lowered", "with", "the", "Levi", "Civita", "tensor"]
theorem sec2_c52_len : sec2_c52.length = 50 := rfl
theorem sec2_c52_first : sec2_c52.head? = some "this" := rfl
theorem sec2_c52_last : sec2_c52.getLast? = some "tensor" := rfl
def sec2_c53 : List String := ["The", "polarization", "vectors", "2", "49", "match", "the", "more", "general", "hk", "σ", "µ", "r", "hr", "σ", "µ", "k", "ǫ", "ǫ", "2", "51", "2hrki", "2", "rk", "for", "the", "choice", "of", "reference", "spinor", "r", "a", "1", "0", "Our", "choice", "of", "normalization", "is", "such", "that", "the", "mode", "operators", "obey", "the", "following", "commutation", "relations", "aα"]
theorem sec2_c53_len : sec2_c53.length = 50 := rfl
theorem sec2_c53_first : sec2_c53.head? = some "The" := rfl
theorem sec2_c53_last : sec2_c53.getLast? = some "aα" := rfl
def sec2_c54 : List String := ["p", "a", "α", "p", "2ωp", "2π", "3", "δα", "α", "δ", "3", "p", "p", "2", "52", "These", "creation", "annihilation", "operators", "can", "be", "extracted", "from", "the", "mode", "expansions", "by", "taking", "an", "inner", "product", "with", "the", "corresponding", "plane", "wave", "solution", "For", "example", "a", "p", "i", "A", "ǫ", "eip", "X", "and", "similarly", "for", "spin"]
theorem sec2_c54_len : sec2_c54.length = 50 := rfl
theorem sec2_c54_first : sec2_c54.head? = some "p" := rfl
theorem sec2_c54_last : sec2_c54.getLast? = some "spin" := rfl
def sec2_c55 : List String := ["2", "where", "the", "inner", "product", "is", "given", "by", "Z", "A", "A", "i", "dΣµ", "Aν", "µ", "A", "ν", "ν", "Aµ", "A", "A", "Z", "h", "h", "i", "dΣρ", "hµν", "ρ", "h", "µν", "2", "µ", "hρν", "h", "h", "2", "53", "2", "54", "restricting", "to", "trace", "free", "spin", "2", "perturbations", "We", "will", "be", "applying"]
theorem sec2_c55_len : sec2_c55.length = 50 := rfl
theorem sec2_c55_first : sec2_c55.head? = some "2" := rfl
theorem sec2_c55_last : sec2_c55.getLast? = some "applying" := rfl
def sec2_c56 : List String := ["the", "same", "procedure", "with", "modified", "wavepackets", "when", "we", "set", "up", "our", "holographic", "dictionary", "in", "section", "4", "This", "brings", "us", "to", "a", "comment", "on", "the", "SL", "2", "C", "representations", "of", "these", "local", "operators", "Because", "the", "Lorentz", "group", "is", "non", "compact", "there", "are", "no", "faithful", "finite", "dimensional", "unitary", "representations", "This", "does", "not"]
theorem sec2_c56_len : sec2_c56.length = 50 := rfl
theorem sec2_c56_first : sec2_c56.head? = some "the" := rfl
theorem sec2_c56_last : sec2_c56.getLast? = some "not" := rfl
def sec2_c57 : List String := ["prevent", "us", "from", "the", "single", "particle", "states", "forming", "a", "unitary", "representation", "since", "those", "are", "infinite", "dimensional", "representations", "induced", "from", "finite", "dimensional", "representations", "of", "the", "little", "group", "However", "the", "vector", "indices", "on", "our", "field", "operators", "do", "transform", "under", "finite", "dimensional", "non", "unitary", "representations", "The", "reconciliation", "of", "how", "both", "these", "representations", "can"]
theorem sec2_c57_len : sec2_c57.length = 50 := rfl
theorem sec2_c57_first : sec2_c57.head? = some "prevent" := rfl
theorem sec2_c57_last : sec2_c57.getLast? = some "can" := rfl
def sec2_c58 : List String := ["appear", "in", "our", "operator", "mode", "expansion", "boils", "down", "to", "gauge", "invariance", "The", "ISO", "2", "translations", "shift", "the", "polarization", "vector", "parallel", "to", "k", "µ", "while", "the", "single", "particle", "states", "transformed", "trivially", "under", "these", "generators", "This", "amounts", "to", "U", "Λ", "A", "µ", "x", "U", "1", "Λ", "Λνµ", "A", "ν", "Λx", "µ", "Ω"]
theorem sec2_c58_len : sec2_c58.length = 50 := rfl
theorem sec2_c58_first : sec2_c58.head? = some "appear" := rfl
theorem sec2_c58_last : sec2_c58.getLast? = some "Ω" := rfl
def sec2_c59 : List String := ["x", "Λ", "2", "55", "In", "the", "end", "our", "S", "matrix", "elements", "are", "gauge", "invariant", "so", "that", "everything", "is", "consistent", "We", "will", "take", "advantage", "of", "this", "when", "we", "construct", "convenient", "gauge", "representatives", "of", "the", "conformal", "primaries", "in", "section", "4", "Curiously", "the", "gauge", "transformations", "2", "55", "are", "indeed", "large", "in", "the", "asymptotic"]
theorem sec2_c59_len : sec2_c59.length = 50 := rfl
theorem sec2_c59_first : sec2_c59.head? = some "x" := rfl
theorem sec2_c59_last : sec2_c59.getLast? = some "asymptotic" := rfl
def sec2_c60 : List String := ["symmetry", "sense", "28", "that", "we", "will", "study", "in", "the", "next", "section", "10", "2", "3", "Data", "at", "the", "Conformal", "Boundary", "When", "setting", "up", "the", "scattering", "problem", "in", "position", "space", "we", "want", "to", "specify", "field", "configurations", "on", "early", "and", "late", "time", "Cauchy", "surfaces", "An", "important", "step", "is", "to", "understand", "the", "causal", "structure"]
theorem sec2_c60_len : sec2_c60.length = 50 := rfl
theorem sec2_c60_first : sec2_c60.head? = some "symmetry" := rfl
theorem sec2_c60_last : sec2_c60.getLast? = some "structure" := rfl
def sec2_c61 : List String := ["of", "Minkowski", "space", "We", "will", "see", "that", "there", "are", "different", "notions", "of", "infinity", "In", "particular", "the", "conformal", "boundary", "includes", "null", "components", "where", "we", "will", "specify", "the", "free", "data", "for", "massless", "excitations", "We", "can", "see", "this", "as", "follows", "Starting", "from", "the", "retarded", "and", "advanced", "time", "coordinates", "u", "t", "r", "v", "t"]
theorem sec2_c61_len : sec2_c61.length = 50 := rfl
theorem sec2_c61_first : sec2_c61.head? = some "of" := rfl
theorem sec2_c61_last : sec2_c61.getLast? = some "t" := rfl
def sec2_c62 : List String := ["r", "2", "56", "v", "tan", "V", "2", "57", "we", "can", "introducing", "rescaled", "coordinates", "u", "tan", "U", "so", "that", "the", "spacetime", "is", "spanned", "by", "U", "V", "π2", "π2", "The", "metric", "in", "the", "new", "timelike", "and", "radial", "coordinates", "T", "U", "V", "R", "V", "U", "2", "58", "is", "conformally", "related", "to", "a", "patch"]
theorem sec2_c62_len : sec2_c62.length = 50 := rfl
theorem sec2_c62_first : sec2_c62.head? = some "r" := rfl
theorem sec2_c62_last : sec2_c62.getLast? = some "patch" := rfl
def sec2_c63 : List String := ["of", "S", "3", "R", "ds2", "Ω", "2", "dT", "2", "dR2", "2", "sin2", "Rγz", "z", "dzdz", "Ω2", "4", "cos2", "U", "cos2", "V", "2", "59", "The", "conformally", "rescaled", "metric", "Ω2", "ds2", "captures", "the", "causal", "structure", "of", "the", "original", "spacetime", "The", "following", "points", "in", "the", "R", "T", "plane", "play", "a", "special", "role", "Massive"]
theorem sec2_c63_len : sec2_c63.length = 50 := rfl
theorem sec2_c63_first : sec2_c63.head? = some "of" := rfl
theorem sec2_c63_last : sec2_c63.getLast? = some "Massive" := rfl
def sec2_c64 : List String := ["particles", "follow", "trajectories", "that", "begin", "at", "past", "timelike", "infinity", "i", "at", "R", "T", "0", "π", "and", "end", "at", "future", "timelike", "infinity", "i", "at", "R", "T", "0", "π", "Massless", "trajectories", "begin", "at", "past", "null", "infinity", "I", "parameterized", "by", "U", "π2", "V", "π2", "π2", "and", "end", "at", "future", "null", "infinity", "I", "parameterized"]
theorem sec2_c64_len : sec2_c64.length = 50 := rfl
theorem sec2_c64_first : sec2_c64.head? = some "particles" := rfl
theorem sec2_c64_last : sec2_c64.getLast? = some "parameterized" := rfl
def sec2_c65 : List String := ["by", "V", "π2", "U", "π2", "π2", "Spacelike", "geodesics", "limit", "to", "spatial", "infinity", "i0", "at", "R", "T", "π", "0", "The", "Penrose", "diagram", "for", "Minkowski", "space", "is", "illustrated", "in", "figure", "1", "Massless", "trajectories", "move", "on", "45", "diagonals", "Typically", "one", "would", "draw", "only", "the", "right", "half", "of", "the", "figure", "and", "there", "would", "then"]
theorem sec2_c65_len : sec2_c65.length = 50 := rfl
theorem sec2_c65_first : sec2_c65.head? = some "by" := rfl
theorem sec2_c65_last : sec2_c65.getLast? = some "then" := rfl
def sec2_c66 : List String := ["be", "an", "S", "2", "over", "each", "point", "in", "the", "r", "t", "plane", "aside", "from", "the", "locus", "r", "0", "Here", "we", "ve", "shown", "both", "the", "north", "and", "south", "poles", "of", "this", "transverse", "S", "2", "since", "the", "antipodal", "matching", "condition", "across", "spatial", "infinity", "will", "play", "an", "important", "role", "in", "what", "follows", "11"]
theorem sec2_c66_len : sec2_c66.length = 50 := rfl
theorem sec2_c66_first : sec2_c66.head? = some "be" := rfl
theorem sec2_c66_last : sec2_c66.getLast? = some "11" := rfl
def sec2_c67 : List String := ["z", "i", "u", "I", "i0", "v", "I", "i", "Figure", "1", "Penrose", "diagram", "for", "Minkowski", "space", "Massive", "particles", "enter", "and", "exit", "at", "past", "i", "and", "future", "i", "timelike", "infinity", "Massless", "excitations", "enter", "and", "exit", "at", "past", "I", "and", "future", "I", "null", "infinity", "Meanwhile", "the", "boundary", "of", "a", "Cauchy", "slice", "will", "limit"]
theorem sec2_c67_len : sec2_c67.length = 50 := rfl
theorem sec2_c67_first : sec2_c67.head? = some "z" := rfl
theorem sec2_c67_last : sec2_c67.getLast? = some "limit" := rfl
def sec2_c68 : List String := ["to", "spatial", "infinity", "i0", "The", "conformal", "compactification", "will", "inform", "our", "coordinate", "choices", "in", "what", "follows", "To", "capture", "outgoing", "radiative", "data", "near", "future", "null", "infinity", "we", "use", "retarded", "radial", "coordinates", "u", "r", "z", "z", "z", "z", "z", "z", "1", "zz", "µ", "2", "60", "X", "u", "r", "r", "ir", "r", "1", "zz"]
theorem sec2_c68_len : sec2_c68.length = 50 := rfl
theorem sec2_c68_first : sec2_c68.head? = some "to" := rfl
theorem sec2_c68_last : sec2_c68.getLast? = some "zz" := rfl
def sec2_c69 : List String := ["1", "zz", "1", "zz", "for", "which", "the", "flat", "metric", "2", "1", "takes", "the", "form", "ds2", "du2", "2dudr", "2r", "2", "γz", "z", "dzdz", "γz", "z", "2", "1", "zz", "2", "2", "61", "where", "γz", "z", "is", "the", "round", "sphere", "metric", "in", "stereographic", "coordinates", "for", "the", "Riemann", "sphere", "z", "eiφ", "tan", "2θ", "Meanwhile"]
theorem sec2_c69_len : sec2_c69.length = 50 := rfl
theorem sec2_c69_first : sec2_c69.head? = some "1" := rfl
theorem sec2_c69_last : sec2_c69.getLast? = some "Meanwhile" := rfl
def sec2_c70 : List String := ["near", "past", "null", "infinity", "we", "use", "the", "advanced", "time", "coordinate", "v", "t", "r", "and", "an", "antipodally", "identified", "S", "2", "coordinate", "z", "7", "1z", "for", "reasons", "we", "will", "motivate", "in", "the", "following", "section", "This", "S", "2", "cross", "section", "of", "null", "infinity", "is", "the", "celestial", "sphere", "In", "the", "previous", "section", "we", "saw"]
theorem sec2_c70_len : sec2_c70.length = 50 := rfl
theorem sec2_c70_first : sec2_c70.head? = some "near" := rfl
theorem sec2_c70_last : sec2_c70.getLast? = some "saw" := rfl
def sec2_c71 : List String := ["that", "single", "particle", "states", "for", "massless", "particles", "are", "specified", "by", "a", "direction", "and", "an", "energy", "We", "will", "now", "see", "how", "this", "maps", "to", "the", "conformal", "boundary", "Starting", "from", "the", "mode", "expansions", "2", "48", "we", "can", "approach", "future", "null", "infinity", "by", "holding", "u", "fixed", "as", "we", "take", "r", "to", "infinity", "The"]
theorem sec2_c71_len : sec2_c71.length = 50 := rfl
theorem sec2_c71_first : sec2_c71.head? = some "that" := rfl
theorem sec2_c71_last : sec2_c71.getLast? = some "The" := rfl
def sec2_c72 : List String := ["rapidly", "oscillating", "phase", "localizes", "the", "direction", "in", "momentum", "to", "be", "parallel", "to", "the", "position", "space", "direction", "towards", "which", "the", "particle", "scatters", "0", "lim", "sin", "θeiωq", "r", "1", "cos", "θ", "r", "i", "δ", "θ", "O", "ωq", "0", "r", "2", "0", "ωq", "r", "so", "that", "the", "field", "operators", "in", "this", "limit", "take"]
theorem sec2_c72_len : sec2_c72.length = 50 := rfl
theorem sec2_c72_first : sec2_c72.head? = some "rapidly" := rfl
theorem sec2_c72_last : sec2_c72.getLast? = some "take" := rfl
def sec2_c73 : List String := ["the", "form", "Z", "i", "h", "ie", "dω", "a", "ω", "z", "z", "e", "iω", "1", "z", "z", "u", "a", "ω", "z", "z", "eiω", "1", "z", "z", "u", "lim", "A", "z", "r", "2", "2π", "2", "0", "12", "2", "62", "2", "63", "and", "iκ", "1", "1", "lim", "h", "zz", "2", "r", "r", "2π"]
theorem sec2_c73_len : sec2_c73.length = 50 := rfl
theorem sec2_c73_first : sec2_c73.head? = some "the" := rfl
theorem sec2_c73_last : sec2_c73.getLast? = some "2π" := rfl
def sec2_c74 : List String := ["1", "zz", "Z", "0", "i", "h", "dω", "a", "ω", "z", "z", "e", "iω", "1", "z", "z", "u", "a", "ω", "z", "z", "eiω", "1", "z", "z", "u", "2", "64", "We", "thus", "see", "that", "we", "can", "create", "a", "state", "of", "definite", "energy", "by", "Fourier", "transforming", "along", "the", "u", "direction", "Z", "Z", "1"]
theorem sec2_c74_len : sec2_c74.length = 50 := rfl
theorem sec2_c74_first : sec2_c74.head? = some "1" := rfl
theorem sec2_c74_last : sec2_c74.getLast? = some "1" := rfl
def sec2_c75 : List String := ["iω", "1", "z", "z", "u", "due", "h0", "A", "z", "hp", "2", "lim", "dueiω", "1", "z", "z", "u", "h0", "h", "zz", "2", "65", "hp", "1", "lim", "r", "r", "r", "where", "pµ", "ωqµ", "z", "z", "For", "massive", "fields", "there", "is", "a", "similar", "saddle", "point", "one", "can", "take", "29", "If", "we", "resolve", "timelike"]
theorem sec2_c75_len : sec2_c75.length = 50 := rfl
theorem sec2_c75_first : sec2_c75.head? = some "iω" := rfl
theorem sec2_c75_last : sec2_c75.getLast? = some "timelike" := rfl
def sec2_c76 : List String := ["infinity", "with", "hyperboloids", "of", "constant", "X", "2", "then", "massive", "particles", "with", "momenta", "p2", "m2", "will", "asymptote", "to", "trajectories", "that", "where", "p", "x", "Exercise", "This", "exercise", "will", "use", "the", "machinery", "we", "ve", "reviewed", "here", "to", "anticipate", "some", "of", "the", "tools", "that", "will", "appear", "in", "later", "sections", "a", "Identify", "the", "generators", "of"]
theorem sec2_c76_len : sec2_c76.length = 50 := rfl
theorem sec2_c76_first : sec2_c76.head? = some "infinity" := rfl
theorem sec2_c76_last : sec2_c76.getLast? = some "of" := rfl
def sec2_c77 : List String := ["SL", "2", "C", "that", "stabilizes", "the", "null", "ray", "in", "momentum", "space", "pµ", "αq", "µ", "0", "0", "α", "0", "2", "66", "Write", "down", "the", "commutation", "relations", "for", "this", "subgroup", "b", "Starting", "from", "the", "helicity", "basis", "states", "2", "43", "let", "us", "construct", "the", "superposition", "Z", "0", "0", "ℓi", "dωω", "1", "ω", "0"]
theorem sec2_c77_len : sec2_c77.length = 50 := rfl
theorem sec2_c77_first : sec2_c77.head? = some "SL" := rfl
theorem sec2_c77_last : sec2_c77.getLast? = some "0" := rfl
def sec2_c78 : List String := ["0", "ℓi", "2", "67", "0", "How", "do", "the", "generators", "of", "the", "subgroup", "in", "part", "a", "act", "on", "this", "state", "Evaluate", "the", "inner", "product", "h", "z", "z", "ℓ", "z", "z", "ℓi", "for", "1", "iR", "c", "Now", "consider", "the", "action", "of", "the", "remaining", "Poincare", "generators", "on", "the", "state", "0", "0", "ℓi", "We"]
theorem sec2_c78_len : sec2_c78.length = 50 := rfl
theorem sec2_c78_first : sec2_c78.head? = some "0" := rfl
theorem sec2_c78_last : sec2_c78.getLast? = some "We" := rfl
def sec2_c79 : List String := ["call", "a", "state", "quasi", "primary", "if", "it", "is", "an", "eigenstate", "of", "L0", "and", "L", "0", "that", "is", "annihilated", "by", "L1", "and", "L", "1", "For", "what", "values", "of", "are", "there", "other", "states", "in", "this", "multiplet", "that", "are", "also", "quasi", "primary", "d", "Write", "down", "the", "corresponding", "position", "space", "wavefunction", "φ", "X", "w"]
theorem sec2_c79_len : sec2_c79.length = 50 := rfl
theorem sec2_c79_first : sec2_c79.head? = some "call" := rfl
theorem sec2_c79_last : sec2_c79.getLast? = some "w" := rfl
def sec2_c80 : List String := ["w", "for", "the", "ℓ", "0", "case", "How", "does", "it", "behave", "at", "large", "r", "and", "fixed", "u", "Repeat", "for", "fixed", "v", "Show", "that", "under", "X", "µ", "7", "Λµν", "X", "ν", "w", "7", "aw", "b", "cw", "d", "the", "wavefunction", "transforms", "as", "aw", "b", "a", "w", "b", "cw", "d", "2", "φ", "X", "µ"]
theorem sec2_c80_len : sec2_c80.length = 50 := rfl
theorem sec2_c80_first : sec2_c80.head? = some "w" := rfl
theorem sec2_c80_last : sec2_c80.getLast? = some "µ" := rfl
def sec2_c81 : List String := ["w", "w", "φ", "Λµν", "X", "ν", "cw", "d", "c", "w", "d", "2", "68", "2", "69", "Can", "you", "write", "a", "wavefunction", "with", "the", "same", "transformation", "law", "that", "satisfies", "the", "massive", "KleinGordon", "equation", "13"]
theorem sec2_c81_len : sec2_c81.length = 32 := rfl
theorem sec2_c81_first : sec2_c81.head? = some "w" := rfl
theorem sec2_c81_last : sec2_c81.getLast? = some "13" := rfl
def sec2_b1 : List String := sec2_c1 ++ sec2_c2 ++ sec2_c3 ++ sec2_c4 ++ sec2_c5 ++ sec2_c6 ++ sec2_c7 ++ sec2_c8 ++ sec2_c9 ++ sec2_c10 ++ sec2_c11 ++ sec2_c12 ++ sec2_c13 ++ sec2_c14 ++ sec2_c15 ++ sec2_c16 ++ sec2_c17 ++ sec2_c18 ++ sec2_c19 ++ sec2_c20 ++ sec2_c21 ++ sec2_c22 ++ sec2_c23 ++ sec2_c24 ++ sec2_c25
theorem sec2_b1_len : sec2_b1.length = 1250 := by simp only [sec2_b1, List.length_append, sec2_c1_len, sec2_c2_len, sec2_c3_len, sec2_c4_len, sec2_c5_len, sec2_c6_len, sec2_c7_len, sec2_c8_len, sec2_c9_len, sec2_c10_len, sec2_c11_len, sec2_c12_len, sec2_c13_len, sec2_c14_len, sec2_c15_len, sec2_c16_len, sec2_c17_len, sec2_c18_len, sec2_c19_len, sec2_c20_len, sec2_c21_len, sec2_c22_len, sec2_c23_len, sec2_c24_len, sec2_c25_len]
def sec2_b2 : List String := sec2_c26 ++ sec2_c27 ++ sec2_c28 ++ sec2_c29 ++ sec2_c30 ++ sec2_c31 ++ sec2_c32 ++ sec2_c33 ++ sec2_c34 ++ sec2_c35 ++ sec2_c36 ++ sec2_c37 ++ sec2_c38 ++ sec2_c39 ++ sec2_c40 ++ sec2_c41 ++ sec2_c42 ++ sec2_c43 ++ sec2_c44 ++ sec2_c45 ++ sec2_c46 ++ sec2_c47 ++ sec2_c48 ++ sec2_c49 ++ sec2_c50
theorem sec2_b2_len : sec2_b2.length = 1250 := by simp only [sec2_b2, List.length_append, sec2_c26_len, sec2_c27_len, sec2_c28_len, sec2_c29_len, sec2_c30_len, sec2_c31_len, sec2_c32_len, sec2_c33_len, sec2_c34_len, sec2_c35_len, sec2_c36_len, sec2_c37_len, sec2_c38_len, sec2_c39_len, sec2_c40_len, sec2_c41_len, sec2_c42_len, sec2_c43_len, sec2_c44_len, sec2_c45_len, sec2_c46_len, sec2_c47_len, sec2_c48_len, sec2_c49_len, sec2_c50_len]
def sec2_b3 : List String := sec2_c51 ++ sec2_c52 ++ sec2_c53 ++ sec2_c54 ++ sec2_c55 ++ sec2_c56 ++ sec2_c57 ++ sec2_c58 ++ sec2_c59 ++ sec2_c60 ++ sec2_c61 ++ sec2_c62 ++ sec2_c63 ++ sec2_c64 ++ sec2_c65 ++ sec2_c66 ++ sec2_c67 ++ sec2_c68 ++ sec2_c69 ++ sec2_c70 ++ sec2_c71 ++ sec2_c72 ++ sec2_c73 ++ sec2_c74 ++ sec2_c75
theorem sec2_b3_len : sec2_b3.length = 1250 := by simp only [sec2_b3, List.length_append, sec2_c51_len, sec2_c52_len, sec2_c53_len, sec2_c54_len, sec2_c55_len, sec2_c56_len, sec2_c57_len, sec2_c58_len, sec2_c59_len, sec2_c60_len, sec2_c61_len, sec2_c62_len, sec2_c63_len, sec2_c64_len, sec2_c65_len, sec2_c66_len, sec2_c67_len, sec2_c68_len, sec2_c69_len, sec2_c70_len, sec2_c71_len, sec2_c72_len, sec2_c73_len, sec2_c74_len, sec2_c75_len]
def sec2_b4 : List String := sec2_c76 ++ sec2_c77 ++ sec2_c78 ++ sec2_c79 ++ sec2_c80 ++ sec2_c81
theorem sec2_b4_len : sec2_b4.length = 282 := by simp only [sec2_b4, List.length_append, sec2_c76_len, sec2_c77_len, sec2_c78_len, sec2_c79_len, sec2_c80_len, sec2_c81_len]
def sec2 : List String := sec2_b1 ++ sec2_b2 ++ sec2_b3 ++ sec2_b4
theorem sec2_count : sec2.length = 4032 := by simp only [sec2, List.length_append, sec2_b1_len, sec2_b2_len, sec2_b3_len, sec2_b4_len]

-- 3 Symmetry Enhancements (3901 tokens, 79 chunks)
def sec3_c1 : List String := ["3", "Symmetry", "Enhancements", "We", "are", "now", "ready", "to", "see", "how", "the", "symmetry", "algebras", "we", "studied", "in", "the", "previous", "section", "get", "enhanced", "when", "we", "include", "gravity", "The", "book", "19", "is", "a", "comprehensive", "reference", "for", "the", "IR", "investigations", "leading", "to", "celestial", "holography", "Here", "we", "will", "focus", "on", "the", "gravitational", "examples", "and", "follow"]
theorem sec3_c1_len : sec3_c1.length = 50 := rfl
theorem sec3_c1_first : sec3_c1.head? = some "3" := rfl
theorem sec3_c1_last : sec3_c1.getLast? = some "follow" := rfl
def sec3_c2 : List String := ["the", "conventions", "in", "20", "3", "1", "Asymptotic", "Symmetries", "Let", "us", "start", "by", "writing", "the", "Poincare", "generators", "in", "the", "Bondi", "coordinates", "u", "r", "z", "z", "introduced", "in", "2", "60", "We", "have", "u", "1", "u", "u", "z", "Y", "z", "D", "z", "Dz", "Y", "z", "z", "u", "r", "Dz", "Y", "z", "r", "Dz"]
theorem sec3_c2_len : sec3_c2.length = 50 := rfl
theorem sec3_c2_first : sec3_c2.head? = some "the" := rfl
theorem sec3_c2_last : sec3_c2.getLast? = some "Dz" := rfl
def sec3_c3 : List String := ["Y", "z", "u", "c", "c", "2r", "2r", "2", "2", "1", "z", "f", "u", "D", "f", "z", "D", "z", "f", "z", "D", "z", "Dz", "f", "r", "r", "ξ", "1", "where", "f0", "1", "f1", "z", "z", "i", "z", "z", "1", "zz", "f2", "f3", "1", "zz", "1", "zz", "1", "zz", "3", "1", "3"]
theorem sec3_c3_len : sec3_c3.length = 50 := rfl
theorem sec3_c3_first : sec3_c3.head? = some "Y" := rfl
theorem sec3_c3_last : sec3_c3.getLast? = some "3" := rfl
def sec3_c4 : List String := ["2", "are", "the", "global", "translations", "Y12z", "iz", "Y03z", "z", "Y13z", "12", "1", "z", "2", "Y02z", "2i", "1", "z", "2", "Y23z", "2i", "1", "z", "2", "Y01z", "21", "1", "z", "2", "3", "3", "are", "the", "global", "Lorentz", "transformations", "and", "DA", "are", "covariant", "derivatives", "on", "the", "unit", "S", "2", "Now", "we", "recall", "from"]
theorem sec3_c4_len : sec3_c4.length = 50 := rfl
theorem sec3_c4_first : sec3_c4.head? = some "2" := rfl
theorem sec3_c4_last : sec3_c4.getLast? = some "from" := rfl
def sec3_c5 : List String := ["our", "discussion", "of", "conformal", "isometries", "of", "the", "2", "plane", "that", "in", "that", "context", "there", "was", "a", "natural", "generalization", "from", "global", "SL", "2", "C", "generators", "to", "local", "conformal", "killing", "vectors", "To", "check", "that", "the", "complex", "w", "plane", "we", "embedded", "in", "the", "lightcone", "via", "2", "24", "naturally", "maps", "to", "the", "celestial", "sphere"]
theorem sec3_c5_len : sec3_c5.length = 50 := rfl
theorem sec3_c5_first : sec3_c5.head? = some "our" := rfl
theorem sec3_c5_last : sec3_c5.getLast? = some "sphere" := rfl
def sec3_c6 : List String := ["we", "note", "that", "the", "future", "light", "cone", "of", "the", "origin", "in", "Bondi", "coordinates", "is", "given", "by", "u", "0", "The", "large", "r", "limit", "can", "be", "thought", "of", "as", "a", "different", "choice", "of", "cross", "section", "3", "It", "is", "quick", "to", "check", "that", "the", "ξ", "Y", "is", "tangent", "to", "this", "lightcone", "Meanwhile", "we"]
theorem sec3_c6_len : sec3_c6.length = 50 := rfl
theorem sec3_c6_first : sec3_c6.head? = some "we" := rfl
theorem sec3_c6_last : sec3_c6.getLast? = some "we" := rfl
def sec3_c7 : List String := ["note", "that", "the", "r", "r", "term", "is", "what", "gives", "us", "an", "isometry", "in", "4D", "as", "opposed", "to", "only", "a", "conformal", "isometry", "in", "2D", "for", "the", "case", "of", "boosts", "where", "DA", "Y", "A", "6", "0", "So", "what", "would", "happen", "if", "we", "tried", "to", "generalize", "Y", "z", "Yijz", "to", "Y", "z", "z"]
theorem sec3_c7_len : sec3_c7.length = 50 := rfl
theorem sec3_c7_first : sec3_c7.head? = some "note" := rfl
theorem sec3_c7_last : sec3_c7.getLast? = some "z" := rfl
def sec3_c8 : List String := ["Starting", "from", "the", "flat", "metric", "and", "taking", "a", "Lie", "derivative", "we", "find", "LξY", "η", "ru", "Dz3", "Y", "z", "dz", "2", "Dz", "3", "Y", "z", "dz", "2", "3", "3", "4", "Since", "null", "infinity", "is", "also", "the", "lightcone", "of", "spatial", "infinity", "we", "can", "also", "view", "the", "canonical", "celestial", "sphere", "as", "the", "intersection"]
theorem sec3_c8_len : sec3_c8.length = 50 := rfl
theorem sec3_c8_first : sec3_c8.head? = some "Starting" := rfl
theorem sec3_c8_last : sec3_c8.getLast? = some "intersection" := rfl
def sec3_c9 : List String := ["of", "this", "lightcone", "of", "the", "origin", "and", "the", "lightcone", "of", "spatial", "infinity", "14", "where", "we", "have", "dropped", "possible", "contact", "terms", "that", "appear", "in", "the", "round", "sphere", "metric", "when", "Y", "has", "poles", "We", "see", "that", "this", "vanishes", "at", "u", "0", "so", "up", "to", "the", "aforementioned", "punctures", "we", "have", "an", "isometry", "of"]
theorem sec3_c9_len : sec3_c9.length = 50 := rfl
theorem sec3_c9_first : sec3_c9.head? = some "of" := rfl
theorem sec3_c9_last : sec3_c9.getLast? = some "of" := rfl
def sec3_c10 : List String := ["the", "lightcone", "but", "not", "an", "isometry", "of", "R1", "3", "However", "we", "will", "find", "that", "there", "is", "still", "a", "place", "for", "these", "symmetries", "when", "we", "include", "dynamical", "gravity", "in", "4D", "The", "previous", "section", "explored", "the", "equivalence", "between", "isometries", "of", "R1", "d", "1", "and", "conformal", "isometries", "of", "Rd", "focusing", "on", "the", "d"]
theorem sec3_c10_len : sec3_c10.length = 50 := rfl
theorem sec3_c10_first : sec3_c10.head? = some "the" := rfl
theorem sec3_c10_last : sec3_c10.getLast? = some "d" := rfl
def sec3_c11 : List String := ["2", "case", "By", "only", "demanding", "that", "we", "stayed", "in", "the", "same", "conformal", "class", "of", "metrics", "we", "found", "more", "symmetries", "in", "d", "dimensions", "than", "we", "would", "have", "had", "if", "we", "had", "looked", "at", "isometries", "of", "Rd", "instead", "We", "will", "now", "see", "that", "in", "the", "Lorentzian", "case", "there", "is", "a", "natural", "class"]
theorem sec3_c11_len : sec3_c11.length = 50 := rfl
theorem sec3_c11_first : sec3_c11.head? = some "2" := rfl
theorem sec3_c11_last : sec3_c11.getLast? = some "class" := rfl
def sec3_c12 : List String := ["of", "metrics", "corresponding", "to", "asymptotically", "flat", "spacetimes", "The", "requirement", "that", "our", "diffeomorphism", "preserve", "this", "class", "relaxes", "2", "2", "and", "gives", "us", "a", "much", "larger", "class", "of", "asymptotic", "symmetries", "The", "set", "up", "is", "as", "follows", "We", "want", "to", "study", "the", "phase", "space", "of", "solutions", "to", "Einstein", "s", "equations", "with", "vanishing", "cosmological"]
theorem sec3_c12_len : sec3_c12.length = 50 := rfl
theorem sec3_c12_first : sec3_c12.head? = some "of" := rfl
theorem sec3_c12_last : sec3_c12.getLast? = some "cosmological" := rfl
def sec3_c13 : List String := ["constant", "and", "localized", "stress", "tensor", "sources", "1", "M", "Rµν", "gµν", "R", "8πGTµν", "2", "3", "5", "To", "study", "gravitational", "radiation", "we", "will", "want", "to", "push", "our", "incoming", "and", "outgoing", "Cauchy", "surfaces", "to", "past", "and", "future", "null", "infinity", "Now", "to", "have", "a", "well", "defined", "initial", "value", "problem", "we", "need", "to", "fix", "our"]
theorem sec3_c13_len : sec3_c13.length = 50 := rfl
theorem sec3_c13_first : sec3_c13.head? = some "constant" := rfl
theorem sec3_c13_last : sec3_c13.getLast? = some "our" := rfl
def sec3_c14 : List String := ["gauge", "The", "process", "of", "identifying", "the", "asymptotic", "symmetry", "group", "is", "as", "follows", "pick", "a", "gauge", "that", "will", "be", "convenient", "for", "analyzing", "the", "behavior", "of", "the", "metric", "near", "the", "null", "boundaries", "I", "identify", "the", "physically", "relevant", "falloffs", "and", "the", "free", "data", "that", "specifies", "a", "given", "solution", "and", "will", "coordinatize", "our", "phase"]
theorem sec3_c14_len : sec3_c14.length = 50 := rfl
theorem sec3_c14_first : sec3_c14.head? = some "gauge" := rfl
theorem sec3_c14_last : sec3_c14.getLast? = some "phase" := rfl
def sec3_c15 : List String := ["space", "identify", "any", "residual", "diffeomorphisms", "that", "act", "non", "trivially", "on", "this", "data", "The", "asymptotic", "symmetry", "group", "is", "Asymptotic", "Symmetries", "Allowed", "Symmetries", "Trivial", "Symmetries", "3", "6", "namely", "those", "allowed", "residual", "diffeomorphisms", "that", "act", "non", "trivially", "at", "the", "boundary", "data", "This", "procedure", "was", "carried", "out", "by", "Bondi", "van", "der", "Burg", "Metzner", "and"]
theorem sec3_c15_len : sec3_c15.length = 50 := rfl
theorem sec3_c15_first : sec3_c15.head? = some "space" := rfl
theorem sec3_c15_last : sec3_c15.getLast? = some "and" := rfl
def sec3_c16 : List String := ["Sachs", "10", "12", "After", "gauge", "fixing", "the", "metric", "near", "future", "null", "infinity", "takes", "the", "form", "ds2", "du2", "2dudr", "2r", "2", "γz", "z", "dzdz", "2mB", "2", "du", "rCzz", "dz", "2", "rCz", "z", "dz", "2", "r", "1", "4", "z", "zz", "D", "Czz", "Dz", "Czz", "C", "Nz", "dudz", "c", "c", "4r", "3r", "15"]
theorem sec3_c16_len : sec3_c16.length = 50 := rfl
theorem sec3_c16_first : sec3_c16.head? = some "Sachs" := rfl
theorem sec3_c16_last : sec3_c16.getLast? = some "15" := rfl
def sec3_c17 : List String := ["3", "7", "while", "the", "physical", "matter", "falloffs", "are", "M", "M", "M", "O", "r", "4", "Trr", "O", "r", "4", "Tuu", "O", "r", "2", "Tur", "M", "M", "M", "O", "r", "3", "TAB", "O", "r", "1", "TuA", "O", "r", "2", "TrA", "3", "8", "We", "see", "that", "the", "leading", "behavior", "matches", "the", "flat", "metric"]
theorem sec3_c17_len : sec3_c17.length = 50 := rfl
theorem sec3_c17_first : sec3_c17.head? = some "3" := rfl
theorem sec3_c17_last : sec3_c17.getLast? = some "metric" := rfl
def sec3_c18 : List String := ["in", "retarded", "radial", "coordinates", "2", "61", "Solutions", "are", "specified", "by", "mB", "Nz", "Czz", "3", "9", "where", "mB", "is", "the", "Bondi", "mass", "Nz", "is", "the", "angular", "momentum", "aspect", "and", "Czz", "captures", "the", "radiative", "data", "with", "Nzz", "u", "Czz", "referred", "to", "as", "the", "news", "tensor", "We", "further", "note", "Cz", "z", "Czz", "and"]
theorem sec3_c18_len : sec3_c18.length = 50 := rfl
theorem sec3_c18_first : sec3_c18.head? = some "in" := rfl
theorem sec3_c18_last : sec3_c18.getLast? = some "and" := rfl
def sec3_c19 : List String := ["Nz", "Nz", "One", "can", "already", "see", "from", "the", "orders", "written", "explicitly", "in", "3", "7", "that", "the", "subleading", "orders", "of", "the", "metric", "are", "solved", "for", "in", "terms", "of", "the", "leading", "data", "This", "is", "done", "recursively", "in", "the", "large", "r", "expansion", "using", "3", "5", "and", "gauge", "fixing", "conditions", "You", "will", "have", "a"]
theorem sec3_c19_len : sec3_c19.length = 50 := rfl
theorem sec3_c19_first : sec3_c19.head? = some "Nz" := rfl
theorem sec3_c19_last : sec3_c19.getLast? = some "a" := rfl
def sec3_c20 : List String := ["chance", "to", "go", "through", "this", "procedure", "for", "the", "simpler", "electromagnetic", "case", "in", "the", "exercises", "In", "Bondi", "gauge", "this", "radial", "coordinate", "parameterizes", "outgoing", "null", "geodesics", "as", "can", "be", "seen", "by", "setting", "du", "dz", "dz", "0", "in", "3", "7", "While", "each", "of", "the", "quantities", "in", "3", "9", "vary", "as", "a", "function", "a"]
theorem sec3_c20_len : sec3_c20.length = 50 := rfl
theorem sec3_c20_first : sec3_c20.head? = some "chance" := rfl
theorem sec3_c20_last : sec3_c20.getLast? = some "a" := rfl
def sec3_c21 : List String := ["function", "of", "u", "z", "z", "only", "Czz", "can", "be", "freely", "specified", "as", "a", "function", "along", "I", "The", "u", "evolution", "of", "mB", "and", "Nz", "are", "constrained", "This", "is", "as", "expected", "in", "a", "system", "with", "gauge", "invariance", "Our", "metric", "falloffs", "are", "such", "that", "the", "conformal", "boundary", "has", "the", "same", "causal", "structure", "as"]
theorem sec3_c21_len : sec3_c21.length = 50 := rfl
theorem sec3_c21_first : sec3_c21.head? = some "function" := rfl
theorem sec3_c21_last : sec3_c21.getLast? = some "as" := rfl
def sec3_c22 : List String := ["in", "the", "Minkowski", "case", "considered", "in", "the", "last", "section", "and", "illustrated", "in", "figure", "1", "While", "u", "is", "a", "timelike", "coordinate", "for", "fixed", "finite", "r", "as", "we", "limit", "to", "the", "conformal", "boundary", "we", "are", "taking", "a", "null", "Cauchy", "surface", "whose", "normal", "vector", "in", "the", "flat", "limit", "is", "1", "nµ", "µ", "u"]
theorem sec3_c22_len : sec3_c22.length = 50 := rfl
theorem sec3_c22_first : sec3_c22.head? = some "in" := rfl
theorem sec3_c22_last : sec3_c22.getLast? = some "u" := rfl
def sec3_c23 : List String := ["r", "2", "3", "10", "Because", "of", "the", "falloffs", "3", "7", "and", "3", "8", "the", "constraint", "equations", "that", "specify", "nµ", "Gµν", "reduce", "to", "1", "u", "mB", "Dz2", "N", "zz", "Dz", "2", "N", "z", "z", "Tuu", "4", "1", "u", "Nz", "Dz", "Dz2", "C", "zz", "Dz", "2", "C", "z", "z", "Dz", "mB", "Tuz"]
theorem sec3_c23_len : sec3_c23.length = 50 := rfl
theorem sec3_c23_first : sec3_c23.head? = some "r" := rfl
theorem sec3_c23_last : sec3_c23.getLast? = some "Tuz" := rfl
def sec3_c24 : List String := ["4", "3", "11", "where", "we", "have", "grouped", "terms", "quadratic", "in", "the", "metric", "into", "the", "Tµν", "with", "the", "matter", "contributions", "1", "M", "Tuu", "Nzz", "N", "zz", "4πG", "lim", "r", "2", "Tuu", "r", "4", "1", "1", "M", "Tuz", "Dz", "Czz", "N", "zz", "Czz", "Dz", "N", "zz", "8πG", "lim", "r", "2", "Tuz", "r"]
theorem sec3_c24_len : sec3_c24.length = 50 := rfl
theorem sec3_c24_first : sec3_c24.head? = some "4" := rfl
theorem sec3_c24_last : sec3_c24.getLast? = some "r" := rfl
def sec3_c25 : List String := ["4", "2", "3", "12", "We", "see", "that", "we", "have", "specified", "our", "solution", "once", "we", "give", "Czz", "u", "z", "z", "and", "the", "initial", "values", "of", "mB", "and", "NA", "in", "the", "u", "limit", "These", "initial", "values", "will", "appear", "in", "the", "canonical", "charges", "for", "our", "asymptotic", "symmetries", "With", "our", "class", "of", "asymptotically", "flat"]
theorem sec3_c25_len : sec3_c25.length = 50 := rfl
theorem sec3_c25_first : sec3_c25.head? = some "4" := rfl
theorem sec3_c25_last : sec3_c25.getLast? = some "flat" := rfl
def sec3_c26 : List String := ["metrics", "in", "hand", "as", "well", "as", "a", "better", "understanding", "of", "the", "corresponding", "phase", "space", "let", "us", "now", "return", "to", "the", "question", "of", "asymptotic", "symmetries", "16", "The", "Minkowski", "metric", "is", "quite", "special", "For", "a", "generic", "metric", "within", "the", "class", "of", "asymptotically", "flat", "spacetimes", "we", "would", "not", "expect", "any", "isometries", "The", "desire"]
theorem sec3_c26_len : sec3_c26.length = 50 := rfl
theorem sec3_c26_first : sec3_c26.head? = some "metrics" := rfl
theorem sec3_c26_last : sec3_c26.getLast? = some "desire" := rfl
def sec3_c27 : List String := ["to", "recover", "some", "notion", "of", "Poincare", "transformations", "acting", "on", "spacetimes", "which", "look", "flat", "at", "large", "distance", "scales", "forces", "us", "to", "generalize", "to", "some", "notion", "of", "asymptotic", "symmetries", "The", "perhaps", "surprising", "outcome", "is", "that", "one", "lands", "on", "a", "much", "larger", "symmetry", "group", "The", "r", "n", "falloffs", "of", "the", "metric", "3", "7"]
theorem sec3_c27_len : sec3_c27.length = 50 := rfl
theorem sec3_c27_first : sec3_c27.head? = some "to" := rfl
theorem sec3_c27_last : sec3_c27.getLast? = some "7" := rfl
def sec3_c28 : List String := ["are", "preserved", "by", "residual", "diffeomorphisms", "whose", "leading", "behavior", "matches", "3", "1", "but", "where", "now", "we", "promote", "the", "fi", "and", "Yijz", "to", "free", "functions", "f", "z", "z", "Y", "z", "z", "3", "13", "One", "can", "verify", "this", "by", "taking", "a", "lie", "derivative", "of", "3", "7", "along", "3", "1", "with", "these", "parameters", "The"]
theorem sec3_c28_len : sec3_c28.length = 50 := rfl
theorem sec3_c28_first : sec3_c28.head? = some "are" := rfl
theorem sec3_c28_last : sec3_c28.getLast? = some "The" := rfl
def sec3_c29 : List String := ["former", "are", "called", "supertranslations", "the", "latter", "superrotations", "The", "vector", "fields", "3", "1", "will", "get", "subleading", "corrections", "that", "depend", "on", "the", "gauge", "fixing", "used", "The", "inhomogeneous", "shifts", "3", "4", "and", "similar", "ones", "for", "supertranslations", "δguz", "Dz", "1", "D", "z", "Dz", "f", "δgzz", "2rDz2", "f", "3", "14", "are", "no", "longer", "a", "problem"]
theorem sec3_c29_len : sec3_c29.length = 50 := rfl
theorem sec3_c29_first : sec3_c29.head? = some "former" := rfl
theorem sec3_c29_last : sec3_c29.getLast? = some "problem" := rfl
def sec3_c30 : List String := ["since", "they", "respect", "the", "large", "r", "falloffs", "4", "The", "superrotations", "were", "excluded", "from", "earlier", "asymptotic", "symmetry", "analyses", "since", "beyond", "the", "global", "Lorentz", "transformations", "3", "3", "they", "will", "be", "singular", "at", "isolated", "points", "on", "the", "celestial", "sphere", "This", "is", "not", "a", "deterrent", "for", "us", "since", "after", "all", "we", "want", "to", "connect"]
theorem sec3_c30_len : sec3_c30.length = 50 := rfl
theorem sec3_c30_first : sec3_c30.head? = some "since" := rfl
theorem sec3_c30_last : sec3_c30.getLast? = some "connect" := rfl
def sec3_c31 : List String := ["this", "story", "to", "a", "2D", "CFT", "and", "in", "that", "context", "the", "local", "symmetry", "algebras", "are", "known", "to", "play", "an", "important", "role", "The", "next", "step", "is", "to", "compute", "the", "canonical", "charges", "for", "these", "asymptotic", "symmetries", "A", "good", "pedagogical", "reference", "on", "this", "subject", "is", "25", "Although", "the", "Einstein", "Hilbert", "action", "is", "smalldiffeomorphism"]
theorem sec3_c31_len : sec3_c31.length = 50 := rfl
theorem sec3_c31_first : sec3_c31.head? = some "this" := rfl
theorem sec3_c31_last : sec3_c31.getLast? = some "smalldiffeomorphism" := rfl
def sec3_c32 : List String := ["invariant", "there", "will", "be", "non", "trivial", "boundary", "terms", "for", "large", "diffeomorphisms", "The", "corresponding", "charges", "are", "codimension", "2", "defined", "in", "terms", "of", "the", "data", "at", "the", "boundary", "of", "a", "given", "Cauchy", "surface", "For", "the", "purpose", "of", "these", "lectures", "it", "will", "suffice", "to", "quote", "the", "results", "for", "the", "linearized", "charge", "that", "we"]
theorem sec3_c32_len : sec3_c32.length = 50 := rfl
theorem sec3_c32_first : sec3_c32.head? = some "invariant" := rfl
theorem sec3_c32_last : sec3_c32.getLast? = some "we" := rfl
def sec3_c33 : List String := ["will", "need", "in", "what", "follows", "Z", "h", "i", "u", "1", "A", "A", "2mB", "f", "DA", "Y", "Y", "NA", "3", "15", "Q", "f", "Y", "8πG", "I", "2", "The", "superscript", "is", "to", "indicate", "this", "charge", "is", "defined", "at", "future", "null", "infinity", "Here", "we", "use", "I", "to", "denote", "the", "past", "limit", "u", "7"]
theorem sec3_c33_len : sec3_c33.length = 50 := rfl
theorem sec3_c33_first : sec3_c33.head? = some "will" := rfl
theorem sec3_c33_last : sec3_c33.getLast? = some "7" := rfl
def sec3_c34 : List String := ["of", "future", "null", "infinity", "which", "we", "regard", "as", "the", "spatial", "boundary", "of", "our", "Cauchy", "surface", "that", "hugs", "future", "null", "infinity", "5", "4", "Some", "care", "is", "needed", "to", "enlarge", "the", "standard", "phase", "space", "to", "allow", "the", "early", "and", "late", "u", "behavior", "associated", "to", "superrotations", "as", "a", "gauge", "symmetry", "14", "30", "31"]
theorem sec3_c34_len : sec3_c34.length = 50 := rfl
theorem sec3_c34_first : sec3_c34.head? = some "of" := rfl
theorem sec3_c34_last : sec3_c34.getLast? = some "31" := rfl
def sec3_c35 : List String := ["5", "This", "charge", "generates", "the", "corresponding", "asymptotic", "symmetry", "transformation", "for", "the", "data", "on", "our", "Cauchy", "surface", "However", "unlike", "more", "familiar", "conserved", "charges", "if", "we", "take", "a", "slice", "through", "our", "spacetime", "that", "is", "not", "a", "Cauchy", "slice", "but", "instead", "asymptotes", "to", "a", "different", "u", "cut", "the", "value", "of", "Qcut", "will", "change"]
theorem sec3_c35_len : sec3_c35.length = 50 := rfl
theorem sec3_c35_first : sec3_c35.head? = some "5" := rfl
theorem sec3_c35_last : sec3_c35.getLast? = some "change" := rfl
def sec3_c36 : List String := ["in", "a", "manner", "determined", "by", "the", "constraint", "equations", "3", "11", "17", "At", "this", "stage", "we", "have", "focused", "on", "future", "null", "infinity", "To", "have", "a", "well", "defined", "scattering", "problem", "we", "need", "to", "understand", "how", "to", "match", "the", "action", "of", "these", "symmetries", "on", "future", "null", "infinity", "to", "analogous", "ones", "at", "past", "null"]
theorem sec3_c36_len : sec3_c36.length = 50 := rfl
theorem sec3_c36_first : sec3_c36.head? = some "in" := rfl
theorem sec3_c36_last : sec3_c36.getLast? = some "null" := rfl
def sec3_c37 : List String := ["infinity", "We", "will", "come", "to", "this", "point", "in", "section", "3", "3", "To", "demonstrate", "that", "the", "S", "matrix", "indeed", "obeys", "a", "Ward", "identity", "for", "these", "symmetries", "we", "will", "need", "to", "review", "another", "facet", "of", "long", "distance", "low", "energy", "scattering", "dynamics", "that", "was", "developed", "contemporaneously", "to", "the", "asymptotic", "symmetry", "story", "of", "BMS"]
theorem sec3_c37_len : sec3_c37.length = 50 := rfl
theorem sec3_c37_first : sec3_c37.head? = some "infinity" := rfl
theorem sec3_c37_last : sec3_c37.getLast? = some "BMS" := rfl
def sec3_c38 : List String := ["soft", "theorems", "3", "2", "Soft", "Theorems", "Around", "the", "same", "time", "BMS", "were", "studying", "asymptotic", "symmetries", "Weinberg", "and", "others", "were", "examining", "the", "low", "energy", "limit", "of", "scattering", "9", "32", "35", "Here", "we", "will", "focus", "on", "the", "gravitational", "case", "reviewing", "the", "derivation", "for", "the", "leading", "Weinberg", "soft", "theorem", "and", "giving", "its", "extension"]
theorem sec3_c38_len : sec3_c38.length = 50 := rfl
theorem sec3_c38_first : sec3_c38.head? = some "soft" := rfl
theorem sec3_c38_last : sec3_c38.getLast? = some "extension" := rfl
def sec3_c39 : List String := ["to", "subleading", "order", "13", "The", "leading", "photon", "case", "is", "covered", "in", "depth", "in", "the", "textbook", "26", "Let", "us", "start", "with", "gravity", "coupled", "to", "scalar", "matter", "9", "Consider", "the", "case", "illustrated", "in", "figure", "2", "where", "an", "outgoing", "graviton", "s", "energy", "is", "taken", "soft", "When", "this", "graviton", "attaches", "to", "the", "ith", "external"]
theorem sec3_c39_len : sec3_c39.length = 50 := rfl
theorem sec3_c39_first : sec3_c39.head? = some "to" := rfl
theorem sec3_c39_last : sec3_c39.getLast? = some "external" := rfl
def sec3_c40 : List String := ["leg", "we", "get", "an", "extra", "propagator", "that", "goes", "like", "i", "i", "2", "2", "pi", "ηi", "q", "mi", "iǫ", "2pi", "q", "iǫ", "3", "16", "where", "ηi", "1", "depending", "on", "whether", "the", "particle", "is", "outgoing", "or", "incoming", "Here", "we", "have", "used", "the", "fact", "that", "pi", "is", "on", "shell", "The", "difference", "between", "massless"]
theorem sec3_c40_len : sec3_c40.length = 50 := rfl
theorem sec3_c40_first : sec3_c40.head? = some "leg" := rfl
theorem sec3_c40_last : sec3_c40.getLast? = some "massless" := rfl
def sec3_c41 : List String := ["and", "massive", "scattering", "is", "that", "for", "the", "latter", "the", "denominator", "can", "vanish", "in", "the", "collinear", "limit", "otherwise", "we", "can", "drop", "the", "iǫ", "This", "quantity", "scales", "like", "ω", "1", "Adding", "the", "vertex", "factors", "we", "get", "κ", "ηi", "pµi", "pνi", "κ", "2pµi", "ηi", "q", "µ", "2pνi", "ηi", "q", "ν", "4", "2pi", "q"]
theorem sec3_c41_len : sec3_c41.length = 50 := rfl
theorem sec3_c41_first : sec3_c41.head? = some "and" := rfl
theorem sec3_c41_last : sec3_c41.getLast? = some "q" := rfl
def sec3_c42 : List String := ["iǫ", "2", "pi", "q", "3", "17", "as", "we", "send", "ω", "0", "This", "factor", "multiplies", "the", "rest", "of", "the", "Feynman", "diagram", "which", "matches", "that", "of", "the", "scattering", "process", "with", "this", "graviton", "removed", "Other", "Feynman", "diagrams", "that", "can", "contribute", "graviton", "emission", "will", "be", "subleading", "to", "this", "O", "ω", "1", "pole", "While", "the"]
theorem sec3_c42_len : sec3_c42.length = 50 := rfl
theorem sec3_c42_first : sec3_c42.head? = some "iǫ" := rfl
theorem sec3_c42_last : sec3_c42.getLast? = some "the" := rfl
def sec3_c43 : List String := ["Feynman", "rules", "for", "external", "legs", "of", "different", "spins", "will", "change", "the", "form", "of", "the", "propagator", "vertex", "and", "external", "state", "contraction", "the", "final", "form", "of", "the", "soft", "factorization", "theorem", "takes", "a", "universal", "form", "In", "13", "it", "was", "shown", "how", "to", "extend", "this", "to", "subleading", "order", "in", "ω", "Together", "we", "have", "3"]
theorem sec3_c43_len : sec3_c43.length = 50 := rfl
theorem sec3_c43_first : sec3_c43.head? = some "Feynman" := rfl
theorem sec3_c43_last : sec3_c43.getLast? = some "3" := rfl
def sec3_c44 : List String := ["18", "hout", "a", "q", "S", "ini", "S", "0", "S", "1", "hout", "S", "ini", "O", "ω", "where", "S", "0", "κ", "X", "pi", "ǫ", "2", "ηi", "2", "i", "pk", "q", "S", "1", "i", "18", "κ", "X", "piµ", "ǫ", "µν", "q", "λ", "Jiλν", "ηi", "2", "i", "pi", "q", "3", "19", "While", "the", "leading"]
theorem sec3_c44_len : sec3_c44.length = 50 := rfl
theorem sec3_c44_first : sec3_c44.head? = some "18" := rfl
theorem sec3_c44_last : sec3_c44.getLast? = some "leading" := rfl
def sec3_c45 : List String := ["soft", "theorem", "is", "a", "multiplicative", "constant", "in", "momentum", "space", "the", "subleading", "soft", "theorem", "involves", "the", "angular", "momentum", "operator", "which", "will", "act", "as", "a", "differential", "operator", "in", "this", "basis", "For", "instance", "spinor", "helicity", "variable", "this", "takes", "the", "form", "Jµν", "σaµa", "σbνb", "2Jab", "εa", "b", "2εab", "J", "a", "b", "where", "3", "20"]
theorem sec3_c45_len : sec3_c45.length = 50 := rfl
theorem sec3_c45_first : sec3_c45.head? = some "soft" := rfl
theorem sec3_c45_last : sec3_c45.getLast? = some "20" := rfl
def sec3_c46 : List String := ["3", "21", "λ", "a", "λ", "b", "a", "λ", "λ", "b", "and", "similarly", "for", "the", "anti", "chiral", "part", "We", "will", "return", "to", "this", "point", "in", "the", "following", "section", "when", "we", "map", "this", "soft", "operator", "to", "a", "putative", "2D", "stress", "tensor", "Before", "moving", "on", "towards", "the", "asymptotic", "symmetry", "Ward", "identities", "we", "are"]
theorem sec3_c46_len : sec3_c46.length = 50 := rfl
theorem sec3_c46_first : sec3_c46.head? = some "3" := rfl
theorem sec3_c46_last : sec3_c46.getLast? = some "are" := rfl
def sec3_c47 : List String := ["after", "we", "should", "point", "out", "various", "insights", "this", "soft", "limit", "provides", "First", "using", "what", "we", "noted", "in", "section", "2", "2", "about", "gauge", "transformations", "and", "the", "polarization", "tensors", "shifting", "along", "ǫµ", "7", "ǫµ", "αq", "µ", "we", "see", "that", "if", "we", "take", "ǫµ", "ǫν", "7", "ǫµ", "q", "ν", "q", "µ", "ǫν", "3"]
theorem sec3_c47_len : sec3_c47.length = 50 := rfl
theorem sec3_c47_first : sec3_c47.head? = some "after" := rfl
theorem sec3_c47_last : sec3_c47.getLast? = some "3" := rfl
def sec3_c48 : List String := ["22", "i", "λa", "b", "λb", "a", "Jab", "2", "λ", "λ", "we", "have", "S", "0", "7", "κX", "ηi", "pi", "ǫ", "2", "i", "i", "J", "a", "b", "2", "S", "1", "7", "i", "κ", "X", "ν", "λ", "ηi", "ǫ", "q", "Jiλν", "2", "i", "3", "23", "which", "vanish", "due", "to", "total", "momentum", "and", "angular"]
theorem sec3_c48_len : sec3_c48.length = 50 := rfl
theorem sec3_c48_first : sec3_c48.head? = some "22" := rfl
theorem sec3_c48_last : sec3_c48.getLast? = some "angular" := rfl
def sec3_c49 : List String := ["momentum", "conservation", "respectively", "This", "is", "also", "a", "manifestation", "of", "the", "equivalence", "principle", "Furthermore", "there", "is", "no", "reason", "to", "stop", "at", "single", "emissions", "Indeed", "soft", "radiation", "can", "be", "seen", "to", "be", "unavoidable", "So", "long", "as", "the", "external", "legs", "are", "charged", "under", "a", "given", "gauge", "field", "such", "as", "gravity", "there", "will", "be"]
theorem sec3_c49_len : sec3_c49.length = 50 := rfl
theorem sec3_c49_first : sec3_c49.head? = some "momentum" := rfl
theorem sec3_c49_last : sec3_c49.getLast? = some "be" := rfl
def sec3_c50 : List String := ["virtual", "exchanges", "These", "loop", "contributions", "are", "IR", "divergent", "in", "4D", "and", "exponentiate", "in", "a", "manner", "that", "makes", "the", "exclusive", "amplitude", "vanish", "The", "standard", "protocol", "is", "to", "introduce", "a", "detector", "cutoff", "so", "that", "inclusive", "quantities", "which", "allow", "unmeasured", "virtual", "soft", "emissions", "are", "finite", "From", "the", "perspective", "of", "the", "soft", "physics", "program"]
theorem sec3_c50_len : sec3_c50.length = 50 := rfl
theorem sec3_c50_first : sec3_c50.head? = some "virtual" := rfl
theorem sec3_c50_last : sec3_c50.getLast? = some "program" := rfl
def sec3_c51 : List String := ["these", "IR", "divergence", "issues", "qµ", "pµi", "q", "µ", "ω", "0", "Figure", "2", "In", "the", "limit", "where", "the", "energy", "of", "a", "graviton", "or", "gauge", "boson", "goes", "soft", "the", "leading", "contribution", "will", "come", "from", "attaching", "to", "each", "of", "the", "hard", "external", "legs", "19", "can", "be", "seen", "as", "symptoms", "of", "asymptotic", "charge", "non"]
theorem sec3_c51_len : sec3_c51.length = 50 := rfl
theorem sec3_c51_first : sec3_c51.head? = some "these" := rfl
theorem sec3_c51_last : sec3_c51.getLast? = some "non" := rfl
def sec3_c52 : List String := ["conservation", "36", "There", "is", "also", "a", "natural", "reason", "make", "measurements", "in", "the", "deep", "infrared", "in", "this", "context", "Such", "observables", "are", "called", "memory", "effects", "and", "they", "require", "specially", "adapted", "non", "calorimetric", "detector", "setups", "37", "40", "3", "3", "Ward", "Identities", "We", "now", "have", "almost", "all", "the", "elements", "we", "need", "to", "demonstrate", "that"]
theorem sec3_c52_len : sec3_c52.length = 50 := rfl
theorem sec3_c52_first : sec3_c52.head? = some "conservation" := rfl
theorem sec3_c52_last : sec3_c52.getLast? = some "that" := rfl
def sec3_c53 : List String := ["the", "perturbative", "gravitational", "S", "matrix", "obeys", "a", "Ward", "identity", "for", "the", "asymptotic", "symmetries", "we", "studied", "in", "section", "3", "1", "and", "moreover", "that", "these", "Ward", "identities", "are", "equivalent", "to", "the", "soft", "theorems", "of", "section", "3", "2", "The", "final", "ingredient", "is", "an", "insight", "by", "Strominger", "7", "that", "we", "can", "impose", "an", "antipodal"]
theorem sec3_c53_len : sec3_c53.length = 50 := rfl
theorem sec3_c53_first : sec3_c53.head? = some "the" := rfl
theorem sec3_c53_last : sec3_c53.getLast? = some "antipodal" := rfl
def sec3_c54 : List String := ["matching", "condition", "across", "spatial", "infinity", "If", "we", "repeat", "the", "computations", "in", "section", "3", "1", "at", "past", "null", "infinity", "we", "will", "have", "charges", "defined", "in", "terms", "of", "data", "at", "I", "the", "v", "limit", "of", "I", "On", "the", "Penrose", "diagram", "of", "figure", "1", "the", "past", "limit", "of", "future", "null", "infinity", "and", "the"]
theorem sec3_c54_len : sec3_c54.length = 50 := rfl
theorem sec3_c54_first : sec3_c54.head? = some "matching" := rfl
theorem sec3_c54_last : sec3_c54.getLast? = some "the" := rfl
def sec3_c55 : List String := ["future", "limit", "of", "past", "null", "infinity", "both", "look", "like", "they", "are", "at", "the", "same", "point", "i0", "However", "these", "are", "actually", "separated", "by", "an", "infinite", "amount", "of", "time", "Motivated", "by", "CPT", "invariance", "Strominger", "proposed", "the", "matching", "Czz", "I", "Czz", "I", "mB", "I", "mB", "I", "z", "Nz", "I", "z", "Nz", "I", "3"]
theorem sec3_c55_len : sec3_c55.length = 50 := rfl
theorem sec3_c55_first : sec3_c55.head? = some "future" := rfl
theorem sec3_c55_last : sec3_c55.getLast? = some "3" := rfl
def sec3_c56 : List String := ["24", "in", "coordinates", "as", "in", "section", "2", "3", "where", "the", "z", "coordinates", "near", "I", "incorporate", "this", "antipodal", "matching", "This", "is", "consistent", "with", "how", "the", "Poincare", "generators", "act", "as", "well", "as", "the", "soft", "theorembased", "derivation", "of", "the", "Ward", "identities", "we", "will", "give", "below", "You", "will", "get", "a", "chance", "to", "explore", "this"]
theorem sec3_c56_len : sec3_c56.length = 50 := rfl
theorem sec3_c56_first : sec3_c56.head? = some "24" := rfl
theorem sec3_c56_last : sec3_c56.getLast? = some "this" := rfl
def sec3_c57 : List String := ["in", "the", "simple", "case", "of", "the", "electromagnetic", "field", "of", "a", "moving", "point", "charge", "in", "the", "exercises", "A", "systematic", "treatment", "for", "the", "case", "of", "Maxwell", "theory", "can", "be", "found", "in", "41", "Comparing", "3", "24", "to", "3", "15", "we", "see", "that", "with", "an", "appropriate", "identification", "of", "the", "f", "z", "z", "and", "Y"]
theorem sec3_c57_len : sec3_c57.length = 50 := rfl
theorem sec3_c57_first : sec3_c57.head? = some "in" := rfl
theorem sec3_c57_last : sec3_c57.getLast? = some "Y" := rfl
def sec3_c58 : List String := ["z", "z", "corresponding", "to", "the", "diagonal", "subgroup", "of", "BMS", "BMS", "the", "classical", "charge", "conservation", "between", "the", "incoming", "and", "out", "going", "states", "is", "Q", "ξ", "Q", "ξ", "Because", "these", "charges", "generate", "transformations", "on", "the", "incoming", "and", "outgoing", "states", "separately", "the", "corresponding", "Ward", "identity", "we", "would", "like", "to", "hold", "for", "the", "S"]
theorem sec3_c58_len : sec3_c58.length = 50 := rfl
theorem sec3_c58_first : sec3_c58.head? = some "z" := rfl
theorem sec3_c58_last : sec3_c58.getLast? = some "S" := rfl
def sec3_c59 : List String := ["matrix", "is", "hout", "Q", "ξ", "S", "SQ", "ξ", "ini", "3", "25", "We", "can", "show", "that", "this", "indeed", "is", "observed", "in", "perturbative", "gravitational", "scattering", "using", "the", "soft", "theorem", "3", "18", "and", "the", "constraint", "equation", "3", "11", "We", "will", "focus", "on", "the", "subleading", "soft", "graviton", "case", "here", "Using", "the", "simple", "observation", "that"]
theorem sec3_c59_len : sec3_c59.length = 50 := rfl
theorem sec3_c59_first : sec3_c59.head? = some "matrix" := rfl
theorem sec3_c59_last : sec3_c59.getLast? = some "that" := rfl
def sec3_c60 : List String := ["Z", "I", "du", "u", "I", "3", "26", "I", "combined", "with", "the", "fact", "that", "the", "u", "derivatives", "of", "the", "Bondi", "mass", "and", "angular", "momentum", "aspect", "are", "given", "by", "the", "constraint", "equations", "we", "can", "write", "the", "charges", "defined", "near", "i0", "in", "terms", "of", "20", "an", "integral", "along", "u", "and", "a", "contribution", "near"]
theorem sec3_c60_len : sec3_c60.length = 50 := rfl
theorem sec3_c60_first : sec3_c60.head? = some "Z" := rfl
theorem sec3_c60_last : sec3_c60.getLast? = some "near" := rfl
def sec3_c61 : List String := ["i", "This", "future", "timelike", "infinity", "contribution", "will", "capture", "the", "kinematics", "of", "the", "massive", "external", "states", "The", "case", "of", "only", "massless", "scattering", "simplifies", "things", "a", "bit", "and", "we", "are", "left", "with", "Z", "1", "3", "z", "1", "2", "zz", "z", "z", "3", "27", "γd", "zdu", "Dz", "Y", "u", "u", "C", "Y", "Tuz"]
theorem sec3_c61_len : sec3_c61.length = 50 := rfl
theorem sec3_c61_first : sec3_c61.head? = some "i" := rfl
theorem sec3_c61_last : sec3_c61.getLast? = some "Tuz" := rfl
def sec3_c62 : List String := ["Dz", "Y", "uTuu", "Q", "Y", "8πG", "I", "2", "where", "we", "have", "complexified", "our", "transformation", "so", "that", "Y", "z", "0", "which", "lets", "us", "isolate", "the", "relations", "coming", "from", "each", "helicity", "soft", "theorem", "The", "first", "term", "can", "be", "evaluated", "using", "the", "saddle", "point", "approximation", "2", "64", "and", "then", "the", "subleading", "soft", "theorem"]
theorem sec3_c62_len : sec3_c62.length = 50 := rfl
theorem sec3_c62_first : sec3_c62.head? = some "Dz" := rfl
theorem sec3_c62_last : sec3_c62.getLast? = some "theorem" := rfl
def sec3_c63 : List String := ["by", "noting", "that", "the", "u", "integral", "picks", "out", "O", "ω", "0", "part", "of", "the", "soft", "limit", "Meanwhile", "on", "energy", "eigenstates", "the", "stress", "tensor", "terms", "which", "we", "will", "call", "the", "hard", "charge", "Q", "H", "Y", "act", "as", "1", "zk", "3", "28", "hωk", "zk", "z", "k", "QH", "Y", "i", "Y", "zk", "zk"]
theorem sec3_c63_len : sec3_c63.length = 50 := rfl
theorem sec3_c63_first : sec3_c63.head? = some "by" := rfl
theorem sec3_c63_last : sec3_c63.getLast? = some "zk" := rfl
def sec3_c64 : List String := ["Dzk", "Y", "ωk", "ωk", "hωk", "zk", "z", "k", "2", "The", "soft", "theorem", "gets", "contributions", "from", "both", "incoming", "and", "outgoing", "external", "legs", "while", "the", "hard", "charges", "act", "on", "the", "in", "and", "out", "states", "separately", "Together", "with", "their", "incoming", "analogs", "we", "find", "3", "25", "holds", "14", "This", "splitting", "of", "the", "asymptotic", "symmetry"]
theorem sec3_c64_len : sec3_c64.length = 50 := rfl
theorem sec3_c64_first : sec3_c64.head? = some "Dzk" := rfl
theorem sec3_c64_last : sec3_c64.getLast? = some "symmetry" := rfl
def sec3_c65 : List String := ["generators", "persists", "to", "the", "more", "general", "case", "Q", "ξ", "Q", "S", "ξ", "QH", "ξ", "3", "29", "where", "the", "soft", "charge", "is", "linear", "in", "the", "metric", "gauge", "field", "and", "generates", "the", "inhomogeneous", "shift", "as", "in", "3", "4", "Namely", "this", "mode", "is", "symplectically", "paired", "to", "the", "Goldstone", "mode", "of", "the", "corresponding", "asymptotic"]
theorem sec3_c65_len : sec3_c65.length = 50 := rfl
theorem sec3_c65_first : sec3_c65.head? = some "generators" := rfl
theorem sec3_c65_last : sec3_c65.getLast? = some "asymptotic" := rfl
def sec3_c66 : List String := ["symmetry", "This", "soft", "operator", "is", "thus", "a", "harbinger", "of", "the", "spontaneous", "symmetry", "breaking", "of", "the", "asymptotic", "symmetry", "generators", "that", "are", "not", "part", "of", "the", "subgroup", "isomorphic", "to", "Poincare", "that", "leaves", "invariant", "a", "given", "vacuum", "In", "S", "matrix", "elements", "this", "is", "realized", "as", "an", "extra", "soft", "gauge", "boson", "insertion", "Diagonalizing", "this"]
theorem sec3_c66_len : sec3_c66.length = 50 := rfl
theorem sec3_c66_first : sec3_c66.head? = some "symmetry" := rfl
theorem sec3_c66_last : sec3_c66.getLast? = some "this" := rfl
def sec3_c67 : List String := ["operator", "requires", "going", "to", "coherent", "dressed", "states", "Its", "classical", "value", "corresponds", "to", "so", "called", "memory", "effect", "observables", "In", "celestial", "CFT", "this", "operator", "will", "give", "rise", "to", "currents", "Let", "s", "see", "how", "this", "last", "feature", "presages", "our", "efforts", "in", "the", "next", "section", "We", "see", "from", "3", "28", "that", "to", "diagonalize", "the"]
theorem sec3_c67_len : sec3_c67.length = 50 := rfl
theorem sec3_c67_first : sec3_c67.head? = some "operator" := rfl
theorem sec3_c67_last : sec3_c67.getLast? = some "the" := rfl
def sec3_c68 : List String := ["action", "of", "the", "hard", "charge", "on", "the", "matter", "particles", "we", "will", "need", "to", "go", "to", "Rindler", "energy", "eigenstates", "We", "then", "have", "a", "candidate", "stress", "tensor", "15", "Z", "Z", "1", "3", "2", "dw", "duu", "u", "C", "ww", "3", "30", "Tzz", "i", "8πG", "z", "w", "4", "2i", "constructed", "from", "this", "soft", "mode"]
theorem sec3_c68_len : sec3_c68.length = 50 := rfl
theorem sec3_c68_first : sec3_c68.head? = some "action" := rfl
theorem sec3_c68_last : sec3_c68.getLast? = some "mode" := rfl
def sec3_c69 : List String := ["when", "Y", "w", "z", "w", "The", "soft", "theorem", "becomes", "hTzz", "O1", "On", "i", "X", "k", "hk", "zk", "hO1", "On", "i", "z", "zk", "2", "z", "zk", "21", "3", "31", "and", "similarly", "for", "T", "z", "z", "where", "hk", "1", "ℓk", "ωk", "ωk", "2", "h", "k", "1", "ℓk", "ωk", "ωk", "2", "3", "32"]
theorem sec3_c69_len : sec3_c69.length = 50 := rfl
theorem sec3_c69_first : sec3_c69.head? = some "when" := rfl
theorem sec3_c69_last : sec3_c69.getLast? = some "32" := rfl
def sec3_c70 : List String := ["and", "we", "have", "suggestively", "used", "the", "map", "1", "1", "We", "see", "that", "in", "the", "boost", "basis", "the", "Ward", "identity", "for", "superrotations", "in", "4D", "looks", "like", "the", "Ward", "identity", "for", "a", "stress", "tensor", "in", "2D", "While", "we", "have", "focused", "on", "the", "gravitational", "case", "in", "this", "section", "the", "gauge", "theory", "analog", "of"]
theorem sec3_c70_len : sec3_c70.length = 50 := rfl
theorem sec3_c70_first : sec3_c70.head? = some "and" := rfl
theorem sec3_c70_last : sec3_c70.getLast? = some "of" := rfl
def sec3_c71 : List String := ["the", "leading", "soft", "theorem", "gives", "a", "celestial", "Kac", "Moody", "symmetry", "42", "This", "points", "to", "a", "2D", "description", "being", "the", "most", "natural", "way", "to", "arrange", "our", "infinite", "dimensional", "symmetry", "enhancements", "Before", "proceeding", "to", "follow", "this", "route", "and", "introduce", "celestial", "amplitudes", "let", "us", "close", "this", "section", "with", "a", "couple", "comments", "on", "what"]
theorem sec3_c71_len : sec3_c71.length = 50 := rfl
theorem sec3_c71_first : sec3_c71.head? = some "the" := rfl
theorem sec3_c71_last : sec3_c71.getLast? = some "what" := rfl
def sec3_c72 : List String := ["we", "have", "already", "gained", "from", "this", "soft", "physics", "story", "We", "mentioned", "in", "the", "previous", "subsection", "that", "the", "asymptotic", "symmetry", "perspective", "gives", "us", "another", "way", "to", "interpret", "IR", "divergences", "appearing", "in", "amplitudes", "We", "would", "also", "like", "to", "be", "able", "to", "take", "advantage", "of", "the", "infinite", "number", "of", "extra", "symmetries", "we", "have"]
theorem sec3_c72_len : sec3_c72.length = 50 := rfl
theorem sec3_c72_first : sec3_c72.head? = some "we" := rfl
theorem sec3_c72_last : sec3_c72.getLast? = some "have" := rfl
def sec3_c73 : List String := ["at", "hand", "For", "example", "these", "symmetries", "should", "constrain", "black", "hole", "evaporation", "where", "the", "horizon", "analog", "amounts", "to", "a", "source", "of", "soft", "hair", "43", "46", "While", "our", "proof", "of", "the", "Ward", "identity", "has", "used", "perturbation", "theory", "the", "real", "power", "comes", "from", "asserting", "that", "these", "symmetries", "will", "exist", "in", "the", "full", "quantum"]
theorem sec3_c73_len : sec3_c73.length = 50 := rfl
theorem sec3_c73_first : sec3_c73.head? = some "at" := rfl
theorem sec3_c73_last : sec3_c73.getLast? = some "quantum" := rfl
def sec3_c74 : List String := ["theory", "of", "gravity", "The", "main", "aim", "of", "going", "to", "the", "celestial", "basis", "is", "to", "put", "ourselves", "in", "the", "best", "position", "to", "take", "advantage", "of", "these", "symmetries", "Exercise", "The", "leading", "soft", "photon", "theorem", "is", "isomorphic", "to", "a", "Ward", "identity", "for", "U", "1", "gauge", "transformations", "that", "are", "order", "O", "r", "0", "at"]
theorem sec3_c74_len : sec3_c74.length = 50 := rfl
theorem sec3_c74_first : sec3_c74.head? = some "theory" := rfl
theorem sec3_c74_last : sec3_c74.getLast? = some "at" := rfl
def sec3_c75 : List String := ["null", "infinity", "a", "Starting", "from", "the", "radial", "expansion", "of", "the", "vector", "potential", "Aµ", "X", "n", "Aµ", "r", "n", "A", "n", "log", "rA", "n", "log", "µ", "r", "µ", "3", "33", "n", "write", "out", "the", "radial", "expansion", "for", "Maxwell", "s", "equations", "and", "the", "harmonic", "gauge", "condition", "What", "is", "the", "free", "data", "b"]
theorem sec3_c75_len : sec3_c75.length = 50 := rfl
theorem sec3_c75_first : sec3_c75.head? = some "null" := rfl
theorem sec3_c75_last : sec3_c75.getLast? = some "b" := rfl
def sec3_c76 : List String := ["Consider", "the", "solution", "sourced", "by", "a", "constantly", "moving", "particle", "with", "charge", "Q", "and", "four", "velocity", "U", "µ", "γ", "1", "β", "Z", "jµ", "Q", "dτ", "Uµ", "δ", "4", "xν", "U", "ν", "τ", "3", "34", "where", "γ", "2", "1", "β", "2", "1", "Write", "down", "the", "corresponding", "Lie", "nard", "Wiechert", "potential", "Aµ", "How"]
theorem sec3_c76_len : sec3_c76.length = 50 := rfl
theorem sec3_c76_first : sec3_c76.head? = some "Consider" := rfl
theorem sec3_c76_last : sec3_c76.getLast? = some "How" := rfl
def sec3_c77 : List String := ["does", "it", "behave", "at", "large", "r", "fixed", "u", "respectively", "fixed", "v", "How", "does", "it", "behave", "if", "you", "then", "take", "u", "respectively", "v", "c", "Write", "down", "the", "canonical", "charge", "for", "this", "gauge", "transformation", "as", "an", "integral", "over", "spatial", "infinity", "Then", "use", "Stokes", "theorem", "and", "the", "constraint", "equation", "to", "write", "this", "as"]
theorem sec3_c77_len : sec3_c77.length = 50 := rfl
theorem sec3_c77_first : sec3_c77.head? = some "does" := rfl
theorem sec3_c77_last : sec3_c77.getLast? = some "as" := rfl
def sec3_c78 : List String := ["an", "integral", "of", "the", "gauge", "field", "and", "matter", "current", "over", "null", "infinity", "22", "d", "Show", "that", "the", "leading", "soft", "photon", "theorem", "is", "equivalent", "to", "the", "semi", "classical", "Ward", "identity", "for", "these", "large", "gauge", "transformations", "hout", "Q", "λ", "S", "SQ", "λ", "ini", "3", "35", "Discuss", "the", "role", "of", "the", "antipodal", "matching"]
theorem sec3_c78_len : sec3_c78.length = 50 := rfl
theorem sec3_c78_first : sec3_c78.head? = some "an" := rfl
theorem sec3_c78_last : sec3_c78.getLast? = some "matching" := rfl
def sec3_c79 : List String := ["condition"]
theorem sec3_c79_len : sec3_c79.length = 1 := rfl
theorem sec3_c79_first : sec3_c79.head? = some "condition" := rfl
theorem sec3_c79_last : sec3_c79.getLast? = some "condition" := rfl
def sec3_b1 : List String := sec3_c1 ++ sec3_c2 ++ sec3_c3 ++ sec3_c4 ++ sec3_c5 ++ sec3_c6 ++ sec3_c7 ++ sec3_c8 ++ sec3_c9 ++ sec3_c10 ++ sec3_c11 ++ sec3_c12 ++ sec3_c13 ++ sec3_c14 ++ sec3_c15 ++ sec3_c16 ++ sec3_c17 ++ sec3_c18 ++ sec3_c19 ++ sec3_c20 ++ sec3_c21 ++ sec3_c22 ++ sec3_c23 ++ sec3_c24 ++ sec3_c25
theorem sec3_b1_len : sec3_b1.length = 1250 := by simp only [sec3_b1, List.length_append, sec3_c1_len, sec3_c2_len, sec3_c3_len, sec3_c4_len, sec3_c5_len, sec3_c6_len, sec3_c7_len, sec3_c8_len, sec3_c9_len, sec3_c10_len, sec3_c11_len, sec3_c12_len, sec3_c13_len, sec3_c14_len, sec3_c15_len, sec3_c16_len, sec3_c17_len, sec3_c18_len, sec3_c19_len, sec3_c20_len, sec3_c21_len, sec3_c22_len, sec3_c23_len, sec3_c24_len, sec3_c25_len]
def sec3_b2 : List String := sec3_c26 ++ sec3_c27 ++ sec3_c28 ++ sec3_c29 ++ sec3_c30 ++ sec3_c31 ++ sec3_c32 ++ sec3_c33 ++ sec3_c34 ++ sec3_c35 ++ sec3_c36 ++ sec3_c37 ++ sec3_c38 ++ sec3_c39 ++ sec3_c40 ++ sec3_c41 ++ sec3_c42 ++ sec3_c43 ++ sec3_c44 ++ sec3_c45 ++ sec3_c46 ++ sec3_c47 ++ sec3_c48 ++ sec3_c49 ++ sec3_c50
theorem sec3_b2_len : sec3_b2.length = 1250 := by simp only [sec3_b2, List.length_append, sec3_c26_len, sec3_c27_len, sec3_c28_len, sec3_c29_len, sec3_c30_len, sec3_c31_len, sec3_c32_len, sec3_c33_len, sec3_c34_len, sec3_c35_len, sec3_c36_len, sec3_c37_len, sec3_c38_len, sec3_c39_len, sec3_c40_len, sec3_c41_len, sec3_c42_len, sec3_c43_len, sec3_c44_len, sec3_c45_len, sec3_c46_len, sec3_c47_len, sec3_c48_len, sec3_c49_len, sec3_c50_len]
def sec3_b3 : List String := sec3_c51 ++ sec3_c52 ++ sec3_c53 ++ sec3_c54 ++ sec3_c55 ++ sec3_c56 ++ sec3_c57 ++ sec3_c58 ++ sec3_c59 ++ sec3_c60 ++ sec3_c61 ++ sec3_c62 ++ sec3_c63 ++ sec3_c64 ++ sec3_c65 ++ sec3_c66 ++ sec3_c67 ++ sec3_c68 ++ sec3_c69 ++ sec3_c70 ++ sec3_c71 ++ sec3_c72 ++ sec3_c73 ++ sec3_c74 ++ sec3_c75
theorem sec3_b3_len : sec3_b3.length = 1250 := by simp only [sec3_b3, List.length_append, sec3_c51_len, sec3_c52_len, sec3_c53_len, sec3_c54_len, sec3_c55_len, sec3_c56_len, sec3_c57_len, sec3_c58_len, sec3_c59_len, sec3_c60_len, sec3_c61_len, sec3_c62_len, sec3_c63_len, sec3_c64_len, sec3_c65_len, sec3_c66_len, sec3_c67_len, sec3_c68_len, sec3_c69_len, sec3_c70_len, sec3_c71_len, sec3_c72_len, sec3_c73_len, sec3_c74_len, sec3_c75_len]
def sec3_b4 : List String := sec3_c76 ++ sec3_c77 ++ sec3_c78 ++ sec3_c79
theorem sec3_b4_len : sec3_b4.length = 151 := by simp only [sec3_b4, List.length_append, sec3_c76_len, sec3_c77_len, sec3_c78_len, sec3_c79_len]
def sec3 : List String := sec3_b1 ++ sec3_b2 ++ sec3_b3 ++ sec3_b4
theorem sec3_count : sec3.length = 3901 := by simp only [sec3, List.length_append, sec3_b1_len, sec3_b2_len, sec3_b3_len, sec3_b4_len]

-- 4 The Holographic Map (5177 tokens, 104 chunks)
def sec4_c1 : List String := ["4", "The", "Holographic", "Map", "We", "ve", "see", "that", "infinite", "dimensional", "symmetry", "enhancements", "are", "encoded", "in", "the", "infrared", "behavior", "of", "amplitudes", "and", "seem", "to", "have", "a", "natural", "description", "in", "terms", "of", "currents", "in", "a", "2D", "celestial", "CFT", "We", "ve", "also", "seen", "from", "the", "stress", "tensor", "example", "a", "hint", "of", "what", "scattering"]
theorem sec4_c1_len : sec4_c1.length = 50 := rfl
theorem sec4_c1_first : sec4_c1.head? = some "4" := rfl
theorem sec4_c1_last : sec4_c1.getLast? = some "scattering" := rfl
def sec4_c2 : List String := ["basis", "we", "want", "to", "go", "to", "We", "will", "now", "start", "by", "constructing", "the", "dictionary", "for", "single", "particle", "external", "states", "and", "then", "explore", "how", "this", "holographic", "map", "rearranges", "features", "of", "scattering", "familiar", "from", "momentum", "space", "into", "a", "CFT", "language", "4", "1", "The", "Start", "of", "a", "Dictionary", "While", "the", "IR", "dynamics", "hinted"]
theorem sec4_c2_len : sec4_c2.length = 50 := rfl
theorem sec4_c2_first : sec4_c2.head? = some "basis" := rfl
theorem sec4_c2_last : sec4_c2.getLast? = some "hinted" := rfl
def sec4_c3 : List String := ["at", "the", "presence", "of", "2D", "currents", "the", "aim", "of", "16", "18", "was", "to", "take", "us", "beyond", "the", "soft", "limit", "of", "scattering", "The", "way", "to", "do", "this", "is", "to", "change", "our", "scattering", "basis", "This", "amounts", "to", "changing", "the", "wavepackets", "we", "prepare", "for", "the", "in", "and", "out", "states", "Let", "us", "start", "with"]
theorem sec4_c3_len : sec4_c3.length = 50 := rfl
theorem sec4_c3_first : sec4_c3.head? = some "at" := rfl
theorem sec4_c3_last : sec4_c3.getLast? = some "with" := rfl
def sec4_c4 : List String := ["the", "definition", "of", "a", "conformal", "primary", "wavefunction", "17", "Definition", "A", "conformal", "primary", "wavefunction", "is", "a", "function", "on", "R1", "3", "which", "transforms", "under", "SL", "2", "C", "as", "a", "2D", "conformal", "primary", "of", "conformal", "dimension", "and", "spin", "J", "and", "a", "4D", "spinor", "tensor", "field", "of", "spin", "s", "Φs", "J", "aw", "b", "a"]
theorem sec4_c4_len : sec4_c4.length = 50 := rfl
theorem sec4_c4_first : sec4_c4.head? = some "the" := rfl
theorem sec4_c4_last : sec4_c4.getLast? = some "a" := rfl
def sec4_c5 : List String := ["w", "b", "Λµν", "X", "ν", "cw", "d", "c", "w", "d", "J", "Ds", "Λ", "Φs", "X", "µ", "w", "w", "cw", "d", "J", "c", "w", "d", "J", "4", "1", "where", "Ds", "Λ", "is", "the", "3", "1D", "spin", "s", "representation", "of", "the", "Lorentz", "algebra", "In", "what", "follows", "we", "will", "also", "demand", "that", "our"]
theorem sec4_c5_len : sec4_c5.length = 50 := rfl
theorem sec4_c5_first : sec4_c5.head? = some "w" := rfl
theorem sec4_c5_last : sec4_c5.getLast? = some "our" := rfl
def sec4_c6 : List String := ["wavefunctions", "are", "solutions", "to", "the", "corresponding", "spin", "s", "linearized", "bulk", "equations", "of", "motion", "For", "massless", "fields", "radiative", "solutions", "will", "have", "J", "s", "These", "restrictions", "can", "be", "relaxed", "in", "which", "case", "we", "refer", "to", "them", "as", "generalized", "primaries", "47", "Given", "such", "a", "wavefunction", "we", "can", "construct", "a", "celestial", "primary", "operator", "as"]
theorem sec4_c6_len : sec4_c6.length = 50 := rfl
theorem sec4_c6_first : sec4_c6.head? = some "wavefunctions" := rfl
theorem sec4_c6_last : sec4_c6.getLast? = some "as" := rfl
def sec4_c7 : List String := ["follows", "48", "s", "O", "J", "w", "w", "i", "O", "s", "X", "µ", "Φs", "J", "X", "µ", "w", "w", "Σ", "4", "2", "The", "superscript", "on", "the", "operator", "indicates", "whether", "the", "operator", "is", "incoming", "or", "outgoing", "It", "is", "23", "selected", "by", "an", "appropriate", "analytic", "continuation", "of", "X", "µ", "in", "the", "wavefunction", "6"]
theorem sec4_c7_len : sec4_c7.length = 50 := rfl
theorem sec4_c7_first : sec4_c7.head? = some "follows" := rfl
theorem sec4_c7_last : sec4_c7.getLast? = some "6" := rfl
def sec4_c8 : List String := ["as", "indicated", "by", "the", "subscript", "X", "µ", "X", "µ", "i", "1", "0", "0", "0", "Much", "like", "in", "the", "momentum", "case", "we", "need", "a", "local", "operator", "in", "the", "bulk", "and", "an", "inner", "product", "on", "a", "Cauchy", "slice", "To", "prepare", "the", "in", "and", "out", "states", "we", "can", "push", "these", "Cauchy", "slices", "to"]
theorem sec4_c8_len : sec4_c8.length = 50 := rfl
theorem sec4_c8_first : sec4_c8.head? = some "as" := rfl
theorem sec4_c8_last : sec4_c8.getLast? = some "to" := rfl
def sec4_c9 : List String := ["I", "so", "that", "we", "can", "define", "these", "operators", "in", "terms", "of", "boundary", "data", "By", "construction", "the", "transformation", "law", "4", "1", "gives", "us", "an", "object", "which", "transforms", "like", "a", "local", "2D", "quasi", "primary", "We", "can", "see", "this", "as", "follows", "In", "section", "2", "11", "we", "introduced", "SL", "2", "C", "generators", "acting", "as"]
theorem sec4_c9_len : sec4_c9.length = 50 := rfl
theorem sec4_c9_first : sec4_c9.head? = some "I" := rfl
theorem sec4_c9_last : sec4_c9.getLast? = some "as" := rfl
def sec4_c10 : List String := ["isometries", "in", "4D", "2", "4", "and", "conformal", "isometries", "in", "2D", "2", "17", "explicitly", "realizing", "this", "isomorphism", "by", "embedding", "the", "celestial", "sphere", "into", "the", "R1", "3", "lightcone", "via", "2", "24", "If", "we", "distinguish", "the", "action", "on", "X", "µ", "versus", "on", "w", "w", "with", "appropriate", "subscripts", "the", "infinitesimal", "version", "of", "4", "2"]
theorem sec4_c10_len : sec4_c10.length = 50 := rfl
theorem sec4_c10_first : sec4_c10.head? = some "isometries" := rfl
theorem sec4_c10_last : sec4_c10.getLast? = some "2" := rfl
def sec4_c11 : List String := ["amounts", "to", "49", "MRµν1", "3", "MCµν", "Φs", "J", "X", "σ", "w", "w", "0", "4", "3", "Both", "the", "left", "and", "right", "hand", "sides", "of", "4", "2", "are", "operators", "defined", "on", "the", "4D", "Hilbert", "space", "H", "Acting", "with", "the", "corresponding", "generators", "of", "section", "2", "2", "which", "for", "the", "sake", "of", "comparing", "to"]
theorem sec4_c11_len : sec4_c11.length = 50 := rfl
theorem sec4_c11_first : sec4_c11.head? = some "amounts" := rfl
theorem sec4_c11_last : sec4_c11.getLast? = some "to" := rfl
def sec4_c12 : List String := ["the", "µν", "the", "Lorentz", "invariance", "of", "the", "inner", "product", "and", "4", "3", "implies", "notation", "here", "we", "denote", "MH", "s", "s", "µν", "µν", "w", "w", "LMCµν", "O", "J", "w", "w", "MH", "O", "s", "X", "LM", "µν1", "3", "O", "s", "X", "MH", "O", "J", "R", "4", "4", "up", "to", "the", "same", "caveat"]
theorem sec4_c12_len : sec4_c12.length = 50 := rfl
theorem sec4_c12_first : sec4_c12.head? = some "the" := rfl
theorem sec4_c12_last : sec4_c12.getLast? = some "caveat" := rfl
def sec4_c13 : List String := ["about", "gauge", "transformation", "equivalence", "classes", "discussed", "at", "the", "end", "of", "section", "2", "2", "Explicitly", "we", "thus", "have", "L0", "Oh", "h", "2", "w", "w", "h", "Oh", "h", "L", "1", "Oh", "h", "w", "Oh", "h", "L", "1", "Oh", "h", "w", "2", "w", "2wh", "Oh", "h", "L", "0", "Oh", "h", "2", "w", "w"]
theorem sec4_c13_len : sec4_c13.length = 50 := rfl
theorem sec4_c13_first : sec4_c13.head? = some "about" := rfl
theorem sec4_c13_last : sec4_c13.getLast? = some "w" := rfl
def sec4_c14 : List String := ["h", "Oh", "h", "L", "1", "Oh", "h", "w", "Oh", "h", "L", "1", "Oh", "h", "w", "2", "w", "2w", "h", "Oh", "h", "4", "5", "where", "1", "1", "h", "J", "h", "J", "4", "6", "2", "2", "While", "we", "have", "gotten", "a", "long", "way", "by", "specifying", "the", "covariance", "properties", "of", "the", "external", "wavefunctions"]
theorem sec4_c14_len : sec4_c14.length = 50 := rfl
theorem sec4_c14_first : sec4_c14.head? = some "h" := rfl
theorem sec4_c14_last : sec4_c14.getLast? = some "wavefunctions" := rfl
def sec4_c15 : List String := ["let", "us", "actually", "construct", "them", "The", "building", "blocks", "for", "such", "conformal", "primaries", "are", "objects", "which", "transform", "with", "definite", "SL", "2", "C", "weight", "under", "X", "µ", "7", "Λµν", "X", "ν", "w", "7", "aw", "b", "cw", "d", "w", "7", "a", "w", "b", "c", "w", "d", "4", "7", "Starting", "from", "the", "reference", "vector"]
theorem sec4_c15_len : sec4_c15.length = 50 := rfl
theorem sec4_c15_first : sec4_c15.head? = some "let" := rfl
theorem sec4_c15_last : sec4_c15.getLast? = some "vector" := rfl
def sec4_c16 : List String := ["q", "µ", "and", "polarization", "vectors", "ǫµ", "of", "2", "24", "and", "2", "49", "we", "can", "construct", "the", "following", "null", "tetrad", "47", "lµ", "qµ", "q", "X", "nµ", "X", "µ", "X2", "µ", "l", "2", "mµ", "ǫµw", "ǫw", "X", "lµ", "6", "µ", "ǫw", "X", "lµ", "m", "µ", "ǫw", "4", "8", "We", "will", "see", "in"]
theorem sec4_c16_len : sec4_c16.length = 50 := rfl
theorem sec4_c16_first : sec4_c16.head? = some "q" := rfl
theorem sec4_c16_last : sec4_c16.getLast? = some "in" := rfl
def sec4_c17 : List String := ["what", "follows", "that", "this", "regulator", "is", "needed", "for", "the", "convergence", "of", "the", "Mellin", "transform", "that", "defines", "these", "wavefunctions", "and", "will", "also", "regulate", "singularities", "they", "would", "otherwise", "have", "We", "will", "suppress", "this", "when", "reasonable", "as", "well", "as", "the", "s", "superscript", "on", "operators", "and", "wavefunctions", "whenever", "our", "modes", "are", "radiative", "and", "its"]
theorem sec4_c17_len : sec4_c17.length = 50 := rfl
theorem sec4_c17_first : sec4_c17.head? = some "what" := rfl
theorem sec4_c17_last : sec4_c17.getLast? = some "its" := rfl
def sec4_c18 : List String := ["value", "is", "apparent", "from", "the", "context", "24", "which", "further", "decomposes", "into", "the", "spin", "frame", "lab", "oa", "o", "b", "nab", "ιa", "ι", "b", "mαb", "oa", "ι", "b", "m", "ab", "ιa", "o", "b", "4", "9", "where", "1", "ιa", "Xab", "o", "b", "4", "10", "2", "The", "SL", "2", "C", "weights", "of", "these", "objects"]
theorem sec4_c18_len : sec4_c18.length = 50 := rfl
theorem sec4_c18_first : sec4_c18.head? = some "value" := rfl
theorem sec4_c18_last : sec4_c18.getLast? = some "objects" := rfl
def sec4_c19 : List String := ["are", "summarized", "in", "table", "1", "Wavefunctions", "with", "C", "and", "J", "12", "Z", "can", "be", "constructed", "by", "taking", "products", "of", "these", "tetrad", "and", "spin", "frame", "elements", "with", "a", "scalar", "primary", "of", "the", "form", "1", "oa", "i", "q", "X", "2", "q", "a", "J", "2", "ϕgen", "f", "X", "ϕ", "ϕ", "1", "q", "X"]
theorem sec4_c19_len : sec4_c19.length = 50 := rfl
theorem sec4_c19_first : sec4_c19.head? = some "are" := rfl
theorem sec4_c19_last : sec4_c19.getLast? = some "X" := rfl
def sec4_c20 : List String := ["lµ", "0", "0", "oa", "0", "12", "o", "a", "0", "21", "nµ", "0", "0", "mµ", "0", "1", "m", "µ", "0", "1", "ιa", "0", "12", "4", "11", "ι", "a", "0", "12", "Table", "1", "SL", "2", "C", "quantum", "numbers", "for", "elements", "of", "our", "tetrad", "and", "spin", "frame", "Now", "to", "use", "such", "wavefunctions", "in"]
theorem sec4_c20_len : sec4_c20.length = 50 := rfl
theorem sec4_c20_first : sec4_c20.head? = some "lµ" := rfl
theorem sec4_c20_last : sec4_c20.getLast? = some "in" := rfl
def sec4_c21 : List String := ["4", "2", "we", "want", "them", "to", "also", "satisfy", "the", "appropriate", "linearized", "equations", "of", "motion", "We", "will", "focus", "on", "the", "integer", "spin", "massless", "case", "here", "Demanding", "2", "47", "we", "find", "two", "sets", "of", "solutions", "A", "J", "1", "mϕ", "h", "J", "2", "mmϕ", "and", "A", "J", "1", "m", "ϕ", "h", "J", "2"]
theorem sec4_c21_len : sec4_c21.length = 50 := rfl
theorem sec4_c21_first : sec4_c21.head? = some "4" := rfl
theorem sec4_c21_last : sec4_c21.getLast? = some "2" := rfl
def sec4_c22 : List String := ["m", "m", "ϕ", "e", "J", "1", "X", "2", "1", "m", "ϕ", "A", "e", "h", "J", "2", "X", "2", "1", "m", "m", "ϕ", "e", "J", "1", "X", "2", "1", "mϕ", "A", "e", "h", "J", "2", "X", "2", "1", "mmϕ", "The", "solutions", "4", "12", "and", "4", "13", "are", "related", "by", "the", "conformal"]
theorem sec4_c22_len : sec4_c22.length = 50 := rfl
theorem sec4_c22_first : sec4_c22.head? = some "m" := rfl
theorem sec4_c22_last : sec4_c22.getLast? = some "conformal" := rfl
def sec4_c23 : List String := ["shadow", "transform", "Z", "k", "O", "J", "w", "w", "J", "2", "e", "dw", "O2", "J", "w", "w", "2π", "w", "w", "2", "J", "w", "w", "2", "J", "4", "12", "4", "13", "4", "14", "and", "are", "thus", "not", "linearly", "independent", "Here", "the", "constant", "k", "J", "1", "J", "is", "chosen", "so", "that", "this", "transform"]
theorem sec4_c23_len : sec4_c23.length = 50 := rfl
theorem sec4_c23_first : sec4_c23.head? = some "shadow" := rfl
theorem sec4_c23_last : sec4_c23.getLast? = some "transform" := rfl
def sec4_c24 : List String := ["squares", "to", "1", "2J", "We", "have", "already", "actually", "seen", "this", "transform", "covertly", "appearing", "in", "our", "definition", "of", "the", "stress", "tensor", "3", "30", "A", "nice", "feature", "of", "4", "12", "is", "that", "these", "solutions", "are", "gauge", "equivalent", "to", "the", "Mellin", "transforms", "of", "the", "corresponding", "plane", "wave", "solutions", "up", "to", "an", "overall", "normalization"]
theorem sec4_c24_len : sec4_c24.length = 50 := rfl
theorem sec4_c24_first : sec4_c24.head? = some "squares" := rfl
theorem sec4_c24_last : sec4_c24.getLast? = some "normalization" := rfl
def sec4_c25 : List String := ["This", "integral", "transform", "is", "defined", "as", "Z", "M", "f", "dωω", "1f", "ω", "φ", "4", "15", "0", "25", "and", "can", "be", "inverted", "via", "1", "M", "φ", "ω", "2πi", "1", "Z", "c", "i", "d", "ω", "φ", "f", "ω", "4", "16", "c", "i", "For", "our", "purposes", "we", "can", "use", "the", "contour", "c", "1"]
theorem sec4_c25_len : sec4_c25.length = 50 := rfl
theorem sec4_c25_first : sec4_c25.head? = some "This" := rfl
theorem sec4_c25_last : sec4_c25.getLast? = some "1" := rfl
def sec4_c26 : List String := ["For", "the", "scalar", "we", "see", "that", "Z", "1", "i", "φ", "φ", "dωω", "1e", "iωq", "X", "ωǫ", "q", "X", "Γ", "0", "4", "17", "Meanwhile", "spin", "1", "and", "spin", "2", "wavefunctions", "similarly", "differ", "by", "an", "overall", "factor", "and", "gauge", "transformation", "Explicitly", "2", "i", "1", "µ", "ǫµ", "J", "φ", "µ", "λ", "A", "X"]
theorem sec4_c26_len : sec4_c26.length = 50 := rfl
theorem sec4_c26_first : sec4_c26.head? = some "For" := rfl
theorem sec4_c26_last : sec4_c26.getLast? = some "X" := rfl
def sec4_c27 : List String := ["w", "w", "J", "µ", "J", "Γ", "4", "18", "1", "i", "µ", "hµν", "J", "X", "w", "w", "ǫµν", "J", "φ", "µ", "ξν", "J", "ν", "ξµ", "J", "1", "Γ", "µ", "for", "gauge", "parameters", "λ", "J", "and", "ξ", "J", "whose", "explicit", "form", "can", "be", "found", "in", "48", "By", "being", "able", "to", "write", "our"]
theorem sec4_c27_len : sec4_c27.length = 50 := rfl
theorem sec4_c27_first : sec4_c27.head? = some "w" := rfl
theorem sec4_c27_last : sec4_c27.getLast? = some "our" := rfl
def sec4_c28 : List String := ["wavefunctions", "as", "integrals", "over", "the", "on", "shell", "momenta", "we", "can", "apply", "these", "integral", "transforms", "directly", "to", "S", "matrix", "elements", "to", "get", "our", "Celestial", "Amplitudes", "For", "the", "massless", "case", "the", "map", "1", "1", "becomes", "hO", "zn", "z", "n", "i", "z1", "z", "1", "O", "n", "1", "n", "Z", "Y", "i", "1", "0"]
theorem sec4_c28_len : sec4_c28.length = 50 := rfl
theorem sec4_c28_first : sec4_c28.head? = some "wavefunctions" := rfl
theorem sec4_c28_last : sec4_c28.getLast? = some "0" := rfl
def sec4_c29 : List String := ["dωi", "ωi", "i", "1", "hout", "S", "ini", "4", "19", "This", "will", "be", "the", "central", "object", "of", "study", "in", "what", "follows", "Radiative", "data", "is", "captured", "by", "1", "iR", "on", "the", "principal", "series", "17", "from", "which", "we", "can", "analytically", "continue", "to", "C", "48", "Similar", "integral", "transforms", "exist", "for", "the", "massive", "case", "which"]
theorem sec4_c29_len : sec4_c29.length = 50 := rfl
theorem sec4_c29_first : sec4_c29.head? = some "dωi" := rfl
theorem sec4_c29_last : sec4_c29.getLast? = some "which" := rfl
def sec4_c30 : List String := ["are", "built", "using", "tools", "from", "the", "CFT", "embedding", "space", "formalism", "applied", "to", "the", "p2", "m2", "hyperboloid", "16", "These", "will", "involve", "a", "three", "dimensional", "integral", "over", "the", "y", "z", "z", "of", "2", "42", "for", "each", "external", "state", "whose", "kernel", "strongly", "weights", "configurations", "that", "are", "highly", "boosted", "towards", "a", "chosen", "reference", "direction"]
theorem sec4_c30_len : sec4_c30.length = 50 := rfl
theorem sec4_c30_first : sec4_c30.head? = some "are" := rfl
theorem sec4_c30_last : sec4_c30.getLast? = some "direction" := rfl
def sec4_c31 : List String := ["w", "w", "4", "2", "Soft", "Limits", "as", "Currents", "Now", "that", "we", "have", "a", "map", "that", "takes", "us", "from", "S", "matrix", "elements", "in", "the", "usual", "energy", "eigenstates", "to", "boost", "eigenstates", "designed", "to", "transform", "as", "2D", "conformal", "correlators", "it", "is", "worth", "revisiting", "how", "energetically", "soft", "limits", "are", "now", "encoded", "A", "priori", "it"]
theorem sec4_c31_len : sec4_c31.length = 50 := rfl
theorem sec4_c31_first : sec4_c31.head? = some "w" := rfl
theorem sec4_c31_last : sec4_c31.getLast? = some "it" := rfl
def sec4_c32 : List String := ["is", "not", "obvious", "that", "a", "factorization", "that", "occurs", "in", "the", "limit", "ω", "0", "would", "turn", "into", "a", "similar", "factorization", "once", "we", "integrate", "over", "all", "energies", "Let", "us", "tackle", "this", "problem", "in", "a", "manner", "that", "takes", "the", "most", "advantage", "of", "the", "formalism", "we", "have", "reviewed", "thus", "far", "namely", "starting", "with", "asymptotic"]
theorem sec4_c32_len : sec4_c32.length = 50 := rfl
theorem sec4_c32_first : sec4_c32.head? = some "is" := rfl
theorem sec4_c32_last : sec4_c32.getLast? = some "asymptotic" := rfl
def sec4_c33 : List String := ["symmetries", "and", "our", "conformal", "26", "primary", "wavefunctions", "The", "operators", "constructed", "in", "4", "2", "generate", "the", "following", "shift", "on", "the", "bulk", "operator", "O", "s", "X", "s", "w", "w", "O", "s", "X", "iΦs", "J", "X", "w", "w", "4", "20", "O", "J", "We", "thus", "see", "that", "if", "we", "can", "identify", "conformal", "primary", "wavefunctions"]
theorem sec4_c33_len : sec4_c33.length = 50 := rfl
theorem sec4_c33_first : sec4_c33.head? = some "symmetries" := rfl
theorem sec4_c33_last : sec4_c33.getLast? = some "wavefunctions" := rfl
def sec4_c34 : List String := ["that", "correspond", "our", "asymptotic", "symmetries", "we", "know", "the", "corresponding", "celestial", "basis", "soft", "operator", "current", "It", "turns", "out", "that", "there", "are", "only", "a", "discrete", "set", "of", "conformal", "dimensions", "for", "which", "the", "conformal", "primaries", "are", "pure", "gauge", "These", "are", "listed", "for", "s", "2", "in", "table", "2", "below", "Their", "asymptotic", "symmetry", "interpretation", "can"]
theorem sec4_c34_len : sec4_c34.length = 50 := rfl
theorem sec4_c34_first : sec4_c34.head? = some "that" := rfl
theorem sec4_c34_last : sec4_c34.getLast? = some "can" := rfl
def sec4_c35 : List String := ["be", "verified", "by", "performing", "a", "large", "r", "expansion", "of", "the", "corresponding", "Goldstone", "modes", "A", "µ", "χ", "µ", "h", "µν", "1", "1", "2", "1", "0", "symmetry", "large", "U", "1", "large", "SUSY", "supertranslation", "shadow", "superrotation", "Diff", "S", "2", "Table", "2", "Conformal", "Goldstone", "modes", "of", "spontaneously", "broken", "asymptotic", "symmetries", "for", "particles", "with", "spin"]
theorem sec4_c35_len : sec4_c35.length = 50 := rfl
theorem sec4_c35_first : sec4_c35.head? = some "be" := rfl
theorem sec4_c35_last : sec4_c35.getLast? = some "spin" := rfl
def sec4_c36 : List String := ["1", "s", "2", "Let", "us", "now", "see", "how", "this", "bears", "out", "in", "the", "transformed", "amplitude", "4", "19", "As", "observed", "in", "50", "poles", "in", "ω", "will", "translate", "to", "poles", "in", "In", "particular", "if", "our", "momentum", "space", "amplitude", "behaves", "as", "A", "hout", "S", "ini", "ω", "1A", "1", "A", "0", "4", "21", "as"]
theorem sec4_c36_len : sec4_c36.length = 50 := rfl
theorem sec4_c36_first : sec4_c36.head? = some "1" := rfl
theorem sec4_c36_last : sec4_c36.getLast? = some "as" := rfl
def sec4_c37 : List String := ["we", "take", "the", "energy", "of", "one", "of", "the", "scattering", "states", "soft", "we", "see", "that", "the", "IR", "contribution", "to", "the", "Mellin", "integral", "Z", "Λ", "Λ", "a", "4", "22", "dωω", "1ω", "a", "a", "0", "will", "give", "poles", "at", "1", "0", "on", "and", "to", "the", "left", "of", "the", "principal", "series", "We", "will", "return"]
theorem sec4_c37_len : sec4_c37.length = 50 := rfl
theorem sec4_c37_first : sec4_c37.head? = some "we" := rfl
theorem sec4_c37_last : sec4_c37.getLast? = some "return" := rfl
def sec4_c38 : List String := ["to", "the", "UV", "behavior", "in", "section", "4", "4", "So", "long", "as", "it", "falls", "off", "fast", "enough", "we", "can", "use", "ǫ", "lim", "ω", "ǫ", "1", "δ", "ω", "ǫ", "0", "2", "4", "23", "Z", "4", "24", "to", "extract", "the", "residue", "in", "the", "limit", "51", "lim", "n", "n", "dωω", "1", "0", "X", "ω"]
theorem sec4_c38_len : sec4_c38.length = 50 := rfl
theorem sec4_c38_first : sec4_c38.head? = some "to" := rfl
theorem sec4_c38_last : sec4_c38.getLast? = some "ω" := rfl
def sec4_c39 : List String := ["k", "A", "k", "A", "n", "k", "We", "see", "that", "we", "have", "a", "conformal", "basis", "analog", "of", "our", "result", "from", "section", "3", "3", "Namely", "amplitudes", "in", "the", "conformal", "basis", "obey", "a", "conformally", "soft", "factorization", "which", "appear", "as", "poles", "in", "the", "celestial", "amplitude", "at", "special", "values", "of", "Moreover", "we", "have", "the", "nice"]
theorem sec4_c39_len : sec4_c39.length = 50 := rfl
theorem sec4_c39_first : sec4_c39.head? = some "k" := rfl
theorem sec4_c39_last : sec4_c39.getLast? = some "nice" := rfl
def sec4_c40 : List String := ["feature", "that", "subleading", "soft", "27", "theorems", "that", "occur", "at", "different", "orders", "in", "the", "same", "ω", "0", "limit", "get", "separated", "out", "to", "different", "values", "of", "in", "the", "conformal", "basis", "At", "the", "same", "time", "this", "is", "telling", "us", "that", "we", "need", "to", "take", "seriously", "the", "behavior", "of", "amplitudes", "continued", "off", "the", "spectrum"]
theorem sec4_c40_len : sec4_c40.length = 50 := rfl
theorem sec4_c40_first : sec4_c40.head? = some "feature" := rfl
theorem sec4_c40_last : sec4_c40.getLast? = some "spectrum" := rfl
def sec4_c41 : List String := ["that", "captures", "standard", "radiative", "states", "In", "momentum", "space", "we", "know", "there", "are", "more", "soft", "theorems", "than", "the", "ones", "with", "an", "obvious", "large", "gauge", "symmetry", "interpretation", "tabulated", "in", "table", "2", "We", "note", "that", "being", "conformal", "primary", "is", "effectively", "a", "choice", "of", "gauge", "so", "while", "this", "does", "not", "conflict", "with", "efforts", "to"]
theorem sec4_c41_len : sec4_c41.length = 50 := rfl
theorem sec4_c41_first : sec4_c41.head? = some "that" := rfl
theorem sec4_c41_last : sec4_c41.getLast? = some "to" := rfl
def sec4_c42 : List String := ["attach", "an", "asymptotic", "symmetry", "to", "such", "soft", "theorems", "using", "different", "gauge", "choices", "52", "54", "for", "the", "purpose", "of", "celestial", "CFT", "it", "would", "be", "nicer", "to", "have", "a", "construction", "that", "captures", "these", "currents", "in", "an", "SL", "2", "C", "covariant", "manner", "We", "indeed", "find", "such", "a", "structure", "by", "looking", "at", "the", "SL"]
theorem sec4_c42_len : sec4_c42.length = 50 := rfl
theorem sec4_c42_first : sec4_c42.head? = some "attach" := rfl
theorem sec4_c42_last : sec4_c42.getLast? = some "SL" := rfl
def sec4_c43 : List String := ["2", "C", "descendants", "55", "57", "Using", "the", "algebra", "2", "29", "we", "have", "L1", "L", "1", "k", "k", "L", "1", "k", "1", "2L0", "k", "1", "4", "25", "L1", "L", "1", "k", "h", "h", "i", "k", "2h", "k", "1", "L", "1", "k", "1", "h", "h", "i", "4", "26", "so", "that", "We", "see"]
theorem sec4_c43_len : sec4_c43.length = 50 := rfl
theorem sec4_c43_first : sec4_c43.head? = some "2" := rfl
theorem sec4_c43_last : sec4_c43.getLast? = some "see" := rfl
def sec4_c44 : List String := ["that", "a", "state", "with", "weight", "h", "12", "1", "k", "for", "k", "Z", "will", "have", "a", "primary", "descendant", "at", "level", "k", "An", "analogous", "computation", "holds", "for", "the", "barred", "modes", "When", "both", "the", "left", "and", "right", "handed", "weights", "take", "on", "these", "special", "half", "integer", "values", "we", "get", "a", "nested", "structure", "of", "primary"]
theorem sec4_c44_len : sec4_c44.length = 50 := rfl
theorem sec4_c44_first : sec4_c44.head? = some "that" := rfl
theorem sec4_c44_last : sec4_c44.getLast? = some "primary" := rfl
def sec4_c45 : List String := ["descendants", "as", "illustrated", "in", "figure", "3", "L", "1", "k", "1", "2", "k", "i", "1", "k", "2", "L", "1", "k", "1", "2", "k", "i", "L", "1", "k", "1", "k", "2", "1", "2", "k", "i", "L", "1", "k", "1", "k", "2", "L", "1", "k", "L", "1", "k", "1", "2", "k", "i", "L"]
theorem sec4_c45_len : sec4_c45.length = 50 := rfl
theorem sec4_c45_first : sec4_c45.head? = some "descendants" := rfl
theorem sec4_c45_last : sec4_c45.getLast? = some "L" := rfl
def sec4_c46 : List String := ["1", "k", "L", "1", "k", "1", "k", "2", "Figure", "3", "Celestial", "Diamond", "illustrating", "the", "nested", "submodule", "structure", "of", "SL", "2", "C", "primary", "descendants", "that", "exist", "for", "special", "values", "of", "the", "conformal", "weights", "In", "the", "context", "of", "celestial", "CFT", "these", "descendancy", "relations", "referred", "to", "as", "celestial", "diamonds", "49", "58", "connect", "soft"]
theorem sec4_c46_len : sec4_c46.length = 50 := rfl
theorem sec4_c46_first : sec4_c46.head? = some "1" := rfl
theorem sec4_c46_last : sec4_c46.getLast? = some "soft" := rfl
def sec4_c47 : List String := ["charges", "to", "conformal", "dressings", "capture", "shadow", "helicity", "redundancies", "and", "account", "for", "infinite", "towers", "of", "soft", "theorems", "that", "have", "appeared", "in", "the", "recent", "literature", "59", "60", "For", "the", "purpose", "of", "these", "lectures", "we", "will", "focus", "on", "the", "manner", "in", "which", "they", "28", "capture", "the", "more", "subleading", "soft", "theorems", "and", "give", "generalized"]
theorem sec4_c47_len : sec4_c47.length = 50 := rfl
theorem sec4_c47_first : sec4_c47.head? = some "charges" := rfl
theorem sec4_c47_last : sec4_c47.getLast? = some "generalized" := rfl
def sec4_c48 : List String := ["currents", "in", "CCFT", "Noting", "that", "the", "standard", "current", "conservation", "laws", "w", "jw", "0", "w", "Tww", "0", "4", "27", "as", "vanishing", "primary", "descendants", "that", "give", "null", "state", "relations", "in", "ordinary", "2D", "CFTs", "we", "now", "have", "generalized", "conservation", "laws", "that", "involve", "higher", "derivative", "descendants", "We", "will", "see", "in", "the", "next", "section", "how"]
theorem sec4_c48_len : sec4_c48.length = 50 := rfl
theorem sec4_c48_first : sec4_c48.head? = some "currents" := rfl
theorem sec4_c48_last : sec4_c48.getLast? = some "how" := rfl
def sec4_c49 : List String := ["to", "use", "the", "symmetries", "associated", "to", "these", "subleading", "soft", "theorems", "and", "their", "descendancy", "relations", "to", "derive", "recursion", "relations", "for", "celestial", "OPE", "coefficients", "Let", "us", "now", "return", "to", "the", "soft", "theorems", "we", "examined", "in", "section", "3", "and", "show", "how", "we", "can", "use", "the", "operators", "we", "ve", "defined", "in", "this", "section", "to"]
theorem sec4_c49_len : sec4_c49.length = 50 := rfl
theorem sec4_c49_first : sec4_c49.head? = some "to" := rfl
theorem sec4_c49_last : sec4_c49.getLast? = some "to" := rfl
def sec4_c50 : List String := ["reproduce", "the", "BMS", "algebra", "Starting", "with", "the", "conformal", "primary", "operators", "4", "2", "identified", "as", "asymptotic", "symmetry", "currents", "via", "table", "2", "Z", "1", "3", "d2", "w", "lim", "O", "2", "w", "w", "4", "28", "P", "z", "lim", "1", "z", "O", "2", "z", "z", "T", "z", "1", "2π", "z", "w", "4", "0", "we"]
theorem sec4_c50_len : sec4_c50.length = 50 := rfl
theorem sec4_c50_first : sec4_c50.head? = some "reproduce" := rfl
theorem sec4_c50_last : sec4_c50.getLast? = some "we" := rfl
def sec4_c51 : List String := ["define", "the", "mode", "operators", "Pa", "1", "I", "dzz", "a", "1", "P", "z", "Ln", "I", "dzz", "n", "1", "T", "z", "Defining", "the", "commutator", "of", "of", "two", "holomorphic", "operators", "via", "I", "1", "dwA", "w", "B", "z", "A", "B", "z", "2πi", "z", "4", "29", "4", "30", "we", "find", "that", "these", "mode", "operators", "obey"]
theorem sec4_c51_len : sec4_c51.length = 50 := rfl
theorem sec4_c51_first : sec4_c51.head? = some "define" := rfl
theorem sec4_c51_last : sec4_c51.getLast? = some "obey" := rfl
def sec4_c52 : List String := ["the", "BMS", "algebra", "61", "Lm", "Ln", "m", "n", "Lm", "n", "n", "1", "Ln", "Pa", "b", "a", "Pa", "n", "b", "2", "L", "m", "L", "n", "m", "n", "L", "m", "n", "n", "1", "L", "n", "Pa", "b", "b", "Pa", "b", "n", "2", "4", "31", "4", "32", "These", "statements", "rely", "on", "radial", "quantization"]
theorem sec4_c52_len : sec4_c52.length = 50 := rfl
theorem sec4_c52_first : sec4_c52.head? = some "the" := rfl
theorem sec4_c52_last : sec4_c52.getLast? = some "quantization" := rfl
def sec4_c53 : List String := ["techniques", "as", "well", "as", "the", "collinear", "behavior", "of", "amplitudes", "In", "particular", "we", "see", "the", "state", "operator", "correspondence", "h", "h", "i", "Oh", "h", "0", "0", "0i", "appearing", "implicitly", "in", "4", "26", "and", "symmetry", "generators", "defined", "on", "contours", "in", "4", "31", "Our", "understanding", "of", "how", "to", "apply", "these", "tool", "to", "celestial", "CFT"]
theorem sec4_c53_len : sec4_c53.length = 50 := rfl
theorem sec4_c53_first : sec4_c53.head? = some "techniques" := rfl
theorem sec4_c53_last : sec4_c53.getLast? = some "CFT" := rfl
def sec4_c54 : List String := ["is", "still", "evolving", "and", "we", "will", "use", "section", "5", "to", "present", "the", "current", "state", "of", "affairs", "A", "good", "reference", "for", "seeing", "the", "details", "of", "how", "to", "apply", "these", "symmetries", "to", "explicit", "amplitudes", "is", "62", "Our", "derivation", "in", "the", "next", "section", "will", "use", "similar", "tools", "as", "will", "the", "exercise", "at", "the"]
theorem sec4_c54_len : sec4_c54.length = 50 := rfl
theorem sec4_c54_first : sec4_c54.head? = some "is" := rfl
theorem sec4_c54_last : sec4_c54.getLast? = some "the" := rfl
def sec4_c55 : List String := ["end", "of", "this", "section", "Let", "us", "take", "a", "minute", "to", "look", "at", "how", "even", "just", "by", "considering", "the", "translation", "generators", "we", "get", "non", "trivial", "constraints", "on", "our", "celestial", "amplitudes", "63", "64", "Here", "we", "will", "use", "A", "to", "denote", "the", "celestial", "amplitude", "arrived", "at", "by", "Mellin", "transforming", "the", "momentum", "space", "amplitude"]
theorem sec4_c55_len : sec4_c55.length = 50 := rfl
theorem sec4_c55_first : sec4_c55.head? = some "end" := rfl
theorem sec4_c55_last : sec4_c55.getLast? = some "amplitude" := rfl
def sec4_c56 : List String := ["29", "A", "The", "constraints", "coming", "from", "Poincare", "invariance", "can", "be", "written", "as", "differential", "constraints", "in", "the", "wk", "w", "k", "of", "the", "celestial", "correlators", "Li", "A", "Li", "A", "Pµ", "A", "0", "where", "Li", "X", "Li", "k", "Li", "k", "4", "33", "X", "Li", "k", "Pµ", "k", "A", "ηk", "qµ", "k", "e", "k"]
theorem sec4_c56_len : sec4_c56.length = 50 := rfl
theorem sec4_c56_first : sec4_c56.head? = some "29" := rfl
theorem sec4_c56_last : sec4_c56.getLast? = some "k" := rfl
def sec4_c57 : List String := ["A", "k", "Pµ", "X", "Pµ", "k", "4", "34", "k", "are", "the", "symmetry", "transformations", "acting", "on", "each", "of", "the", "operators", "in", "the", "celestial", "correlator", "We", "have", "already", "derived", "the", "Li", "k", "in", "section", "4", "1", "Namely", "we", "are", "using", "this", "shorthand", "to", "denote", "the", "right", "hand", "side", "of", "4", "5", "for"]
theorem sec4_c57_len : sec4_c57.length = 50 := rfl
theorem sec4_c57_first : sec4_c57.head? = some "A" := rfl
theorem sec4_c57_last : sec4_c57.getLast? = some "for" := rfl
def sec4_c58 : List String := ["the", "k", "th", "operator", "with", "weights", "hk", "h", "k", "at", "wk", "w", "k", "We", "can", "similarly", "derive", "the", "action", "of", "the", "translation", "generator", "Pµ", "Starting", "from", "the", "momentum", "basis", "we", "have", "Pµ", "k", "A", "ηk", "ωk", "qµ", "k", "A", "4", "35", "using", "pk", "ηk", "ωk", "qk", "and", "then", "noting", "that"]
theorem sec4_c58_len : sec4_c58.length = 50 := rfl
theorem sec4_c58_first : sec4_c58.head? = some "the" := rfl
theorem sec4_c58_last : sec4_c58.getLast? = some "that" := rfl
def sec4_c59 : List String := ["the", "factor", "of", "ωk", "shifts", "the", "argument", "of", "the", "Mellin", "transform", "While", "the", "action", "of", "the", "Li", "is", "built", "into", "the", "conformal", "covariance", "of", "the", "celestial", "amplitude", "we", "get", "a", "non", "trivial", "constraint", "from", "the", "Pµ", "In", "particular", "looking", "at", "the", "q", "1", "0", "q", "q", "3", "component", "we", "have"]
theorem sec4_c59_len : sec4_c59.length = 50 := rfl
theorem sec4_c59_first : sec4_c59.head? = some "the" := rfl
theorem sec4_c59_last : sec4_c59.getLast? = some "have" := rfl
def sec4_c60 : List String := ["2", "X", "A", "1", "k", "1", "n", "0", "4", "36", "k", "For", "low", "point", "Mellin", "amplitudes", "translation", "invariance", "implies", "they", "will", "have", "singular", "support", "We", "will", "explore", "this", "in", "more", "detail", "in", "section", "4", "4", "Let", "us", "now", "turn", "to", "a", "study", "of", "collinear", "limits", "and", "how", "they", "are", "captured"]
theorem sec4_c60_len : sec4_c60.length = 50 := rfl
theorem sec4_c60_first : sec4_c60.head? = some "2" := rfl
theorem sec4_c60_last : sec4_c60.getLast? = some "captured" := rfl
def sec4_c61 : List String := ["by", "celestial", "OPEs", "Our", "ability", "to", "use", "symmetries", "to", "constrain", "them", "will", "prove", "to", "be", "a", "key", "feature", "of", "our", "celestial", "story", "4", "3", "Collinear", "Limits", "as", "OPEs", "We", "have", "seen", "that", "by", "tuning", "the", "conformal", "dimensions", "of", "our", "operators", "we", "land", "on", "celestial", "currents", "which", "obey", "conformally", "soft", "factorization"]
theorem sec4_c61_len : sec4_c61.length = 50 := rfl
theorem sec4_c61_first : sec4_c61.head? = some "by" := rfl
theorem sec4_c61_last : sec4_c61.getLast? = some "factorization" := rfl
def sec4_c62 : List String := ["theorems", "We", "can", "also", "consider", "what", "happens", "when", "we", "move", "operators", "around", "on", "the", "celestial", "sphere", "From", "the", "amplitudes", "side", "having", "two", "operators", "approach", "each", "other", "should", "correspond", "to", "a", "collinear", "limit", "In", "CFT", "this", "limit", "would", "be", "governed", "by", "an", "operator", "product", "expansion", "We", "will", "now", "show", "that", "our"]
theorem sec4_c62_len : sec4_c62.length = 50 := rfl
theorem sec4_c62_first : sec4_c62.head? = some "theorems" := rfl
theorem sec4_c62_last : sec4_c62.getLast? = some "our" := rfl
def sec4_c63 : List String := ["holographic", "dictionary", "indeed", "lands", "us", "on", "a", "celestial", "OPE", "that", "captures", "the", "collinear", "limits", "of", "scattering", "Perhaps", "surprisingly", "there", "are", "two", "routes", "one", "can", "follow", "The", "first", "is", "to", "start", "from", "the", "collinear", "limit", "of", "the", "amplitude", "and", "then", "perform", "the", "Mellin", "transform", "The", "second", "route", "is", "to", "use", "the"]
theorem sec4_c63_len : sec4_c63.length = 50 := rfl
theorem sec4_c63_first : sec4_c63.head? = some "holographic" := rfl
theorem sec4_c63_last : sec4_c63.getLast? = some "the" := rfl
def sec4_c64 : List String := ["symmetries", "we", "studied", "in", "the", "previous", "section", "to", "establish", "consistency", "conditions", "on", "the", "leading", "OPE", "coefficients", "which", "turn", "out", "to", "have", "a", "unique", "solution", "We", "will", "consider", "both", "routes", "in", "turn", "30", "In", "keeping", "with", "our", "primary", "focus", "on", "gravitational", "examples", "throughout", "these", "lectures", "we", "will", "now", "look", "at", "the"]
theorem sec4_c64_len : sec4_c64.length = 50 := rfl
theorem sec4_c64_first : sec4_c64.head? = some "symmetries" := rfl
theorem sec4_c64_last : sec4_c64.getLast? = some "the" := rfl
def sec4_c65 : List String := ["collinear", "limit", "of", "two", "outgoing", "gravitons", "Aside", "from", "the", "new", "connection", "to", "celestial", "diamonds", "the", "computation", "of", "collinear", "limits", "shown", "here", "is", "based", "off", "of", "65", "See", "also", "21", "61", "To", "do", "so", "we", "will", "need", "to", "take", "a", "holomorphic", "collinear", "limit", "sending", "zij", "0", "while", "holding", "z", "ij", "fixed"]
theorem sec4_c65_len : sec4_c65.length = 50 := rfl
theorem sec4_c65_first : sec4_c65.head? = some "collinear" := rfl
theorem sec4_c65_last : sec4_c65.getLast? = some "fixed" := rfl
def sec4_c66 : List String := ["From", "the", "momentum", "space", "amplitude", "we", "have", "X", "4", "37", "Splitssi", "sj", "pi", "pj", "Aℓ1", "ℓn", "p1", "P", "pn", "lim", "Aℓ1", "ℓn", "p1", "pn", "zij", "0", "s", "2", "where", "P", "µ", "pµi", "pµj", "ωP", "ωi", "ωj", "4", "38", "and", "the", "collinear", "splitting", "factors", "have", "the", "following", "non", "zero", "components", "Split222"]
theorem sec4_c66_len : sec4_c66.length = 50 := rfl
theorem sec4_c66_first : sec4_c66.head? = some "From" := rfl
theorem sec4_c66_last : sec4_c66.getLast? = some "Split222" := rfl
def sec4_c67 : List String := ["pi", "pj", "κ", "z", "ij", "ωP2", "2", "zij", "ωi", "ωj", "Split", "2", "2", "2", "pi", "pj", "κ", "z", "ij", "ωj3", "2", "zij", "ωi", "ωP2", "4", "39", "Upon", "performing", "the", "change", "of", "variables", "ωi", "tωP", "ωj", "1", "t", "ωP", "4", "40", "the", "Mellin", "transform", "hitting", "the", "splitting", "function", "takes", "the", "form"]
theorem sec4_c67_len : sec4_c67.length = 50 := rfl
theorem sec4_c67_first : sec4_c67.head? = some "pi" := rfl
theorem sec4_c67_last : sec4_c67.getLast? = some "form" := rfl
def sec4_c68 : List String := ["Z", "0", "dωi", "ωi", "i", "1", "Z", "0", "κ", "z", "ij", "1", "dωj", "ωj", "j", "Split222", "2", "zij", "Z", "1", "0", "i", "1", "dtt", "1", "t", "j", "2", "Z", "0", "j", "1", "dωP", "ωP", "i", "4", "41", "and", "similarly", "for", "Split", "2", "2", "2", "pi", "pj", "The", "term", "in", "brackets"]
theorem sec4_c68_len : sec4_c68.length = 50 := rfl
theorem sec4_c68_first : sec4_c68.head? = some "Z" := rfl
theorem sec4_c68_last : sec4_c68.getLast? = some "brackets" := rfl
def sec4_c69 : List String := ["is", "the", "only", "t", "dependence", "and", "this", "integral", "gives", "the", "Euler", "beta", "function", "We", "thus", "have", "κ", "z", "12", "B", "1", "1", "2", "1", "O", "1", "2", "2", "z2", "z", "2", "2", "z12", "κ", "z", "O", "1", "2", "z1", "z", "1", "O", "1", "2", "z2", "z", "2", "12", "B", "1"]
theorem sec4_c69_len : sec4_c69.length = 50 := rfl
theorem sec4_c69_first : sec4_c69.head? = some "is" := rfl
theorem sec4_c69_last : sec4_c69.getLast? = some "1" := rfl
def sec4_c70 : List String := ["1", "2", "3", "O", "1", "2", "2", "z2", "z", "2", "2", "z12", "O", "1", "2", "z1", "z", "1", "O", "1", "2", "z2", "z", "2", "4", "42", "Let", "us", "now", "see", "how", "we", "can", "actually", "derive", "these", "leading", "OPE", "coefficients", "using", "celestial", "symmetries", "and", "what", "we", "ve", "covered", "thus", "far", "First"]
theorem sec4_c70_len : sec4_c70.length = 50 := rfl
theorem sec4_c70_first : sec4_c70.head? = some "1" := rfl
theorem sec4_c70_last : sec4_c70.getLast? = some "First" := rfl
def sec4_c71 : List String := ["let", "us", "look", "at", "how", "our", "discussion", "of", "the", "Poincare", "invariance", "4", "33", "generalizes", "Looking", "back", "at", "the", "Ward", "identity", "for", "the", "subleading", "soft", "graviton", "3", "31", "we", "have", "an", "equality", "between", "a", "soft", "mode", "insertion", "which", "shifts", "the", "vacuum", "and", "a", "sum", "over", "infinitesimal", "transformations", "of", "the", "other", "operators"]
theorem sec4_c71_len : sec4_c71.length = 50 := rfl
theorem sec4_c71_first : sec4_c71.head? = some "let" := rfl
theorem sec4_c71_last : sec4_c71.getLast? = some "operators" := rfl
def sec4_c72 : List String := ["Now", "the", "soft", "and", "hard", "operators", "play", "distinct", "roles", "From", "the", "point", "of", "view", "of", "celestial", "diamonds", "the", "soft", "theorems", "come", "from", "operators", "at", "either", "the", "left", "right", "corner", "The", "right", "left", "corner", "is", "its", "shadow", "and", "these", "both", "descend", "to", "the", "soft", "charge", "at", "the", "bottom", "corner", "Looking", "at"]
theorem sec4_c72_len : sec4_c72.length = 50 := rfl
theorem sec4_c72_first : sec4_c72.head? = some "Now" := rfl
theorem sec4_c72_last : sec4_c72.getLast? = some "at" := rfl
def sec4_c73 : List String := ["the", "form", "of", "the", "constraint", "equations", "3", "11", "we", "see", "that", "while", "the", "soft", "charge", "is", "a", "primary", "descendant", "it", "is", "being", "equated", "to", "a", "hard", "charge", "which", "should", "thus", "also", "be", "a", "primary", "but", "is", "not", "a", "descendant", "31", "We", "can", "thus", "think", "of", "a", "Ward", "identity", "as", "living"]
theorem sec4_c73_len : sec4_c73.length = 50 := rfl
theorem sec4_c73_first : sec4_c73.head? = some "the" := rfl
theorem sec4_c73_last : sec4_c73.getLast? = some "living" := rfl
def sec4_c74 : List String := ["at", "the", "bottom", "corners", "of", "the", "celestial", "diamond", "If", "we", "smear", "this", "relation", "with", "a", "function", "in", "the", "kernel", "of", "the", "descendancy", "relation", "that", "takes", "us", "from", "the", "soft", "theorem", "to", "this", "soft", "charge", "the", "contribution", "from", "the", "soft", "charge", "will", "vanish", "and", "we", "are", "left", "with", "a", "global", "symmetry"]
theorem sec4_c74_len : sec4_c74.length = 50 := rfl
theorem sec4_c74_first : sec4_c74.head? = some "at" := rfl
theorem sec4_c74_last : sec4_c74.getLast? = some "symmetry" := rfl
def sec4_c75 : List String := ["of", "the", "form", "X", "X", "hO1", "δ", "Ok", "On", "i", "0", "4", "43", "hO1", "δ", "Ok", "On", "i", "0", "k", "k", "where", "we", "are", "taking", "into", "account", "that", "for", "all", "but", "the", "leading", "soft", "theorems", "in", "gauge", "theory", "and", "gravity", "there", "are", "independent", "identities", "coming", "from", "each", "helicity", "The", "sub"]
theorem sec4_c75_len : sec4_c75.length = 50 := rfl
theorem sec4_c75_first : sec4_c75.head? = some "of" := rfl
theorem sec4_c75_last : sec4_c75.getLast? = some "sub" := rfl
def sec4_c76 : List String := ["subleading", "soft", "graviton", "appears", "at", "1", "J", "2", "and", "has", "a", "level", "4", "primary", "descendant", "For", "the", "purpose", "of", "these", "lectures", "let", "us", "start", "with", "the", "corresponding", "global", "symmetry", "transformation", "identified", "in", "65", "κ", "δ", "O", "k", "Jk", "zk", "z", "k", "2hk", "2hk", "1", "8hk", "zk", "zk", "3zk2", "z2k", "O"]
theorem sec4_c76_len : sec4_c76.length = 50 := rfl
theorem sec4_c76_first : sec4_c76.head? = some "subleading" := rfl
theorem sec4_c76_last : sec4_c76.getLast? = some "O" := rfl
def sec4_c77 : List String := ["k", "1", "Jk", "zk", "z", "k", "4", "κ", "δ", "O", "k", "Jk", "zk", "z", "k", "2h", "k", "2h", "k", "1", "8h", "k", "z", "k", "z", "k", "3z", "k2", "z", "2k", "O", "k", "1", "Jk", "zk", "z", "k", "4", "4", "44", "Acting", "with", "these", "symmetries", "on", "an", "ansatz", "OPE", "of", "the"]
theorem sec4_c77_len : sec4_c77.length = 50 := rfl
theorem sec4_c77_first : sec4_c77.head? = some "k" := rfl
theorem sec4_c77_last : sec4_c77.getLast? = some "the" := rfl
def sec4_c78 : List String := ["form", "O", "1", "2", "z1", "z", "1", "O", "1", "2", "z2", "z", "2", "κ", "z", "12", "E", "1", "2", "O", "1", "2", "2", "z2", "z", "2", "2", "z12", "4", "45", "motivated", "by", "dimensional", "analysis", "gives", "a", "recursion", "relation", "for", "the", "E", "1", "2", "1", "1", "1", "2", "E", "1", "1"]
theorem sec4_c78_len : sec4_c78.length = 50 := rfl
theorem sec4_c78_first : sec4_c78.head? = some "form" := rfl
theorem sec4_c78_last : sec4_c78.getLast? = some "1" := rfl
def sec4_c79 : List String := ["2", "2", "2", "1", "2", "2", "E", "1", "2", "1", "1", "2", "2", "1", "2", "2", "1", "E", "1", "2", "4", "46", "Combined", "with", "another", "recursion", "relation", "from", "translation", "invariance", "that", "you", "will", "derive", "in", "the", "exercises", "and", "the", "fact", "that", "1", "should", "match", "the", "normalization", "of", "the", "leading", "soft"]
theorem sec4_c79_len : sec4_c79.length = 50 := rfl
theorem sec4_c79_first : sec4_c79.head? = some "2" := rfl
theorem sec4_c79_last : sec4_c79.getLast? = some "soft" := rfl
def sec4_c80 : List String := ["graviton", "theorem", "we", "land", "on", "on", "4", "42", "We", "see", "that", "symmetries", "in", "celestial", "CFT", "are", "quite", "powerful", "While", "we", "have", "shown", "how", "to", "use", "the", "sub", "subleading", "soft", "graviton", "to", "constrain", "the", "leading", "OPE", "data", "the", "conformal", "covariance", "associated", "to", "the", "subleading", "soft", "graviton", "lets", "us", "extend", "this", "OPE"]
theorem sec4_c80_len : sec4_c80.length = 50 := rfl
theorem sec4_c80_first : sec4_c80.head? = some "graviton" := rfl
theorem sec4_c80_last : sec4_c80.getLast? = some "OPE" := rfl
def sec4_c81 : List String := ["to", "include", "descendants", "Following", "a", "similar", "spirit", "to", "4", "29", "one", "can", "investigate", "the", "symmetry", "algebras", "associated", "to", "these", "OPEs", "A", "common", "theme", "in", "the", "recent", "literature", "is", "to", "allow", "ourselves", "to", "complexify", "the", "zij", "and", "look", "at", "the", "holomorphic", "and", "antiholomorphic", "algebras", "separately", "We", "will", "highlight", "some", "of", "the"]
theorem sec4_c81_len : sec4_c81.length = 50 := rfl
theorem sec4_c81_first : sec4_c81.head? = some "to" := rfl
theorem sec4_c81_last : sec4_c81.getLast? = some "the" := rfl
def sec4_c82 : List String := ["recent", "interesting", "results", "that", "have", "expanded", "on", "this", "technology", "in", "section", "5", "4", "4", "More", "Fun", "with", "Celestial", "Amplitudes", "In", "principle", "with", "an", "understanding", "of", "the", "spectrum", "and", "OPE", "coefficients", "we", "have", "the", "data", "of", "our", "celestial", "CFT", "The", "last", "three", "subsections", "have", "been", "focused", "on", "these", "aspects", "of", "CCFT"]
theorem sec4_c82_len : sec4_c82.length = 50 := rfl
theorem sec4_c82_first : sec4_c82.head? = some "recent" := rfl
theorem sec4_c82_last : sec4_c82.getLast? = some "CCFT" := rfl
def sec4_c83 : List String := ["The", "32", "aim", "is", "then", "to", "be", "able", "to", "use", "CFT", "techniques", "to", "learn", "about", "scattering", "So", "far", "we", "have", "tried", "to", "make", "general", "statements", "about", "features", "of", "celestial", "amplitudes", "In", "this", "section", "we", "will", "take", "a", "closer", "look", "at", "the", "specific", "form", "of", "the", "transformed", "amplitudes", "focusing", "on", "massless"]
theorem sec4_c83_len : sec4_c83.length = 50 := rfl
theorem sec4_c83_first : sec4_c83.head? = some "The" := rfl
theorem sec4_c83_last : sec4_c83.getLast? = some "massless" := rfl
def sec4_c84 : List String := ["2", "2", "scattering", "This", "will", "give", "us", "a", "chance", "to", "comment", "on", "some", "of", "the", "exotic", "features", "of", "celestial", "CFT", "and", "how", "the", "can", "either", "be", "tamed", "or", "used", "as", "a", "new", "tool", "We", "will", "be", "following", "18", "and", "66", "Our", "convention", "for", "spinor", "helicity", "variables", "2", "50", "matches", "5"]
theorem sec4_c84_len : sec4_c84.length = 50 := rfl
theorem sec4_c84_first : sec4_c84.head? = some "2" := rfl
theorem sec4_c84_last : sec4_c84.getLast? = some "5" := rfl
def sec4_c85 : List String := ["as", "in", "18", "Recall", "that", "the", "momentum", "space", "amplitude", "contains", "a", "distributional", "factor", "enforcing", "momentum", "conservation", "n", "X", "4", "A", "M", "pi", "δ", "pi", "4", "47", "i", "1", "This", "δ", "function", "also", "undergoes", "the", "Mellin", "transformation", "If", "we", "make", "a", "change", "of", "variables", "ωi", "sσi", "s", "X", "ωi", "4", "48"]
theorem sec4_c85_len : sec4_c85.length = 50 := rfl
theorem sec4_c85_first : sec4_c85.head? = some "as" := rfl
theorem sec4_c85_last : sec4_c85.getLast? = some "48" := rfl
def sec4_c86 : List String := ["i", "we", "have", "n", "Z", "Y", "i", "1", "0", "dωi", "ωi", "i", "1", "Z", "P", "dss", "i", "1", "0", "n", "Z", "1", "Y", "i", "1", "0", "σi", "i", "1", "δ", "X", "i", "σi", "1", "4", "49", "Because", "the", "momentum", "conserving", "delta", "function", "is", "homogeneous", "under", "simultaneous", "scale", "transformations", "of", "all"]
theorem sec4_c86_len : sec4_c86.length = 50 := rfl
theorem sec4_c86_first : sec4_c86.head? = some "i" := rfl
theorem sec4_c86_last : sec4_c86.getLast? = some "all" := rfl
def sec4_c87 : List String := ["the", "ωi", "we", "end", "up", "with", "five", "constraints", "4", "δ", "X", "i", "ηi", "σi", "qi", "δ", "X", "i", "σi", "1", "C", "zi", "z", "i", "n", "5", "Y", "i", "1", "δ", "σi", "σi", "4", "50", "for", "some", "C", "zi", "z", "i", "which", "will", "impose", "5", "n", "constraints", "on", "the", "zij", "On"]
theorem sec4_c87_len : sec4_c87.length = 50 := rfl
theorem sec4_c87_first : sec4_c87.head? = some "the" := rfl
theorem sec4_c87_last : sec4_c87.getLast? = some "On" := rfl
def sec4_c88 : List String := ["the", "one", "hand", "the", "n", "5", "point", "functions", "are", "easy", "to", "compute", "since", "we", "have", "ij", "2", "ωi", "ωj", "z", "ij", "hiji", "2ηi", "ηj", "ωi", "ωj", "zij", "4", "51", "we", "can", "just", "substitute", "the", "ωi", "sσi", "The", "σi", "integrals", "give", "indicator", "functions", "1", "0", "1", "σi", "enforcing", "σi", "0", "1"]
theorem sec4_c88_len : sec4_c88.length = 50 := rfl
theorem sec4_c88_first : sec4_c88.head? = some "the" := rfl
theorem sec4_c88_last : sec4_c88.getLast? = some "1" := rfl
def sec4_c89 : List String := ["For", "tree", "level", "amplitudes", "the", "remaining", "s", "integral", "just", "gives", "a", "distribution", "and", "we", "are", "set", "At", "the", "same", "time", "however", "this", "also", "implies", "the", "Mellin", "2", "3", "and", "4", "point", "functions", "will", "have", "singular", "support", "7", "The", "two", "point", "function", "is", "proportional", "to", "the", "inner", "product", "for", "the", "single"]
theorem sec4_c89_len : sec4_c89.length = 50 := rfl
theorem sec4_c89_first : sec4_c89.head? = some "For" := rfl
theorem sec4_c89_last : sec4_c89.getLast? = some "single" := rfl
def sec4_c90 : List String := ["particle", "states", "hence", "a", "contact", "term", "To", "study", "the", "3", "point", "function", "we", "need", "to", "analytically", "continue", "to", "R2", "2", "where", "the", "amplitude", "will", "have", "δ", "function", "support", "in", "either", "the", "z", "ij", "or", "the", "zij", "for", "MHV", "and", "anti", "MHV", "respectively", "18", "These", "can", "be", "tamed", "with", "appropriate", "shadow"]
theorem sec4_c90_len : sec4_c90.length = 50 := rfl
theorem sec4_c90_first : sec4_c90.head? = some "particle" := rfl
theorem sec4_c90_last : sec4_c90.getLast? = some "shadow" := rfl
def sec4_c91 : List String := ["transforms", "in", "R1", "3", "67", "and", "light", "transforms", "in", "R2", "2", "68", "69", "7", "Scattering", "massive", "particles", "avoids", "these", "kinematical", "singularities", "16", "33", "Here", "we", "will", "focus", "on", "the", "4", "point", "function", "From", "global", "conformal", "invariance", "we", "expect", "the", "correlator", "of", "four", "primaries", "to", "take", "the", "form", "hOh1", "h", "1"]
theorem sec4_c91_len : sec4_c91.length = 50 := rfl
theorem sec4_c91_first : sec4_c91.head? = some "transforms" := rfl
theorem sec4_c91_last : sec4_c91.getLast? = some "1" := rfl
def sec4_c92 : List String := ["z1", "z", "1", "Oh2", "h", "2", "z2", "z", "2", "Oh3", "h", "3", "z3", "z", "3", "Oh4", "h", "4", "z4", "z", "4", "i", "where", "h", "P", "hi", "h", "P", "Y", "h", "zij3", "hi", "hj", "h", "z", "ij3", "h", "i", "h", "j", "f", "z", "z", "4", "52", "i", "j", "h", "i", "and"]
theorem sec4_c92_len : sec4_c92.length = 50 := rfl
theorem sec4_c92_first : sec4_c92.head? = some "z1" := rfl
theorem sec4_c92_last : sec4_c92.getLast? = some "and" := rfl
def sec4_c93 : List String := ["z", "z", "are", "the", "cross", "ratios", "z", "z12", "z34", "z13", "z24", "z", "z", "12", "z", "34", "z", "13", "z", "24", "4", "53", "Meanwhile", "the", "generic", "massless", "four", "point", "amplitude", "in", "momentum", "space", "takes", "the", "form", "4", "A", "H", "zi", "z", "i", "M", "s", "t", "δ", "4", "X", "pi", "H", "zi"]
theorem sec4_c93_len : sec4_c93.length = 50 := rfl
theorem sec4_c93_first : sec4_c93.head? = some "z" := rfl
theorem sec4_c93_last : sec4_c93.getLast? = some "zi" := rfl
def sec4_c94 : List String := ["z", "i", "i", "1", "Y", "i", "j", "hiji", "ηi", "ηj", "ij", "21", "13", "s", "si", "sj", "4", "54", "Following", "the", "procedure", "outlined", "above", "the", "corresponding", "celestial", "amplitude", "reduces", "to", "Z", "A", "X", "zi", "z", "i", "dωω", "β", "1M", "ω", "2", "z", "1", "ω", "2", "4", "55", "0", "P", "where", "β"]
theorem sec4_c94_len : sec4_c94.length = 50 := rfl
theorem sec4_c94_first : sec4_c94.head? = some "z" := rfl
theorem sec4_c94_last : sec4_c94.getLast? = some "β" := rfl
def sec4_c95 : List String := ["i", "1", "and", "the", "kinematical", "factor", "X", "zi", "z", "i", "is", "given", "by", "X", "zi", "z", "i", "Y", "i", "j", "h", "zij3", "hi", "hj", "h", "z", "ij3", "h", "i", "h", "j", "1", "1", "1", "θ", "z", "1", "2", "2", "2", "β", "z", "2", "6", "β", "4", "1", "z", "1", "6"]
theorem sec4_c95_len : sec4_c95.length = 50 := rfl
theorem sec4_c95_first : sec4_c95.head? = some "i" := rfl
theorem sec4_c95_last : sec4_c95.getLast? = some "6" := rfl
def sec4_c96 : List String := ["β", "4", "δ", "i", "z", "z", "4", "56", "Momentum", "conservation", "forces", "the", "cross", "ratio", "to", "be", "real", "and", "restricts", "the", "range", "of", "support", "for", "each", "4D", "crossing", "channel", "We", "have", "focused", "on", "the", "12", "34", "channel", "here", "Celestial", "amplitudes", "probe", "scattering", "at", "all", "energy", "scales", "By", "writing", "A", "in", "the"]
theorem sec4_c96_len : sec4_c96.length = 50 := rfl
theorem sec4_c96_first : sec4_c96.head? = some "β" := rfl
theorem sec4_c96_last : sec4_c96.getLast? = some "the" := rfl
def sec4_c97 : List String := ["form", "4", "55", "we", "see", "how", "to", "convert", "data", "from", "an", "EFT", "expansion", "into", "statements", "about", "the", "analytic", "structure", "in", "the", "C", "plane", "66", "This", "analyticity", "is", "very", "sensitive", "to", "the", "UV", "behavior", "As", "alluded", "to", "above", "the", "s", "integral", "for", "tree", "amplitudes", "gives", "a", "distribution", "in", "β", "Moreover", "it"]
theorem sec4_c97_len : sec4_c97.length = 50 := rfl
theorem sec4_c97_first : sec4_c97.head? = some "form" := rfl
theorem sec4_c97_last : sec4_c97.getLast? = some "it" := rfl
def sec4_c98 : List String := ["is", "formally", "divergent", "for", "4", "graviton", "scattering", "when", "the", "weights", "are", "restricted", "to", "the", "principal", "series", "spectrum", "However", "as", "pointed", "out", "in", "70", "adding", "string", "form", "factors", "saves", "this", "While", "we", "have", "spent", "most", "of", "these", "lectures", "focusing", "on", "how", "CCFT", "lets", "us", "take", "advantage", "of", "the", "symmetries", "of", "scattering"]
theorem sec4_c98_len : sec4_c98.length = 50 := rfl
theorem sec4_c98_first : sec4_c98.head? = some "is" := rfl
theorem sec4_c98_last : sec4_c98.getLast? = some "scattering" := rfl
def sec4_c99 : List String := ["this", "antiWilsonian", "approach", "hints", "at", "yet", "another", "way", "the", "celestial", "CFT", "paradigm", "might", "help", "us", "identify", "non", "trivial", "consistency", "conditions", "for", "quantum", "gravity", "Exercise", "Celestial", "Amplitudes", "are", "highly", "constrained", "by", "symmetries", "This", "exercise", "will", "provide", "some", "practice", "using", "the", "tools", "introduced", "in", "this", "section", "a", "Starting", "from", "the", "shadow", "primaries"]
theorem sec4_c99_len : sec4_c99.length = 50 := rfl
theorem sec4_c99_first : sec4_c99.head? = some "this" := rfl
theorem sec4_c99_last : sec4_c99.getLast? = some "primaries" := rfl
def sec4_c100 : List String := ["4", "13", "identify", "the", "values", "of", "at", "which", "they", "become", "pure", "gauge", "What", "asymptotic", "symmetries", "do", "they", "correspond", "to", "States", "with", "these", "values", "of", "J", "34", "will", "have", "primary", "descendants", "Show", "that", "the", "corresponding", "descendant", "wavefunctions", "indeed", "transform", "as", "in", "4", "1", "b", "Starting", "from", "the", "ward", "identity", "for", "Pµ"]
theorem sec4_c100_len : sec4_c100.length = 50 := rfl
theorem sec4_c100_first : sec4_c100.head? = some "4" := rfl
theorem sec4_c100_last : sec4_c100.getLast? = some "Pµ" := rfl
def sec4_c101 : List String := ["4", "33", "and", "the", "OPE", "ansatz", "4", "45", "derive", "the", "recursion", "relation", "for", "E", "1", "2", "that", "arises", "from", "translation", "invariance", "Show", "that", "E", "1", "2", "B", "1", "1", "2", "2", "1", "4", "57", "satisfies", "both", "this", "recursion", "relation", "and", "the", "one", "in", "4", "46", "c", "Consider", "2", "2", "massless"]
theorem sec4_c101_len : sec4_c101.length = 50 := rfl
theorem sec4_c101_first : sec4_c101.head? = some "4" := rfl
theorem sec4_c101_last : sec4_c101.getLast? = some "massless" := rfl
def sec4_c102 : List String := ["scattering", "Show", "that", "the", "momentum", "conserving", "delta", "function", "fixes", "all", "four", "energies", "to", "functions", "of", "the", "zij", "z", "ij", "by", "solving", "for", "the", "σi", "in", "4", "50", "For", "what", "values", "of", "the", "cross", "ratio", "does", "the", "celestial", "amplitude", "have", "support", "for", "each", "channel", "ij", "kl", "d", "Consider", "the", "low", "energy"]
theorem sec4_c102_len : sec4_c102.length = 50 := rfl
theorem sec4_c102_first : sec4_c102.head? = some "scattering" := rfl
theorem sec4_c102_last : sec4_c102.getLast? = some "energy" := rfl
def sec4_c103 : List String := ["expansion", "for", "the", "scattering", "of", "photons", "and", "gravitons", "X", "ω", "r", "2n", "2", "m", "2", "1", "2", "an", "m", "r", "z", "ω", "Gω", "log", "M", "ω", "z", "ω", "ΛU", "V", "r", "m", "n", "4", "58", "Using", "manipulations", "analogous", "to", "our", "study", "of", "soft", "limits", "4", "21", "4", "24", "identify", "how"]
theorem sec4_c103_len : sec4_c103.length = 50 := rfl
theorem sec4_c103_first : sec4_c103.head? = some "expansion" := rfl
theorem sec4_c103_last : sec4_c103.getLast? = some "how" := rfl
def sec4_c104 : List String := ["these", "an", "m", "r", "z", "are", "encoded", "in", "the", "complex", "β", "plane", "of", "the", "corresponding", "celestial", "amplitude", "What", "limit", "of", "scattering", "does", "fixed", "conformal", "cross", "ratio", "probe"]
theorem sec4_c104_len : sec4_c104.length = 27 := rfl
theorem sec4_c104_first : sec4_c104.head? = some "these" := rfl
theorem sec4_c104_last : sec4_c104.getLast? = some "probe" := rfl
def sec4_b1 : List String := sec4_c1 ++ sec4_c2 ++ sec4_c3 ++ sec4_c4 ++ sec4_c5 ++ sec4_c6 ++ sec4_c7 ++ sec4_c8 ++ sec4_c9 ++ sec4_c10 ++ sec4_c11 ++ sec4_c12 ++ sec4_c13 ++ sec4_c14 ++ sec4_c15 ++ sec4_c16 ++ sec4_c17 ++ sec4_c18 ++ sec4_c19 ++ sec4_c20 ++ sec4_c21 ++ sec4_c22 ++ sec4_c23 ++ sec4_c24 ++ sec4_c25
theorem sec4_b1_len : sec4_b1.length = 1250 := by simp only [sec4_b1, List.length_append, sec4_c1_len, sec4_c2_len, sec4_c3_len, sec4_c4_len, sec4_c5_len, sec4_c6_len, sec4_c7_len, sec4_c8_len, sec4_c9_len, sec4_c10_len, sec4_c11_len, sec4_c12_len, sec4_c13_len, sec4_c14_len, sec4_c15_len, sec4_c16_len, sec4_c17_len, sec4_c18_len, sec4_c19_len, sec4_c20_len, sec4_c21_len, sec4_c22_len, sec4_c23_len, sec4_c24_len, sec4_c25_len]
def sec4_b2 : List String := sec4_c26 ++ sec4_c27 ++ sec4_c28 ++ sec4_c29 ++ sec4_c30 ++ sec4_c31 ++ sec4_c32 ++ sec4_c33 ++ sec4_c34 ++ sec4_c35 ++ sec4_c36 ++ sec4_c37 ++ sec4_c38 ++ sec4_c39 ++ sec4_c40 ++ sec4_c41 ++ sec4_c42 ++ sec4_c43 ++ sec4_c44 ++ sec4_c45 ++ sec4_c46 ++ sec4_c47 ++ sec4_c48 ++ sec4_c49 ++ sec4_c50
theorem sec4_b2_len : sec4_b2.length = 1250 := by simp only [sec4_b2, List.length_append, sec4_c26_len, sec4_c27_len, sec4_c28_len, sec4_c29_len, sec4_c30_len, sec4_c31_len, sec4_c32_len, sec4_c33_len, sec4_c34_len, sec4_c35_len, sec4_c36_len, sec4_c37_len, sec4_c38_len, sec4_c39_len, sec4_c40_len, sec4_c41_len, sec4_c42_len, sec4_c43_len, sec4_c44_len, sec4_c45_len, sec4_c46_len, sec4_c47_len, sec4_c48_len, sec4_c49_len, sec4_c50_len]
def sec4_b3 : List String := sec4_c51 ++ sec4_c52 ++ sec4_c53 ++ sec4_c54 ++ sec4_c55 ++ sec4_c56 ++ sec4_c57 ++ sec4_c58 ++ sec4_c59 ++ sec4_c60 ++ sec4_c61 ++ sec4_c62 ++ sec4_c63 ++ sec4_c64 ++ sec4_c65 ++ sec4_c66 ++ sec4_c67 ++ sec4_c68 ++ sec4_c69 ++ sec4_c70 ++ sec4_c71 ++ sec4_c72 ++ sec4_c73 ++ sec4_c74 ++ sec4_c75
theorem sec4_b3_len : sec4_b3.length = 1250 := by simp only [sec4_b3, List.length_append, sec4_c51_len, sec4_c52_len, sec4_c53_len, sec4_c54_len, sec4_c55_len, sec4_c56_len, sec4_c57_len, sec4_c58_len, sec4_c59_len, sec4_c60_len, sec4_c61_len, sec4_c62_len, sec4_c63_len, sec4_c64_len, sec4_c65_len, sec4_c66_len, sec4_c67_len, sec4_c68_len, sec4_c69_len, sec4_c70_len, sec4_c71_len, sec4_c72_len, sec4_c73_len, sec4_c74_len, sec4_c75_len]
def sec4_b4 : List String := sec4_c76 ++ sec4_c77 ++ sec4_c78 ++ sec4_c79 ++ sec4_c80 ++ sec4_c81 ++ sec4_c82 ++ sec4_c83 ++ sec4_c84 ++ sec4_c85 ++ sec4_c86 ++ sec4_c87 ++ sec4_c88 ++ sec4_c89 ++ sec4_c90 ++ sec4_c91 ++ sec4_c92 ++ sec4_c93 ++ sec4_c94 ++ sec4_c95 ++ sec4_c96 ++ sec4_c97 ++ sec4_c98 ++ sec4_c99 ++ sec4_c100
theorem sec4_b4_len : sec4_b4.length = 1250 := by simp only [sec4_b4, List.length_append, sec4_c76_len, sec4_c77_len, sec4_c78_len, sec4_c79_len, sec4_c80_len, sec4_c81_len, sec4_c82_len, sec4_c83_len, sec4_c84_len, sec4_c85_len, sec4_c86_len, sec4_c87_len, sec4_c88_len, sec4_c89_len, sec4_c90_len, sec4_c91_len, sec4_c92_len, sec4_c93_len, sec4_c94_len, sec4_c95_len, sec4_c96_len, sec4_c97_len, sec4_c98_len, sec4_c99_len, sec4_c100_len]
def sec4_b5 : List String := sec4_c101 ++ sec4_c102 ++ sec4_c103 ++ sec4_c104
theorem sec4_b5_len : sec4_b5.length = 177 := by simp only [sec4_b5, List.length_append, sec4_c101_len, sec4_c102_len, sec4_c103_len, sec4_c104_len]
def sec4 : List String := sec4_b1 ++ sec4_b2 ++ sec4_b3 ++ sec4_b4 ++ sec4_b5
theorem sec4_count : sec4.length = 5177 := by simp only [sec4, List.length_append, sec4_b1_len, sec4_b2_len, sec4_b3_len, sec4_b4_len, sec4_b5_len]

-- 5 Literature Guide (557 tokens, 12 chunks)
def sec5_c1 : List String := ["5", "Literature", "Guide", "The", "papers", "7", "8", "by", "Strominger", "kicked", "off", "a", "series", "of", "insights", "into", "connections", "between", "infrared", "limits", "of", "scattering", "and", "asymptotic", "symmetries", "of", "asymptotically", "flat", "spacetimes", "with", "71", "72", "demonstrating", "an", "equivalence", "between", "soft", "theorems", "studied", "by", "Weinberg", "9", "and", "the", "asymptotic", "analysis", "of", "Bondi", "van", "der"]
theorem sec5_c1_len : sec5_c1.length = 50 := rfl
theorem sec5_c1_first : sec5_c1.head? = some "5" := rfl
theorem sec5_c1_last : sec5_c1.getLast? = some "der" := rfl
def sec5_c2 : List String := ["Burg", "Metzner", "and", "Sachs", "10", "12", "The", "fact", "that", "there", "were", "also", "corresponding", "physical", "observables", "added", "the", "third", "vertex", "to", "what", "became", "known", "as", "the", "IR", "triangle", "37", "39", "73", "Memory", "effects", "74", "77", "were", "the", "position", "space", "incarnation", "of", "the", "soft", "operators", "that", "generated", "asymptotic", "symmetry", "transformations", "and", "could"]
theorem sec5_c2_len : sec5_c2.length = 50 := rfl
theorem sec5_c2_first : sec5_c2.head? = some "Burg" := rfl
theorem sec5_c2_last : sec5_c2.getLast? = some "could" := rfl
def sec5_c3 : List String := ["serve", "as", "experimental", "probes", "of", "the", "assumptions", "built", "into", "our", "asymptotic", "analyses", "39", "40", "78", "This", "pattern", "of", "relations", "helped", "point", "to", "missing", "vertices", "and", "natural", "generalizations", "79", "88", "As", "compared", "to", "the", "leading", "supertranslation", "iteration", "which", "connected", "disparate", "research", "lines", "from", "the", "60", "s", "each", "corner", "of", "the", "superrotation"]
theorem sec5_c3_len : sec5_c3.length = 50 := rfl
theorem sec5_c3_first : sec5_c3.head? = some "serve" := rfl
theorem sec5_c3_last : sec5_c3.getLast? = some "superrotation" := rfl
def sec5_c4 : List String := ["iteration", "of", "the", "triangle", "was", "new", "20", "On", "the", "asymptotic", "symmetry", "side", "there", "had", "been", "various", "proposals", "to", "extend", "the", "Lorentz", "subgroup", "to", "include", "superrotations", "89", "With", "the", "viewpoint", "that", "soft", "theorems", "are", "equivalent", "to", "Ward", "identities", "13", "found", "a", "new", "subleading", "soft", "theorem", "for", "gravity", "which", "was", "then", "shown"]
theorem sec5_c4_len : sec5_c4.length = 50 := rfl
theorem sec5_c4_first : sec5_c4.head? = some "iteration" := rfl
theorem sec5_c4_last : sec5_c4.getLast? = some "shown" := rfl
def sec5_c5 : List String := ["to", "give", "a", "ward", "identity", "for", "superrotations", "14", "These", "infinite", "dimensional", "symmetry", "enhancements", "further", "led", "to", "new", "insights", "into", "old", "questions", "about", "IR", "divergences", "and", "dressings", "36", "90", "92", "Moreover", "the", "corresponding", "35", "symmetries", "gave", "black", "holes", "a", "source", "of", "soft", "hair", "43", "46", "an", "idea", "that", "has", "spurred", "many"]
theorem sec5_c5_len : sec5_c5.length = 50 := rfl
theorem sec5_c5_first : sec5_c5.head? = some "to" := rfl
theorem sec5_c5_last : sec5_c5.getLast? = some "many" := rfl
def sec5_c6 : List String := ["followup", "investigations", "93", "101", "A", "central", "theme", "of", "soft", "physics", "story", "19", "was", "the", "manner", "in", "which", "4D", "soft", "operators", "looked", "like", "2D", "currents", "However", "superrotations", "were", "only", "diagonalized", "for", "Rindler", "energy", "eigenstates", "14", "The", "fact", "that", "this", "symmetry", "provided", "a", "candidate", "stress", "tensor", "15", "motivated", "a", "change", "of", "basis"]
theorem sec5_c6_len : sec5_c6.length = 50 := rfl
theorem sec5_c6_first : sec5_c6.head? = some "followup" := rfl
theorem sec5_c6_last : sec5_c6.getLast? = some "basis" := rfl
def sec5_c7 : List String := ["16", "18", "While", "relevant", "work", "on", "the", "corresponding", "representations", "for", "these", "scattering", "states", "dates", "back", "to", "102", "the", "Mellin", "transform", "that", "implemented", "this", "change", "of", "basis", "was", "inspired", "by", "the", "work", "of", "103", "which", "considered", "a", "holographic", "reduction", "of", "Minkowski", "space", "onto", "hyperbolic", "slices", "A", "similar", "route", "was", "followed", "by"]
theorem sec5_c7_len : sec5_c7.length = 50 := rfl
theorem sec5_c7_first : sec5_c7.head? = some "16" := rfl
theorem sec5_c7_last : sec5_c7.getLast? = some "by" := rfl
def sec5_c8 : List String := ["50", "which", "nicely", "demonstrated", "features", "of", "the", "IR", "symmetry", "currents", "from", "this", "slicing", "point", "of", "view", "Since", "then", "there", "has", "been", "a", "concerted", "effort", "to", "understand", "how", "features", "of", "amplitudes", "get", "translated", "into", "the", "celestial", "basis", "as", "well", "as", "how", "to", "take", "advantage", "of", "the", "CFT", "structure", "to", "learn", "about"]
theorem sec5_c8_len : sec5_c8.length = 50 := rfl
theorem sec5_c8_first : sec5_c8.head? = some "50" := rfl
theorem sec5_c8_last : sec5_c8.getLast? = some "about" := rfl
def sec5_c9 : List String := ["scattering", "These", "efforts", "include", "understanding", "conformally", "soft", "modes", "104", "105", "and", "their", "relation", "48", "to", "the", "principal", "series", "basis", "identifying", "conformally", "soft", "theorems", "50", "51", "106", "109", "and", "celestial", "OPEs", "61", "62", "65", "109", "111", "extending", "the", "construction", "of", "conformal", "primaries", "to", "other", "spins", "47", "112", "114", "identifying", "constraints", "on"]
theorem sec5_c9_len : sec5_c9.length = 50 := rfl
theorem sec5_c9_first : sec5_c9.head? = some "scattering" := rfl
theorem sec5_c9_last : sec5_c9.getLast? = some "on" := rfl
def sec5_c10 : List String := ["celestial", "amplitudes", "coming", "from", "global", "symmetries", "63", "64", "115", "the", "conformal", "multiplet", "structure", "49", "56", "58", "and", "differential", "constraints", "on", "celestial", "correlators", "from", "soft", "theorems", "62", "116", "understanding", "the", "celestial", "analog", "of", "double", "copy", "relations", "47", "117", "UV", "behavior", "66", "70", "loop", "effects", "66", "118", "and", "supersymmetry", "119", "122", "identifying"]
theorem sec5_c10_len : sec5_c10.length = 50 := rfl
theorem sec5_c10_first : sec5_c10.head? = some "celestial" := rfl
theorem sec5_c10_last : sec5_c10.getLast? = some "identifying" := rfl
def sec5_c11 : List String := ["conformal", "dressings", "58", "66", "sources", "of", "central", "extensions", "123", "124", "enhanced", "symmetry", "algebras", "59", "60", "as", "well", "as", "how", "they", "connect", "to", "49", "58", "effective", "degrees", "of", "freedom", "for", "the", "spontaneously", "broken", "symmetries", "50", "125", "and", "the", "corresponding", "vertex", "operators", "123", "124", "defining", "a", "state", "operator", "correspondence", "126", "and", "investigating"]
theorem sec5_c11_len : sec5_c11.length = 50 := rfl
theorem sec5_c11_first : sec5_c11.head? = some "conformal" := rfl
theorem sec5_c11_last : sec5_c11.getLast? = some "investigating" := rfl
def sec5_c12 : List String := ["conformal", "block", "decompositions", "127", "129", "and", "more"]
theorem sec5_c12_len : sec5_c12.length = 7 := rfl
theorem sec5_c12_first : sec5_c12.head? = some "conformal" := rfl
theorem sec5_c12_last : sec5_c12.getLast? = some "more" := rfl
def sec5 : List String := sec5_c1 ++ sec5_c2 ++ sec5_c3 ++ sec5_c4 ++ sec5_c5 ++ sec5_c6 ++ sec5_c7 ++ sec5_c8 ++ sec5_c9 ++ sec5_c10 ++ sec5_c11 ++ sec5_c12
theorem sec5_count : sec5.length = 557 := by simp only [sec5, List.length_append, sec5_c1_len, sec5_c2_len, sec5_c3_len, sec5_c4_len, sec5_c5_len, sec5_c6_len, sec5_c7_len, sec5_c8_len, sec5_c9_len, sec5_c10_len, sec5_c11_len, sec5_c12_len]

-- Acknowledgements (89 tokens, 2 chunks)
def ack_c1 : List String := ["Acknowledgements", "My", "research", "is", "supported", "by", "a", "Sam", "B", "Treiman", "Fellowship", "at", "the", "Princeton", "Center", "for", "Theoretical", "Science", "These", "lectures", "are", "indebted", "to", "the", "organizers", "of", "the", "2021", "SAGEX", "PhD", "School", "in", "Amplitudes", "as", "well", "as", "my", "fellow", "celestial", "holographers", "and", "collaborators", "including", "Nima", "ArkaniHamed", "Alex", "Atanasov", "Adam", "Ball", "Scott"]
theorem ack_c1_len : ack_c1.length = 50 := rfl
theorem ack_c1_first : ack_c1.head? = some "Acknowledgements" := rfl
theorem ack_c1_last : ack_c1.getLast? = some "Scott" := rfl
def ack_c2 : List String := ["Collier", "Laura", "Donnay", "Mina", "Himwich", "Daniel", "Kapec", "Slava", "Lysov", "Zahra", "Mirzaiyan", "Prahar", "Mitra", "Sebastian", "Mizera", "Sruthi", "Narayanan", "Yorgo", "Pano", "Andrea", "Puhm", "Ana", "Maria", "Raclariu", "Burkhard", "Schwab", "Shu", "Heng", "Shao", "Andy", "Strominger", "Emilio", "Trevisani", "Herman", "Verlinde", "and", "Sasha", "Zhiboedov", "36"]
theorem ack_c2_len : ack_c2.length = 39 := rfl
theorem ack_c2_first : ack_c2.head? = some "Collier" := rfl
theorem ack_c2_last : ack_c2.getLast? = some "36" := rfl
def ack : List String := ack_c1 ++ ack_c2
theorem ack_count : ack.length = 89 := by simp only [ack, List.length_append, ack_c1_len, ack_c2_len]

-- References (2949 tokens, 59 chunks)
def refs_c1 : List String := ["References", "1", "J", "M", "Maldacena", "The", "Large", "N", "limit", "of", "superconformal", "field", "theories", "and", "supergravity", "Adv", "Theor", "Math", "Phys", "2", "1998", "231", "252", "arXiv", "hep", "th", "9711200", "2", "E", "Witten", "Anti", "de", "Sitter", "space", "and", "holography", "Adv", "Theor", "Math", "Phys", "2", "1998", "253", "291", "arXiv", "hep", "th", "9802150", "hep", "th"]
theorem refs_c1_len : refs_c1.length = 50 := rfl
theorem refs_c1_first : refs_c1.head? = some "References" := rfl
theorem refs_c1_last : refs_c1.getLast? = some "th" := rfl
def refs_c2 : List String := ["3", "O", "Aharony", "S", "S", "Gubser", "J", "M", "Maldacena", "H", "Ooguri", "and", "Y", "Oz", "Large", "N", "field", "theories", "string", "theory", "and", "gravity", "Phys", "Rept", "323", "2000", "183", "386", "arXiv", "hep", "th", "9905111", "4", "R", "J", "Eden", "P", "V", "Landshoff", "D", "I", "Olive", "and", "J", "C", "Polkinghorne", "The", "analytic", "S", "matrix"]
theorem refs_c2_len : refs_c2.length = 50 := rfl
theorem refs_c2_first : refs_c2.head? = some "3" := rfl
theorem refs_c2_last : refs_c2.getLast? = some "matrix" := rfl
def refs_c3 : List String := ["Cambridge", "Univ", "Press", "Cambridge", "1966", "5", "H", "Elvang", "and", "Y", "t", "Huang", "Scattering", "Amplitudes", "arXiv", "1308", "1697", "hep", "th", "6", "J", "M", "Henn", "and", "J", "C", "Plefka", "Scattering", "Amplitudes", "in", "Gauge", "Theories", "vol", "883", "Springer", "Berlin", "2014", "7", "A", "Strominger", "On", "BMS", "Invariance", "of", "Gravitational", "Scattering", "JHEP", "07", "2014", "152"]
theorem refs_c3_len : refs_c3.length = 50 := rfl
theorem refs_c3_first : refs_c3.head? = some "Cambridge" := rfl
theorem refs_c3_last : refs_c3.getLast? = some "152" := rfl
def refs_c4 : List String := ["arXiv", "1312", "2229", "hep", "th", "8", "A", "Strominger", "Asymptotic", "Symmetries", "of", "Yang", "Mills", "Theory", "JHEP", "07", "2014", "151", "arXiv", "1308", "0589", "hep", "th", "9", "S", "Weinberg", "Infrared", "photons", "and", "gravitons", "Phys", "Rev", "140", "1965", "B516", "B524", "10", "H", "Bondi", "M", "G", "J", "van", "der", "Burg", "and", "A", "W", "K", "Metzner"]
theorem refs_c4_len : refs_c4.length = 50 := rfl
theorem refs_c4_first : refs_c4.head? = some "arXiv" := rfl
theorem refs_c4_last : refs_c4.getLast? = some "Metzner" := rfl
def refs_c5 : List String := ["Gravitational", "waves", "in", "general", "relativity", "7", "Waves", "from", "axisymmetric", "isolated", "systems", "Proc", "Roy", "Soc", "Lond", "A269", "1962", "21", "52", "11", "R", "K", "Sachs", "Gravitational", "waves", "in", "general", "relativity", "8", "Waves", "in", "asymptotically", "flat", "space", "times", "Proc", "Roy", "Soc", "Lond", "A270", "1962", "103", "126", "12", "R", "Sachs", "Asymptotic", "symmetries", "in", "gravitational"]
theorem refs_c5_len : refs_c5.length = 50 := rfl
theorem refs_c5_first : refs_c5.head? = some "Gravitational" := rfl
theorem refs_c5_last : refs_c5.getLast? = some "gravitational" := rfl
def refs_c6 : List String := ["theory", "Phys", "Rev", "128", "1962", "2851", "2864", "13", "F", "Cachazo", "and", "A", "Strominger", "Evidence", "for", "a", "New", "Soft", "Graviton", "Theorem", "arXiv", "1404", "4091", "hep", "th", "14", "D", "Kapec", "V", "Lysov", "S", "Pasterski", "and", "A", "Strominger", "Semiclassical", "Virasoro", "symmetry", "of", "the", "quantum", "gravity", "S", "matrix", "JHEP", "08", "2014", "058", "arXiv", "1406"]
theorem refs_c6_len : refs_c6.length = 50 := rfl
theorem refs_c6_first : refs_c6.head? = some "theory" := rfl
theorem refs_c6_last : refs_c6.getLast? = some "1406" := rfl
def refs_c7 : List String := ["3312", "hep", "th", "37", "15", "D", "Kapec", "P", "Mitra", "A", "M", "Raclariu", "and", "A", "Strominger", "2D", "Stress", "Tensor", "for", "4D", "Gravity", "Phys", "Rev", "Lett", "119", "no", "12", "2017", "121601", "arXiv", "1609", "00282", "hep", "th", "16", "S", "Pasterski", "S", "H", "Shao", "and", "A", "Strominger", "Flat", "Space", "Amplitudes", "and", "Conformal", "Symmetry", "of"]
theorem refs_c7_len : refs_c7.length = 50 := rfl
theorem refs_c7_first : refs_c7.head? = some "3312" := rfl
theorem refs_c7_last : refs_c7.getLast? = some "of" := rfl
def refs_c8 : List String := ["the", "Celestial", "Sphere", "Phys", "Rev", "D96", "no", "6", "2017", "065026", "arXiv", "1701", "00049", "hep", "th", "17", "S", "Pasterski", "and", "S", "H", "Shao", "Conformal", "basis", "for", "flat", "space", "amplitudes", "Phys", "Rev", "D96", "no", "6", "2017", "065022", "arXiv", "1705", "01027", "hep", "th", "18", "S", "Pasterski", "S", "H", "Shao", "and", "A", "Strominger", "Gluon"]
theorem refs_c8_len : refs_c8.length = 50 := rfl
theorem refs_c8_first : refs_c8.head? = some "the" := rfl
theorem refs_c8_last : refs_c8.getLast? = some "Gluon" := rfl
def refs_c9 : List String := ["Amplitudes", "as", "2d", "Conformal", "Correlators", "Phys", "Rev", "D96", "no", "8", "2017", "085006", "arXiv", "1706", "03917", "hep", "th", "19", "A", "Strominger", "Lectures", "on", "the", "Infrared", "Structure", "of", "Gravity", "and", "Gauge", "Theory", "Princeton", "University", "Press", "2018", "arXiv", "1703", "05448", "hep", "th", "20", "S", "Pasterski", "Implications", "of", "Superrotations", "Phys", "Rept", "829", "2019", "1"]
theorem refs_c9_len : refs_c9.length = 50 := rfl
theorem refs_c9_first : refs_c9.head? = some "Amplitudes" := rfl
theorem refs_c9_last : refs_c9.getLast? = some "1" := rfl
def refs_c10 : List String := ["35", "arXiv", "1905", "10052", "hep", "th", "21", "A", "M", "Raclariu", "Lectures", "on", "Celestial", "Holography", "arXiv", "2107", "02075", "hep", "th", "22", "B", "Oblak", "From", "the", "Lorentz", "Group", "to", "the", "Celestial", "Sphere", "arXiv", "1508", "00920", "math", "ph", "23", "M", "Ban", "ados", "and", "I", "A", "Reyes", "A", "short", "review", "on", "Noether", "s", "theorems"]
theorem refs_c10_len : refs_c10.length = 50 := rfl
theorem refs_c10_first : refs_c10.head? = some "35" := rfl
theorem refs_c10_last : refs_c10.getLast? = some "theorems" := rfl
def refs_c11 : List String := ["gauge", "symmetries", "and", "boundary", "terms", "Int", "J", "Mod", "Phys", "D", "25", "no", "10", "2016", "1630021", "arXiv", "1601", "03616", "hep", "th", "24", "T", "R", "Taylor", "A", "Course", "in", "Amplitudes", "Phys", "Rept", "691", "2017", "1", "37", "arXiv", "1703", "05670", "hep", "th", "25", "G", "Compe", "re", "and", "A", "Fiorucci", "Advanced", "Lectures", "on", "General"]
theorem refs_c11_len : refs_c11.length = 50 := rfl
theorem refs_c11_first : refs_c11.head? = some "gauge" := rfl
theorem refs_c11_last : refs_c11.getLast? = some "General" := rfl
def refs_c12 : List String := ["Relativity", "arXiv", "1801", "07064", "hep", "th", "26", "S", "Weinberg", "The", "Quantum", "theory", "of", "fields", "Vol", "1", "Foundations", "Cambridge", "University", "Press", "6", "2005", "27", "S", "Banerjee", "Null", "Infinity", "and", "Unitary", "Representation", "of", "The", "Poincare", "Group", "JHEP", "01", "2019", "205", "arXiv", "1801", "10171", "hep", "th", "28", "Y", "Hamada", "M", "S", "Seo", "and"]
theorem refs_c12_len : refs_c12.length = 50 := rfl
theorem refs_c12_first : refs_c12.head? = some "Relativity" := rfl
theorem refs_c12_last : refs_c12.getLast? = some "and" := rfl
def refs_c13 : List String := ["G", "Shiu", "Large", "gauge", "transformations", "and", "little", "group", "for", "soft", "photons", "Phys", "Rev", "D", "96", "no", "10", "2017", "105013", "arXiv", "1704", "08773", "hep", "th", "38", "29", "M", "Campiglia", "and", "A", "Laddha", "Asymptotic", "symmetries", "of", "QED", "and", "Weinberg", "s", "soft", "photon", "theorem", "JHEP", "07", "2015", "115", "arXiv", "1505", "05346", "hep", "th"]
theorem refs_c13_len : refs_c13.length = 50 := rfl
theorem refs_c13_first : refs_c13.head? = some "G" := rfl
theorem refs_c13_last : refs_c13.getLast? = some "th" := rfl
def refs_c14 : List String := ["30", "G", "Barnich", "and", "C", "Troessaert", "BMS", "charge", "algebra", "JHEP", "12", "2011", "105", "arXiv", "1106", "0213", "hep", "th", "31", "A", "Strominger", "and", "A", "Zhiboedov", "Superrotations", "and", "Black", "Hole", "Pair", "Creation", "Class", "Quant", "Grav", "34", "no", "6", "2017", "064002", "arXiv", "1610", "00639", "hep", "th", "32", "F", "E", "Low", "Scattering", "of", "light"]
theorem refs_c14_len : refs_c14.length = 50 := rfl
theorem refs_c14_first : refs_c14.head? = some "30" := rfl
theorem refs_c14_last : refs_c14.getLast? = some "light" := rfl
def refs_c15 : List String := ["of", "very", "low", "frequency", "by", "systems", "of", "spin", "1", "2", "Phys", "Rev", "96", "1954", "1428", "1432", "33", "M", "Gell", "Mann", "and", "M", "L", "Goldberger", "Scattering", "of", "low", "energy", "photons", "by", "particles", "of", "spin", "1", "2", "Phys", "Rev", "96", "1954", "1433", "1438", "34", "F", "E", "Low", "Bremsstrahlung", "of", "very", "low", "energy"]
theorem refs_c15_len : refs_c15.length = 50 := rfl
theorem refs_c15_first : refs_c15.head? = some "of" := rfl
theorem refs_c15_last : refs_c15.getLast? = some "energy" := rfl
def refs_c16 : List String := ["quanta", "in", "elementary", "particle", "collisions", "Phys", "Rev", "110", "1958", "974", "977", "35", "T", "H", "Burnett", "and", "N", "M", "Kroll", "Extension", "of", "the", "low", "soft", "photon", "theorem", "Phys", "Rev", "Lett", "20", "1968", "86", "36", "D", "Kapec", "M", "Perry", "A", "M", "Raclariu", "and", "A", "Strominger", "Infrared", "Divergences", "in", "QED", "Revisited", "Phys", "Rev"]
theorem refs_c16_len : refs_c16.length = 50 := rfl
theorem refs_c16_first : refs_c16.head? = some "quanta" := rfl
theorem refs_c16_last : refs_c16.getLast? = some "Rev" := rfl
def refs_c17 : List String := ["D", "96", "no", "8", "2017", "085002", "arXiv", "1705", "04311", "hep", "th", "37", "A", "Strominger", "and", "A", "Zhiboedov", "Gravitational", "Memory", "BMS", "Supertranslations", "and", "Soft", "Theorems", "JHEP", "01", "2016", "086", "arXiv", "1411", "5745", "hep", "th", "38", "S", "Pasterski", "A", "Strominger", "and", "A", "Zhiboedov", "New", "Gravitational", "Memories", "JHEP", "12", "2016", "053", "arXiv", "1502"]
theorem refs_c17_len : refs_c17.length = 50 := rfl
theorem refs_c17_first : refs_c17.head? = some "D" := rfl
theorem refs_c17_last : refs_c17.getLast? = some "1502" := rfl
def refs_c18 : List String := ["06120", "hep", "th", "39", "S", "Pasterski", "Asymptotic", "Symmetries", "and", "Electromagnetic", "Memory", "JHEP", "09", "2017", "154", "arXiv", "1505", "00716", "hep", "th", "40", "L", "Susskind", "Electromagnetic", "Memory", "arXiv", "1507", "02584", "hep", "th", "41", "K", "Prabhu", "Conservation", "of", "asymptotic", "charges", "from", "past", "to", "future", "null", "infinity", "Maxwell", "fields", "JHEP", "10", "2018", "113", "arXiv"]
theorem refs_c18_len : refs_c18.length = 50 := rfl
theorem refs_c18_first : refs_c18.head? = some "06120" := rfl
theorem refs_c18_last : refs_c18.getLast? = some "arXiv" := rfl
def refs_c19 : List String := ["1808", "07863", "gr", "qc", "42", "T", "He", "P", "Mitra", "and", "A", "Strominger", "2D", "Kac", "Moody", "Symmetry", "of", "4D", "Yang", "Mills", "Theory", "JHEP", "10", "2016", "137", "arXiv", "1503", "02663", "hep", "th", "43", "S", "Hawking", "The", "Information", "Paradox", "for", "Black", "Holes", "arXiv", "1509", "01147", "hep", "th", "39", "44", "S", "W", "Hawking", "M"]
theorem refs_c19_len : refs_c19.length = 50 := rfl
theorem refs_c19_first : refs_c19.head? = some "1808" := rfl
theorem refs_c19_last : refs_c19.getLast? = some "M" := rfl
def refs_c20 : List String := ["J", "Perry", "and", "A", "Strominger", "Soft", "Hair", "on", "Black", "Holes", "Phys", "Rev", "Lett", "116", "no", "23", "2016", "231301", "arXiv", "1601", "00921", "hep", "th", "45", "S", "W", "Hawking", "M", "J", "Perry", "and", "A", "Strominger", "Superrotation", "Charge", "and", "Supertranslation", "Hair", "on", "Black", "Holes", "JHEP", "05", "2017", "161", "arXiv", "1611", "09175", "hep", "th"]
theorem refs_c20_len : refs_c20.length = 50 := rfl
theorem refs_c20_first : refs_c20.head? = some "J" := rfl
theorem refs_c20_last : refs_c20.getLast? = some "th" := rfl
def refs_c21 : List String := ["46", "A", "Strominger", "Black", "Hole", "Information", "Revisited", "arXiv", "1706", "07143", "hep", "th", "47", "S", "Pasterski", "and", "A", "Puhm", "Shifting", "Spin", "on", "the", "Celestial", "Sphere", "arXiv", "2012", "15694", "hep", "th", "48", "L", "Donnay", "S", "Pasterski", "and", "A", "Puhm", "Asymptotic", "Symmetries", "and", "Celestial", "CFT", "JHEP", "09", "2020", "176", "arXiv", "2005", "08990", "hep"]
theorem refs_c21_len : refs_c21.length = 50 := rfl
theorem refs_c21_first : refs_c21.head? = some "46" := rfl
theorem refs_c21_last : refs_c21.getLast? = some "hep" := rfl
def refs_c22 : List String := ["th", "49", "S", "Pasterski", "A", "Puhm", "and", "E", "Trevisani", "Celestial", "Diamonds", "Conformal", "Multiplets", "in", "Celestial", "CFT", "arXiv", "2105", "03516", "hep", "th", "50", "C", "Cheung", "A", "de", "la", "Fuente", "and", "R", "Sundrum", "4D", "scattering", "amplitudes", "and", "asymptotic", "symmetries", "from", "2D", "CFT", "JHEP", "01", "2017", "112", "arXiv", "1609", "00732", "hep", "th", "51"]
theorem refs_c22_len : refs_c22.length = 50 := rfl
theorem refs_c22_first : refs_c22.head? = some "th" := rfl
theorem refs_c22_last : refs_c22.getLast? = some "51" := rfl
def refs_c23 : List String := ["M", "Pate", "A", "M", "Raclariu", "and", "A", "Strominger", "Conformally", "Soft", "Theorem", "in", "Gauge", "Theory", "Phys", "Rev", "D100", "no", "8", "2019", "085017", "arXiv", "1904", "10831", "hep", "th", "52", "M", "Campiglia", "and", "A", "Laddha", "Sub", "subleading", "soft", "gravitons", "New", "symmetries", "of", "quantum", "gravity", "Phys", "Lett", "B764", "2017", "218", "221", "arXiv", "1605", "09094"]
theorem refs_c23_len : refs_c23.length = 50 := rfl
theorem refs_c23_first : refs_c23.head? = some "M" := rfl
theorem refs_c23_last : refs_c23.getLast? = some "09094" := rfl
def refs_c24 : List String := ["gr", "qc", "53", "M", "Campiglia", "and", "A", "Laddha", "Subleading", "soft", "photons", "and", "large", "gauge", "transformations", "JHEP", "11", "2016", "012", "arXiv", "1605", "09677", "hep", "th", "54", "M", "Campiglia", "and", "A", "Laddha", "Sub", "subleading", "soft", "gravitons", "and", "large", "diffeomorphisms", "JHEP", "01", "2017", "036", "arXiv", "1608", "00685", "gr", "qc", "55", "J", "Penedones", "E"]
theorem refs_c24_len : refs_c24.length = 50 := rfl
theorem refs_c24_first : refs_c24.head? = some "gr" := rfl
theorem refs_c24_last : refs_c24.getLast? = some "E" := rfl
def refs_c25 : List String := ["Trevisani", "and", "M", "Yamazaki", "Recursion", "Relations", "for", "Conformal", "Blocks", "JHEP", "09", "2016", "070", "arXiv", "1509", "00428", "hep", "th", "56", "S", "Banerjee", "P", "Pandey", "and", "P", "Paul", "Conformal", "properties", "of", "soft", "operators", "Use", "of", "null", "states", "Phys", "Rev", "D", "101", "no", "10", "2020", "106014", "arXiv", "1902", "02309", "hep", "th", "57", "S"]
theorem refs_c25_len : refs_c25.length = 50 := rfl
theorem refs_c25_first : refs_c25.head? = some "Trevisani" := rfl
theorem refs_c25_last : refs_c25.getLast? = some "S" := rfl
def refs_c26 : List String := ["Banerjee", "and", "P", "Pandey", "Conformal", "properties", "of", "soft", "operators", "Part", "II", "Use", "of", "null", "states", "JHEP", "02", "2020", "067", "arXiv", "1906", "01650", "hep", "th", "58", "S", "Pasterski", "A", "Puhm", "and", "E", "Trevisani", "Revisiting", "the", "Conformally", "Soft", "Sector", "with", "Celestial", "Diamonds", "arXiv", "2105", "09792", "hep", "th", "40", "59", "A", "Guevara", "E"]
theorem refs_c26_len : refs_c26.length = 50 := rfl
theorem refs_c26_first : refs_c26.head? = some "Banerjee" := rfl
theorem refs_c26_last : refs_c26.getLast? = some "E" := rfl
def refs_c27 : List String := ["Himwich", "M", "Pate", "and", "A", "Strominger", "Holographic", "Symmetry", "Algebras", "for", "Gauge", "Theory", "and", "Gravity", "arXiv", "2103", "03961", "hep", "th", "60", "A", "Strominger", "w", "1", "infinity", "and", "the", "Celestial", "Sphere", "arXiv", "2105", "14346", "hep", "th", "61", "A", "Fotopoulos", "S", "Stieberger", "T", "R", "Taylor", "and", "B", "Zhu", "Extended", "BMS", "Algebra", "of", "Celestial"]
theorem refs_c27_len : refs_c27.length = 50 := rfl
theorem refs_c27_first : refs_c27.head? = some "Himwich" := rfl
theorem refs_c27_last : refs_c27.getLast? = some "Celestial" := rfl
def refs_c28 : List String := ["CFT", "JHEP", "03", "2020", "130", "arXiv", "1912", "10973", "hep", "th", "62", "S", "Banerjee", "S", "Ghosh", "and", "R", "Gonzo", "BMS", "symmetry", "of", "celestial", "OPE", "JHEP", "04", "2020", "130", "arXiv", "2002", "00975", "hep", "th", "63", "S", "Stieberger", "and", "T", "R", "Taylor", "Symmetries", "of", "Celestial", "Amplitudes", "Phys", "Lett", "B", "793", "2019", "141", "143"]
theorem refs_c28_len : refs_c28.length = 50 := rfl
theorem refs_c28_first : refs_c28.head? = some "CFT" := rfl
theorem refs_c28_last : refs_c28.getLast? = some "143" := rfl
def refs_c29 : List String := ["arXiv", "1812", "01080", "hep", "th", "64", "Y", "T", "A", "Law", "and", "M", "Zlotnikov", "Poincare", "Constraints", "on", "Celestial", "Amplitudes", "arXiv", "1910", "04356", "hep", "th", "65", "M", "Pate", "A", "M", "Raclariu", "A", "Strominger", "and", "E", "Y", "Yuan", "Celestial", "Operator", "Products", "of", "Gluons", "and", "Gravitons", "arXiv", "1910", "07424", "hep", "th", "66", "N", "Arkani"]
theorem refs_c29_len : refs_c29.length = 50 := rfl
theorem refs_c29_first : refs_c29.head? = some "arXiv" := rfl
theorem refs_c29_last : refs_c29.getLast? = some "Arkani" := rfl
def refs_c30 : List String := ["Hamed", "M", "Pate", "A", "M", "Raclariu", "and", "A", "Strominger", "Celestial", "Amplitudes", "from", "UV", "to", "IR", "arXiv", "2012", "04208", "hep", "th", "67", "S", "Pasterski", "Soft", "Shadows", "978", "0", "9863685", "4", "7", "2017", "68", "S", "Pasterski", "Soft", "Shadows", "II", "unpublished", "69", "S", "Collier", "and", "S", "Pasterski", "to", "appear", "70", "S", "Stieberger", "and"]
theorem refs_c30_len : refs_c30.length = 50 := rfl
theorem refs_c30_first : refs_c30.head? = some "Hamed" := rfl
theorem refs_c30_last : refs_c30.getLast? = some "and" := rfl
def refs_c31 : List String := ["T", "R", "Taylor", "Strings", "on", "Celestial", "Sphere", "Nucl", "Phys", "B935", "2018", "388", "411", "arXiv", "1806", "05688", "hep", "th", "71", "T", "He", "V", "Lysov", "P", "Mitra", "and", "A", "Strominger", "BMS", "supertranslations", "and", "Weinberg", "s", "soft", "graviton", "theorem", "JHEP", "05", "2015", "151", "arXiv", "1401", "7026", "hep", "th", "72", "T", "He", "P", "Mitra"]
theorem refs_c31_len : refs_c31.length = 50 := rfl
theorem refs_c31_first : refs_c31.head? = some "T" := rfl
theorem refs_c31_last : refs_c31.getLast? = some "Mitra" := rfl
def refs_c32 : List String := ["A", "P", "Porfyriadis", "and", "A", "Strominger", "New", "Symmetries", "of", "Massless", "QED", "JHEP", "10", "2014", "112", "arXiv", "1407", "3789", "hep", "th", "73", "S", "Pasterski", "A", "Strominger", "and", "A", "Zhiboedov", "New", "Gravitational", "Memories", "JHEP", "12", "2016", "053", "arXiv", "1502", "06120", "hep", "th", "74", "Y", "B", "Zel", "dovich", "and", "A", "G", "Polnarev", "Radiation"]
theorem refs_c32_len : refs_c32.length = 50 := rfl
theorem refs_c32_first : refs_c32.head? = some "A" := rfl
theorem refs_c32_last : refs_c32.getLast? = some "Radiation" := rfl
def refs_c33 : List String := ["of", "gravitational", "waves", "by", "a", "cluster", "of", "superdense", "stars", "Sov", "Astron", "Lett", "18", "1974", "17", "41", "75", "V", "B", "Braginsky", "and", "L", "P", "Grishchuk", "Kinematic", "Resonance", "and", "Memory", "Effect", "in", "Free", "Mass", "Gravitational", "Antennas", "Sov", "Phys", "JETP", "62", "1985", "427", "430", "Zh", "Eksp", "Teor", "Fiz", "89", "744", "1985", "76", "V"]
theorem refs_c33_len : refs_c33.length = 50 := rfl
theorem refs_c33_first : refs_c33.head? = some "of" := rfl
theorem refs_c33_last : refs_c33.getLast? = some "V" := rfl
def refs_c34 : List String := ["B", "Braginsky", "and", "K", "S", "Thorne", "Gravitational", "wave", "bursts", "with", "memory", "and", "experimental", "prospects", "Nature", "327", "no", "6118", "1987", "123", "125", "77", "L", "Bieri", "and", "D", "Garfinkle", "An", "electromagnetic", "analogue", "of", "gravitational", "wave", "memory", "Class", "Quant", "Grav", "30", "2013", "195009", "arXiv", "1307", "5098", "gr", "qc", "78", "D", "A", "Nichols", "Spin"]
theorem refs_c34_len : refs_c34.length = 50 := rfl
theorem refs_c34_first : refs_c34.head? = some "B" := rfl
theorem refs_c34_last : refs_c34.getLast? = some "Spin" := rfl
def refs_c35 : List String := ["memory", "effect", "for", "compact", "binaries", "in", "the", "post", "Newtonian", "approximation", "Phys", "Rev", "D", "95", "no", "8", "2017", "084048", "arXiv", "1702", "03300", "gr", "qc", "79", "V", "Lysov", "S", "Pasterski", "and", "A", "Strominger", "Low", "s", "Subleading", "Soft", "Theorem", "as", "a", "Symmetry", "of", "QED", "Phys", "Rev", "Lett", "113", "no", "11", "2014", "111601", "arXiv"]
theorem refs_c35_len : refs_c35.length = 50 := rfl
theorem refs_c35_first : refs_c35.head? = some "memory" := rfl
theorem refs_c35_last : refs_c35.getLast? = some "arXiv" := rfl
def refs_c36 : List String := ["1407", "3814", "hep", "th", "80", "T", "T", "Dumitrescu", "T", "He", "P", "Mitra", "and", "A", "Strominger", "Infinite", "Dimensional", "Fermionic", "Symmetry", "in", "Supersymmetric", "Gauge", "Theories", "arXiv", "1511", "07429", "hep", "th", "81", "V", "Lysov", "Asymptotic", "Fermionic", "Symmetry", "From", "Soft", "Gravitino", "Theorem", "arXiv", "1512", "03015", "hep", "th", "82", "M", "Campiglia", "and", "A", "Laddha", "Asymptotic"]
theorem refs_c36_len : refs_c36.length = 50 := rfl
theorem refs_c36_first : refs_c36.head? = some "1407" := rfl
theorem refs_c36_last : refs_c36.getLast? = some "Asymptotic" := rfl
def refs_c37 : List String := ["symmetries", "and", "subleading", "soft", "graviton", "theorem", "Phys", "Rev", "D90", "no", "12", "2014", "124028", "arXiv", "1408", "2228", "hep", "th", "83", "M", "Campiglia", "and", "A", "Laddha", "New", "symmetries", "for", "the", "Gravitational", "S", "matrix", "JHEP", "04", "2015", "076", "arXiv", "1502", "02318", "hep", "th", "84", "M", "Campiglia", "L", "Coito", "and", "S", "Mizera", "Can", "scalars"]
theorem refs_c37_len : refs_c37.length = 50 := rfl
theorem refs_c37_first : refs_c37.head? = some "symmetries" := rfl
theorem refs_c37_last : refs_c37.getLast? = some "scalars" := rfl
def refs_c38 : List String := ["have", "asymptotic", "symmetries", "Phys", "Rev", "D", "97", "no", "4", "2018", "046002", "arXiv", "1703", "07885", "hep", "th", "85", "M", "Pate", "A", "M", "Raclariu", "and", "A", "Strominger", "Color", "Memory", "A", "Yang", "Mills", "Analog", "of", "Gravitational", "Wave", "Memory", "Phys", "Rev", "Lett", "119", "no", "26", "2017", "261602", "arXiv", "1707", "08016", "hep", "th", "86", "A"]
theorem refs_c38_len : refs_c38.length = 50 := rfl
theorem refs_c38_first : refs_c38.head? = some "have" := rfl
theorem refs_c38_last : refs_c38.getLast? = some "A" := rfl
def refs_c39 : List String := ["Ball", "M", "Pate", "A", "M", "Raclariu", "A", "Strominger", "and", "R", "Venugopalan", "Measuring", "color", "memory", "in", "a", "color", "glass", "condensate", "at", "electron", "ion", "colliders", "Annals", "Phys", "407", "2019", "15", "28", "arXiv", "1805", "12224", "hep", "ph", "87", "E", "Himwich", "and", "A", "Strominger", "Celestial", "Current", "Algebra", "from", "Low", "s", "Subleading", "Soft", "Theorem", "arXiv"]
theorem refs_c39_len : refs_c39.length = 50 := rfl
theorem refs_c39_first : refs_c39.head? = some "Ball" := rfl
theorem refs_c39_last : refs_c39.getLast? = some "arXiv" := rfl
def refs_c40 : List String := ["1901", "01622", "hep", "th", "42", "88", "E", "Himwich", "Z", "Mirzaiyan", "and", "S", "Pasterski", "A", "Note", "on", "the", "Subleading", "Soft", "Graviton", "arXiv", "1902", "01840", "hep", "th", "89", "G", "Barnich", "and", "C", "Troessaert", "Supertranslations", "call", "for", "superrotations", "PoS", "CNCFG", "2010", "010", "arXiv", "1102", "4632", "gr", "qc", "Ann", "U", "Craiova", "Phys", "21", "S11"]
theorem refs_c40_len : refs_c40.length = 50 := rfl
theorem refs_c40_first : refs_c40.head? = some "1901" := rfl
theorem refs_c40_last : refs_c40.getLast? = some "S11" := rfl
def refs_c41 : List String := ["2011", "90", "V", "Chung", "Infrared", "Divergence", "in", "Quantum", "Electrodynamics", "Phys", "Rev", "140", "1965", "B1110", "B1122", "91", "P", "P", "Kulish", "and", "L", "D", "Faddeev", "Asymptotic", "conditions", "and", "infrared", "divergences", "in", "quantum", "electrodynamics", "Theor", "Math", "Phys", "4", "1970", "745", "92", "S", "Choi", "and", "R", "Akhoury", "Subleading", "soft", "dressings", "of", "asymptotic", "states", "in"]
theorem refs_c41_len : refs_c41.length = 50 := rfl
theorem refs_c41_first : refs_c41.head? = some "2011" := rfl
theorem refs_c41_last : refs_c41.getLast? = some "in" := rfl
def refs_c42 : List String := ["QED", "and", "perturbative", "quantum", "gravity", "JHEP", "09", "2019", "031", "arXiv", "1907", "05438", "hep", "th", "93", "L", "Donnay", "G", "Giribet", "H", "A", "Gonzalez", "and", "M", "Pino", "Supertranslations", "and", "Superrotations", "at", "the", "Black", "Hole", "Horizon", "Phys", "Rev", "Lett", "116", "no", "9", "2016", "091101", "arXiv", "1511", "08687", "hep", "th", "94", "M", "Mirbabayi", "and"]
theorem refs_c42_len : refs_c42.length = 50 := rfl
theorem refs_c42_first : refs_c42.head? = some "QED" := rfl
theorem refs_c42_last : refs_c42.getLast? = some "and" := rfl
def refs_c43 : List String := ["M", "Porrati", "Dressed", "Hard", "States", "and", "Black", "Hole", "Soft", "Hair", "Phys", "Rev", "Lett", "117", "no", "21", "2016", "211301", "arXiv", "1607", "03120", "hep", "th", "95", "L", "Donnay", "G", "Giribet", "H", "A", "Gonzalez", "and", "M", "Pino", "Extended", "Symmetries", "at", "the", "Black", "Hole", "Horizon", "JHEP", "09", "2016", "100", "arXiv", "1607", "05703", "hep", "th"]
theorem refs_c43_len : refs_c43.length = 50 := rfl
theorem refs_c43_first : refs_c43.head? = some "M" := rfl
theorem refs_c43_last : refs_c43.getLast? = some "th" := rfl
def refs_c44 : List String := ["96", "R", "Bousso", "and", "M", "Porrati", "Soft", "Hair", "as", "a", "Soft", "Wig", "Class", "Quant", "Grav", "34", "no", "20", "2017", "204001", "arXiv", "1706", "00436", "hep", "th", "97", "S", "Haco", "S", "W", "Hawking", "M", "J", "Perry", "and", "A", "Strominger", "Black", "Hole", "Entropy", "and", "Soft", "Hair", "JHEP", "12", "2018", "098", "arXiv", "1810", "01847"]
theorem refs_c44_len : refs_c44.length = 50 := rfl
theorem refs_c44_first : refs_c44.head? = some "96" := rfl
theorem refs_c44_last : refs_c44.getLast? = some "01847" := rfl
def refs_c45 : List String := ["hep", "th", "98", "L", "Donnay", "G", "Giribet", "H", "A", "Gonza", "lez", "and", "A", "Puhm", "Black", "hole", "memory", "effect", "Phys", "Rev", "D", "98", "no", "12", "2018", "124016", "arXiv", "1809", "07266", "hep", "th", "99", "S", "Haco", "M", "J", "Perry", "and", "A", "Strominger", "Kerr", "Newman", "Black", "Hole", "Entropy", "and", "Soft", "Hair", "arXiv", "1902"]
theorem refs_c45_len : refs_c45.length = 50 := rfl
theorem refs_c45_first : refs_c45.head? = some "hep" := rfl
theorem refs_c45_last : refs_c45.getLast? = some "1902" := rfl
def refs_c46 : List String := ["02247", "hep", "th", "100", "A", "A", "Rahman", "and", "R", "M", "Wald", "Black", "Hole", "Memory", "Phys", "Rev", "D", "101", "no", "12", "2020", "124010", "arXiv", "1912", "12806", "gr", "qc", "101", "S", "Pasterski", "and", "H", "Verlinde", "HPS", "meets", "AMPS", "How", "Soft", "Hair", "Dissolves", "the", "Firewall", "arXiv", "2012", "03850", "hep", "th", "43", "102", "H"]
theorem refs_c46_len : refs_c46.length = 50 := rfl
theorem refs_c46_first : refs_c46.head? = some "02247" := rfl
theorem refs_c46_last : refs_c46.getLast? = some "H" := rfl
def refs_c47 : List String := ["Joos", "On", "the", "Representation", "theory", "of", "inhomogeneous", "Lorentz", "groups", "as", "the", "foundation", "of", "quantum", "mechanical", "kinematics", "Fortsch", "Phys", "10", "1962", "65", "146", "103", "J", "de", "Boer", "and", "S", "N", "Solodukhin", "A", "Holographic", "reduction", "of", "Minkowski", "space", "time", "Nucl", "Phys", "B665", "2003", "545", "593", "arXiv", "hep", "th", "0303006", "hep", "th", "104"]
theorem refs_c47_len : refs_c47.length = 50 := rfl
theorem refs_c47_first : refs_c47.head? = some "Joos" := rfl
theorem refs_c47_last : refs_c47.getLast? = some "104" := rfl
def refs_c48 : List String := ["L", "Donnay", "A", "Puhm", "and", "A", "Strominger", "Conformally", "Soft", "Photons", "and", "Gravitons", "JHEP", "01", "2019", "184", "arXiv", "1810", "05219", "hep", "th", "105", "A", "Ball", "E", "Himwich", "S", "A", "Narayanan", "S", "Pasterski", "and", "A", "Strominger", "Uplifting", "AdS3", "CFT2", "to", "flat", "space", "holography", "JHEP", "08", "2019", "168", "arXiv", "1905", "09809", "hep", "th"]
theorem refs_c48_len : refs_c48.length = 50 := rfl
theorem refs_c48_first : refs_c48.head? = some "L" := rfl
theorem refs_c48_last : refs_c48.getLast? = some "th" := rfl
def refs_c49 : List String := ["106", "T", "Adamo", "L", "Mason", "and", "A", "Sharma", "Celestial", "amplitudes", "and", "conformal", "soft", "theorems", "Class", "Quant", "Grav", "36", "no", "20", "2019", "205018", "arXiv", "1905", "09224", "hep", "th", "107", "A", "Puhm", "Conformally", "Soft", "Theorem", "in", "Gravity", "JHEP", "09", "2020", "130", "arXiv", "1905", "09799", "hep", "th", "108", "A", "Guevara", "Notes", "on", "Conformal"]
theorem refs_c49_len : refs_c49.length = 50 := rfl
theorem refs_c49_first : refs_c49.head? = some "106" := rfl
theorem refs_c49_last : refs_c49.getLast? = some "Conformal" := rfl
def refs_c50 : List String := ["Soft", "Theorems", "and", "Recursion", "Relations", "in", "Gravity", "arXiv", "1906", "07810", "hep", "th", "109", "W", "Fan", "A", "Fotopoulos", "and", "T", "R", "Taylor", "Soft", "Limits", "of", "Yang", "Mills", "Amplitudes", "and", "Conformal", "Correlators", "JHEP", "05", "2019", "121", "arXiv", "1903", "01676", "hep", "th", "110", "A", "Fotopoulos", "and", "T", "R", "Taylor", "Primary", "Fields", "in", "Celestial"]
theorem refs_c50_len : refs_c50.length = 50 := rfl
theorem refs_c50_first : refs_c50.head? = some "Soft" := rfl
theorem refs_c50_last : refs_c50.getLast? = some "Celestial" := rfl
def refs_c51 : List String := ["CFT", "JHEP", "10", "2019", "167", "arXiv", "1906", "10149", "hep", "th", "111", "W", "Fan", "A", "Fotopoulos", "S", "Stieberger", "and", "T", "R", "Taylor", "On", "Sugawara", "construction", "on", "Celestial", "Sphere", "JHEP", "09", "2020", "139", "arXiv", "2005", "10666", "hep", "th", "112", "Y", "A", "Law", "and", "M", "Zlotnikov", "Massive", "Spinning", "Bosons", "on", "the", "Celestial", "Sphere"]
theorem refs_c51_len : refs_c51.length = 50 := rfl
theorem refs_c51_first : refs_c51.head? = some "CFT" := rfl
theorem refs_c51_last : refs_c51.getLast? = some "Sphere" := rfl
def refs_c52 : List String := ["JHEP", "06", "2020", "079", "arXiv", "2004", "04309", "hep", "th", "113", "L", "Iacobacci", "and", "W", "Mu", "ck", "Conformal", "Primary", "Basis", "for", "Dirac", "Spinors", "Phys", "Rev", "D", "102", "no", "10", "2020", "106025", "arXiv", "2009", "02938", "hep", "th", "114", "S", "A", "Narayanan", "Massive", "Celestial", "Fermions", "arXiv", "2009", "03883", "hep", "th", "115", "Y", "A"]
theorem refs_c52_len : refs_c52.length = 50 := rfl
theorem refs_c52_first : refs_c52.head? = some "JHEP" := rfl
theorem refs_c52_last : refs_c52.getLast? = some "A" := rfl
def refs_c53 : List String := ["Law", "and", "M", "Zlotnikov", "Relativistic", "partial", "waves", "for", "celestial", "amplitudes", "JHEP", "11", "2020", "149", "arXiv", "2008", "02331", "hep", "th", "116", "S", "Banerjee", "S", "Ghosh", "and", "P", "Paul", "MHV", "Graviton", "Scattering", "Amplitudes", "and", "Current", "Algebra", "on", "the", "Celestial", "Sphere", "arXiv", "2008", "04330", "hep", "th", "44", "117", "E", "Casali", "and", "A", "Puhm"]
theorem refs_c53_len : refs_c53.length = 50 := rfl
theorem refs_c53_first : refs_c53.head? = some "Law" := rfl
theorem refs_c53_last : refs_c53.getLast? = some "Puhm" := rfl
def refs_c54 : List String := ["A", "Double", "Copy", "for", "Celestial", "Amplitudes", "arXiv", "2007", "15027", "hep", "th", "118", "H", "A", "Gonza", "lez", "A", "Puhm", "and", "F", "Rojas", "Loop", "corrections", "to", "celestial", "amplitudes", "Phys", "Rev", "D", "102", "no", "12", "2020", "126027", "arXiv", "2009", "07290", "hep", "th", "119", "A", "Fotopoulos", "S", "Stieberger", "T", "R", "Taylor", "and", "B", "Zhu"]
theorem refs_c54_len : refs_c54.length = 50 := rfl
theorem refs_c54_first : refs_c54.head? = some "A" := rfl
theorem refs_c54_last : refs_c54.getLast? = some "Zhu" := rfl
def refs_c55 : List String := ["Extended", "Super", "BMS", "Algebra", "of", "Celestial", "CFT", "JHEP", "09", "2020", "198", "arXiv", "2007", "03785", "hep", "th", "120", "A", "Brandhuber", "G", "R", "Brown", "J", "Gowdy", "B", "Spence", "and", "G", "Travaglini", "Celestial", "Superamplitudes", "arXiv", "2105", "10263", "hep", "th", "121", "H", "Jiang", "Celestial", "superamplitude", "in", "N", "4", "SYM", "theory", "arXiv", "2105", "10269", "hep"]
theorem refs_c55_len : refs_c55.length = 50 := rfl
theorem refs_c55_first : refs_c55.head? = some "Extended" := rfl
theorem refs_c55_last : refs_c55.getLast? = some "hep" := rfl
def refs_c56 : List String := ["th", "122", "Y", "Hu", "L", "Ren", "A", "Y", "Srikant", "and", "A", "Volovich", "Celestial", "Dual", "Superconformal", "Symmetry", "MHV", "Amplitudes", "and", "Differential", "Equations", "arXiv", "2106", "16111", "hep", "th", "123", "A", "Nande", "M", "Pate", "and", "A", "Strominger", "Soft", "Factorization", "in", "QED", "from", "2D", "Kac", "Moody", "Symmetry", "JHEP", "02", "2018", "079", "arXiv", "1705", "00608"]
theorem refs_c56_len : refs_c56.length = 50 := rfl
theorem refs_c56_first : refs_c56.head? = some "th" := rfl
theorem refs_c56_last : refs_c56.getLast? = some "00608" := rfl
def refs_c57 : List String := ["hep", "th", "124", "E", "Himwich", "S", "A", "Narayanan", "M", "Pate", "N", "Paul", "and", "A", "Strominger", "The", "Soft", "S", "Matrix", "in", "Gravity", "JHEP", "09", "2020", "129", "arXiv", "2005", "13433", "hep", "th", "125", "K", "Nguyen", "and", "J", "Salzer", "The", "effective", "action", "of", "superrotation", "modes", "JHEP", "02", "2021", "108", "arXiv", "2008", "03321", "hep"]
theorem refs_c57_len : refs_c57.length = 50 := rfl
theorem refs_c57_first : refs_c57.head? = some "hep" := rfl
theorem refs_c57_last : refs_c57.getLast? = some "hep" := rfl
def refs_c58 : List String := ["th", "126", "E", "Crawley", "N", "Miller", "S", "A", "Narayanan", "and", "A", "Strominger", "State", "Operator", "Correspondence", "in", "Celestial", "Conformal", "Field", "Theory", "arXiv", "2105", "00331", "hep", "th", "127", "D", "Nandan", "A", "Schreiber", "A", "Volovich", "and", "M", "Zlotnikov", "Celestial", "Amplitudes", "Conformal", "Partial", "Waves", "and", "Soft", "Limits", "JHEP", "10", "2019", "018", "arXiv", "1904", "10940"]
theorem refs_c58_len : refs_c58.length = 50 := rfl
theorem refs_c58_first : refs_c58.head? = some "th" := rfl
theorem refs_c58_last : refs_c58.getLast? = some "10940" := rfl
def refs_c59 : List String := ["hep", "th", "128", "W", "Fan", "A", "Fotopoulos", "S", "Stieberger", "T", "R", "Taylor", "and", "B", "Zhu", "Conformal", "Blocks", "from", "Celestial", "Gluon", "Amplitudes", "arXiv", "2103", "04420", "hep", "th", "129", "A", "Atanasov", "W", "Melton", "A", "M", "Raclariu", "and", "A", "Strominger", "Conformal", "Block", "Expansion", "in", "Celestial", "CFT", "arXiv", "2104", "13432", "hep", "th", "45"]
theorem refs_c59_len : refs_c59.length = 49 := rfl
theorem refs_c59_first : refs_c59.head? = some "hep" := rfl
theorem refs_c59_last : refs_c59.getLast? = some "45" := rfl
def refs_b1 : List String := refs_c1 ++ refs_c2 ++ refs_c3 ++ refs_c4 ++ refs_c5 ++ refs_c6 ++ refs_c7 ++ refs_c8 ++ refs_c9 ++ refs_c10 ++ refs_c11 ++ refs_c12 ++ refs_c13 ++ refs_c14 ++ refs_c15 ++ refs_c16 ++ refs_c17 ++ refs_c18 ++ refs_c19 ++ refs_c20 ++ refs_c21 ++ refs_c22 ++ refs_c23 ++ refs_c24 ++ refs_c25
theorem refs_b1_len : refs_b1.length = 1250 := by simp only [refs_b1, List.length_append, refs_c1_len, refs_c2_len, refs_c3_len, refs_c4_len, refs_c5_len, refs_c6_len, refs_c7_len, refs_c8_len, refs_c9_len, refs_c10_len, refs_c11_len, refs_c12_len, refs_c13_len, refs_c14_len, refs_c15_len, refs_c16_len, refs_c17_len, refs_c18_len, refs_c19_len, refs_c20_len, refs_c21_len, refs_c22_len, refs_c23_len, refs_c24_len, refs_c25_len]
def refs_b2 : List String := refs_c26 ++ refs_c27 ++ refs_c28 ++ refs_c29 ++ refs_c30 ++ refs_c31 ++ refs_c32 ++ refs_c33 ++ refs_c34 ++ refs_c35 ++ refs_c36 ++ refs_c37 ++ refs_c38 ++ refs_c39 ++ refs_c40 ++ refs_c41 ++ refs_c42 ++ refs_c43 ++ refs_c44 ++ refs_c45 ++ refs_c46 ++ refs_c47 ++ refs_c48 ++ refs_c49 ++ refs_c50
theorem refs_b2_len : refs_b2.length = 1250 := by simp only [refs_b2, List.length_append, refs_c26_len, refs_c27_len, refs_c28_len, refs_c29_len, refs_c30_len, refs_c31_len, refs_c32_len, refs_c33_len, refs_c34_len, refs_c35_len, refs_c36_len, refs_c37_len, refs_c38_len, refs_c39_len, refs_c40_len, refs_c41_len, refs_c42_len, refs_c43_len, refs_c44_len, refs_c45_len, refs_c46_len, refs_c47_len, refs_c48_len, refs_c49_len, refs_c50_len]
def refs_b3 : List String := refs_c51 ++ refs_c52 ++ refs_c53 ++ refs_c54 ++ refs_c55 ++ refs_c56 ++ refs_c57 ++ refs_c58 ++ refs_c59
theorem refs_b3_len : refs_b3.length = 449 := by simp only [refs_b3, List.length_append, refs_c51_len, refs_c52_len, refs_c53_len, refs_c54_len, refs_c55_len, refs_c56_len, refs_c57_len, refs_c58_len, refs_c59_len]
def refs : List String := refs_b1 ++ refs_b2 ++ refs_b3
theorem refs_count : refs.length = 2949 := by simp only [refs, List.length_append, refs_b1_len, refs_b2_len, refs_b3_len]

theorem paper_count : front.length + sec1.length + sec2.length + sec3.length + sec4.length + sec5.length + ack.length + refs.length = 17689 := by
  have h1 := front_count
  have h2 := sec1_count
  have h3 := sec2_count
  have h4 := sec3_count
  have h5 := sec4_count
  have h6 := sec5_count
  have h7 := ack_count
  have h8 := refs_count
  omega

#print axioms front_count
#print axioms sec1_count
#print axioms sec4_count
#print axioms paper_count
#print axioms sec1_c1_first
#print axioms refs_c59_last
