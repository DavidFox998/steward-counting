# Steward K5 — Ge'ez Kernel Scope

Scoped 2026-12-09 on David's go, while K4 gates. Ge'ez is
the liturgical language of the Ethiopian canon — 81 books,
the broadest canon in Christianity, preserving 1 Enoch and
Jubilees complete.

## Corpora (source check 2026-12-09)

1. cpradmin/ethiopian-bible — 81-book canon, Ge'ez text from
   Beta Masaheft TEI (Hamburg), 538,363 transliterated words,
   verse index, CC BY-NC-SA 4.0. License stratum declared.
2. biniama/ethiopic-bible-data — 66 books JSON am/en/gez,
   Apache-2.0 code, text from ethiopicbible.com terms.
Verify both at source before freeze.

## Declared table problem (the interesting part)

Fidel is a syllabary: ~26 consonants x 7 vowel orders.
No traditional letter-value system like abjad. Declared
proposal: consonant value by traditional fidel order
(ha=1, la=2, ha2=3, ma=4, sa=5, ra=6, sa2=7, qa=8, ba=9,
ta=10, kha=20, na=30, a=40, ka=50, wa=60, a2=70, za=80,
ya=90, da=100, ga=200, ta2=300, pa=400, tsa=500, tsa2=600,
fa=700, pa2=800), vowel order as stream layer. David/
Talitha rule before counting — this table is invented,
declared as invented, never presented as tradition.

## Declared pins (before any count)

- G1: Lite uniqueness >= 95% (address gate, as A2).
- G2: Pair distinct ratio inside collision-model band
  (median S=151,491, +/-3%) or below if refrain-heavy,
  direction declared: Psalms/Ethiopian liturgy predicts
  below band.
- G3: Genesis 1:1 Ge'ez pin differs from Hebrew/Onkelos/
  Peshitta anchors.
- G4: 1 Enoch statements pin uniquely at Lite >= 95%
  (a book no other house holds whole).
