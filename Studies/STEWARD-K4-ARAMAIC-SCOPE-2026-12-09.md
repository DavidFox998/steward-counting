# Steward K4 — Aramaic Kernel Scope

Scoped 2026-12-09 on David's order. Aramaic is the bridge house:
the language between Hebrew and Arabic, the language of Jesus,
written in the same 22-letter tradition. Difficulty: moderate —
corpus freezing and declared normalization, not new mathematics.

## Candidate corpora (source check 2026-12-09)

1. **Peshitta OT** (Classical Syriac) — ETCBC/peshitta,
   Text-Fabric, Zenodo record 4596838 (Peshitta Foundation,
   Leiden Vetus Testamentum Syriace). License reports conflict
   (MIT vs CC BY-NC 4.0 in secondary registries): VERIFY license
   from the repo itself before any use. ~31k verses reported.
2. **Peshitta NT** — ETCBC/syrnt, SEDRA-derived, ~7,957 verses,
   27 books. License likewise to verify at source.
3. **Targum Onkelos** — Torah in Jewish Aramaic, public domain,
   served by Sefaria v3 API. Cleanest license; Hebrew script,
   value table identical to Tanakh house.
4. **Biblical Aramaic** — Daniel/Ezra/Jeremiah portions, already
   inside K1 boundary; thin alone, useful as anchor set.

## Declared normalization (proposed, David/Talitha rule)

- Syriac: consonantal letters only, vocalization (seyame,
  vowel points) stripped, 22-letter table alaph=1 ... taw=400
  matching Hebrew values; final forms none in Syriac.
- Onkelos: as Tanakh house — consonants only, finals base
  value, qere excluded.
- Unit: verse, book/chapter/verse keys as delivered.

## Declared pins (before any count)

- A1: Peshitta verse pair uniqueness within 5 points of K1's
  87.48% (same lattice family).
- A2: Lite uniqueness >= 95% on Peshitta (K2 measured 97.32%).
- A3: Onkelos Deuteronomy 6:4 pair unique in its corpus
  (Shema anchor; Tanakh Deut 6:4 was unique).
- A4: Cross-house anchor: Genesis 1:1 exists in Hebrew (K1),
  Onkelos, Peshitta — three pins, none equal (translation
  changes the statement; identity is within-edition).

## Build order

1. License verification at source (both ETCBC repos).
2. Corpus freeze + hash; normalization as declared above.
3. Index (pair + Lite), spot theorems, Lean 4.12.0 gate —
   Beacon builds, Talitha checks, as K2/K3.
4. Mint on gate + David's word: K4 DOI beside K1-K3.

Specialized-language kin named for the register: liturgical
(Ge'ez, Coptic, Church Slavonic, Pali, Sanskrit), constructed
(Esperanto, Toki Pona, Lojban), endangered-language records,
aviation/medical phraseology, AAC/symbol languages, DSLs.
