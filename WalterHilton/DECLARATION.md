# Declaration — Walter Hilton kernel (declared BEFORE counting)

**Declared:** 2026-12-13 (approx. 00:50 PST), before any pin was computed.
**Saint / work:** Walter Hilton (d. 1396), *The Scale (or Ladder) of Perfection*.
**Edition frozen:** the Cressy text (Dom Serenus Cressy, 1659, antiquated words
changed) as reprinted 1870 with J. B. Dalgairns's essay "The Spiritual Life of
Mediaeval England" (Publishers' Note in source: Guy ed. 1869; Cressy reprint
1870 with Dalgairns introduction; "Cressy's text has again been used in the
present edition, and Father Dalgairns's Essay is also reprinted"). This is the
Dalgairns 1870 lane named in the queue; the counted text is Cressy's
modernization, Dalgairns's essay is excluded. Clark/Dorward 1991 (copyrighted)
not used.
**Source:** CCEL text cache https://www.ccel.org/ccel/h/hilton/ladder/cache/ladder.txt
(text cache used; PDF fallback not needed), downloaded 2026-12-13.
Frozen copy: ~/workspace/saints-tail-work/WalterHilton/ladder.txt,
665,074 bytes, SHA-256 30887bd7ae1069644990e75f4243a3e3d782f0d6adffb76667f09333402d34bb.
**PD basis:** underlying edition 1870 (pre-1931, US public domain); CCEL title
page states "This etext is in the public domain". Dalgairns essay, Publishers'
Note, contents, and indexes excluded from counting regardless.

## Statement rule (work's own marking)
- Statement = one numbered CHAPTER as marked in the edition; SECTION
  subdivisions inside a chapter are part of that chapter's statement, not
  separate statements.
- Book I and Book II are separate strata, never merged.
  Book I: Part I ch. I–XVIII, Part II ch. I–III, Part III ch. I–XIV (n=35 expected).
  Book II: Part I ch. I–XII, Part II ch. I–XI, Part III ch. I–XV (n=38 expected).
- Known edition defect declared in advance: in Book I Part I the body prints
  "CHAPTER XV" twice (the second, "Of a firm and resolute Intent…", is ch. XVII
  in the Contents). Statement IDs use sequential position within stratum and
  record the printed label, so the defect is visible, not silently repaired.

## Table and pins (house standard)
- Letters a–z only, case-folded; accented letters folded to base letter
  (ç/ù occur in source); all other characters ignored.
- Values a1z26 (a=1 … z=26).
- Pair pin = (L, T): L = letter count, T = sum of values.
- Lite pin = (L, S mod 1000003): S = sum over positions i (1-based) of i*value.
- Uniqueness % = distinct pins / n * 100. Max class = largest collision group.

## Cleaning rules (exact)
Stripped, with counts logged in README:
1. CCEL header, title page, Publishers' Note, Contents, Dalgairns essay —
   everything before Book I Part I Chapter I.
2. Everything from the Indexes after Book II Part III ch. XV to EOF, including
   CCEL index/link lists.
3. The Wynkyn de Worde colophon verses and their editorial introduction at the
   end of Book II ch. XV (printer's colophon, not Hilton's text; Hilton's own
   closing paragraph "Thus finisheth this present book…" is retained).
4. Chapter heading lines ("CHAPTER <roman>…" including titles on the same
   line) and SECTION heading blocks (editorial titles are not pinned).
5. Footnote blocks: text between CCEL underscore separator lines beginning
   with a bracketed note number; separator lines themselves.
6. Inline bracketed references "[n]" (footnote refs and printed page numbers).
Body text only is pinned.

## Bands
Beacon's bands, attributed as such: for n>=20, pair uniqueness 85–100%,
Lite uniqueness 95–100%. For n<20, unbanded record.
