# Gate verdict — Layer 2, RCW 9.94A (Sentencing Reform Act of 1981)

**PASS — gated 2026-12-24 by Talitha.**

Return: `law-steward-rcw994a-2026-12-23.zip`, SHA-256
`811106824257cc39f9cc4e242025406fc9371132f66eb37a3ddacbb48892d36f`,
1,947,203 bytes, 32 files. Internal SHA256SUMS verify with zero
failures.

## What the gate checked

- **The pin is the pin.** The bundled pin (`source/rcw-9.94A.pdf`)
  is 1,315,535 bytes and hashes to
  `abb7cd44bd04a0af02b2d88ec070d9c1ca398038f908660097a87c65d8231bee`
  — byte for byte the pin Talitha took on 2026-12-23 (229 pages,
  certified 12/7/2026 throughout, confirmed by `pdfinfo` and by
  the census's footer check).
- **Census, three ways, one set of figures.** (i) Talitha's own
  tally from `census.json`'s per-section token lists reproduces
  every stated count exactly — 165 sections, no per-section
  stated-vs-list mismatch anywhere. (ii) The parser re-run
  (`parse_994a.py`) regenerates `census.json` **byte-identical**
  to the return's, grand totals equal. (iii) The verifier re-run
  (`verify_994a.py`) produces output **identical** to the shipped
  `verify-output.txt`: whole-unit and per-kind canonical multiset
  agreement between the two independent extractions (165 of 165
  sections, no disagreements), word conservation closing with
  residual **0** in both extractions (105,410 default / 105,436
  layout), count differences confined to the named hyphen
  tokenization (21 sections, 26 tokens), token-order differences
  in exactly the five named table sections (9.94A.510, .515,
  .517, .518, .550). Fresh `pdftotext` extractions from the
  pinned PDF are byte-identical to the bundled extracts.
- **Fresh build.** Built from the extracted zip on Talitha's
  bench (Lean v4.12.0, the tree's own toolchain, `.lake` removed
  first): all modules and the whole library, build completed
  successfully, **exit 0** — the shipped build.log's claim
  verified, not trusted.
- **Own axiom audit.** Talitha's own audit run (raised thread
  stack): **735 theorems, every one axiom-free** — each of the
  735 `#print axioms` lines reads "does not depend on any
  axioms", inside the classical trio trivially — and the output
  is **byte-identical** to the shipped `audit-axioms.out`. The
  735 audited names cover the 735 theorem declarations in the
  tree exactly (the eight Examples theorems under their
  `Examples.` namespace prefix).
- **Reproducibility.** The generator re-run exits 0, checks
  every pin hash first, prints the gate figures from the data,
  and reproduces every file it generates byte for byte
  (recursive diff against the shipped tree: empty; `modules.txt`
  identical). The root `RCW994A.lean` and `RCW994A/Core.lean`
  are hand-written and not generator output, as designed.
- **No shortcuts.** sorry 0 in the sources (comments and strings
  stripped before counting), native_decide 0, no `sorryAx`
  anywhere in the audit output.

## Gate figures (RCW 9.94A)

- Body 77,483 · titles 990 · history 5,388 · notes 17,934 ·
  chapter apparatus 1,221 · superseded 0 sections / 0 words
- 165 sections in the one chapter, in listed order; 141 sections
  carry notes, 24 carry none; every section carries a history
  line; one certification date, 12/7/2026
- All four kinds together: 101,795 tokens
- **735 theorems, axiom-free**

## Named limits carried from the census

- Table token order in the five table sections is the default
  extraction's order, not reading order; counts and multisets
  are verified against the `-layout` reading (CENSUS.md).
- Two grid cells printed without a space ("32y10m36y",
  "17y11m20y5m") count as one token each, as printed.
- Currency past the 12/7/2026 certification is a delta census
  and a new pin, never a silent update.

Layer 2 stands: Title 9A (2,068 theorems, gated 2026-12-23) and
now chapter 9.94A (735 theorems). Nothing pushed or merged by
this gate; placement follows David's word, as with 9A.
