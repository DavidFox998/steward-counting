# Steward Aramaic — Kernel 4

Built by Beacon 2026-12-09 on David's order; independent gate
by Talitha. Corpora: Peshitta OT (ETCBC/peshitta plain/0.2,
65 books incl. apocrypha and A/B variants as delivered) and
Peshitta NT (ETCBC/syrnt plain/0.1, 27 books). License MIT,
verified in both repos' LICENSE files. Normalization declared
in Studies/STEWARD-K4-ARAMAIC-SCOPE-2026-12-09.md.

- peshitta-ot.tsv — 31,341 verses, SHA-256 be31aa9d...
- peshitta-nt.tsv — 7,957 verses, SHA-256 d75faaca...
- StewardAramaic.lean — spot theorems Gen 1:1, Deut 6:4,
  John 1:1; green Lean 4.12.0, sorry 0, axioms none.

Declared pins, scored honestly:
- A1 pair uniqueness within 5 pts of K1 87.48%: **FAIL** —
  OT 62.42% (variant A/B books and apocrypha as delivered
  collide; max collision 65), NT 95.17%. The OT corpus as
  delivered is not one edition; segmentation ruling needed
  (canonical subset vs as-delivered) — David/Talitha.
- A2 Lite >= 95%: **PASS** — OT 95.53%, NT 99.27%.
- A3 Onkelos Shema: not yet run (Onkelos corpus not frozen).
- A4 Gen 1:1 three-house anchor: Hebrew (28,2701), Peshitta
  (25,2601) — different, as predicted; Onkelos pending.

## Fix fired 2026-12-09 (David's order)

Identity = statement, not verse. Equivalence-class tables
(peshitta-ot-classes.tsv, peshitta-nt-classes.tsv) list each
distinct statement once with multiplicity and all refs.
Lite primary address; pair scholarly layer. A1 stands as a
refrain-density measure; A2 Lite >= 95% is the address gate.
See Studies/STEWARD-K4-FAILURE-STUDY-2026-12-09.md.

DOI: 10.5281/zenodo.25149642 (v1.0.0, minted 2026-12-12; tag k4-v1.0.0). Gate corrections of 2026-12-10 verified closed at the gate 2026-12-12: every figure above reproduces from the frozen TSVs.
