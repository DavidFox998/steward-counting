# Thérèse of Lisieux — Steward Kernel (Saints #1)

*The Story of a Soul*, ed./trans. Rev. T. N. Taylor (1912; 8th ed.
1922), with selected letters, prayers, poems (trans. Susan L. Emery),
and counsels/reminiscences. Public domain. Declaration before
counting: `DECLARATION.md`, 2026-12-12 23:55 PST. Saints series
ordered by David 2026-12-12; queue approved same night.

Steward counting is an exhibition of machinery from a P vs NP
problem, not a solution claimed in hand. The saints belong to
everyone.

## Freeze

- Source: Project Gutenberg #16772,
  https://www.gutenberg.org/files/16772/16772.txt
- Downloaded 2026-12-12; 606,452 bytes;
  SHA-256 `41918d65ddbc5d0e903a478735df86c732359b3407002836f4ee9968c767e773`
- Electronic edition by David McClamrock from the 1922 8th edition
  (its own Note to This Electronic Edition); Gutenberg release
  2005-09-28, updated 2009-01-03. Printed 1912/1922: US public
  domain under the pre-1931 line.
- Traps, declared in full in `DECLARATION.md`: Taylor translates
  Pauline's 1898 edited *Histoire d'une âme*, not the autographs;
  chapters/paragraphs editorial; Ms B placed last (ch. XI) in
  Taylor's printed order, pinned as printed; selection, not the
  complete corpus (English complete = copyrighted ICS, excluded);
  counsels are a witness stratum recorded by her novices.

## Results

Table a1z26 declared. Pair (L, T); Lite (L, S mod 1,000,003).
Counted two ways by independent implementations: exact agreement,
zero pin mismatches. No collisions in any stratum.

| Stratum | n | Pair uniq | Lite uniq | Max class | L min/med/max | Band |
|---|---|---|---|---|---|---|
| story-paragraphs (primary) | 528 | 100.00% | 100.00% | 1 | 8 / 401 / 1,568 | pair 85–100 **PASS**, Lite 95–100 **PASS** |
| story-chapters | 11 | 100.00% | 100.00% | 1 | 15,731 / 22,719 / 28,531 | unbanded, record |
| letters | 51 | 100.00% | 100.00% | 1 | 90 / 1,074 / 2,902 | unbanded |
| prayers | 8 | 100.00% | 100.00% | 1 | 259 / 1,146 / 3,193 | unbanded |
| poems | 5 | 100.00% | 100.00% | 1 | 545 / 875 / 1,419 | unbanded |
| counsels (witness) | 82 | 100.00% | 100.00% | 1 | 56 / 495 / 2,102 | unbanded |

Total letters counted: paragraphs/chapters 241,462; letters 62,325;
counsels 47,753; prayers 9,525; poems 4,897.

Letters by recipient as printed: Céline 20, Brother Missionaries 10,
Mother Agnès 8, Sister Mary of the Sacred Heart 6, Sister Frances
Teresa 4, Marie Guérin 2, Jeanne Guérin 1.

**Honest reading.** Both bands PASS, and the pass is weak evidence:
median paragraph dose is 401 letters, far above verse-kernel dose,
so ceiling uniqueness is what occupancy predicts. This kernel's
value is witness and record — every printed paragraph, letter,
prayer, poem, and counsel carries a unique pin under both counts,
strata separated, editorial structure declared — not discrimination
between tables or rules. The small strata (n=5–11) prove almost
nothing and are reported as record, per declaration.

Printed fragments counted as printed, declared: ch. VIII ¶44 is the
two words "or rather" (L=8, verse interruption); ch. XI ends with
the editorial line "End of the Autobiography" (L=21); Missionaries
letter IV is an ellipsis and one sentence (L=90).

## Cleaning log (stripped and counted)

- Footnote lines stripped: 376; rule lines: 41
- Chapter title lines stripped: 8 (ch. V, VIII, XI titles are on the
  chapter heading line itself)
- Separator (`* * *`) lines stripped: 84
- Letter heading paragraphs stripped (dates, J.M.J.T., datings): 40
- Counsels editorial introduction: 1 paragraph
- Poem apparatus paragraphs stripped (subtitles, epigraph, dates,
  closing editorial NOTE): 10
- Excluded whole, not her writing: Bourne Preface, Prologue,
  Epilogue, "Motto," "My Days of Grace," dedication, contents,
  Gutenberg header/footer/licence.

## Files

- `DECLARATION.md` — declaration before counting, traps, bands
- `therese-story-paragraphs.tsv`, `therese-story-chapters.tsv`,
  `therese-letters.tsv`, `therese-prayers.tsv`, `therese-poems.tsv`,
  `therese-counsels.tsv` — id, group, L, T, lite per statement
- `StewardTherese.lean` — 5 spot pins by `decide` (ch. I ¶1,
  Missionaries letter IV, Prayer to the Holy Child, "My Song of
  To-day," counsel 2), Lean 4.12.0, `#print axioms` none for all
  five, verified by running
- `lean-toolchain` — leanprover/lean4:v4.12.0

Mint waits on Talitha's gate and David's word.
