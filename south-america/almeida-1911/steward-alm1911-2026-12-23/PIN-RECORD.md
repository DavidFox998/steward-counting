# Pin record — A Biblia Sagrada (Almeida), Edição Revista e Corrigida, Lisboa 1911

Pinned 2026-12-23 by Claude (build seat), under `COMMAND-FOR-CLAUDE-AUTOPILOT-2026-12-23.md`, line 2,
`ORDER-CLAUDE-ALMEIDA-1911-DRAFT-2026-12-23.md` (copy in `census/`). Handling: `CHARTER.md` (David's word,
2026-12-23), in full.

## Edition — one printing only

*A Biblia Sagrada, contendo o Velho e o Novo Testamento, traduzida em portuguez por João Ferreira d'Almeida, com
referencias e algumas alternativas. Edição revista e corrigida.* Deposito das Escripturas Sagradas, 32 Janellas
Verdes, Lisboa, 1911. "First Edition, 1900. 6,000 reprinted 1911." (title page as transcribed). It holds 66 books in the
printing's own order (its two indices are counted as front matter).

**The fence, checked.** The text in hand is the Lisbon 1911 reprint: the title page, the imprint and the pre-reform
orthography (`Escripturas`, `Moysés`, `creou`) say so. It is not a Sociedade Bíblica do Brasil text (1949, 1969, 1995 or
2009). The line does not stop on this ground.

## License state, as stated

- The order: Project Gutenberg catalogues its transcription of the 1911 reprint as "Public domain in the USA".
  The file Talitha placed in Drive begins at the `*** START OF THE PROJECT GUTENBERG EBOOK 62383 ***` line, so the
  catalogue wording is not inside the file. It is recorded here as the order states it.
- The second witness: the `seven1m/open-bibles` README lists `por-arc1911.usfx.xml` as "Public Domain", "Public domain
  for the 1911 text".
- By age: the printing is of 1911 (first edition 1900), and no rights holder asserts rights in the Lisbon 1900/1911
  text.

## Sources — two witnesses

| Witness | File | Bytes | SHA-256 | How obtained |
|---|---|---|---|---|
| Primary | `source/62383-0.txt` (Project Gutenberg ebook 62383, plain text, UTF-8, CRLF line ends) | 5,141,779 | `4aaf58bb786b86fcec02be20581175fd3d6fe1fe5bf490bb7d0e82127ce09c47` | Fetched from Project Gutenberg by Talitha and placed in the Drive folder on 2026-12-23. Claude's download from Drive hashes as above, matching the prefix she reported (`4aaf58bb…`). (The build workspace cannot reach gutenberg.org.) The HTML edition, asked for if possible, could not be saved; the plain text is the primary the order names. |
| Second | `source/por-arc1911.usfx.xml` (`seven1m/open-bibles`, commit `3c3298f0e12b14f279c3080851e07745d8403d0a`, 2026-11-27) | 7,120,909 | `5b0aa2ed605a467e24c09855d46652478f537d31cbcf3fbae0db29c7f91af02e` | Cloned from GitHub by Claude. |

## Independence of the witnesses — a correction to the order

The order describes the second witness as "the same 1911 text by an independent digital line". It is not
independent. The open-bibles README names its source as "Structured transcription (github.com/mazza/biblia-arc1911 @
eda2823f…), based on ebook 62383 and the Faithofgod.net scans", so the second witness is built from this pin's
primary, checked against page scans. The reconciliation therefore shows the two digital texts agree: in the words of
the verses they differ at 24 places, all explained (CENSUS.md §2). It cannot catch a transcription error the two share.
The CrossWire module `PorAlmeida1911`, which the order names as a further carrier, could not be reached from this
workspace, so whether it is independent was not checked.

## Which witness the counting follows

At every disagreement, **the primary** (rule R6), as listed in CENSUS.md §2:

- the 22 acrostic letters of Proverbios 31:10–31, which the second witness keeps inside the verses;
- the verse boundaries at Juízes 5:31–32, 1 Samuel 20:42–43, 1 Reis 22:53–54, 2 Coríntios 13:12–14 and
  Apocalypse 12:18 / 13:1, where the second witness renumbers;
- the comma after `mar` (Apocalypse 13:1), which the second witness drops at its cut;
- the transcriber's query at Números 5:3;
- the parentheses the second witness adds round 380 parallel-passage lines.

The Lean gate (`ALM1911/Witnesses.lean`) proves each verse-level place word for word.

## Figures (proved in the Lean gate)

66 books · 1,189 chapters · 31,105 verses · 705,261 body words. Across all ten kinds (verses, titles, headings,
chronology, superscriptions, parallels, acrostic letters, cross-references, alternatives, front matter): 829,882 words.
