# Saint Francis — Steward Kernel

David's order 2026-12-12: "Let's do the Saints. As much as we can."
Francis first, cleanest lane. Declaration before counting:
`DECLARATION.md`, 2026-12-12 23:51 PST.

Steward counting is an exhibition of machinery from a P vs NP problem,
not a solution claimed. Scripture and the saints belong to everyone.

## Freeze manifest (2026-12-12)

| Text | Edition | Source | SHA-256 |
|---|---|---|---|
| Writings (counted) | Robinson OFM, Dolphin Press 1906 (©1905), public domain | Online Library of Liberty PDF, PLL v6.0 title 1172, "The text is in the public domain"; pdftotext extraction | pdf `681f621e…ac9b`, txt `4c1d041e…8de` |
| Writings (cross-check) | same edition | IA `writingsofsaintf00fran` djvu (OCR noisy, not counted) | `257a2d85…1f1f` |
| de la Warr (frozen, not counted) | Burns & Oates 1907, public domain | IA `writingsofstfran00fran` djvu | `e75f0c5a…593` |
| Celano, Lives | Ferrers Howell trans. 1908 | IA `livesofsfranciso00thom` djvu | `b053265d…eeb` |
| Bonaventure, Life | Temple Classics 1904 | IA `lifesaintfranci02bonagoog` djvu | `177a4e76…f77f` |
| Three Companions | E. G. Salter trans. 1902 | IA `legendsaintfran00saltgoog` djvu | `43c0913f…dfed` |
| Little Flowers + Mirror | Okey / Steele trans., combined vol. 1908 | IA `thelittleflowers00francuoft` djvu | `8f36fce0…de` |

Capuchin HTML mirror and sacred-texts were unreachable from the build
machine (Mod_Security / Cloudflare) — declared, not substituted.
Modern FA:ED / Omnibus translations are copyrighted and excluded.
Witness lives are IA OCR; noise is a declared limitation of those
strata. The combined volume's third part (Life, Salter) duplicates the
Three Companions stratum and was excluded from the Flowers/Mirror
split. de la Warr segmentation could not be verified cleanly from OCR;
frozen, not counted, per declaration.

## Results — counted two ways, exact agreement (648 statements)

### Writings (primary, Robinson 1906): n = 220, median L = 321

- **Pair: 218 distinct, 99.09% unique, max class 3 — FAIL against
  declared band 70–95% (overshoot).**
- **Lite: 218 distinct, 99.09% unique, max class 3 — PASS against
  declared band 90–100%.**

The overshoot is printed beside the declaration: at natural-unit dose
(median 321 letters) the pair pin separates nearly everything; the
band, set for a smaller effective dose, was too low. The only
collision is identity, not failure: Office of the Passion, At Prime
×3, pin pair (40, 469) / Lite (40, 9173) — the same short Prime
section repeated across seasons, one statement carrying one pin.

Per work (n, pair/Lite uniqueness): Admonitions 28, 100/100; First
Rule 24 (prologue + chapters 1–23 as printed; no chapter-24 heading in
this transcription, counted as printed, not repaired), 100/100;
Second Rule 12, 100/100; Testament 10 paragraphs, 100/100; Letters
21+15+5+3+5+3 paragraphs, 100/100 each; Canticle of the Sun 33
printed verse blocks, 100/100; Office of the Passion 28 hour
sections, 92.86/92.86 (the Prime refrain); Praises 21 paragraphs,
100/100; Instruction 4 paragraphs, 100/100; whole-work prayers and
fragments (Salutation of the Virtues, Clare Form of Life, Last Wish,
Hermitage Regulation, Salutation of the Blessed Virgin, Prayer to
Obtain Divine Love, Praises of God, Blessing of Brother Leo) 1 each.
Full pins: `francis-writings.tsv`.

Doubtful stratum: empty in this edition — Robinson's Appendix prints
no doubtful texts, only an editorial essay. Nothing counted from it,
never merged with the certain writings.

### Witness lives (unbanded comparison, chapter = statement)

| Stratum | n | Pair | Lite | Median L |
|---|---|---|---|---|
| Celano, Lives (Howell 1908) | 219 | 100% | 100% | 1,234 |
| Bonaventure, Life (1904) | 15 | 100% | 100% | 13,858 |
| Three Companions (Salter) | 20 | 100% | 100% | 4,769 |
| Little Flowers (Okey) | 52 | 100% | 100% | 3,436 |
| Mirror of Perfection (Steele) | 122 | 100% | 100% | 1,280 |

Honest reading: at chapter dose (median L over 1,200) ceiling
uniqueness is occupancy-expected and proves little by itself; these
strata witness coverage — all five early lives counted, each separate
— not discrimination. OCR noise and chapter-heading segmentation
(segments under 300 letters dropped as front-matter fragments) are
declared limits. Per-stratum pins in the `*-counts.tsv` files.

## Lean

`StewardFrancis.lean`: 5 spot Lite pins by `decide` (Prayer to Obtain
Divine Love, Blessing of Brother Leo, Canticle strophe 2, Admonition
14, Testament paragraph 1), Lean 4.12.0, no sorry, `#print axioms`
none for all five, verified by running.
