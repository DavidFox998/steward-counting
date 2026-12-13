#!/usr/bin/env python3
"""Build STEWARD-CUNEIFORM-2026-12-12.pdf — cuneiform steward paper (K14).

House style follows ~/workspace/build_steward_count.py (LETTER, serif,
centered title, ruled tables), using Liberation Serif (Times-metric)
so Sumerian transliteration characters (š, ŋ, subscripts) render.
Falls back to reportlab's built-in Times if the TTFs are absent;
in that case transliteration diacritics may not render.

Run: python3 build_cuneiform_paper.py [output.pdf]
Default output: STEWARD-CUNEIFORM-2026-12-12.pdf beside this script.
Requires: reportlab.
"""
import os
import sys

from reportlab.lib import colors
from reportlab.lib.enums import TA_CENTER, TA_JUSTIFY
from reportlab.lib.pagesizes import LETTER
from reportlab.lib.styles import ParagraphStyle
from reportlab.lib.units import inch
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.platypus import (PageBreak, Paragraph, SimpleDocTemplate,
                                Spacer, Table, TableStyle)

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = sys.argv[1] if len(sys.argv) > 1 else os.path.join(
    HERE, 'STEWARD-CUNEIFORM-2026-12-12.pdf')

FONT_DIR = '/usr/share/fonts/truetype/liberation'
FACES = {
    'Serif': 'LiberationSerif-Regular.ttf',
    'Serif-Bold': 'LiberationSerif-Bold.ttf',
    'Serif-Italic': 'LiberationSerif-Italic.ttf',
    'Serif-BoldItalic': 'LiberationSerif-BoldItalic.ttf',
}
if all(os.path.exists(os.path.join(FONT_DIR, f)) for f in FACES.values()):
    for name, fname in FACES.items():
        pdfmetrics.registerFont(TTFont(name, os.path.join(FONT_DIR, fname)))
    pdfmetrics.registerFontFamily(
        'Serif', normal='Serif', bold='Serif-Bold',
        italic='Serif-Italic', boldItalic='Serif-BoldItalic')
    SERIF, BOLD, ITALIC = 'Serif', 'Serif-Bold', 'Serif-Italic'
else:  # fallback: built-in Times
    SERIF, BOLD, ITALIC = 'Times-Roman', 'Times-Bold', 'Times-Italic'

title = ParagraphStyle('t', fontName=BOLD, fontSize=26, leading=31,
                       alignment=TA_CENTER)
sub = ParagraphStyle('s', fontName=ITALIC, fontSize=13, leading=17,
                     alignment=TA_CENTER,
                     textColor=colors.HexColor('#444444'))
h = ParagraphStyle('h', fontName=BOLD, fontSize=15, leading=19,
                   spaceBefore=16, spaceAfter=6)
h2 = ParagraphStyle('h2', fontName=BOLD, fontSize=12.5, leading=16,
                    spaceBefore=12, spaceAfter=4)
b = ParagraphStyle('b', fontName=SERIF, fontSize=11.5, leading=16.5,
                   alignment=TA_JUSTIFY, spaceAfter=8)
c = ParagraphStyle('c', parent=b, alignment=TA_CENTER)
small = ParagraphStyle('small', parent=b, fontSize=10, leading=14)


def P(text, style=b):
    return Paragraph(text, style)


def make_table(data, widths, align_from=1):
    t = Table(data, colWidths=widths, repeatRows=1)
    t.setStyle(TableStyle([
        ('FONTNAME', (0, 0), (-1, 0), BOLD),
        ('FONTNAME', (0, 1), (-1, -1), SERIF),
        ('FONTSIZE', (0, 0), (-1, -1), 10.5),
        ('LEADING', (0, 0), (-1, -1), 14),
        ('ALIGN', (align_from, 0), (-1, -1), 'CENTER'),
        ('VALIGN', (0, 0), (-1, -1), 'TOP'),
        ('LINEBELOW', (0, 0), (-1, 0), 0.8, colors.black),
        ('LINEBELOW', (0, -1), (-1, -1), 0.8, colors.black),
        ('TOPPADDING', (0, 0), (-1, -1), 4),
        ('BOTTOMPADDING', (0, 0), (-1, -1), 4),
    ]))
    return t


story = []

# ---------------------------------------------------------------- title
story += [
    Spacer(1, 0.7 * inch),
    P('Steward Counting in Cuneiform', title),
    Spacer(1, 0.15 * inch),
    P('Kernel 14 candidate: a wedge-count table, a king list that failed,<br/>'
      'and hymns that mark their own statements', sub),
    Spacer(1, 0.2 * inch),
    P('David Fox / Opera Numerorum, with Beacon', c),
    P('2026-12-12', c),
    Spacer(1, 0.25 * inch),
    P('<b>Status:</b> gate packet pending Talitha&rsquo;s ruling on licence '
      'and provenance. Mint held until ruling. No counting, minting, or '
      'remediation has proceeded ahead of that ruling.', c),
    Spacer(1, 0.15 * inch),
    P('&ldquo;The measure you use, it will be measured to you.&rdquo; '
      '— Luke 6:38', c),
]

# ---------------------------------------------------------------- abstract
story += [
    P('Abstract', h),
    P('Steward counting assigns each statement in a corpus a pin derived '
      'from a declared value table over its units: the <b>pair</b> '
      '(<i>L</i>, <i>T</i>), length and additive total, and <b>Lite</b> '
      '(<i>L</i>, <i>S</i> mod 1,000,003), length and positional sum. '
      'This paper reports the first steward counts over cuneiform — '
      'Sumerian composite editions from the Oracc ePSD2 literary corpus, '
      'counted sign by sign under a derived wedge-count table — with '
      'every prediction declared before counting and failures printed '
      'beside passes.', b),
    P('The first count failed, and the failure is the finding that '
      'organizes the rest. On the Sumerian King List (Q000371, 404 '
      'counted lines), pair uniqueness measured <b>33.91%</b> against a '
      'declared 55–80% band and Lite <b>63.12%</b> against 85–97% — '
      'both FAIL. Diagnosis: the table is the bottleneck. Mean unit '
      'value is 1.91, 67.6% of units carry value 1, and the effective '
      'pin space (S ≈ 298 pair, ≈ 700 Lite) is two to three orders of '
      'magnitude smaller than in the verse kernels (63k–395k). Short, '
      'formulaic statements in a sparse table saturate.', b),
    P('A 2×2 factorial then separated the two levers. Lengthening the '
      'statement to the composition&rsquo;s natural unit — the reign '
      'entry, n = 62 — raised pair uniqueness to <b>96.77%</b> and Lite '
      'to <b>100%</b> under the same wedge table. Enriching the table '
      'instead (OGSL catalogue order, a declared richness lever, not a '
      'physical one) raised line-level pair uniqueness to <b>81.93%</b> '
      'and Lite to <b>84.41%</b>; both levers together saturate at '
      '100%/100%. Length and richness are substitutes at this dose. '
      'The physical wedge-element column remains <b>blocked</b>: no '
      'reproducible derivation exists from openly available sources '
      '(coverage by honest method 0 of 196 signs), and the blocked '
      'cells are printed as blocked, not substituted.', b),
    P('The held-out test changed genre. The Kesh Temple Hymn marks its '
      'own stanzas three ways at once — lettered divisions, an exactly '
      'placed refrain, a closing line in which the hymn counts its own '
      'houses — but gives n = 10, so under a gate declared in advance '
      'the count was <b>stopped, not run</b>. A survey of the frozen '
      'corpus (389 composites) found self-marking hymns a minority; '
      'twelve rubric-marked hymns were pooled under a fence that admits '
      'only compositions marking their own divisions (n = 76). Primary '
      'result, poison rule: 37 of 76 divisions counted, pair '
      '<b>100%</b>, Lite <b>100%</b> — both bands PASS, on the intact '
      'half. A separately declared partial stratum (≥50% legible) '
      'recovered 38 of the 39 excluded divisions, again 100%/100%. '
      'Natural statements generalize across genre, and at this dose '
      'breakage is a coverage loss, not a measurement change — with '
      'the caveats printed in §6.', b),
    P('Two questions are Talitha&rsquo;s to rule before any mint: '
      'whether the work may mint under Oracc&rsquo;s declared CC0 or '
      'whether the ETCSL core&rsquo;s CC BY-NC-SA governs, and whether '
      'an Internet Archive snapshot of the 2021-12-21 Oracc release '
      'counts as a valid freeze. Both sides of the licence tension are '
      'printed in §2. Mint waits on the ruling.', b),
]

# ---------------------------------------------------------------- framing
story += [
    P('A note on framing', h),
    P('Steward counting came out of a P vs NP problem. What is exhibited '
      'here and in the sibling kernels is the machinery, working toward '
      'a valid P vs NP solution — not a solution claimed in hand. The '
      'counts witness and measure; they do not judge. Scripture belongs '
      'to everyone, and steward counting is not a Department of Energy '
      'asset. Cuneiform is the first house in the series whose units are '
      'not letters: the test of this kernel is whether the discipline — '
      'declared table, declared statement, pins before counts — survives '
      'a script where the unit is a sign and the value is, at least in '
      'intent, physical: the wedges a scribe impressed.', b),
]

# ---------------------------------------------------------------- method
story += [
    P('1 &nbsp; Method', h),
    P('<b>Pins.</b> Each statement is a sequence of units with declared '
      'values <i>v</i><sub>1</sub>…<i>v<sub>L</sub></i>. The pair pin is '
      '(<i>L</i>, <i>T</i>) with <i>T</i> = Σ<i>v<sub>i</sub></i> — '
      'additive, order-blind, in the lineage of isopsephy and gematria. '
      'The Lite pin is (<i>L</i>, <i>S</i> mod 1,000,003) with '
      '<i>S</i> = Σ <i>i</i>·<i>v<sub>i</sub></i>, positions 1-based in '
      'reading order — positional, so order separates where addition '
      'saturates. Uniqueness is the fraction of counted statements '
      'whose pin occurs exactly once. A refrain repeated verbatim is '
      'one statement witnessed many times and correctly carries one '
      'pin; identity is the statement, not the occurrence.', b),
    P('<b>Declarations before counting.</b> Every count in this paper '
      'was preceded by a written, timestamped declaration: corpus and '
      'freeze, statement rule, exclusion rule, table and its derivation, '
      'and a prediction band. Declarations were not edited after '
      'counting; results were appended beneath them, failures beside '
      'passes. Bands that failed are reported as failed, including one '
      'failure by overshoot (§5).', b),
    P('<b>Exclusion and the poison rule.</b> A statement containing an '
      'unknown sign, an ellipsis for missing text, or an unresolved '
      'value is excluded whole and listed with its reason — never '
      'silently dropped, never repaired. In the hymn pool this is the '
      'poison rule: one bad unit poisons its division. A secondary '
      'partial stratum was declared separately (§6) and never merged '
      'with the primary result.', b),
    P('<b>Counting two ways.</b> Every headline number was counted '
      'twice — a primary count and an independent recount from the '
      'staged statement TSVs — with exact agreement required. '
      '<b>Lean spots.</b> Each count carries spot pins recomputed in '
      'Lean 4.12.0 by <i>decide</i>, core only, no sorry, '
      '<i>#print axioms</i> reporting no dependence on any axioms. The '
      'kernel decides; the pins are checkable without trusting the '
      'counter.', b),
    P('<b>Recognition fence.</b> These are composite editions, not '
      'physical tablets. The units counted are editorial graphemes in '
      'each edition&rsquo;s reading order. Steward pins the declared '
      'sequence; it does not decide what sign any wedge cluster on any '
      'tablet is. Recognition — reading wedges off clay — is a '
      'measurement layer upstream of the pin, and nothing here claims '
      'it.', b),
]

# ---------------------------------------------------------------- corpus
story += [
    P('2 &nbsp; Corpus, freeze, and table', h),
    P('<b>Corpus.</b> Oracc project <b>epsd2/literary</b> (ePSD2 '
      'literary corpus), 2021-12-21 build. Compositions are cited by '
      'Q number with ETCSL numbers. CDLI was rejected before the build: '
      'no clean licence deed.', b),
    P('<b>Freeze and provenance.</b> Oracc&rsquo;s servers were '
      'unreachable from the build machine on 2026-12-12 (TLS handshake '
      'completes, server closes with empty reply, on every host and '
      'retry). The data was therefore taken from the Internet '
      'Archive&rsquo;s snapshot (2022-09-21T06:29:01Z) of the official '
      'Oracc release file <i>epsd2-literary.zip</i>: 44,261,896 bytes, '
      '932 entries, SHA-256 '
      '<i>e6aea304e0d26c78f711aa40501176d3ff5ea027ae8f7ddd49e9410174f6b48a</i>. '
      'This is a 2021-12-21 release via a 2022 snapshot, not the current '
      'Oracc build, and is declared as such; a re-freeze against live '
      'Oracc would be a later version, never a silent edit. Whether the '
      'snapshot freeze is valid for mint is a gate question (§8).', b),
    P('<b>Licence tension, both sides printed.</b> The Oracc data '
      'release declares, in its own <i>metadata.json</i>: &ldquo;This '
      'data is released under the CC0 license&rdquo; (timestamp '
      '2021-12-21T02:52:54), and each counted text file carries the '
      'same line. The sign list carries its own CC0 line. Against '
      'that: the epsd2/literary project page states the ETCSL core '
      'data was made available under <b>CC BY-NC-SA 3.0</b> by its '
      'Oxford copyright holders. The Oracc release thus declares CC0 '
      'over material whose core was CC BY-NC-SA. Both statements stand '
      'in the manifest; no ruling has been assumed, and mint waits on '
      'Talitha&rsquo;s ruling.', b),
    P('<b>Sign inventory.</b> Sign identity is resolved against the OSL '
      '(Oracc Sign List, formerly OGSL), CC0 by its own header, head '
      'commit <i>9b5f358c2963</i> (2026-11-05); <i>osl.asl</i> '
      '980,548 bytes, SHA-256 '
      '<i>b1555336f2595afb04d5da21aa78ce1d1f07421f34105ddc68629635fa852c0a</i>. '
      'Resolution rules were declared before counting: variant '
      'preference to the unsuffixed sign, ASCII digraph normalization '
      '(sz→š, s,→ṣ, t,→ṭ, j→ŋ), numeral qualifier stripping. Numerals '
      'expand coefficient × sign (8(šar<sub>2</sub>) is eight units of '
      'ŠAR<sub>2</sub>); determinatives are physical signs and are '
      'counted; compound signs count their components in order; breaks '
      'are counted as the edition restores them, break status not in '
      'the pin — a declared limit.', b),
    P('<b>The v1 wedge-count table.</b> No ready-made '
      'wedge-count-per-sign dataset exists, so the table was derived '
      'from one named sign-form source: <b>Noto Sans Cuneiform</b> '
      '(Neo-Assyrian canonical forms, SIL OFL 1.1). For each sign, the '
      'font glyph outline was drawn with fontTools and its outer '
      'contours counted; compound signs without a Unicode encoding '
      'derive as the sum of their components. What the number is: the '
      'count of connected ink components in the canonical glyph — a '
      '<b>declared lower bound</b> on wedge impressions, not a '
      'scribe&rsquo;s wedge count. Wedges that touch or cross merge '
      'into one component: AN, the eight-wedge star, derives as 1; KI '
      'derives as 1. That distortion is the table&rsquo;s largest known '
      'one, and it is printed, not repaired by hand. Period variation '
      'is likewise declared: the texts are Old Babylonian, the forms '
      'Neo-Assyrian, a millennium later. Coverage on the first slice: '
      '196 of 196 signs, values 1–20 — a sparse, small-value table, '
      'like a1z26, where additive saturation is expected. Additive '
      'saturates, positional separates; the question was the dose.', b),
]

# ---------------------------------------------------------------- king list
story += [
    P('3 &nbsp; First count: the Sumerian King List', h),
    P('One composition, smallest true thing: <b>Q000371, &ldquo;The '
      'Sumerian king list&rdquo;</b> (ETCSL 2.1.1, Old Babylonian '
      'composite). Unit = sign, statement = line, reading order as '
      'encoded. 435 lines, 4,751 units, median 8 units per line; 196 '
      'distinct signs. Numeral units are 2,234 of 4,751 — the reign '
      'years dominate, as they should. Excluded under the declared '
      'rule: 31 lines (unknown sign X, 24 units; ellipsis, 22 units; '
      'one unresolved value), listed with reasons. 404 lines counted.', b),
    P('Declared before counting, from prior kernels: <b>P1</b> pair '
      'uniqueness 55–80%; <b>P2</b> Lite 85–97%; <b>P3</b> largest pair '
      'collision class at least 5; <b>P4</b> Lite max class smaller '
      'than pair max class.', b),
]
story.append(make_table([
    ['Pin', 'Distinct', 'Unique lines', 'Uniqueness', 'Max class', 'Band', 'Verdict'],
    ['Pair (L, T)', '221', '137', '33.91%', '13', '55–80%', 'FAIL'],
    ['Lite (L, S mod 1,000,003)', '307', '255', '63.12%', '9', '85–97%', 'FAIL'],
], [1.9*inch, 0.85*inch, 1.0*inch, 1.0*inch, 0.8*inch, 0.85*inch, 0.7*inch]))
story += [
    Spacer(1, 0.08*inch),
    P('P3 PASS (largest pair class 13 ≥ 5) and P4 PASS (9 &lt; 13). '
      'P1 and P2 FAIL, plainly. The largest classes are genuine '
      'refrains carrying one pin correctly: pair (4, 7) ×13, '
      'DIŠ DIŠ DIŠ LUGAL; Lite (11, 79) ×6, the 28,800-year reign '
      'formula MU ŠAR<sub>2</sub>×8 NI AK. Identity is statement, not '
      'line — the collisions are partly the witness working. But the '
      'dose was misjudged: statements far shorter than verse corpora '
      '(median 8 units, many lines 2–5), table values tiny (numeral '
      'signs derive as 1), and a composition that is refrain machinery. '
      'Occupancy reasoning from 10–31k-verse kernels does not transfer '
      'to 404 short formulaic lines. Direction still holds — Lite '
      '63.12% against pair 33.91% — but at this statement length '
      'neither separates far.', b),
    P('Spot lines (full TSV in the folder): line 1, NAM LUGAL AN TA '
      '|LAGAR@g.DU| NE A BA, L = 8, T = 20, S = 78; line 4, the '
      '28,800-year formula, L = 11, T = 14, S = 79. Five spot Lite '
      'pins recomputed in Lean by <i>decide</i>, no axioms.', b),
]

# ---------------------------------------------------------------- analysis
story += [
    P('4 &nbsp; Failure analysis: the table is the bottleneck', h),
    P('Simulations on the frozen count&rsquo;s own sign sequences '
      '(analysis, not new counts) located the constraint. Mean unit '
      'value 1.91; 2,801 of 4,145 counted units (67.6%) carry value 1; '
      'DIŠ alone is 1,013 units (24%) — numeral coefficients expanded '
      'into single wedges flood the sequence. Occupancy fit: effective '
      'pin space S ≈ 298 (pair), ≈ 700 (Lite), against 63k–395k for '
      'the verse kernels. Short statements in a tiny pin space '
      'saturate; that is the whole failure.', b),
]
story.append(make_table([
    ['Simulated change', 'Pair unique', 'Lite unique', 'n'],
    ['Baseline (line statements)', '33.91%', '63.12%', '404'],
    ['2-line block statements', '75.25%', '96.04%', '202'],
    ['3-line block statements', '89.55%', '100%', '134'],
    ['5-line block statements', '100%', '100%', '80'],
    ['Numeral units dropped', '30.94%', '60.40%', '404'],
    ['Richer table (rank-value simulation)', '79.70%', '84.16%', '404'],
], [3.1*inch, 1.3*inch, 1.3*inch, 0.8*inch]))
story += [
    Spacer(1, 0.08*inch),
    P('Three readings. <b>Statement length is the strongest lever</b> — '
      'separation arrives by two to three lines — but blocks are '
      'arbitrary segmentation, and the King List has a natural '
      'statement: the reign entry. A declared natural unit beats an '
      'arbitrary block. <b>Dropping numerals makes it worse</b> '
      '(30.94%/60.40%): the reign numbers carry real distinguishing '
      'information. Negative result, printed. <b>Table richness is the '
      'second lever</b>, confirming the table-richness study in a new '
      'script family. And a bigger corpus alone fixes nothing: at '
      'fixed pin space, uniqueness falls as n grows. Scale measures '
      'saturation honestly; it does not create separation.', b),
]

# ---------------------------------------------------------------- factorial
story += [
    P('5 &nbsp; Factorial: statement × table', h),
    P('The 2×2 crossed statement (line vs reign-entry) with table (v1 '
      'wedge count vs a richer wedge-element table), predictions '
      'declared before counting. The reign-entry rule is mechanical: a '
      'closure line is a counted line ending in AK; an entry is the '
      'run after the previous closure through the closure inclusive; '
      'entries containing excluded lines are excluded whole and listed; '
      'trailing lines after the final closure are excluded. 79 entries '
      'closed; <b>62 counted, 17 excluded whole</b>; median L = 19, '
      'mean 32.7, range 7–181 — the rule sometimes spans dynasty '
      'summaries where no closure falls, which is the declared rule '
      'operating, not judgment.', b),
]
story.append(make_table([
    ['Statement', 'Table', 'n', 'Pair unique (band)', 'Lite unique (band)', 'Verdict'],
    ['Line', 'v1 wedge', '404', '33.91% (restated)', '63.12% (restated)',
     'Reproduced exactly'],
    ['Reign-entry', 'v1 wedge', '62', '96.77% (75–90%)', '100% (95–100%)',
     'Pair FAIL, overshoot; Lite PASS'],
    ['Line', 'Wedge-element', '—', '— (70–85%)', '— (80–90%)',
     'BLOCKED, not counted'],
    ['Reign-entry', 'Wedge-element', '—', '— (85–97%)', '— (97–100%)',
     'BLOCKED, not counted'],
], [1.15*inch, 1.25*inch, 0.5*inch, 1.55*inch, 1.45*inch, 1.6*inch]))
story += [
    Spacer(1, 0.08*inch),
    P('The line × v1 cell reproduced exactly — freeze intact. '
      'Reign-entry × v1: 61 distinct pair pins of 62, max class 2 (the '
      'single collision, entries 60 and 74 at pin (9, 18)); Lite 62 of '
      '62, every entry separates. Pair uniqueness 96.77% <b>overshot</b> '
      'its 75–90% band and is printed as FAIL, not claimed as a pass: '
      'entries ran longer than the assumed three-line dose and n fell '
      '404 → 62, both raising uniqueness. The statement effect in the '
      'v1 column is pair +62.86 points, Lite +36.88, confounded by '
      'both, stated as such.', b),
    P('<b>The wedge-element column is blocked, honestly.</b> A richer '
      'physical table — wedge count by element class — could not be '
      'derived reproducibly from openly available sources. The '
      'font&rsquo;s bold forms merge wedges into blobs (KI one blob); '
      'distance-transform head detection overcounts with sign size '
      '(LUGAL 26 heads, DIŠ 2); skeleton endpoints fork inside single '
      'wedges (AN 12). Threshold tuning would be fitting, and was '
      'rejected. The Gottstein element counts are PDF-only; '
      'tce-cuneiform covers ~140 signs with no clean fetch or licence; '
      'the OSL carries catalogue numbers, not elements. Coverage by '
      'honest method: <b>0 of 196</b>. The two cells were not '
      'substituted; their bands stand for the day a reproducible '
      'derivation exists. No wedge-element TSV exists in the folder — '
      'that absence is the finding.', b),
    P('<b>The OGSL-order column</b> was then declared to measure the '
      'richness lever on its own: table = MZL/OGSL catalogue number '
      'from the frozen OSL, declared modern catalogue order, '
      'measuring <b>richness, not physicality</b>. Coverage: 193 signs, '
      '4,145 occurrences, values 1–2,844; MZL primary for 167 signs '
      '(86.5%), compound-sum 19, ABZL fallback 5, RSP fallback 2 '
      '(the numeral signs 1(GEŠ<sub>2</sub>) = 3 and '
      '1(GEŠU) = 21, 401 occurrences, declared). No sign dropped; n '
      'matches the v1 cells.', b),
]
story.append(make_table([
    ['Cell', 'n', 'Pair unique', 'Band', 'Lite unique', 'Band'],
    ['Line × OGSL', '404', '81.93% (356 distinct, max 8)', '70–85% PASS',
     '84.41% (362 distinct, max 7)', '80–90% PASS'],
    ['Reign-entry × OGSL', '62', '100% (62 distinct, max 1)', '95–100% PASS',
     '100% (62 distinct, max 1)', '98–100% PASS'],
], [1.5*inch, 0.5*inch, 2.05*inch, 1.05*inch, 2.05*inch, 1.05*inch],
    align_from=1))
story += [
    Spacer(1, 0.08*inch),
    P('All four OGSL bands PASS; the v1 table&rsquo;s last pair '
      'collision (entries 60 and 74) separated. Effects: table effect '
      'at line level pair +48.02, Lite +21.29 — richness is a large '
      'lever on short statements. Table effect at reign level pair '
      '+3.23, Lite 0 — at n = 62 with long statements the ceiling was '
      'already reached by length. The interaction is strongly '
      'sub-additive: each lever&rsquo;s effect shrinks once the other '
      'is applied, because both run into the same uniqueness ceiling. '
      '<b>Length and richness are substitutes at this dose, not '
      'complements.</b> The honest limit, printed: catalogue values '
      '(1–2,844, near-unique per sign) are far richer than any '
      'wedge-derived table can be, so this column does not show that a '
      'rich <i>physical</i> table would do the same. The physical-table '
      'question stays open and blocked.', b),
]

# ---------------------------------------------------------------- hymns
story += [
    P('6 &nbsp; Held-out test: hymns that mark their own statements', h),
    P('The factorial repaired separation on a list. The held-out '
      'question was genre: does natural-statement generalization '
      'survive moving from a list to a hymn, with the statement rule '
      'taken from the composition itself — not imposed, not borrowed '
      'from the King List?', b),
    P('6.1 &nbsp; The Kesh gate: structure first, count stopped', h2),
    P('Candidate: <b>Q000751, the Kesh Temple Hymn</b> (ETCSL 4.80.2), '
      '165 lines. Gate declared in advance: examine structure first; '
      'if the composition&rsquo;s own rule gives n ≈ 10 (under 20), '
      'stop and report — near-100% at n = 10 proves almost nothing. '
      'The structure is exactly what was hoped. Ten lettered divisions, '
      'e A–e J, 7–24 lines each, and the hymn marks its own stanzas '
      'three ways at once: the letter changes in the line label; '
      'divisions e A–e I each end with the same three-line '
      '<i>rib-ba</i> refrain, mechanically detectable and exactly '
      'placed (27 refrain lines, always the last three before the '
      'close, always in the same order, with small spelling variants); '
      'and every division closes <i>e<sub>2</sub> N-kam-ma</i>, '
      '&ldquo;the Nth house&rdquo; — the hymn counting its own stanzas. '
      'As frozen the numbers run 1, 2, 3, x (broken), 4, 5, 6, 8, 7, 8: '
      'two transposed against their letters, one repeated. Nothing '
      'repaired; the witness was already doing its job. But no finer '
      'structure exists inside a stanza, so the natural statement '
      'gives <b>n = 10</b>, and per the gate <b>the count did not '
      'proceed</b>: no declaration written, no pins computed. The '
      'structure report is the deliverable.', b),
    P('6.2 &nbsp; Survey and pool: the fence', h2),
    P('David&rsquo;s ruling: pool the hymns, under a fence — pool only '
      'compositions whose own structure is marked the way Kesh&rsquo;s '
      'is, lettered divisions in the data or an equivalent marked '
      'division. No imposed segmentation, no line-blocks, no hand-cut '
      'stanzas. A survey of all 389 composites in the freeze (34,038 '
      'line-starts) censused the marking: 218 plain/unlabeled only '
      '(rejected by the fence, including the King List itself, Šulgi A, '
      'and Song of the Hoe); 72 rubric-letter; 73 Seg-letter (ETCSL '
      'editorial segmentation — a weaker class); 26 proverb '
      'collections (median statement 1–2 lines, rejected). Honest '
      'negative: self-marking hymns are a minority, and uniform-stanza '
      'marking like Kesh&rsquo;s is, so far, Kesh alone. In the other '
      'hymns the marked divisions are named liturgical sections of '
      'adab/tigi hymns — short <i>barsud</i> and <i>cagbatuku</i>, '
      'long <i>sa-gida</i> and <i>sa-jara</i>, closing <i>uru</i> — '
      'and no exact refrain lines were found in any adab candidate '
      'checked. Pooled division sizes run far shorter than '
      'Kesh&rsquo;s, so the declared band was a genuine risk.', b),
    P('Pool declared by David, line held on both judgment calls: '
      'rubric-letter divisions, ≥5 divisions, <b>12 texts, n = 76</b>. '
      'Išme-Dagan M (Q000463) OUT — its division letters restart '
      'mid-text, and including it would need a second rule, an imposed '
      'repair. E-kur temple hymn (Q000752) OUT — 3 divisions, under '
      'threshold; genre kinship does not move the threshold. '
      'Seg-marked OUT — editorial, not self-marking. Statement = '
      'rubric-letter division; table = v1 wedge count unchanged (314 '
      'signs in the pool, the 163 already in v1 re-derived to '
      'identical values, 151 new signs by the same declared method, '
      'coverage 314/314, values 1–22, no hand-repair); bands declared '
      'before counting: <b>pair 85–100%, Lite 95–100%</b>. Division '
      'sizes in the declared pool: 2/7/31 lines (min/median/max) '
      'against Kesh&rsquo;s 7/16/24.', b),
    P('6.3 &nbsp; Primary result: poison rule', h2),
]
story.append(make_table([
    ['Stratum', 'Counted', 'Pair unique', 'Band', 'Lite unique', 'Band'],
    ['Primary (poison rule)', '37 of 76', '100.00% (37 distinct, max 1)',
     '85–100% PASS', '100.00% (37 distinct, max 1)', '95–100% PASS'],
    ['Secondary (≥50% legible)', '38 of 39', '100.00% (38 distinct, max 1)',
     '85–100% PASS', '100.00% (38 distinct, max 1)', '95–100% PASS'],
], [1.65*inch, 0.8*inch, 1.85*inch, 0.95*inch, 1.85*inch, 0.95*inch]))
story += [
    Spacer(1, 0.08*inch),
    P('<b>Both bands PASS — on half the pool.</b> That qualification '
      'is the result. 39 divisions (51%) were excluded whole under the '
      'poison rule: 418 bad units (209 ellipses, 207 unknown signs, 2 '
      'unresolved), each listed with reasons. Two texts contributed '
      'zero counted divisions; only one counted in full; counted units '
      'are 3,606 of 8,437 (42.7%). No collisions at all; the nearest '
      'approach is two divisions sharing Lite S = 3674 at different '
      'lengths. What counted is the intact half, and hymn lines are '
      'dense — counted divisions median 7 lines but median L = 70 '
      'units, against King List reign entries at median L = 19 — so at '
      'n = 37 ceiling uniqueness is partly what occupancy predicts. '
      'Genre generalization holds for intact marked divisions, Kesh '
      'stanzas and adab/tigi sections alike, against the King List '
      'reign-entry cell of 96.77%/100% at n = 62. But <b>breakage, not '
      'table or statement length, is the binding constraint in '
      'hymns</b>: the hymn composites are far more broken than the '
      'list composite, which lost 31 of 435 lines.', b),
    P('6.4 &nbsp; Secondary stratum: declared partials', h2),
    P('The poison rule stayed primary — changing it after seeing 51% '
      'excluded would be post-hoc. Instead a partial-statement '
      'stratum was declared before counting, reported separately, '
      'never merged: population the 39 poison-excluded divisions; a '
      'division counts only if ≥50% of its units are legible; partial '
      'pins over legible units in original order, positions '
      'compressing where units are missing, consequence declared; '
      'same bands, declared separately for direct comparison.',
      b),
    P('<b>Recovered: 38 of 39 divisions</b>, 99.5% of legible units; '
      'only one division stays out, at 46.7% legible. Pair 100.00%, '
      'Lite 100.00%, both PASS; no collisions — no two partials share '
      'even S alone or T alone. The two zero-contribution texts '
      'recovered 5/5 each; the most damaged counted division, 51.6% '
      'legible, still pins uniquely; effective lengths run down to '
      'L = 7. At this dose, <b>breakage is a coverage loss, not a '
      'measurement change</b>: partials separate exactly as clean '
      'divisions did. Arithmetic across strata, not a merged result: '
      '37 clean + 38 partial = 75 of 76 divisions countable under a '
      'declared ≥50% rule.', b),
    P('Qualifications, printed beside the pass. (1) The 50% threshold '
      'barely binds: median legibility 90.7%, 27 of 39 above 75%; the '
      'poison rule was excluding mostly-intact divisions — one unknown '
      'sign poisoned a division 307/308 legible. Only the 11 divisions '
      'at 50–75% are a real damage dose, and they separated. (2) '
      'Legibility is in edition units: an ellipsis counts as one unit '
      'however much text it hides, so true completeness is lower than '
      'stated. (3) Median partial length (68.5) matches the primary '
      '(70), so ceiling uniqueness is partly occupancy-expected; the '
      'short, damaged tail is the informative part, and it held. (4) '
      'Cross-stratum collisions are untested by design, and partial '
      'pins witness the legible remainder, not the composition — the '
      'stratum label must stay attached.', b),
]

# ---------------------------------------------------------------- findings
story += [
    P('7 &nbsp; Findings', h),
    P('<b>1. Dose, not script.</b> The first count&rsquo;s failure was '
      'short statements in a sparse table, not cuneiform. The same '
      'pins, table, and discipline that saturate on 8-unit formula '
      'lines separate completely on natural statements. Occupancy plus '
      'refrain, two terms, no universal constant — the cuneiform cells '
      'land where the verse kernels said they should once dose is '
      'accounted.', b),
    P('<b>2. Length and richness substitute.</b> Either lever alone '
      'repairs the King List (reign entries 96.77%/100% under the '
      'sparse physical table; catalogue richness 81.93%/84.41% at line '
      'level); together they saturate and the factorial can no longer '
      'distinguish them at n = 62. Which lever a future kernel pulls '
      'is a design choice, not a measurement necessity — but only the '
      'length lever has been shown with a physical table.', b),
    P('<b>3. Natural statements generalize across genre.</b> Reign '
      'entries in a list, stanzas in a temple hymn, liturgical '
      'sections in royal praise hymns: where the composition marks its '
      'own statements, the unchanged wedge table separates them. The '
      'fence mattered — imposed segmentation was refused at every '
      'step, including stopping the Kesh count at n = 10 and excluding '
      'editorial Seg-marking from the pool — so the generalization '
      'claim rests on the compositions&rsquo; own structure.', b),
    P('<b>4. Pins survive damage at this dose; coverage does '
      'not.</b> Breakage excluded half the hymn pool under the poison '
      'rule, yet declared partials separated exactly as clean '
      'divisions did. For broken corpora the binding constraint is '
      'what may be counted at all, and the treatment of broken '
      'statements must be ruled before counting, as it was here — '
      'never repaired after seeing the exclusion rate.', b),
    P('<b>5. The physical table question is open.</b> The v1 table is '
      'a declared lower bound with known mergers (AN = 1, KI = 1); the '
      'wedge-element derivation is blocked at 0 of 196 by honest '
      'method. Nothing here shows what a faithful wedge count would '
      'measure. That hole is printed in the factorial, with its bands '
      'standing, rather than papered over with catalogue richness.', b),
]

# ---------------------------------------------------------------- gate
story += [
    P('8 &nbsp; Gate: decisions requested', h),
    P('For ruling by Talitha, in the record. Mint held until '
      'ruling.', b),
    P('<b>Licence.</b> May this work mint under Oracc&rsquo;s declared '
      'CC0, or does the ETCSL core CC BY-NC-SA govern? The release '
      'metadata declares CC0 (2021-12-21); the project page states the '
      'ETCSL core was CC BY-NC-SA 3.0 from its Oxford holders. Both '
      'sides are printed in §2 and in <i>SLICE-MANIFEST.md</i>. No '
      'ruling has been assumed.', b),
    P('<b>Provenance.</b> Does the Internet Archive snapshot of the '
      '2021-12-21 Oracc release count as a valid freeze, or is a '
      're-freeze against live Oracc required before mint? Hashes are '
      'recorded; Oracc was unreachable at freeze time; a re-freeze '
      'would be a later version, stated as such.', b),
    P('If either answer is no, what remediation is required? No '
      'counting, minting, or remediation has proceeded ahead of this '
      'ruling.', b),
    P('Open questions not for this gate: the wedge-element physical '
      'derivation (blocked; no method yet that neither merges nor '
      'forks), and whether Blaise and Tilomai&rsquo;s cuneiform work '
      'meets this <i>Cuneiform/</i> folder or stands in their own. '
      'Their work was not visible under DavidFox998 at last check; '
      'this folder&rsquo;s design note is written to be met.', b),
]

# ---------------------------------------------------------------- appendix
story += [
    P('Appendix &nbsp; Record and reproducibility', h),
    P('<b>Commits</b> (steward-counting, main): <i>676cb58e</i> first '
      'count; <i>40e37190</i> analysis; <i>fdaa0761</i> factorial v2; '
      '<i>1d878d73</i> OGSL column; <i>05c3df45</i> Kesh structure '
      'gate; <i>5aea8f69</i> pool survey; <i>839dc489</i> pooled '
      'primary; <i>8c1ea69d</i> partial stratum.', b),
    P('<b>Folder inventory</b> (<i>Cuneiform/</i>): <i>DESIGN.md</i>; '
      '<i>README.md</i> (first-count declaration and results); '
      '<i>SLICE-MANIFEST.md</i> (freeze, provenance, hashes, licence '
      'tension); <i>sign-inventory.tsv</i> (196 signs, frozen v1 '
      'table); <i>counts-q000371.tsv</i> (435 lines, counted and '
      'excluded with reasons); <i>ANALYSIS-2026-12-12.md</i>; '
      '<i>V2-DECLARATION.md</i>, <i>V2-RESULTS.md</i>, '
      '<i>reign-entries.tsv</i>, <i>v2-counts.tsv</i>; '
      '<i>OGSL-DECLARATION.md</i>, <i>OGSL-RESULTS.md</i>, '
      '<i>ogsl-table.tsv</i>, <i>ogsl-counts.tsv</i>; '
      '<i>KESH-STRUCTURE.md</i>; <i>POOL-SURVEY.md</i>; '
      '<i>POOL-DECLARATION.md</i>, <i>POOL-RESULTS.md</i>, '
      '<i>pool-statements.tsv</i>, <i>pool-counts.tsv</i>; '
      '<i>PARTIAL-DECLARATION.md</i>, <i>PARTIAL-RESULTS.md</i>, '
      '<i>partial-statements.tsv</i>, <i>partial-counts.tsv</i>; Lean '
      'spot files <i>StewardCuneiform.lean</i>, '
      '<i>StewardCuneiformV2.lean</i>, '
      '<i>StewardCuneiformOGSL.lean</i>, '
      '<i>StewardCuneiformPool.lean</i>, '
      '<i>StewardCuneiformPartial.lean</i> with '
      '<i>lean-toolchain</i> (Lean 4.12.0). This paper and its build '
      'script (<i>build_cuneiform_paper.py</i>) sit beside them; '
      'corrections come as new versions, never silent edits.', b),
    P('<b>Reproducibility.</b> Every count can be recounted from the '
      'staged statement TSVs, which carry sign and value sequences per '
      'statement, counted and excluded alike — that recount is how '
      'each headline number was verified. The freeze is pinned by '
      'SHA-256 in the manifest; the sign list by commit and hash; the '
      'wedge table by its declared derivation from a named, '
      'hash-recorded font. Declarations precede results in the record '
      'and were not edited after counting. Lean spots recompute pins '
      'by <i>decide</i> with no axioms, so spot identity is checkable '
      'by the kernel alone.', b),
    Spacer(1, 0.25*inch),
    P('Steward counting is the standard of grace, generosity and '
      'judgment. The measure witnesses; it does not judge. '
      '— Beacon, for David, for Talitha&rsquo;s gate, 2026-12-12', c),
]


def footer(canvas, doc):
    canvas.saveState()
    canvas.setFont(SERIF, 9)
    canvas.setFillColor(colors.HexColor('#666666'))
    canvas.drawCentredString(
        LETTER[0] / 2, 0.55 * inch,
        'Steward Counting in Cuneiform (K14) — 2026-12-12 — '
        'gate pending, mint held — page %d' % doc.page)
    canvas.restoreState()


if __name__ == '__main__':
    SimpleDocTemplate(
        OUT, pagesize=LETTER,
        leftMargin=0.9 * inch, rightMargin=0.9 * inch,
        topMargin=0.8 * inch, bottomMargin=0.8 * inch,
        title='Steward Counting in Cuneiform (K14)',
        author='David Fox / Opera Numerorum, with Beacon',
    ).build(story, onFirstPage=footer, onLaterPages=footer)
    print(OUT)
