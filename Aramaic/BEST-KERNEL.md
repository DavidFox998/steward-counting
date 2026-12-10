# K4 Aramaic — best kernel build

David's ruling 2026-12-09: build the very best Aramaic kernel
we can; question open whether Aramaic behaves more like
Hebrew or Arabic.

## Measured answer: Hebrew-like

- Alphabet 22 letters, value table identical to Hebrew
  (alaph=1 ... taw=400); Arabic has 28 letters, abjad order.
- Value per letter: Peshitta OT 58.6, NT 56.3; Tanakh 65.2;
  Quran 71.0; Greek NT 116.7. Aramaic sits nearest Hebrew.
- Mean verse letters: Peshitta OT 45.0, Tanakh 51.6,
  Quran 53.4. Aramaic statements run shorter — translation
  register, emphatic-state economy.
- Onkelos (Jewish Aramaic, Hebrew script): pair unique
  93.89%, Lite 96.68%, max class 70 (the Moses refrain).
  Gen 1:1 (24,1878); Deut 6:4 (19,1090).
- Three-house Gen 1:1 anchor complete: Hebrew (28,2701),
  Onkelos (24,1878), Peshitta (25,2601) — all different,
  A4 PASS. A3: Onkelos Deut 6:4 pair counted in corpus;
  uniqueness check in gate.

## Best-kernel design (three corpora, one table)

1. **Peshitta** (Syriac script) OT+NT — largest, MIT.
2. **Onkelos** (Hebrew script) Torah 5,846 verses — Sefaria
   version CC-BY-NC; license declared, replace with a public
   domain edition when sourced.
3. **Biblical Aramaic** anchor set (Daniel/Ezra) inside K1.
Layers: pair (scholarly), Lite (primary address), statement
equivalence classes, word streams next. Segmentation:
canonical books primary, variants/apocrypha declared as
separate strata, never silently merged.
