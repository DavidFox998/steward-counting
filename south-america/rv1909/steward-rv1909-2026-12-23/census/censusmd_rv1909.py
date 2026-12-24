"""Writes census/CENSUS.md from census/census.json: python3 -I census/censusmd_rv1909.py <package-root>."""
import json,sys,os,hashlib
ROOT=os.path.abspath(sys.argv[1]); C=json.load(open(os.path.join(ROOT,'census/census.json'),encoding='utf-8'))
H=hashlib.sha256(open(os.path.join(ROOT,'census/census.json'),'rb').read()).hexdigest()
T=C['totals']; o=[]
o.append(f"""# Census — Santa Biblia, Reina Valera 1909

Census of record: `census/census.json`, SHA-256 `{H}`. Counting rules: `census/RULES.md`, declared before the count.
Every figure below is proved in the Lean gate (`RV1909/Census.lean`, `RV1909/Census/*.lean`).

## 1. Totals

| Figure | Count |
|---|---|
| Books | {T['books']} |
| Chapters | {T['chapters']:,} |
| Printed verses (rule R5) | {T['verses']:,} |
| Words, body (rule R4) | {T['body']:,} |
| Words, book titles (rule R4) | {T['title']} |
| Supplied spans (`\\add`), primary / second witness | {T['supplied_spans_primary']:,} / {T['supplied_spans_second']:,} |
| Body words touching a supplied span (a sub-figure, inside the body count) | {T['tokens_touching_supplied_primary']:,} |
| Verse markers in the primary, including empty ones | {T['primary_markers']:,} |
| Verses in the second witness | {T['second_witness_verses']:,} (all carry text) |
| Words in the second witness | {T['second_witness_tokens']:,} |

## 2. The two witnesses, reconciled

- **Primary:** eBible.org `spaRV1909`, USFM zip (66 book files). Its copyright page reads "Public Domain" / "Dominio
  Público", 2013-12-13, built "from source files dated 10 Aug 2015".
- **Second:** `seven1m/open-bibles` `spa-rv1909.usfx.xml` (commit `3c3298f0`). The repository lists it as "Reina Valera
  1909", Public Domain, and names no source.

**Independence, stated plainly.** The second witness is in USFX, the format eBible's own tool chain emits. It carries
the same Strong's tagging word for word (390,758 tags against the primary's 390,755 plus 3 nested). It is almost
certainly a conversion of the same eBible source, not an independent transcription of a 1909 printing. The
reconciliation below therefore checks the two conversions against each other; it cannot catch an error in the shared
transcription. No independent second transcription of the 1909 text was reachable for this pin.

**Token streams.** Compared book by book over the whole text: **0 differences in all 66 books.** The same
{T['body']:,} words, in the same order. The book titles agree in all 66 books.

**Verse boundaries.** The witnesses disagree at 18 places. None of these changes a word; each changes only where a
verse number falls.
""")
o.append("### 2a. Empty verse markers in the primary (15)\n\nThe primary has a verse marker here with no text after it. "
         "It is not a printed verse (rule R5): it is not counted, and the Lean gate proves its chapter holds no verse of "
         "that number.\n\n| Book | Ref | Second witness |\n|---|---|---|")
for d in C['empty_markers']: o.append(f"| {d['book']} | {d['ref']} | {d['second_witness']} |")
o.append("\n### 2b. Verse-boundary disagreements (3)\n\nThe primary prints all the words under the first number and leaves "
         "the next marker empty. The second witness splits the same words across both numbers. **The counting follows the "
         "primary** (rule R6). The Lean gate (`RV1909/Witnesses.lean`) proves the two readings are the same words, in the same "
         "order. Which numbering the 1909 printing carries at these three places can be settled only from the printing "
         "itself, which is not to hand. This is flagged for the gate.\n")
for d in C['boundary_disagreements']:
    (r1,t1),(r2,_)=list(d['primary'].items()); s=d['second']
    o.append(f"- **{d['book']} {r1} / {r2}.** Primary: {r1} = {len(t1)} words, {r2} empty. Second: {r1} = {len(s[r1])}, "
             f"{r2} = {len(s[r2])}. Second witness's {r2} reads: “{' '.join(s[r2])}” Same words: {d['same_tokens']}.")
o.append(f"""
### 2c. Where the empty markers sit

All 18 places in 2a and 2b fall at a chapter's end: each empty marker comes after the chapter's last printed verse (in
Job as runs: 38:39–41 and 40:20–24). The 15 empty markers stand where an English-numbered Bible has more verses at that
chapter's end than the 1909 numbering gives. Jonás is an example: the primary's 1:17 is empty, and its 2:1 reads
“MAS Jehová había prevenido un gran pez …”, the verse English Bibles number 1:17. The text runs on without a gap. The
1909 numbering is counted as given (R1, R5), and no verse is moved.

## 3. Per book

| # | Key | Title (as printed) | Chapters | Verses | Words |
|---|---|---|---|---|---|""")
for i,b in enumerate(C['books'],1):
    o.append(f"| {i} | {b['id']} | {' '.join(b['title_tokens'])} | {b['nchapters']} | {b['nverses']:,} | {b['body']:,} |")
o.append(f"| | | **Total** | **{T['chapters']:,}** | **{T['verses']:,}** | **{T['body']:,}** |")
o.append("""
## 4. Notes on the book as given

- **Psalm superscriptions** (`Salmo de David, …`) stand inside verse 1 in both witnesses and are counted there (R4).
  Neither witness separates them, so they are not cut out.
- **1 Crónicas** carries the printed title `Crónicas` (no numeral) in both witnesses; it is counted as given.
- **Orthography** is kept as given: `fué`, `vió`, the preposition `á` (19,307 times), and the circumflex forms
  (`â ê î ô û`, 1,237 characters). Nothing is respelled.
- **Running heads and table-of-contents fields** (`\\h`, `\\toc1`, `\\toc2`, `\\id`) are recorded in census.json and
  not counted. Josué carries `\\toc1` twice in the primary.
- Per-chapter and per-verse figures are in census.json and in the Lean census modules, one theorem per verse.
""")
open(os.path.join(ROOT,'census/CENSUS.md'),'w',encoding='utf-8').write('\n'.join(o)+'\n')
print('written')
