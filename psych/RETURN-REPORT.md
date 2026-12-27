# RETURN — Psychological Steward, Brick 1 (the foundation), 2026-12-27

To the COMMAND of 2026-12-27 (David Fox; gate: Talitha). Built by Claude (build seat). **Bank only:** nothing
published, pushed, minted or sent. Both trees were gated in fresh copies (`freud/build.log`, `steward/build.log`).

| Tree | Holds |
|---|---|
| `freud/` | Part A, the Anna Freud census. **RIGHTS HOLD** on every text-bearing file. |
| `steward/` | Parts B–E: the DMRS model, the protocol machinery, the behavioral taxonomies, the instrument shelf, the integration spec. |

## Census declarations (written before counting)

- **Part A:** `freud/CENSUS-DECLARATION.md`. The witness is IA `a-freud-1937-ego`, the 1937 Hogarth first English edition
  (scan SHA-256 167d7445…e61a). The declaration gives the structure as printed and the reading rules.
- **Parts B–E:** each witness is named and hashed before use (`steward/sources/PINS.sha256`, 20 files), and the
  reading of each is stated in its document.

## Measured counts

**COMPUTED** (census scripts), each stated again by a theorem where one is listed under PROVED:
- **Part A:** 12 chapters, Conclusion and Index. The book body has 45,851 words (the Index's 401 are apart). Names in
  the body: repression 68, projection 29, reversal 22, reaction-formation 17, introjection 10, regression 9,
  sublimation 7, identification with the aggressor 7, altruistic surrender 7, isolation 6, undoing 4, turning against
  the self 4, denial in phantasy 3, altruism 3, denial in word and act 2, restriction of the ego 2.
- **Part B:** 30 defenses; 7 levels of sizes 3/3/4/5/4/3/8; 3 categories of sizes 15/7/8; 150 DMRS-Q items, 5 per defense.
- **Part C:** the UCUM fence agrees with the gated checker on 106 strings (84 valid, 22 invalid). Monitoring
  checklists: antipsychotic 16, lithium 15, valproate 8 items.
- **Part D:** 4 DBT modules; 6 ACT processes in 3 pairs.
- **Part E:** 5 instruments scored (PHQ-9, GAD-7, PCL-5, AUDIT, and the C-SSRS key); AIMS as structure; DMRS-SR-30 stopped.
- **Not proved, COMPUTED only:** the Part A reading rules themselves (which lines are running heads or page numbers),
  applied by the script and listed line by line in `freud/census/dropped-lines.tsv`.

**PROVED (Lean kernel): 445 theorems.**
- `freud/`: 271, every one axiom-free:
  - 241 chunk censuses, composed into 14 span censuses (by rewriting, not recomputation);
  - 14 heading censuses;
  - the book census and its 13-span structure.
- `steward/`: 174, of which 33 are axiom-free and 141 use only the permitted trio (`propext` in practice):
  - Dmrs 16: partitions, categories, items;
  - Odf 7: bounds, tightness, Table 9 form, monotonicity;
  - FreudEmbedding 5;
  - UcumAgreement 106;
  - FhirCodes 6;
  - Ledger 9: fence, checked constructor, clinician-only orders, append-only, no rewrite, corrections, refusals;
  - Instruments 14: every total range over every response sheet;
  - Crisis 6: crisis surface first and once, routing inseparable from scoring, the C-SSRS key;
  - Monitoring 2;
  - Behavioral 3.
- Audit, in each gate, covers every theorem: listed = printed; 0 outside the trio; 0 `ofReduceBool`; `sorry` 0;
  `native_decide` 0.

## Registers of misses and conflicts

- **Anna Freud's fifteen against the DMRS 30** (`steward/MODEL.md`): 8 hits, of which 1 is flagged (denial in
  phantasy), and 7 misses, each with its reason. The name match "altruism" is refused as an identification.
- **Conflicts:** Vaillant against Perry is not assessed (no pinnable source; see stop notes). Naming variants inside the
  DMRS witness are printed.
- **Part A against the order's declaration:** six differences, printed and not repaired
  (`freud/CENSUS-DECLARATION.md`).

## Stop notes (`steward/STOP-NOTES.md`, verbatim reasons there)

1. DMRS-SR-30 scoring: the item-to-defense key is not published.
2. DBT skill names per module: no openly reachable copy of a named edition lists them.
3. CBT thought record, behavioral-activation schedule and CBT-I sleep diary: no openly reachable source could be
   fetched and hashed.
4. Vaillant's own placements: no pinnable source.
5. ADA/APA 2004: the publisher returned 403; NICE CG178 was used instead.

## Token map, under its rights hold

`freud/freud-token-map.tsv`: 46,252 entries (45,851 in the body, 401 in the Index) and 5,222 distinct words, each
with its scan leaf and OCR line. It is **PINNED DATA, HELD** (`freud/RIGHTS-HOLD.md`). Counts and structure carry no
hold.

## SHA-256 manifest

`SHA256SUMS` beside this report covers every file of the return. The zip's own hash and size are given with the upload.
