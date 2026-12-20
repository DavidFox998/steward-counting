# Steward Counting - The Solomonic Kernel: Declared Lexica over 1,688 Verses, Protocol Sockets, and Gate Verdicts Printed as They Fell

## Proverbs, Ecclesiastes, Song, and 1 Kings 1-11 (2 Chronicles 1-9 beside, never merged); Gate 001/002 FAIL, 003-A protocol-only

**David Fox (Opera Numerorum / Entangled Technologies LLC), with Beacon (AI agent, disclosed)**
20 December 2026 - Prepared for a Zenodo deposit; David approved minting 20 December 2026; **not yet minted at package freeze**
Source repository: `github.com/DavidFox998/steward-counting`, `SolomonicKernel/` (5 files).
main head verified live 20 December 2026: `c970a781e5fcde0a958a2f913cee9100dbddf39f`.
Related minted work: Psalter flagship, DOI 10.5281/zenodo.25201011;
Saints series, DOI 10.5281/zenodo.25458984; Lord's Prayer,
DOI 10.5281/zenodo.25459162.

---

## Abstract

We count a declared Solomonic corpus -- Proverbs, Ecclesiastes, Song of
Songs, and 1 Kings 1-11, primary panel 1,688 verses, 18,018 tokens,
17,725 lemma segments, with 2 Chronicles 1-9 (201 verses) printed beside
and never merged -- from the Westminster Leningrad Codex (public domain)
via OSHB morphology (CC BY 4.0, credited), under lexica, units, and panels
frozen in a declaration written before counting. Attribution to Solomon
is tradition, labelled; counts over declared data are proved, authorship
is not. Headline counts, extracted by script, reproduced exactly by a
second route, and decided as table relations in Lean 4 with no axiom and
no `sorry`: wisdom field 340 against folly 127, heart 168 in its own
panel, righteousness 179, wealth/glory 145, king 257; the Song carries
no declared wisdom or folly lexeme (0/0); Ecclesiastes has YHWH 0 and
Elohim 40 whole-book; Solomon is named 162 times in the primary panel
(Proverbs 3, all superscriptions; Ecclesiastes 0; Song 7; 1 Kings 152).
The same kernel encodes Solomon Protocol v0.1 as nine named Prop sockets
with decidable falsifiers and decides the locked Steward Gate verdicts:
Entry 001 FAIL, Entry 002 FAIL clean pass, Entry 003-A PROTOCOL-ONLY with
no device, efficacy, or safety claim, the Solomon table beside it and
never inside it. Panel 2's earlier failures are printed unreworded
([PASS, PASS, FAIL, PASS, FAIL, FAIL]). Measured is never printed as
Proved, and no theological claim is made.

## 1. What Steward counting is

Steward counting came out of a P vs NP problem. It is an exhibition of
machinery working toward a valid solution, not a solution claimed in hand.
David Fox's framing, applied identically here and across the minted
K-series, the Psalter flagship (DOI 10.5281/zenodo.25201011), the Saints
series (DOI 10.5281/zenodo.25458984), and the Lord's Prayer deposit
(DOI 10.5281/zenodo.25459162), both minted 20 December 2026:

1. **Declaration before counting.** Corpus, edition, licence, grain,
   inclusion rules, tables, and pass/fail bands are frozen before numbers
   are taken, so a verdict measures the material, not a unit chosen
   afterward to flatter it.
2. **Freeze by hash; strata never merge.** Each witness, language, book,
   panel, and grain is a separate stratum, counted beside the others,
   never inside them. A secondary panel is printed beside the primary,
   never merged into it.
3. **Pins.** A statement carries the pair pin *(L, T)* -- unit count *L*
   and value total *T* under a declared table -- and the Lite pin
   *(L, S mod 1,000,003)*, where *S* is the position-weighted sum
   (positions 1-indexed). Where a table is invented rather than
   traditional, the declaration says so in plain words, and the result
   is read as measuring separation under that declared table.
4. **Count two ways; the kernel decides.** Every headline number is
   produced by two independent routes required to agree exactly; finite
   decidable claims are proved in Lean 4 (4.12.0) by computation, with
   no `axiom`, no `:= True`, no `trivial`, and no `sorry`. Unformalized
   steps become named hypothesis sockets -- visible definitions with
   decidable falsifiers -- never axioms. The labels **Proved**,
   **Measured**, and **Cited** never merge, and Measured is never
   printed as Proved.
5. **Fails beside passes.** Bands and hypotheses are declared in advance
   so misses are results. Collisions are named; a collision that is
   identity (the same repeated words carrying one pin) is the pin
   working, and is distinguished from a genuine separation failure.
   Nothing is repaired to reach a band: no text is emended, no grain is
   moved after the fact, and a map that is wrong is amended as a map,
   not by recounting.
6. **Licence and permission first.** Public-domain and licensed sources
   only. Transcription licences (for example Wikisource CC BY-SA) are
   credited and carved out, not absorbed into the deposit licence.
   Scripture and the classics belong to everyone; this counting is not
   sealed-core material and makes no theological claim.
7. **The ledger is exact.** Each paper closes with what was made, what
   sits at a gate, and what was not made. A paper goes with every mint,
   so a DOI never lands without its declaration, its failures, and its
   fences attached.

Steward witnesses and measures. It does not judge.

## 2. Declaration: corpus, edition, licence, grain

Declared before counting (`SolomonicKernel/DECLARATION.md`, frozen in
this package), on David's order of 14 December 2026. Corpus: the
Westminster Leningrad Codex (WLC 4.20) via the Open Scriptures Hebrew
Bible (OSHB) morphhb master tarball fetched 2026-12-13 (SHA-256 prefix
`b60320c7`, suffix `dbc79` as declared; its Psalms file byte-identical to
the Psalter freeze). **Licence, as declared in the repository: the WLC
text is public domain; the OSHB morphology is CC BY 4.0, credited and
carved out in LICENSE-CARVEOUTS.md.** This deposit redistributes counts,
tables, and code, not the biblical text.

Primary panel, declared: Proverbs (whole book), Ecclesiastes (whole
book), Song of Songs (whole book), and 1 Kings chapters 1-11.
Secondary panel, separate and never merged: 2 Chronicles chapters 1-9.
Per-file SHA-256 prefixes are frozen in the declaration (Proverbs
`964f99c0`, Ecclesiastes `2dfc858d`, Song `5cd6ae36`, 1 Kings `832ba10f`,
2 Chronicles `507294e8`; full hashes for the book files are in the
packaged `solomonic.json`). Attribution of Proverbs, Ecclesiastes, and
Song to Solomon is tradition, labelled as such throughout: the kernel
proves counts over declared data, not authorship.

Units, frozen: verse = verse element in the declared chapters; token and
lemma segment at the OSHB grain declared in the declaration (maqqef-split
grain, declared; qere variants excluded by the same rule as the house
DivineNames/Extremes/Vocabulary builds). Lemma identity = the content
segment of the OSHB lemma attribute, full segment string including any
homograph subletter; prefixed forms count. Declared lexica by Strong
number, frozen before counting: a wisdom field (12 lemmas, including
hokmah 2451 and yir'ah 3374, fear including fear of YHWH), a folly
counter-panel printed beside it (6 lemmas), heart as its own panel never
merged (lev 3820 a -- full segment identity; the correction that bare
3820 does not occur was printed in the declaration before results
shipped -- and levav 3824), righteousness/justice, mercy/truth (rahamim
7356 b, subletter kept; 7356 a, womb, excluded), wealth/glory as the
Panel 2 counterweight, life/death (including hevel 1892, vanity, the
Ecclesiastes marker), king, and a name census (Shelomoh/Solomon 8010,
David 1732, YHWH 3068, Yah 3050, Elohim 430, Adonai 136, El 410,
Qohelet 6953). Sense and referent are not adjudicated -- Elohim may
denote other gods, kesef is silver/money -- and that is printed as a
limit, not resolved by hand.

This kernel is also where the Solomon Protocol and the Steward Gate
records are encoded, and their fences are part of the declaration.
Solomon Protocol v0.1 (locked 2026-12-13, nine points) is encoded as
named Prop sockets (Socket1Purpose through Socket9Stasis) over declared
entry data, each with its falsifier as a decidable predicate. No `axiom`,
no `:= True`, no `trivial`: a socket is a visible hypothesis/definition,
not a claimed theorem about the world. Gate verdicts are computed by
`decide` from encoded checks plus the locked ruling, not asserted.

## 3. Results: counts, and the FAILs printed beside them

Lean 4.12.0 builds clean, no axiom, no sorry (`#print axioms` on the
headline theorems: none). A second extraction route (regular expressions
over note-stripped XML) reproduces every headline total exactly.
Extraction is script-computed (`extract.py`, packaged); Lean proves the
arithmetic relations over the extracted tables and decides the encoded
verdicts. Measured is never printed as Proved.

Primary panel: **1,688 verses, 18,018 tokens, 17,725 lemma segments.**
Secondary panel, beside and never merged: 2 Chronicles 1-9, 201 verses,
3,319 tokens.

| Book | Chapters | Verses | Tokens | Distinct lemmas |
|---|---:|---:|---:|---:|
| Proverbs | 31 | 915 | 6,915 | 1,359 |
| Ecclesiastes | 12 | 222 | 2,987 | 574 |
| Song of Songs | 8 | 117 | 1,251 | 502 |
| 1 Kings 1-11 | 11 | 434 | 6,865 | 969 |
| 2 Chronicles 1-9 (secondary) | 9 | 201 | 3,319 | 633 |

Word fields, primary totals: wisdom **340**, folly 127, heart 168,
righteousness 179, mercy/truth 19, wealth/glory 145, life/death 69,
king 257. Per book, wisdom/folly: Proverbs 256/109, Ecclesiastes 57/18,
**Song 0/0** -- the Song carries no declared wisdom or folly lexeme at
all -- 1 Kings 27/0. Heart, its own panel: Proverbs 95 (lev 93),
Ecclesiastes 42, Song 3, 1 Kings 28 (levav 19). Hevel (vanity) 38, all
in Ecclesiastes. Hokmah: Proverbs 39, Ecclesiastes 28, 1 Kings 17,
Song 0; secondary 2 Chronicles 9.

Name census, primary: Solomon **162** (Proverbs 3, the superscriptions
at 1:1, 10:1, 25:1; Ecclesiastes 0; Song 7; 1 Kings 152), David 65,
YHWH 193, Yah 1 (Song), Elohim 91, Adonai 4, El 1, Qohelet 7
(Ecclesiastes only). **Ecclesiastes: YHWH 0, Elohim 40** -- the Elohistic
signature, whole-book, kernel-decided. Proverbs YHWH 87 / Elohim 5;
1 Kings YHWH 106 / Elohim 46. Secondary 2 Chronicles 1-9, beside and
never merged: Solomon 73, YHWH 63, Elohim 39.

**Gate verdicts, encoded and decided -- FAILs at full size.** Entry 001
(AI diagnostic): **FAIL** clean pass -- the mediation check fails (a
human-read rank was skipped), authority and burden are partial, failure
print untested; Socket3Mediation is proved false for the encoded entry
data (3 of 4 ranks present). David's ruling stands; the v1.1 pattern is
held, not in force. Entry 002 (AI-guided adaptive radiotherapy): **FAIL**
clean pass -- burden, provenance, and failure-print partial; mediation
passes and no check fails outright, and it still does not pass clean;
the v1.1 pattern is NOT MET. Entry 003-A (neural interface):
**PROTOCOL-ONLY** -- no device, efficacy, or safety claim of any kind;
the Solomon table lives beside 003-A, never inside it, and the strata
never merge. This deposit mints those verdicts as they stand. Nothing in
this paper softens, rewords, or upgrades them, and no efficacy claim for
any device or intervention is made or implied anywhere in the package.

**Panel 2 fails, printed unreworded.** The earlier Panel 2 Proverbs
v0.1 verdicts are encoded as data and decided in the kernel:
[PASS, PASS, FAIL, PASS, FAIL, FAIL] -- 2a Hebrew 188 PASS, 2b 158 PASS,
2c Bio 218 **FAIL** (declared band 75-110; the heart stratum swamped
the panel, and 218 is decided as the largest stratum), 2d 94 PASS,
2b-and-2d intersection 8 **FAIL**, 2a-and-2c intersection 47 **FAIL**;
the wealth ratio also failed as declared. The map was wrong as drawn;
the house rule is to amend the map, not the count, and no recount was
done in this kernel to make Panel 2 pass.

## 4. Limits

Lemma identity is OSHB analysis; sense and referent are not adjudicated
(Elohim, kesef silver/money, yir'ah fear including fear of YHWH), so
field totals are counts of declared lemma sets, not semantic verdicts.
Extraction is script-computed with an exact second route; Lean proves
table relations and encoded verdicts, not the extraction itself, and
that prover limit is printed in the declaration and here. Tradition is
labelled: Solomonic attribution is not proved and not claimed. The Gate
entries encode locked records; deciding them in Lean proves the verdict
follows from the encoded checks and ruling, not that the underlying
systems are safe or effective -- Entry 001 and Entry 002 fail clean pass,
and Entry 003-A is protocol and methodology only. No theological claim
is made. Measured never Proved; failures beside passes.

## 5. Ledger and reproduction

**Made:** `SolomonicKernel/` -- 5 files live on main at the head above
(DECLARATION.md, RESULTS.md, SolomonicKernel.lean, extract.py,
solomonic.json; kernel commit `de32400c` in the house record), plus this
paper and its mint package. **At gate:** tag, release, and Zenodo mint of this
deposit (David approved minting 20 December 2026) as-is, FAILs and protocol-only fence included (proposed tag
`solomonic-kernel-v1.0.0`); paper and mint manifest are pushed with the series; tag, release, and mint follow from this frozen package. **Not made:** any device, efficacy, or
safety claim; any recount of Panel 2; any authorship claim; any claim
beyond the fences above.

Reproduce: clone `github.com/DavidFox998/steward-counting`, read
`SolomonicKernel/DECLARATION.md` then `RESULTS.md`, inspect
`solomonic.json` and `extract.py` (extraction runs against a local OSHB
morphhb WLC tree, whose path is declared in the script), and compile
`SolomonicKernel.lean` with Lean 4.12.0, confirming `#print axioms` none
on the headline theorems. Where this paper and the declaration, results,
or kernel disagree, they govern and the paper is wrong -- that ordering
is deliberate.

*Steward witnesses and measures. It does not judge.*

