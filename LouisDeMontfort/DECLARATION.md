# Declaration — Louis de Montfort, True Devotion (steward counting kernel)

Declared: 2026-12-13T08:43Z, before counting.

## Work and edition (freeze)
- Saint/work: Louis-Marie Grignon de Montfort, *A Treatise on the True Devotion to the Blessed Virgin*.
- Edition: translated from the original French by Frederick William Faber, D.D., second edition, London: Burns and Lambert, 1863 (title page as OCR'd in the frozen file). The TAN ©1941/2010 edited version is NOT used.
- Source URL (as tasked): https://archive.org/stream/TreatiseTrueDevotionBlessedVirgin/TreatiseTrueDevotionBlessedVirgin_djvu.txt
  That URL returned the Internet Archive HTML shell; the frozen bytes were fetched from the equivalent download path https://archive.org/download/TreatiseTrueDevotionBlessedVirgin/TreatiseTrueDevotionBlessedVirgin_djvu.txt on 2026-12-13.
- Frozen copy: ~/workspace/saints-tail-work/LouisDeMontfort/source.txt (not staged; >200KB rule), 326,281 bytes, SHA-256 827631b5c7a74968a021509e65ec1edcc6692d8d17b3e53481977d11b70e7e6e.
- PD basis: edition published 1863, pre-1931, verified from the title page inside the frozen file itself.

## Statement rule (declared gap + fallback)
The modern continuous numbered-paragraph marking (¶1–265) is NOT present in the Faber 1863 edition: no continuous paragraph numbering exists in the frozen OCR (numbered lists restart inside sections). Per tasking, the fallback is the work's own printed section marking, leaf entries of the edition's Contents, splitting a Contents entry where it has printed sub-entries:
1. Introduction
2. Part I.I Excellence and Necessity of Devotion to our Blessed Lady
3. Part I.II Discernment — preamble (five fundamental truths presupposed)
4. Part I.II.1 On False Devotions to our Lady
5. Part I.II.2 On the Characters of True Devotion to our Blessed Lady
6. Part II Preliminary Observations on the different ways of honouring our Blessed Lady
7. Part II.I In what consists the perfect Consecration to Jesus by Mary
8. Part II.II Its Motives (before the Figure of Jacob)
9. Part II.II Figure of this Consecration in the history of Jacob (Contents entry p.127; no separate body heading — boundary is the paragraph beginning "Of all the truths which I have been putting forward…")
10. Part II.III Admirable/Wonderful Effects of the perfect Consecration
11. Part II.IV Its Exterior and Interior / Particular Practices (whole; internal 1./2. subheads kept in text)
12. Manner of practising this Devotion at Communion
13. Formula of Consecration to Jesus by Mary (to "THE END", exclusive)
Expected n=13 (<20, unbanded record). Dose is large (sections of thousands of words); declared.

## Table and pins (house standard)
Letters a–z only, case-folded; accents folded to base letter (NFKD), æ→ae, œ→oe declared; all other characters ignored. Values a1z26 (a=1,…,z=26).
Pair pin = (L, T), L = letter count, T = sum of values.
Lite pin = (L, S mod 1000003), S = sum over positions i (1-based) of i·value.
Uniqueness % = distinct pins / n × 100. Max class = largest collision group.

## Cleaning (exactly this, counts logged in README)
- Excluded before Introduction: title page, Contents, Translator's Preface, Preface to the French Edition (editorial/front matter).
- Excluded after Formula: "THE END", printer's line, publisher's catalogue (advertisements).
- Top heading of each statement excluded (OCR-corrupt); internal subheadings kept.
- Stripped inside statements: OCR page furniture — "Digitized by Google" and its OCR variants/split lines, running heads ("TRUE DEVOTION TO" / "THE BLESSED VIRGIN." and OCR variants), "INTRODUCTION." running heads, standalone page numbers.
- OCR errors in body text are counted as-is, uncorrected (e.g. "0" for "O" contributes no letter). This is a declared measurement limit of the djvu OCR.

## Bands
n<20: unbanded record (house rule). For reference, Beacon's bands for n>=20 are pair 85–100%, Lite 95–100% (Beacon's bands, attributed as such); they do not apply here.

Framing: steward counting is an exhibition of machinery from a P vs NP problem, not a solution claimed; saints' writings belong to everyone.
