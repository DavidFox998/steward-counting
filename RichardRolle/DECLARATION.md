# Declaration — Richard Rolle kernel (declared BEFORE counting)

**Declared:** 2026-12-13 (approx. 00:50 PST), before any pin was computed.
**Saint / works:** Richard Rolle (1290–1349), *The Fire of Love* (Incendium Amoris)
and *The Mending of Life* (De Emendatione Vitae), in Richard Misyn's 1435/1434
English translation as modernized by Geraldine Comper.
**Edition frozen:** Methuen & Co., London; first published 2 April 1914, second
edition 1920 (title page in source). Introduction by Evelyn Underhill.
**Source:** CCEL text cache https://ccel.org/ccel/r/rolle/fire/cache/fire.txt
(text cache used; PDF fallback not needed), downloaded 2026-12-13.
Frozen copy: ~/workspace/saints-tail-work/RichardRolle/fire.txt,
494,959 bytes, SHA-256 95a180ddecc767dd1efe913a98b36e39cb1ea4912e89816b6273a153a585bcdd.
**PD basis:** edition first published 1914 (pre-1931, US public domain);
CCEL header states "Rights: Public Domain". Underhill introduction and all
editorial notes are excluded from counting regardless.

## Statement rule (work's own marking)
- Statement = one numbered CHAPTER as marked in the edition.
- Two works are separate strata, never merged: Fire of Love (Book I ch. I–XXX,
  Book II ch. I–XII; n=42 expected) and Mending of Life (ch. I–XII; n=12 expected).
- Prologues excluded: Misyn's prologue is the translator's; Rolle's prologue is
  excluded because the edition's own notes record its attribution as disputed
  (found in early Bonaventura printings). Numbered chapters only.

## Table and pins (house standard)
- Letters a–z only, case-folded; accented letters folded to base letter
  (é/è occur in source); all other characters ignored.
- Values a1z26 (a=1 … z=26).
- Pair pin = (L, T): L = letter count, T = sum of values.
- Lite pin = (L, S mod 1000003): S = sum over positions i (1-based) of i*value.
- Uniqueness % = distinct pins / n * 100. Max class = largest collision group.

## Cleaning rules (exact)
Stripped, with counts logged in README:
1. CCEL header, title pages, Underhill introduction, Legenda/table matter —
   everything before Fire Book I Chapter I.
2. Everything from the NOTES section after Mending of Life ch. XII to EOF.
3. Chapter heading lines ("CHAPTER <roman>") and the chapter title block
   following each (translator/editorial titles are not pinned).
4. Footnote blocks: text between CCEL underscore separator lines beginning
   with a bracketed note number; separator lines themselves.
5. Inline bracketed footnote references "[n]".
6. Scribal colophons: the Latin "Explicit liber de Incendio Amoris…" paragraph
   ending Fire Book II ch. XII, the "Thus endys the xij chapetyrs…" line ending
   Mending ch. XII, and residual CCEL markup lines ("&lt;/div…").
Body text only is pinned.

## Bands
Beacon's bands, attributed as such: for n>=20, pair uniqueness 85–100%,
Lite uniqueness 95–100%. For n<20, unbanded record (applies to Mending, n=12).
