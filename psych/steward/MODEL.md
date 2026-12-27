# Part B — the Vaillant–Perry hierarchy as a formal model

## Witness pinned

Di Giuseppe M & Perry JC (2021), "The Hierarchy of Defense Mechanisms: Assessing Defensive Functioning With the
Defense Mechanisms Rating Scales Q-Sort", *Frontiers in Psychology* 12:718440, doi 10.3389/fpsyg.2021.718440, CC BY 4.0.
- The model is generated from its **Table 9**: D1–D30 with their DMRS-Q item numbers, the level sums L1–L7 (with L5a
  hysterical and L5b other neurotic), the category sums C1–C3 (with C1a depressive and C1b other immature), and the ODF
  formula.
- `sources/PMC8555762.xml` is the Europe PMC full text, SHA-256 e9f0b5a4…f647. `sources/DiGiuseppe-Perry-2021-fpsyg-718440.pdf`
  is the publisher PDF, 7fc9d279…67aa.
- Generator: `gen/gen_dmrs.py`; tables in `data/dmrs-table9.tsv`. Names and level assignments are taxonomy facts; no
  definition text is reproduced, and the defenses' Lean docstrings carry Table 9's printed names only.

## PROVED (all trio-only or axiom-free)

| Theorem | Statement |
|---|---|
| `all_length`, `all_nodup`, `all_complete`, `num_in_order` | exactly 30 defenses, numbered D1–D30 in order |
| `levels_partition` | every defense is in exactly one of Table 9's seven level lists |
| `levels_cover`, `level_sizes` | the level lists are pairwise disjoint and cover the 30; sizes 3, 3, 4, 5, 4, 3, 8 |
| `l5_split`, `l5ab_disjoint` | L5 = L5a ∪ L5b, disjoint |
| `categories_partition`, `category_sizes` | C1/C2/C3 partition the 30; sizes 15, 7, 8 |
| `category_consistent` | immature = levels 1–4, neurotic = 5–6, mature/high adaptive = 7 |
| `c1_split` | C1 = C1a ∪ C1b, disjoint |
| `items_five`, `items_partition` | five DMRS-Q items per defense; together they are items 1–150, each once |
| `Odf.odf_bounds` | for every level distribution, den ≤ num ≤ 7·den, so 1 ≤ ODF ≤ 7 whenever anything is rated |
| `Odf.odf_bounds_tight` | both bounds are attained |
| `Odf.odf_table9` | Table 9's percentage form (level scores summing to 100) is the same quantity |
| `Odf.move_mono` | moving m units of mass from level a to a higher level b keeps the total and raises the weighted mass by exactly m·(b − a) |
| `Odf.move_odf_nondecreasing` | moving mass from a lower level to an equal or higher one does not decrease ODF |
| `Odf.profile_odf_bounds`, `Odf.toLv_den` | the bounds hold for every rated profile of the 30 defenses; the level sums account for all 30 |

## Anna Freud's fifteen against the 30 (`Steward/FreudEmbedding.lean`)

The fifteen are named as the pinned 1937 copy prints them (Part A). A form is embedded only where name and concept
coincide.
- **Proved:** 8 hits and 7 misses; the misses listed exactly; both of Anna Freud's denials land on DMRS denial (D10), so
  the 8 hits reach 7 distinct defenses; the levels of those 7 are 5, 5, 6, 6, 3, 7, 3.
- **Hits:** repression → D19; reaction-formation → D17 (Table 9 prints "React formation"); isolation → isolation of
  affects (D22); undoing → D20; projection → D8; sublimation → D29; denial in word and act → denial (D10); denial in
  phantasy → denial (D10), flagged.

**Register of misses and flagged hits.** The reasons are the build's reading, set out for the gate; they are not cited
to a source.

| Form | Status | Reason |
|---|---|---|
| regression | miss | the DMRS rates no regression |
| introjection | miss | no DMRS defense of this name or concept |
| turning against the self | miss | no DMRS defense of this name; passive aggression (D3) and devaluation of self-image (D14) touch the theme but are other mechanisms |
| reversal | miss | no DMRS defense of this name; reaction formation (D17) is the nearest and is distinct |
| restriction of the ego | miss | no DMRS defense of this name or concept |
| identification with the aggressor | miss | no DMRS defense of this name or concept |
| a form of altruism (altruistic surrender) | miss, name match refused | DMRS altruism (D24) is high adaptive; altruistic surrender gives up one's own wishes. Same word, different mechanism |
| denial in phantasy | hit, flagged | embedded at denial (D10) by name; autistic fantasy (D7, the same level 3) is the near neighbour |

## Register of conflicts

- **Vaillant against Perry: not assessed.** No openly reachable source of Vaillant's own placements could be pinned:
  his 1992 book is lending-only on the Internet Archive, and the 1971 and 1994 papers are paywalled. The pinned article
  cites Vaillant (1971, 1977, 1992) without tabulating his levels. So the order's example, that Vaillant and Perry differ
  on dissociation and projection, is **not verified here and not asserted**. The model's witness is the DMRS (Perry)
  assignment, as the order directs.
- **Within the witness, naming variants** (printed, not merged):
  - D4 is "Splitting of object's image" in Table 9 and "splitting of other's image" in Table 7.
  - D17 is "React formation" in Table 9 and "reaction formation" in the text.
  - D22 is "Isolation of affects" in Table 9.
  - The DMRS-SR-30 article (Part E) has "isolation of affect" and merges idealization and devaluation.
