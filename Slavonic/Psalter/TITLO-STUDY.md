# Titlo study — K7 Psalter
## 2026-12-10 — both ways counted, neither canonical

## 1. What a titlo is

A titlo is a scribal abbreviation mark of early Cyrillic (and Glagolitic)
manuscripts, still printed in Church Slavonic service books and on icons.
The word comes from Greek τίτλος, "title" — cognate with *tittle* and
*tilde*. It is drawn as a line, often zigzag, over an abbreviated word.

Two forms occur in the Elizabeth Bible Psalter as printed by Ponomar:

- **Simple titlo** — the combining mark U+0483 (҃) placed over an
  abbreviation, e.g. бг҃ъ for богъ, бл҃женъ for блаженъ.
  1,006 occurrences in the Psalter.
- **Letter-titlo** — a superscript letter (combining Cyrillic letters
  U+2DE0–U+2DFF) covered by the pokrytie mark U+0487 (҇), e.g. гдⷭ҇ь
  for господь, where ⷭ is the superscript с (U+2DED) and ҇ is the
  pokrytie over it. 1,232 occurrences: superscript с (U+2DED) ×1,131,
  superscript д (U+2DE3) ×98, superscript о (U+2DEA) ×3.

Together: 1,006 + 1,232 = **2,238 titlo occurrences**, matching the
count from the verse data exactly.

The titlo is the Slavonic form of the *nomina sacra* ("sacred names")
tradition: contractions of frequently occurring sacred words, keeping
the first letter(s) and the grammatical ending and omitting the middle.
In place of Богъ, Бг҃ъ is written under the titlo; Господь is reduced
to its first letter and stem ending. From about the 15th century the
titlo was restricted to sacred concepts: the same word spelled out
means something else — Богъ abbreviated is the one true God, while
"god" of false gods is spelled out; "angel" is abbreviated as агг҃лъ,
but "angels" is spelled out for evil angels (Psalm 77). The titlo is
therefore not mere shorthand: it carries a semantic distinction.

Not a titlo, and not counted as one here:

- **Pokrytie as a breathing mark is not involved** — the pokrytie
  U+0487 counted above is the cover over superscript titlo letters
  only. The smooth-breathing mark U+0486 (psili, as in и҆, ѡ҆) is a
  breathing mark on ordinary words, contributes 0, and is ignored in
  both counts.
- **Stress accents** (acute U+0301 ×15,041, grave U+0300 ×4,080,
  circumflex U+0311 ×974, vertical tilde U+033E ×169) contribute 0
  and are not counted in L in either count.
- **Numerals**: a titlo can also mark letters used as Cyrillic numerals.
  Checked: no single-letter titlo token occurs in the Psalter text, so
  no numeral use is present here; every U+0483 in the corpus marks an
  abbreviation.

Sources for the background: "Titlo", Wikipedia; "Early Cyrillic
alphabet", Wikipedia (titlo over numerals; abbreviations by first and
last letter plus endings; later superscript-letter style under
pokrytie).

## 2. Inventory from the Psalter data

Counting basis must be stated, because accents and case multiply the
raw forms:

- **314 distinct raw tokens** (accents and case kept), 2,238 occurrences.
- **278 distinct normalized tokens** (letters only, lowercased),
  2,238 occurrences. The 36 extra raw forms are accent/case variants
  of the same normalized token (e.g. блженъ, гдь, гдне each occur in
  two raw forms).

The expansion dictionary (93 entries, in `build_psalter.py`) covers the
common nomina sacra and their inflections. Lookup is on the normalized
token, so case and accents do not matter.

- Covered: **83 distinct normalized tokens, 1,916 occurrences (85.6%)**.
- Not covered: **195 distinct normalized tokens, 322 occurrences
  (14.4%)** — the unexpanded remainder, declared below.

### Top 20 titlo tokens

| token (normalized) | occurrences | expansion |
|---|---|---|
| гди | 274 | господи |
| гдь | 243 | господь |
| бже | 150 | боже |
| бгъ | 140 | богъ |
| гда | 113 | господа |
| млть | 87 | милость |
| двдꙋ | 74 | давиду |
| гдеви | 66 | господеви |
| бга | 65 | бога |
| бгꙋ | 36 | богу |
| гднѧ | 32 | господня |
| спнїе | 28 | спасенїе |
| млти | 28 | милости |
| гдне | 23 | господне |
| гдни | 21 | господни |
| блгъ | 19 | благъ |
| бжїѧ | 17 | божїѧ |
| блженъ | 16 | блаженъ |
| гдꙋ | 16 | господу |
| спси | 16 | спаси |

The top 20 alone are 1,464 occurrences — 65.4% of all titlo use.
Господь in its cases dominates: гди + гдь + гда + гдеви + гднѧ +
гдне + гдни + гдꙋ = 800 occurrences (35.8%) before counting the
rarer господ- forms in the tail.

### The unexpanded remainder — declared, not hidden

195 distinct normalized tokens, 322 occurrences, were NOT expanded.
They are not random: they fall into groups, and the grouping is the
reason they resist the dictionary.

- **Inflected forms of праведникъ** (righteous one): првникꙋ ×4,
  првнагѡ ×3, првницы ×3, првника (Ps 5:13) — the dictionary has
  првникъ but not its oblique cases.
- **Inflected forms of благослов-** (bless): блгви ×4, блгвилъ ×4,
  блгвиши ×3, блгвитъ ×3, блгвѝ ×3, блговоленїѧ ×3, блгостыню ×3,
  блгвиши — the dictionary has блгвенъ/блгвенїе (благословенъ) but
  not the благослови- / благоволенї- stems.
- **Іерусалимъ forms**: іерлимѣ ×4, іерлиме ×4, іерлимъ ×3 — the
  dictionary has іерлима (їерусалима, genitive) but not the other
  cases; the abbreviation drops different letters in each case.
- **Небо**: нбо ×4 — the dictionary has нбс-/небес- forms but not the
  contracted нбо.
- **Святы- forms**: стынѧ ×4, стыѧ ×3, стый ×3 — dictionary has
  стыхъ/стагѡ/стыни/стое/стому but not these cases.
- **Спас- forms**: спсъ ×3, спсенїѧ ×3, спсе ×3, сптѝ ×3 — dictionary
  has спнїе/спси/спсе but the spelling varies (спс- vs спн-).
- **Others**: премрости ×3 (премудрости), цртвїѧ ×3 (царствїѧ),
  дха ×3 (духа), црѧ ×3 (царя), бжїй ×3, іили ×3, блгихъ ×3,
  прпбнымъ ×3, блговолѝ ×3 — each a case form of a known word whose
  particular contraction is not in the dictionary.

The pattern: the dictionary covers the nominative and the most common
cases of each sacred word; the tail is the long list of rarer oblique
cases, each occurring 1–4 times. No single missing entry matters
(322 occurrences spread over 195 forms, maximum 4 each), but together
they are 14.4% of titlo use. In the expanded count these verses keep
their as-written letters — so the "expanded" TSV is, honestly, a
**partially expanded** count, and any ruling that completes the
dictionary changes the expanded TSV only, never the as-written TSVs.

## 3. Measured effect of expansion

Corpus: 151 psalms, 2,600 verses. Both counts use the same table
(traditional Cyrillic values inherited from Greek; see README.md).

| | as-written | titlo-expanded | change |
|---|---|---|---|
| Pair distinct pins | 2,510 | 2,508 | −2 |
| Pair unique | 94.73% | 94.58% | −0.15 pp |
| Lite distinct pins | 2,503 | 2,508 | +5 |
| Lite unique | 94.19% | 94.58% | +0.39 pp |
| Max class (both) | 17 | 17 | 0 |

- **1,246 of 2,600 verses (47.9%) change pins** under expansion —
  the same 1,246 for pair and for Lite. L changes in all 1,246; S
  changes in 1,243 (3 verses gain letters whose values sum to 0, e.g.
  ъ/ь/ы insertions, so L moves and S does not).
- S delta per changed verse: range −522 to +1,722, mean +171.9,
  median 0.0 (median over all verses; most verses have no titlo).
  Lite delta: range −21,214 to +129,561, mean +9,366.9. Expansion
  usually adds letters and value, but not always: some expansions
  replace a high-value abbreviated letter with lower-value letters
  (e.g. a ѱ or ѡ in the abbreviation giving way to plain vowels),
  so S can fall by up to 522.
- **Collision classes**: pair, classes of size > 1: 47 classes / 137
  verses as-written → 49 classes / 141 verses expanded. Lite: 54
  classes / 151 verses → 49 classes / 141 verses. Pair: 20 verses
  that were unique as-written collide after expansion, while 16
  verses that collided as-written become unique — a net wash of 4
  verses. Lite: 17 unique→colliding, 27 colliding→unique.
- **The largest classes do not move**: (8, 508) ×17, "(Аллилуіа.)",
  verse 1 of Psalms 104–106, 110–118, 134, 135, 146, 149, 150, and
  (13, 975) ×15, "Пѣснь степеней,", verse 1 of Psalms 119–133,
  contain no titlo and are identical under both counts. The third
  class is the same 8 verses under both counts, only re-pinned:
  (18, 2298) as-written → (20, 2307) expanded.

Conclusion of the measurement: the choice barely moves the numbers.
Pair uniqueness falls 0.15 points, Lite uniqueness rises 0.39 points,
and the collision structure is essentially unchanged. The question is
one of principle — what the text IS — not of score. A ruling either
way leaves the Psalter at ~94–95% unique on both pins.

## 4. The ruling options (for Talitha)

Stated plainly, with the honest trade-off of each. No option is
recommended here; the choice is Talitha's.

**Option A — as-written canonical.** The pin is of the letters as
printed: бг҃ъ counts as б, г, ъ (L=3), гдⷭ҇ь as г, д, ь (L=3, the
superscript с and the pokrytie contributing 0). The expanded TSV
remains a study file.
- Trade-off in its favour: the pin is of the artefact itself — no
  editorial act stands between the printed page and the count, and
  the count is fully reproducible from the Ponomar file with no
  dictionary. What the reader sees is what is counted.
- Trade-off against: the pin is not of the word as it is read or
  spoken. Two verses that differ only in which sacred word is
  abbreviated can share a pin, and the semantic distinction the
  titlo itself marks (Богъ vs. false gods, spelled out) is invisible
  to the count.

**Option B — expanded canonical.** The pin is of the words as read:
  бг҃ъ counts as богъ (L=4), гдⷭ҇ь as господь (L=7). The as-written
  TSVs remain as the audit trail.
- Trade-off in its favour: the pin is of the language, not the
  shorthand. The titlo is a scribal device, like a modern
  abbreviation; counting the abbreviation's letters is counting the
  ink, not the word.
- Trade-off against: expansion is an editorial act, and it must be
  right for every form. Today it is not complete: 195 tokens / 322
  occurrences are unexpanded, so a canonical-expanded count today
  would really be a mixed count (expanded where the dictionary
  reaches, as-written elsewhere). Completing it requires a ruling on
  the inflected tail — either a fuller dictionary, or a rule for
  deriving expansions (e.g. stem + case ending) that covers the
  whole tail.

**Option C — both published, as-written canonical.** Publish both
  pin sets with as-written as the canonical one and expanded as a
  second, named pin set (as the staging already does).
- Trade-off in its favour: no information is thrown away, and the
  decision can be revisited without recomputing anything; a future
  ruling only relabels which set is canonical.
- Trade-off against: two pin sets must be maintained and cited, and
  every downstream user must know which one is canonical — the
  ambiguity is preserved rather than resolved.

Sub-questions for the same ruling, if Talitha wishes to take them:

1. Is the dictionary's expansion of each abbreviation the right one
   — in particular the long inflected tail (§2)? Any correction
   changes the expanded TSV only.
2. Do psalm titles count as verses for the full-Bible kernel, as
   done here (title = verse 1)? This affects the verse count, not
   the titlo question, but it is the same class of "what counts"
   decision.
3. If expansion is canonical, is the uncovered tail to be completed
   by a fuller dictionary, by a derivation rule, or left as-written
   with the mixture declared?

Until ruled, `psalter-1.tsv` / `psalter-2.tsv` (as-written) are the
published pins and `psalter-titlo-expanded.tsv` is the study file.

## 5. Worked examples

Letter values are the declared table (README.md): а=1, в=2, г=3,
д=4, е/є=5, ѕ=6, з=7, и/ї=8, ѳ=9, і=10, к=20, л=30, м=40, н=50,
ѯ=60, о/ѻ=70, п=80, ч=90, р=100, с=200, т=300, у/ꙋ/ѵ=400, ф=500,
х=600, ѱ=700, ѡ=800, ц=900; ѣ, ъ, ь, ы and others 0. Accents,
titlo marks (U+0483), superscript titlo letters and pokrytie
contribute 0. L counts letter characters only.

### Example 1 — Psalm 1:1 (one titlo, small change)

Slavonic (as printed):
> Бл҃же́нъ мꙋ́жъ, и҆́же не и҆́де на совѣ́тъ нечести́выхъ, и҆ на
> пꙋтѝ грѣ́шныхъ не ста̀, и҆ на сѣда́лищи гꙋби́телей не сѣ́де:

As-written letters: `Блженъ мꙋжъ, иже не иде на совѣтъ нечестивыхъ,
и на пꙋтѝ грѣшныхъ не ста, и на сѣдалищи гꙋбителей не сѣде:`
— бл҃женъ is бл + titlo + женъ: the titlo marks the abbreviation
of блаженъ.
Expanded letters: `блаженъ мꙋжъ, иже не иде на совѣтъ нечестивыхъ,
и на пꙋтѝ грѣшныхъ не ста, и на сѣдалищи гꙋбителей не сѣде:`

| | L | S | Lite |
|---|---|---|---|
| as-written | 83 | 5,966 | 258,831 |
| expanded | 84 | 5,967 | 264,770 |

One letter added (а, value 1), so S rises by 1; Lite rises by 5,939
because the added letter shifts every later letter one position
further out.

### Example 2 — Psalm 4:2 (бг҃ъ → богъ)

Slavonic (as printed):
> Внегда̀ призва́ти мѝ, ᲂу҆слы́ша мѧ̀ бг҃ъ пра́вды моеѧ̀: въ ско́рби
> распространи́лъ мѧ̀ є҆сѝ: ᲂу҆ще́дри мѧ̀ и҆ ᲂу҆слы́ши моли́твꙋ мою̀.

As-written letters: `Внегда призвати мѝ, ᲂуслыша мѧ бгъ правды моеѧ:
въ скорби распространилъ мѧ єсѝ: ᲂущедри мѧ и ᲂуслыши молитвꙋ мою.`
Expanded letters: `Внегда призвати мѝ, ᲂуслыша мѧ богъ правды моеѧ:
въ скорби распространилъ мѧ єсѝ: ᲂущедри мѧ и ᲂуслыши молитвꙋ мою.`

| | L | S | Lite |
|---|---|---|---|
| as-written | 92 | 5,639 | 298,328 |
| expanded | 93 | 5,709 | 304,574 |

бг҃ъ (б, г, ъ = 2+3+0 = 5) becomes богъ (б, о, г, ъ = 2+70+3+0
= 75): one letter and 70 of value added — the о that the
abbreviation omits is the most valuable single letter in the word.

### Example 3 — Psalm 12:7 (four titlos, one unexpanded)

Slavonic (as printed):
> А҆́зъ же на млⷭ҇ть твою̀ ᲂу҆пова́хъ: возра́дꙋетсѧ се́рдце моѐ ѡ҆
> спⷭ҇нїи твое́мъ: воспою̀ гдⷭ҇еви бл҃годѣ́ѧвшемꙋ мнѣ̀ и҆ пою̀
> и҆́мени гдⷭ҇а вы́шнѧгѡ.

As-written letters: `Азъ же на млть твою ᲂуповахъ: возрадꙋетсѧ сердце
моѐ ѡ спнїи твоемъ: воспою гдеви блгодѣѧвшемꙋ мнѣ и пою имени гда
вышнѧ`
Expanded letters: `Азъ же на милость твою ᲂуповахъ: возрадꙋетсѧ
сердце моѐ ѡ спасенїи твоемъ: воспою господеви блгодѣѧвшемꙋ мнѣ и
пою имени господа вышнѧ`

| | L | S | Lite |
|---|---|---|---|
| as-written | 100 | 8,158 | 372,303 |
| expanded | 114 | 9,482 | 501,864 |

Four titlo tokens: млⷭ҇ть → милость, спⷭ҇нїи → спасенїи,
гдⷭ҇еви → господеви, гдⷭ҇а → господа — 14 letters added. But
бл҃годѣ́ѧвшемꙋ (благ- stem, unexpanded: no dictionary entry for
this form) keeps its as-written letters in the "expanded" count:
this verse shows the partial-expansion mixture declared in §2.

### Example 4 — Psalm 5:13 (unexpanded tail on display)

Slavonic (as printed):
> Ꙗ҆́кѡ ты̀ блгⷭ҇ви́ши првⷣника, гдⷭ҇и, ꙗ҆́кѡ ѻ҆рꙋ́жїемъ
> бл҃говоле́нїѧ вѣнча́лъ є҆сѝ на́съ.

As-written letters: `Ꙗкѡ ты блгвиши првника, гди, ꙗкѡ ѻрꙋжїемъ
блговоленїѧ вѣнчалъ єсѝ насъ.`
Expanded letters: `Ꙗкѡ ты блгвиши првника, господи, ꙗкѡ ѻрꙋжїемъ
блговоленїѧ вѣнчалъ єсѝ насъ.`

| | L | S | Lite |
|---|---|---|---|
| as-written | 58 | 3,790 | 89,894 |
| expanded | 62 | 4,210 | 108,700 |

Only one of the four titlo tokens expands: гдⷭ҇и → господи.
блгⷭ҇ви́ши (благословиши), првⷣника (праведника) and
бл҃говоле́нїѧ (благоволенїѧ) are all in the unexpanded tail — three
different stems, each a case form the dictionary does not hold. This
is the verse that most plainly shows what Option B would still owe:
a ruling on the tail before the expanded count is whole.

### Example 5 — Psalm 67:20 (densest verse: 7 titlo marks)

Slavonic (as printed):
> Гдⷭ҇ь бг҃ъ блгⷭ҇ве́нъ, блгⷭ҇ве́нъ гдⷭ҇ь де́нь днѐ: поспѣши́тъ
> на́мъ бг҃ъ спⷭ҇нїй на́шихъ.

As-written letters: `Гдь бгъ блгвенъ, блгвенъ гдь день днѐ:
поспѣшитъ намъ бгъ спнїй нашихъ.`
Expanded letters: `господь богъ благословенъ, благословенъ господь
день днѐ: поспѣшитъ намъ богъ спнїй нашихъ.`

| | L | S | Lite |
|---|---|---|---|
| as-written | 57 | 2,139 | 88,149 |
| expanded | 77 | 3,861 | 168,015 |

Seven titlo marks in one short verse (гдⷭ҇ь ×2, бг҃ъ ×2,
блгⷭ҇ве́нъ ×2, спⷭ҇нїй ×1). Expansion adds 20 letters and 1,722
of S — the largest S delta in the Psalter — and nearly doubles
Lite (88,149 → 168,015), because the added letters sit early and
push everything after them outward. спⷭ҇нїй (спасенїй) is
unexpanded, so even the densest verse is not fully expanded.

## Reproducibility

All figures in this study are recomputed from the staged build:
`build_psalter.py` against the fetched `Psalm.text` (Ponomar commit
`b1025b31f88cf2f7d660735224d34316bcadbceb`). Rerunning it reproduces
`psalter-1.tsv`, `psalter-2.tsv`, `psalter-titlo-expanded.tsv` and
the counts above. The dictionary (93 entries) is in the build script;
the unexpanded remainder is printed by the script on every run.
Nothing in this study has been pushed; the titlo ruling is Talitha's.
