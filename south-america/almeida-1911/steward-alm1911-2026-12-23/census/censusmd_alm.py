"""Writes census/CENSUS.md from census/census.json: python3 -I census/censusmd_alm.py <package-root>."""
import json,sys,os,hashlib,collections
ROOT=os.path.abspath(sys.argv[1]); C=json.load(open(os.path.join(ROOT,'census/census.json'),encoding='utf-8'))
H=hashlib.sha256(open(os.path.join(ROOT,'census/census.json'),'rb').read()).hexdigest()
T=C['totals']; R=C['reconciliation']; K=R['classes']; o=[]
allw=sum(T[x] for x in ['body','title','heading','chronology','superscription','parallels','acrostic','xref','alt','front'])
o.append(f"""# Census — A Biblia Sagrada (Almeida), Edição Revista e Corrigida, Lisboa 1911

Census of record: `census/census.json`, SHA-256 `{H}`. Counting rules: `census/RULES.md`, declared before the count.
Every figure in §1 is proved in the Lean gate (`ALM1911/Census.lean`, `ALM1911/Census/*.lean`, `ALM1911/Front.lean`).

## 1. Totals

| Figure | Count |
|---|---|
| Books | {T['books']} |
| Chapters | {T['chapters']:,} |
| Verses | {T['verses']:,} |
| **Words, by kind (rule R5)** | |
| body (the verses) | {T['body']:,} |
| title (66 printed book titles) | {T['title']} |
| heading ({K['n_heading']:,} section headings) | {T['heading']:,} |
| chronology ({K['n_chronology']} lines) | {T['chronology']:,} |
| superscription ({K['n_superscription']} psalm titles) | {T['superscription']:,} |
| parallels ({K['n_parallels']} lines, Gospels and Acts) | {T['parallels']:,} |
| acrostic ({K['n_acrostic']} letters) | {T['acrostic']} |
| xref ({K['n_xref']:,} cross-reference notes) | {T['xref']:,} |
| alt ({K['n_alt']:,} alternatives) | {T['alt']:,} |
| front (title page, indices, New Testament title) | {T['front']} |
| **All ten kinds** | **{allw:,}** |
| Callers removed: cross-reference / alternative | {K['xref_callers']:,} / {K['alt_callers']:,} |
| Italic spans in the verses (supplied words, a sub-figure inside body) | {K['italic_spans_body']:,} |

Every caller is tied to its note: the {K['xref_callers']:,} cross-reference callers to the {K['n_xref']:,} notes of their
chapters (none dangling, none unused), and the {K['alt_callers']:,} alternative callers to the {K['n_alt']:,}
alternatives: 1,068 stand in verses, 4 on headings or superscriptions, and 1 on a book title (Job, `[MT]`).

## 2. The two witnesses, reconciled

- **Primary:** Project Gutenberg ebook 62383, `62383-0.txt`. Its title page reads: Lisboa 1911, "Edição Revista e
  Corrigida", Deposito das Escripturas Sagradas, "First Edition, 1900. 6,000 reprinted 1911." This is the Lisbon
  printing the order names, not a later SBB text.
- **Second:** `seven1m/open-bibles` `por-arc1911.usfx.xml` (commit `3c3298f0`). Its README describes it as a
  structured transcription "based on ebook 62383 and the Faithofgod.net scans", following that transcription's
  "documented verse numbering".

**Independence, stated plainly.** The second witness is built from the primary, checked against scans. It is not an
independent transcription. Agreement below proves that the two digital texts agree. It does not prove that the
transcription is right where both share it.

**Body (the words of the verses), compared over the whole stream, book by book:** {len(R['body_stream'])}
differences. The primary has {T['body']:,} words; the second has {K['second_body']:,}. All are listed:
""")
b=collections.Counter(d['book'] for d in R['body_stream'])
o.append(f"- **Proverbios 31:10–31 (22):** the second witness keeps each acrostic letter (`Aleph.` … `Thau.`) inside its "
         "verse; the primary counts them as acrostic (R4, R5). The words of the verses are otherwise the same. The Lean "
         "gate proves each verse equal to the letter followed by the primary's words.")
for d in R['body_stream']:
    if d['book']!='PRO': o.append(f"- **{d['book']}** ({d['op']}): primary `{' '.join(d['primary'])}`, second `{' '.join(d['second'])}`.")
o.append("""  The NUM entry is Números 5:3, where the primary drops the transcriber's query (R3) and the second witness keeps
  `o[o?]`. The REV entry is the comma after `mar` that the second witness drops at its 12:18/13:1 cut (below).

**Verses.** Chapters agree in every book (1,189 = 1,189). Verse boundaries disagree at these places; the counting
follows the primary at each (R6):
""")
seen=set()
for d in R['verse_boundaries']:
    if d['book']=='PRO' or d['book']=='NUM': continue
    o.append(f"- {d['book']} {d['ch']}:{d['v']}: primary {len(d['primary']) if d['primary'] is not None else '—'} words, second {len(d['second']) if d['second'] is not None else '—'}.")
o.append(f"""
In Juízes 5:32, 1 Samuel 20:43 and 1 Reis 22:54 the primary prints a verse number that the second witness runs into
the verse before. 2 Coríntios 13 has two verses in the primary from 12 on, and the second witness cuts them into three.
At Apocalypse 12:18 the second witness makes a verse of the opening of the primary's 13:1. The primary has
{T['verses']:,} verses and the second {K['second_verses']:,}. The Lean gate (`ALM1911/Witnesses.lean`) proves each place
word for word.

**Notes.** Each verse's notes, in caller order, against the second witness's footnotes on the same verse:
{len(R['notes'])} disagreements, both at 1 Reis 22:53/54 and both from the boundary above (the note moves with its
words). The second witness has {K['second_notes']:,} footnotes: the {K['n_xref']+K['alt_callers']-1:,} notes of verses
and units, word for word. It lacks only Job's title alternative (`[MT] … ou, ...`), because it carries no printed
titles.

**Headings, chronology, superscriptions, parallels, acrostic letters** (one stream per book): {len(R['units'])}
differences, every one a pair of parentheses the second witness puts round a parallel-passage line in the Gospels and
Acts (`(Mar. 1.1-8. …)`). The primary prints the line without them. The second witness classes the units differently
({K['second_s1']:,} `s1` and {K['second_s2']} `s2`, with Lamentações' letters as headings); the words are the same.

**Titles.** The second witness has no printed book titles; its `<h>` is a short name. The 66 titles are counted from
the primary alone.

**Italics.** The primary has {K['italic_spans_body']:,} italic spans in the verses and the second {K['second_italic']:,}.
Italics are markup (R3), and no word count depends on them.

## 3. What is not counted (R3, R5)
""")
for x in C['not_counted']['transcriber']: o.append(f"- line {x['line']} ({x['kind']}): “{x['text']}”")
o.append(f"- Números 5:3, the transcriber's query `[_o_?]` after the printed `o`.\n- The heading `NOTAS` over the gathered alternatives.")
o.append("\n## 4. Numbering as printed\n")
for x in C['seq_keyed']: o.append(f"- {x['book']} {x['ch']}: the verse between 33 and 35 is printed `{x['printed']}`; keyed {x['key']} by place (R4).")
for x in C['mid_paragraph']: o.append(f"- {x['book']} {x['ch']}:{x['v']}: printed inside the paragraph of verse {x['v']-1}, honoured where it stands (R4).")
o.append("- The first verse of every chapter is printed with the chapter number (R4); census.json keeps each printed number.")
o.append("\n## 5. Per book\n\n| # | Key | Title (as printed) | Ch. | Verses | Body | Headings | xref notes |\n|---|---|---|---|---|---|---|---|")
for i,b in enumerate(C['books'],1):
    ch=b['chapters']
    o.append(f"| {i} | {b['key']} | {' '.join(b['title'])} | {len(ch)} | {sum(len(c['verses']) for c in ch):,} | {sum(len(v['tokens']) for c in ch for v in c['verses']):,} | "
             f"{sum(1 for c in ch for u in c['units'] if u['kind']=='heading')} | {sum(len(c['xrefs']) for c in ch):,} |")
o.append(f"| | | **Total** | **{T['chapters']:,}** | **{T['verses']:,}** | **{T['body']:,}** | **{K['n_heading']:,}** | **{K['n_xref']:,}** |")
open(os.path.join(ROOT,'census/CENSUS.md'),'w',encoding='utf-8').write('\n'.join(o)+'\n')
print('written')
