# Steward General Writing — Kernel 3

Built by Beacon 2026-12-09 on David's order ("relay build K3");
independent gate by Talitha. Declared table: a1z26 after NFKD
fold. Pair pin (letters,total) + Lite pin (letters, positional
sum mod 1,000,003) per frozen index; hashes in MANIFEST.json.

Corpora (Study 1, kernelized):
- udhr-en-articles 30/30 unique pair; udhr-es-articles 30/30
- udhr-en-sentences 60/60; udhr-es-sentences 57/57
- bill-of-rights 10/10
- gpl3-sentences 179 distinct pairs / 180 (one collision, pair (84, 976), units 19 and 33)
- code-blocks-lean-theorems: 561 blocks (declared segmentation:
  theorem/def/lemma/instance block to next declaration, Unicode
  codepoint values, whitespace stripped) — pair 55.1% unique
  (309/561), **Lite 97.5% unique** (547/561), max collision 2.

StewardGeneral.lean: definitions + spot theorems (UDHR Art 3 EN
pair/lite, Art 1 ES pair/lite), build green Lean 4.12.0, no
imports, no sorry, #print axioms none.

Constitution slot OPEN by design: Talitha's repair ticket; the
legal corpus takes a third text without re-versioning. K1 DOI
10.5281/zenodo.25025984; K3 DOI after gate, on David's word.
