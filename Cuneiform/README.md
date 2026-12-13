# Cuneiform — first steward count (K14 candidate)

## Declaration — written 2026-12-12 22:55 PST, before counting

Ordered by David 2026-12-12: ePSD2 literary via Oracc, wedge-count table
first, smallest true thing. This declaration precedes the count; results
are appended below it, failures beside passes. Nothing in this section
was edited after counting.

### Corpus and licence

One composition: **Q000371, "The Sumerian king list"** (ETCSL 2.1.1,
Old Babylonian composite), from Oracc project **epsd2/literary**.
Licence verbatim from the project's `metadata.json` in the data release:
"This data is released under the CC0 license"
(https://creativecommons.org/publicdomain/zero/1.0/), release timestamp
2021-12-21T02:52:54. Full provenance — including the unreachable Oracc
servers, the Internet Archive snapshot route, all hashes, and the
ETCSL CC BY-NC-SA tension printed for the gate — is in
`SLICE-MANIFEST.md`. CDLI was rejected before this build: no clean
licence deed.

This is a composite edition, not one physical tablet. The units counted
are editorial graphemes in the edition's reading order. The recognition
fence applies a fortiori: steward pins the declared sequence; it does
not decide what sign any wedge cluster on any tablet is.

### Inventory

Unit = sign. Statement = line. Reading order = ATF/CDL line order as
encoded (line-start markers in document order; graphemes in token
order). 435 lines, 4,751 units, median 8 units per line.

Sign identity is resolved against the **OSL (Oracc Sign List, formerly
OGSL)**, CC0 ("osl.asl and its associated files are placed in the public
domain under a CC0 licence"), head commit `9b5f358c2963` (2026-11-05),
frozen in `SLICE-MANIFEST.md`. The slice uses **196 distinct signs**,
frozen in `sign-inventory.tsv`.

Resolution rules, declared:

- **R1 (variant preference).** When a transliterated value belongs to
  exactly one unsuffixed OSL sign and otherwise only to @-suffixed
  variant signs (tenû and kin), resolve to the unsuffixed sign. This
  resolves numeral *diš* to DIŠ, not AŠ@t. 1,301 units resolved by R1.
- **R2 (digraph normalization).** ASCII spellings normalized before
  lookup: sz→š, s,→ṣ, t,→ṭ, j→ŋ.
- **R3 (numeral qualifier strip).** `{...}` qualifiers in numeral sign
  names stripped before lookup (1(šar₂{gal}) → šar₂).
- **Numerals** expand coefficient × sign: 8(šar₂) is eight units of
  ŠAR₂. Declared convention of the composite edition's notation, not a
  claim about impressions on one artifact. 2,234 of 4,751 units are
  numeral units — the King List's reign years dominate, as they should.
- **Determinatives** are physical signs and are counted.
- **Compound signs** written with component structure count their
  components as units in order; a qualified reading counts its qualified
  compound's components; an editorial correction counts the corrected
  form only.
- **Breaks** (missing/damaged graphemes) are counted as the edition
  restores them; break status is not in the pin. Declared limit.
- **Exclusion rule.** A line containing an unknown sign (X, 24 units),
  an ellipsis for missing text (22 units), or an unresolved value
  (gilgameš₂, 1 unit — subscript variant absent from OSL) is excluded
  from the pin count. 31 of 435 lines excluded; 404 lines counted.
  Excluded lines are listed in the counts TSV with their reason, never
  silently dropped.

### Table — wedge count, derived, declared

No ready-made wedge-count-per-sign dataset exists. The table is derived
from **one named sign-form source: Noto Sans Cuneiform** (Neo-Assyrian
canonical forms, SIL OFL 1.1, TTF SHA-256
`b4e0a892514fcb1beb081c8b652fb36689f77105491d1796c2c3f5a59b4524d2`).

**Method, exactly:** for each sign, take its Unicode codepoint from OSL
(@ucun canonical glyph if in U+12000–U+1254F, else first @list U+
entry; @form sub-blocks ignored), draw the font glyph outline with
fontTools, and count outer contours (closed contours of dominant
orientation; holes excluded). Compound signs with no Unicode encoding
derive as the sum of their components' counts, components derived the
same way (**R4**).

**What this number is:** the count of connected ink components in the
font's canonical glyph — a **lower bound** on wedge impressions, not a
scribe's wedge count. Known failure modes, named in advance:

- Wedges that touch or cross in the canonical form merge into one
  component. AN (the eight-wedge star) derives as 1; KI derives as 1.
  This is the table's largest known distortion and it is printed, not
  repaired by hand.
- Period variation: the slice is Old Babylonian Sumerian; the forms are
  Neo-Assyrian, a millennium later. The table measures the canonical
  later form of each sign, declared as such.
- A better derivation (wedge-head counting, Gottstein spotlight
  elements, traced wedge lists) is a later stratum, ruled before use.

Coverage: **196 of 196 slice signs** derived — 176 direct glyph,
20 compound-sum (R4). Values range 1–20. This is a sparse, small-value
table, like a1z26: additive saturation is expected.

### Pins

- Pair pin (L, T): L = units in line, T = Σ wedge values.
- Lite pin (L, S mod 1,000,003): S = Σ position × value, positions
  1-based in reading order.

### Declared predictions

From prior kernels: sparse small-value tables saturate (Esperanto pair
40.05%, Rigveda 43.84% at ~10–31k statements); Lite separates (94–99%).
Here n is small (404 lines, low occupancy) but statements are short
(median 8 units) and the composition is formulaic — reign formulae are
refrains, and identity is statement, not line. Predicted before
counting:

- **P1.** Pair uniqueness between 55% and 80%.
- **P2.** Lite uniqueness between 85% and 97%.
- **P3.** Largest pair collision class at least 5 (refrain formula).
- **P4.** Lite max class smaller than pair max class.

Mint only on Talitha gate PASS + David's word + licence clearance.
This file is staged, not pushed, until Beacon verifies.

## Results — counted 2026-12-12, declaration above unedited

404 lines counted, 31 excluded under the declared rule (listed with
reasons in `counts-q000371.tsv`). Counted two ways — primary count and
an independent recount from the staged inventory TSV — agreement exact.

- **Pair:** 221 distinct pins (54.7% distinct ratio), 137 lines unique,
  **uniqueness 33.91%**, max class 13.
- **Lite:** 307 distinct pins (76.0% distinct ratio), 255 lines unique,
  **uniqueness 63.12%**, max class 9.

Predictions, judged plainly:

- **P1 FAIL.** Pair uniqueness predicted 55–80%, measured 33.91%.
- **P2 FAIL.** Lite uniqueness predicted 85–97%, measured 63.12%.
- **P3 PASS.** Largest pair class 13 ≥ 5.
- **P4 PASS.** Lite max class 9 < pair max class 13.

Why P1/P2 failed: the dose was misjudged. Statements here are far
shorter than verse corpora (median 8 units, many lines 2–5 units), the
table's values are tiny (numeral signs derive as 1), and the King List
is refrain machinery — "DIŠ DIŠ LUGAL" and its kin are genuinely
identical statements carrying one pin correctly. Occupancy reasoning
from 10–31k-verse kernels does not transfer to 404 short formulaic
lines; the pin space (L, T) with L ≤ ~11 and T small is simply small.
Additive saturates, positional separates — both still hold in
direction (Lite 63.12% against pair 33.91%, max class 9 against 13) —
but at this statement length neither separates far. That is the
measurement; the next stratum (a longer-lined composition, a richer
table derivation) is where the dose gets repriced.

Largest collision classes:

- Pair (4, 7) ×13 — e.g. lines 16, 116, 130: DIŠ DIŠ DIŠ LUGAL.
- Pair (5, 8) ×10 — e.g. lines 45, 75, 82: MU 1(GEŠU) 1(GEŠU) NI AK
  ("he ruled N years" formula).
- Pair (2, 5) ×8 — DIŠ LUGAL.
- Lite (3, 15) ×9 — DIŠ DIŠ LUGAL, identical statements.
- Lite (11, 79) ×6 — MU ŠAR₂×8 NI AK, the 28,800-year reign formula.

Spot lines (full TSV in `counts-q000371.tsv`):

| line | signs | L | T | Lite S |
|---|---|---|---|---|
| 1 | NAM LUGAL AN TA \|LAGAR@g.DU\| NE A BA | 8 | 20 | 78 |
| 2 | NUN KI NAM LUGAL LA | 5 | 16 | 53 |
| 3 | NUN KI A₂ LU IGI LUGAL | 6 | 22 | 77 |
| 4 | MU ŠAR₂ ŠAR₂ ŠAR₂ ŠAR₂ ŠAR₂ ŠAR₂ ŠAR₂ ŠAR₂ NI AK | 11 | 14 | 79 |
| 5 | A₂ \|TA×HI\| GAR MU 1(ŠARU) NI AK | 7 | 23 | 63 |

Lean spots: `StewardCuneiform.lean` recomputes the five spot Lite pins
by `decide` (Lean 4.12.0, core only, own positional sum);
`#print axioms` — "does not depend on any axioms." No sorry.

Files: `README.md` (this file), `SLICE-MANIFEST.md` (freeze +
provenance + hashes), `sign-inventory.tsv` (196 signs, frozen table),
`counts-q000371.tsv` (435 lines, counted and excluded),
`StewardCuneiform.lean`, `lean-toolchain`. Staged for Beacon's
verification; not pushed. Mint only on Talitha gate PASS + David's
word + licence clearance — including her ruling on the ETCSL
CC BY-NC-SA note in the manifest.
