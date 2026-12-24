# Pin record — Santa Biblia, Reina Valera 1909

Pinned 2026-12-23 by Claude (build seat), under `COMMAND-FOR-CLAUDE-AUTOPILOT-2026-12-23.md`, line 1,
`ORDER-CLAUDE-REINA-VALERA-1909-DRAFT-2026-12-23.md` (copy in `census/`). Handling: `CHARTER.md` (David's word,
2026-12-23), in full.

## Edition

*Santa Biblia — Reina Valera 1909*, the 1909 revision of the Reina-Valera line. It is the Protestant canon of 66
books, as the edition publishes them; no deuterocanonical book is in the text, and none is added.

## License state, as stated on the sources

- Primary (`copr.htm` inside the zip, SHA-256 `42c8f30c…1721`) reads: "The Holy Bible in Spanish, Reina Valera
  translation of 1909 / Public Domain … Dominio Público / 2013-12-13 … HTML generated with Haiola by eBible.org 8 Dec
  2026 from source files dated 10 Aug 2015".
- Second witness: the `seven1m/open-bibles` README lists `spa-rv1909.usfx.xml` as "Reina Valera 1909", "Public
  Domain".
- By age: published 1909, before 1931. No permission is needed and none was sought (as the order states).

## Sources — two witnesses

| Witness | File | Bytes | SHA-256 | How obtained |
|---|---|---|---|---|
| Primary | `source/spaRV1909_usfm.zip` (eBible.org `spaRV1909`, 66 USFM books + `copr.htm`, `keys.asc`, `signature.txt.asc`, `latin.css`; 70 entries) | 2,384,894 | `25da82e20aafba5a1c4e7bc3ab4805e098a72fcbe2ded4c05dc17539c9e7dfc1` | Fetched from https://ebible.org/Scriptures/spaRV1909_usfm.zip by Talitha and placed in the Drive folder on 2026-12-23. Claude's download from Drive hashes as above, matching the prefix she reported (`25da82e2…`). (The build workspace cannot reach ebible.org.) |
| Second | `source/spa-rv1909.usfx.xml` (`seven1m/open-bibles`, commit `3c3298f0e12b14f279c3080851e07745d8403d0a`, 2026-11-27) | 11,293,720 | `b59592def67de45f223da447ea376627e586c6568531171019084117df503151` | Cloned from GitHub by Claude. |

**eBible's own signature, checked.** `signature.txt.asc` is a PGP-signed manifest of SHA-256 sums. Checked in the
workspace (`source/signature-check.txt`): "Good signature from "World English Bible editors <editors@eBible.org>"",
DSA key `54D7 14D7 6956 DA66 73DC 1EEA 5F62 009D 9350 5F26`, and all 68 listed files match their sums (the 66 books,
`copr.htm`, `latin.css`). The key ships inside the same zip, so this proves the files are as eBible signed them. It
does not prove, on its own, who holds the key.

## Which witness the counting follows

- **Words:** both witnesses give the same 703,631 words, in the same order, in all 66 books. There is no disagreement
  to resolve.
- **Verse boundaries:** at 3 places (2 Samuel 20:25/26, Job 35:15/16, Hechos 19:40/41) the counting follows the
  **primary**, as rule R6 declares. Both readings are printed in CENSUS.md §2b, and the Lean gate proves they hold the
  same words.
- **Empty markers:** at 15 places the primary has a verse marker with no text. These are not counted as verses (R5).
  The second witness has no marker there. Both are listed in CENSUS.md §2a.

## Independence of the witnesses — a finding

The second witness is almost certainly a conversion of the same eBible source: it uses the same USFX format and the
same Strong's tagging, word for word. It is not an independent transcription of a printed 1909 Bible. The
reconciliation therefore proves the two digital conversions agree. It cannot catch an error in the transcription
both share, nor settle the three boundary places against the printing. An independent check would need a scan of a
1909 printing, or a transcription made from one, from a different hand.

## Figures (proved in the Lean gate)

66 books · 1,189 chapters · 31,084 printed verses · 703,631 body words · 87 title words.
