# Genevan meter cross-tab vs liturgical sets

David order 2026-12-13 22:44 PST. Base: StewardPsalterKernel declared
tunes (3f837533). Census classes e064f117. Attribution codes from
Superscriptions build. Builds clean Lean v4.12.0, no axiom, no sorry
(grep hit is header comment). All theorems `by decide`.

Declaration: meter signature = phrase-length vector, phrase = maximal
run ending in a long note (ticks >= 8), trailing run kept; note count
= tune length. Prover limit: this is the declared operational meter of
the encoded data; hymnary syllable-meter line breaks are not in the
declared data and are not claimed. Psalm 23 KLCCL canonical (d81ffcff).

## Answer: Ascents and Hallel do not share meters within set
- Songs of Ascents 120-134: 15 psalms, 15 distinct meter signatures,
  13 distinct note counts (range 32-82). Only 1 of 15 shares its meter
  with any psalm in the book: 131, via census class [100,131,142].
  127 is in class [117,127] but that class is meter-split.
- Hallel 113-118: 6 psalms, 6 distinct meters, 5 distinct note
  counts (44-68; 114 and 115 both 55 notes, different meters).
  3 of 6 in census classes (116, 117, 118); only 116 shares its
  meter (class [74,116]); [98,118] and [117,127] are meter-split.
- Hallelujah frame 146-150: 5 distinct meters, none in a class.
- Great Hallel 136: 28 notes, meter unique in the book.

## Whole book
127 distinct meter signatures, 52 distinct note counts over 150.
17 of 20 census classes are meter-identical; the 3 meter-split
classes are exactly the 3 rhythm-separating classes of the census
([24,62,95,111], [98,118], [117,127]). Meter twins outside census
classes exist: 38/61 and 80/94 share meter signature but are not
interval-identical — meter-sharing is strictly weaker than tune identity.

## Books (distinct meters / in census class)
Book I 41/41, 10 in class. Book II 28/31, 14. Book III 16/17, 6.
Book IV 17/17, 4. Book V 43/44, 10. Book II is the densest
contrafactum book; Books I and IV share no meter internally at all.

## Collections (primary attribution)
David 72 psalms, 61 distinct meters, 24 in class.
Asaph 12, 12 distinct meters, 5 in class.
Korah 11, 11 distinct meters, 1 in class.
Asaph and Korah share no meter internally; all internal meter-sharing
in collections is Davidic, matching the superscriptions finding.

Reading: liturgical sets are metrically diverse by construction of
the Genevan book — each Ascent and each Hallel psalm carries its own
meter signature. Tune reuse crosses liturgical boundaries rather
than binding sets together.
