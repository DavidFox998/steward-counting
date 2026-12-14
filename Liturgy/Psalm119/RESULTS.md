# Psalm 119 deep structure — RESULTS

2026-12-13, David order 22:56 PST. Declaration fixed before counting
(full text in `extract.py`, which reproduces every number from the
frozen source). Lean: `Psalm119.lean`, builds clean v4.12.0,
`#print axioms` on the main theorems: no axioms, no sorry.

Source: WLC 4.20 Ps.xml freeze SHA-256
`f8ca52eb40aff5bbcc69f5d9a4e6a668d93a5756d616e233986fa6602abec334`
(same freeze as Acrostics / Liturgy / DivineNames), public-domain text.

## Declared method

- Stanza s = verses 8(s−1)+1 .. 8s, s = 1..22. Initial: first
  consonantal letter of the first main-text word, finals folded.
  Variant-note readings excluded; main text only.
- Torah-word lexicon, primary panel, eight synonyms by OSHB lemma
  segment (prefixed forms count): torah 8451, edut 5713+5715 (one
  family, declared), piqqudim 6490, mitzvot 4687, chuqqim 2706,
  mishpatim 4941, dabar 1697, imrah 565. Sense not adjudicated:
  every dabar/mishpat token counts — printed limit.
- Secondary panel, never merged: derech 1870 ("way").

## Results

- **22×8 acrostic proved**: every stanza's eight verse-initials are
  its letter eight times; the 22 heads are pairwise distinct.
  22 × 8 = 176 verses, 1,064 main-text words.
- **Coverage: 172 of 176 verses** carry at least one primary
  Torah word. Total primary hits **178**.
- **Exceptions, exact**: zero primary words in verses **3, 37, 90,
  122** — of those, 3 and 37 carry derech (secondary panel), so
  only **90 and 122** carry neither panel. More than one primary
  word in exactly six verses: 42 (dabar ×2), 43 (dabar, mishpatim),
  48 (mitzvot, chuqqim), 160 (dabar, mishpatim), 168 (piqqudim,
  edut), 172 (imrah, mitzvot). Arithmetic closes: 172 + 4 = 176,
  172 + 6 = 178.
- **Column totals**: torah 25, dabar 24, edut 23, mishpatim 23,
  mitzvot 22, piqqudim 21, chuqqim 21, imrah 19. The eight rotate
  near-evenly; no synonym dominates, none is rare.
- **Perfect rotation stanzas**: exactly **8 (chet), 10 (yod),
  11 (kaf), 17 (pe)** — all eight verses covered, each synonym
  exactly once, vector [1,1,1,1,1,1,1,1]. Stanza 6 (vav) also
  shows all eight distinct but with doubles (dabar ×3, mitzvot ×2).
- **Stanza floor**: every stanza covers ≥7 of 8 verses and shows
  ≥6 of the 8 synonyms.
- Side panels: derech 13 total (concentrated early: alef 3,
  dalet 5, he 2 — 10 of 13 in the first five stanzas); YHWH 24.

## Per-stanza table

Vector order: [torah, edut, piqqudim, mitzvot, chuqqim, mishpatim,
dabar, imrah].

| stanza | letter | covered | distinct | vector | derech | YHWH |
|---|---|---|---|---|---|---|
| 1 | א | 7 | 6 | 1 1 1 1 2 1 0 0 | 3 | 1 |
| 2 | ב | 8 | 7 | 0 1 1 1 1 1 2 1 | 1 | 1 |
| 3 | ג | 8 | 6 | 1 2 0 2 1 1 1 0 | 0 | 0 |
| 4 | ד | 8 | 7 | 1 1 1 1 1 1 2 0 | 5 | 1 |
| 5 | ה | 7 | 7 | 1 1 1 1 1 1 0 1 | 2 | 1 |
| 6 | ו | 8 | 8 | 1 1 1 2 1 1 3 1 | 0 | 1 |
| 7 | ז | 8 | 6 | 3 0 1 0 1 1 1 1 | 0 | 2 |
| 8 | ח | 8 | 8 | 1 1 1 1 1 1 1 1 | 1 | 2 |
| 9 | ט | 8 | 6 | 2 0 1 1 2 0 1 1 | 0 | 1 |
| 10 | י | 8 | 8 | 1 1 1 1 1 1 1 1 | 0 | 1 |
| 11 | כ | 8 | 8 | 1 1 1 1 1 1 1 1 | 0 | 0 |
| 12 | ל | 7 | 6 | 1 1 2 1 0 1 1 0 | 0 | 1 |
| 13 | מ | 8 | 7 | 1 1 2 1 0 1 1 1 | 0 | 0 |
| 14 | נ | 8 | 6 | 1 1 1 0 1 2 2 0 | 0 | 2 |
| 15 | ס | 8 | 7 | 1 1 0 1 2 1 1 1 | 0 | 0 |
| 16 | ע | 7 | 7 | 1 1 1 1 1 1 0 1 | 0 | 1 |
| 17 | פ | 8 | 8 | 1 1 1 1 1 1 1 1 | 0 | 0 |
| 18 | צ | 8 | 7 | 1 2 1 1 0 1 1 1 | 0 | 1 |
| 19 | ק | 8 | 7 | 1 2 0 1 1 1 1 1 | 0 | 3 |
| 20 | ר | 8 | 7 | 1 1 1 0 1 2 1 2 | 0 | 2 |
| 21 | ש | 8 | 7 | 2 2 1 1 0 1 1 1 | 1 | 1 |
| 22 | ת | 8 | 7 | 1 0 1 2 1 1 1 2 | 0 | 2 |

## Reading (labeled)

The acrostic is exact and the rotation is near-exact: 172/176
covered under the declared eight, 174/176 counting derech, with the
four exceptions named, not smoothed. Four stanzas run the full
eight-synonym rotation once each. Whether the exceptions are design
or history is reading, not theorem — the counts are what is proved.

Prover limit: Lean proves arithmetic/relations over the extracted
stanza table and exception lists; extraction is script-computed from
the frozen source.
