# Lord's Prayer — Aramaic (Peshitta) beside Greek, four witnesses

David FIRE 2026-12-15 21:11 PST, from the gated scope
(LORDS-PRAYER-ARAMAIC-CROSS-COMPARISON-SCOPE-2026-12-15.md).
Kernel: `Studies/LordsPrayerAramaic.lean`, Lean v4.12.0 clean,
no sorry, `#print axioms` none on printed theorems. Second route:
`Studies/lords_prayer_aramaic.py`, exact agreement.
No theology, no repair, no mint.

## Declaration (frozen before structural verdicts)

- Witnesses: Greek Mt 6:9–13, Greek Lk 11:2–4 (steward-counting
  `Corpus/Editions/nt/01-Mt.tsv` blob a87fd45b, `03-Lk.tsv` blob
  fd49d1dc, unaccented, isopsephy values); Peshitta Mt 6:9–13,
  Peshitta Lk 11:2–4 (K4 `Aramaic/peshitta-nt.tsv` sha256
  d75faaca…cca1610, DOI 10.5281/zenodo.25149642; word grain
  extracted from ETCBC/syrnt plain/0.1, MIT, consonants only,
  alaph=1 … taw=400).
- Grains: verse primary, word secondary, petition tradition-labeled.
  Petition mapping frozen in the Lean segment definitions:
  frame/address, name, kingdom, will, bread, forgiveness, trial,
  deliverance, plus Peshitta-Mt doxology as its own segment.
  Greek Lk has no will and no deliverance segment; Peshitta Lk
  has both. That difference is data, not a repair target.
- Pivot: Thy = name+kingdom+will letters/words; Our =
  bread+forgiveness+trial+deliverance. Frame, address, and
  doxology excluded from both sides. PASS band declared:
  Our > Thy in every witness. Equality of ratios is a separate
  claim, tested and printed either way.
- Conciseness (Measured): prayer mean letters/verse vs declared
  context windows — Mt 6:1–8 + 6:14–18, Lk 11:1 + 11:5–13 —
  same witness, same grain. PASS band: prayer mean < context mean.
- Isomorphism: nodes Father, Kingdom, Us, Debtors extracted by
  address / kingdom petition / Our-petitions / debtors term in
  forgiveness segment. Petition inventory
  [name, kingdom, will, bread, forgiveness, trial, deliverance]
  checked separately; node presence does not imply inventory match.
- Forgiveness fixed point: model specification only, no
  measurement claim (see below).

## Counts and pins (kernel-proved, second route exact)

| Witness | Verse words | Words | Verse letters | Letters | Total value |
|---|---|---:|---|---:|---:|
| Greek Mt | 14,14,8,13,12 | 61 | 67,56,38,63,57 | 281 | 33299 |
| Greek Lk | 15,10,19 | 44 | 76,44,93 | 213 | 20803 |
| Peshitta Mt | 8,8,5,8,15 | 44 | 34,37,20,33,64 | 188 | 10406 |
| Peshitta Lk | 21,5,17 | 43 | 94,20,66 | 180 | 10671 |

Lite pins (letters, weighted-sum mod 1000003), recomputed in-kernel:
Greek Mt (67,309628) (56,211377) (38,64309) (63,256463) (57,157777);
Greek Lk (76,357985) (44,77253) (93,318076);
Peshitta Mt (34,54883) (37,33292) (20,6789) (33,22497) (64,126130);
Peshitta Lk (94,310529) (20,6761) (66,116900).

## Side-by-side petition segments (words / letters)

| Segment | Greek Mt | Greek Lk | Peshitta Mt | Peshitta Lk |
|---|---|---|---|---|
| frame | — (in address) | 6 / 34 | 4 / 16 | 9 / 41 |
| address | 10 / 48 (incl. frame) | 1 / 5 | 2 / 10 | 2 / 10 |
| name | 4 / 19 | 4 / 19 | 2 / 8 | 2 / 8 |
| kingdom | 4 / 18 | 4 / 18 | 2 / 10 | 2 / 10 |
| will | 10 / 38 | absent | 6 / 27 | 6 / 25 |
| bread | 8 / 38 | 10 / 44 | 5 / 20 | 5 / 20 |
| forgiveness | 13 / 63 | 13 / 62 | 8 / 33 | 10 / 37 |
| trial | 6 / 32 | 6 / 31 | 3 / 14 | 3 / 14 |
| deliverance | 6 / 25 | absent | 4 / 12 | 4 / 15 |
| doxology | absent | absent | 8 / 38 | absent |

Shared Syriac segments, kernel-proved: address identical Mt/Lk,
name identical, trial identical; bread differs (final word
yowmana vs kul-yowm). Greek name and kingdom segments are
identical Mt/Lk in words and letters.

## Structural verdicts

1. **Pivot PASS, ratio-equality FAIL.** Thy/Our letters:
   Greek Mt 75/158, Greek Lk 37/137, Peshitta Mt 45/79,
   Peshitta Lk 43/86. Our > Thy in all four. Ratios differ:
   2.107, 3.703, 1.756, 2.000 — Peshitta Lk exactly 2,
   no common ratio. Thy/Our words: 18/33, 8/29, 10/20, 10/22.
2. **Thy markers:** Greek sou 3 (Mt) / 2 (Lk); Syriac thy-suffix
   tokens shmak, malkutak, sabyanak exactly 3 in both Peshitta
   witnesses — Luke's will petition is present in Peshitta,
   absent in Greek. Explicit us tokens: Greek first-person
   plural 9 (Mt) / 6 (Lk); Syriac lan 2 (Mt) / 3 (Lk),
   abun ("our father") 1 each. Suffix and token grains differ;
   not merged into a thou:us ratio claim.
3. **Petition inventory:** Greek Mt, Peshitta Mt, Peshitta Lk
   all 7/7 identical; Greek Lk 5/7 (will, deliverance absent).
   Inventory isomorphism across all four **FAIL**, printed.
4. **Graph nodes:** Father, Kingdom, Us, Debtors present in all
   four witnesses under the frozen extraction — node-level
   isomorphism PASS, weaker than inventory, kept separate.
5. **Conciseness (Measured):** prayer mean letters/verse vs
   context mean — Greek Mt 56.2 vs 101.6, Greek Lk 71.0 vs 90.9,
   Peshitta Mt 37.6 vs 66.2, Peshitta Lk 60.0 vs 62.4.
   PASS all four under the declared band; Peshitta Lk margin is
   thin (verse grain: its 94-letter 11:2 carries frame+address+
   three Thy-petitions in one verse). Petition grain and verse
   grain disagree there; both reported, neither merged.
6. **Forgiveness fixed point:** specification only. Model type:
   a monotone operator on a lattice of debt states, forgiveness
   segment read as the fixed-point condition (debt released as
   debtors released). No measurement, no PASS/FAIL claimed.

## Boundary

What holds across all four: Our-block outweighs Thy-block;
four graph nodes present; prayer verses shorter on average than
declared context. What does not: common pivot ratio, common
petition inventory (Greek Lk), common word/letter counts.
Peshitta Lk aligns with the Matthew inventory, not Greek Lk —
reported as counted, no harmonization.
