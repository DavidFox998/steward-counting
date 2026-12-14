#!/usr/bin/env python3
"""Psalter word-field census (David order 2026-12-13 23:00 PST).

DECLARATION (fixed before counting):
Source: WLC 4.20 Ps.xml via OSHB morphhb, freeze SHA-256
  f8ca52eb40aff5bbcc69f5d9a4e6a668d93a5756d616e233986fa6602abec334
  (same freeze as Acrostics/Superscriptions/Liturgy/DivineNames/
  Extremes/Vocabulary). WLC text public domain; OSHB morphology
  CC BY 4.0.
Unit: token = main-text <w> element (words inside <note>, ketiv/qere
  variants, excluded — same rule as DivineNames/Extremes/Vocabulary;
  maqqef is a <seg> between <w> elements). Superscription included
  where it stands in verse 1 (primary panel, as Extremes/Vocabulary).
Lemma grain: content-lemma segment of the OSHB lemma attribute, full
  segment string as identity (homograph subletter kept, as
  DivineNames/Vocabulary primary). Field membership is by declared
  segment list below, fixed before counting; subletter distinctions
  are OSHB's and are load-bearing where noted.
Fields (declared segment lists, Strong number + subletter):
  Zion/Jerusalem: 6726 Tsiyon, 3389 Yerushalayim.
  King/anointed: 4427 a malak (reign, verb), 4428 melek (king),
    4467 mamlakah (kingdom), 4886 mashach (anoint, verb),
    4899 mashiach (anointed).
  Enemy: 341 oyeb (enemy), 8130 sane (hate/hater),
    6862 c tsar (adversary; 6862 b = narrow/distress, EXCLUDED),
    6887 d tsorer (adversary participle; 6887 b = be in distress,
    EXCLUDED), 7854 satan (adversary).
  Righteousness: 6662 tsaddiq (righteous), 6663 tsadaq (be righteous,
    verb), 6664 tsedeq (righteousness), 6666 tsedaqah (righteousness).
  Mercy/hesed: 2617 a hesed (steadfast love; 2617 b would be
    reproach, absent), 2603 a chanan (be gracious, verb),
    2587 channun (gracious), 7349 rachum (merciful),
    7355 racham (have compassion, verb),
    7356 b rachamim (compassion; 7356 a = womb, EXCLUDED).
  Torah (strict): 8451 torah, 5713 b edut (testimonies; 5713 a =
    congregation, EXCLUDED), 5715 edut, 6490 piqqudim (precepts),
    4687 mitzvah (commandment), 2706 choq (statute),
    2708 chuqqah (statute), 4941 mishpat (judgment/ordinance).
Secondary panels (counted, NEVER merged into the fields above):
  word: 1697 dabar, 565 a imrah (the generic "word" pair of the
    Psalm 119 eight; sense not adjudicated outside 119);
  emet: 571 (truth/faithfulness, hesed's usual partner);
  yashar: 3477 (upright); rasha: 7563 (wicked);
  distress: 6862 b + 6887 b (the excluded tsar homographs).
Books: I 1-41, II 42-72, III 73-89, IV 90-106, V 107-150.
Measures: per-psalm and per-book field counts; component counts;
  psalms carrying each field; densest psalm per field (raw count,
  attainers exact); field co-occurrence counts.
Prover limit: Lean proves relations over the extracted per-psalm
  table, book table, and component lists, not the extraction.
  Lemma identity and subletter senses are OSHB's analysis, not
  adjudicated here; a field is a declared lemma list, not a claim
  that every occurrence carries the field's sense (e.g. melek can
  name foreign kings, mishpat can be a lawsuit).
"""
import xml.etree.ElementTree as ET, re, json, collections, hashlib, os, pathlib

NS = '{http://www.bibletechnologies.net/2003/OSIS/namespace}'
SHA = 'f8ca52eb40aff5bbcc69f5d9a4e6a668d93a5756d616e233986fa6602abec334'
candidates = [os.environ.get('PS_XML', ''),
              '/home/hatch/workspace/wordfields-work/Ps.xml',
              '/home/hatch/workspace/acrostics-work/Ps.xml',
              str(pathlib.Path(__file__).parent / 'Ps.xml')]
PS = next(pathlib.Path(c) for c in candidates
          if c and pathlib.Path(c).exists()
          and hashlib.sha256(pathlib.Path(c).read_bytes()).hexdigest() == SHA)

FIELDS = [
    ('zion', 'Zion/Jerusalem', ['6726', '3389']),
    ('king', 'King/anointed', ['4427 a', '4428', '4467', '4886', '4899']),
    ('enemy', 'Enemy', ['341', '8130', '6862 c', '6887 d', '7854']),
    ('righteousness', 'Righteousness', ['6662', '6663', '6664', '6666']),
    ('mercy', 'Mercy/hesed',
     ['2617 a', '2603 a', '2587', '7349', '7355', '7356 b']),
    ('torah', 'Torah (strict)',
     ['8451', '5713 b', '5715', '6490', '4687', '2706', '2708', '4941']),
]
SECONDARY = [
    ('word', ['1697', '565 a']),
    ('emet', ['571']),
    ('yashar', ['3477']),
    ('rasha', ['7563']),
    ('distress', ['6862 b', '6887 b']),
]
seg_field = {seg: i for i, (_, _, segs) in enumerate(FIELDS) for seg in segs}
seg_secondary = {seg: name for name, segs in SECONDARY for seg in segs}
assert not (set(seg_field) & set(seg_secondary))

def content_segments(lemma_attr):
    return [seg for seg in lemma_attr.split('/')
            if seg and seg[0].isdigit()]

# --- route 1: ElementTree ---
tree = ET.parse(PS)
parent = {c: p for p in tree.getroot().iter() for c in p}
def in_note(w):
    a = w
    while a in parent:
        a = parent[a]
        if a.tag == NS + 'note':
            return True
    return False

per_psalm = {}          # n -> [6 field counts]
components = collections.Counter()   # segment -> count (fields+secondary)
tokens = {}
for ch in tree.getroot().iter(NS + 'chapter'):
    m = re.match(r'Ps\.(\d+)$', ch.get('osisID', ''))
    if not m:
        continue
    n = int(m.group(1))
    counts = [0] * 6
    ntok = 0
    for w in ch.iter(NS + 'w'):
        if in_note(w):
            continue
        ntok += 1
        for seg in content_segments(w.get('lemma', '')):
            if seg in seg_field:
                counts[seg_field[seg]] += 1
                components[seg] += 1
            elif seg in seg_secondary:
                components[seg] += 1
    per_psalm[n], tokens[n] = counts, ntok
assert sorted(per_psalm) == list(range(1, 151))
assert sum(tokens.values()) == 19587, sum(tokens.values())

# --- route 2: regex over raw text, note spans stripped ---
raw = PS.read_text(encoding='utf-8')
raw_nonote = re.sub(r'<note\b.*?</note>', '', raw, flags=re.S)
chunks = re.split(r'<chapter osisID="Ps\.(\d+)"', raw_nonote)
route2 = {}
for i in range(1, len(chunks), 2):
    n = int(chunks[i])
    body = chunks[i + 1].split('</chapter>')[0]
    counts = [0] * 6
    for lemma in re.findall(r'<w [^>]*lemma="([^"]*)"', body):
        for seg in content_segments(lemma):
            if seg in seg_field:
                counts[seg_field[seg]] += 1
    route2[n] = counts
assert route2 == per_psalm, 'route 2 disagrees'

BOOKS = [(1, 41), (42, 72), (73, 89), (90, 106), (107, 150)]
rows = [(n, *per_psalm[n]) for n in range(1, 151)]
book_rows = []
for bi, (a, b) in enumerate(BOOKS):
    book_rows.append((bi + 1, *[sum(per_psalm[n][f] for n in range(a, b + 1))
                                 for f in range(6)]))
totals = [sum(per_psalm[n][f] for n in range(1, 151)) for f in range(6)]
for f in range(6):
    assert sum(br[f + 1] for br in book_rows) == totals[f]
    assert sum(components[s] for s in FIELDS[f][2]) == totals[f]

carrying = [sum(1 for n in range(1, 151) if per_psalm[n][f] > 0)
            for f in range(6)]
densest = []
for f in range(6):
    mx = max(per_psalm[n][f] for n in range(1, 151))
    densest.append((mx, [n for n in range(1, 151) if per_psalm[n][f] == mx]))
cooccur = {}
for i in range(6):
    for j in range(i + 1, 6):
        cooccur[f'{FIELDS[i][0]}+{FIELDS[j][0]}'] = sum(
            1 for n in range(1, 151)
            if per_psalm[n][i] > 0 and per_psalm[n][j] > 0)
all_six = [n for n in range(1, 151) if all(per_psalm[n][f] > 0 for f in range(6))]
none = [n for n in range(1, 151) if all(per_psalm[n][f] == 0 for f in range(6))]
secondary_totals = {name: sum(components[s] for s in segs)
                    for name, segs in SECONDARY}

out = {
    'source_sha256': SHA,
    'fields': [{'key': k, 'label': lab, 'segments': segs,
                'components': {s: components[s] for s in segs},
                'total': totals[i], 'psalms_carrying': carrying[i],
                'densest_count': densest[i][0],
                'densest_psalms': densest[i][1]}
               for i, (k, lab, segs) in enumerate(FIELDS)],
    'secondary_never_merged': {
        name: {'segments': segs,
               'components': {s: components[s] for s in segs},
               'total': secondary_totals[name]} for name, segs in SECONDARY},
    'rows_psalm_zion_king_enemy_righteousness_mercy_torah': rows,
    'book_rows': book_rows,
    'cooccurrence_psalms': cooccur,
    'all_six_fields_psalms': all_six,
    'no_field_psalms': none,
    'tokens_total': sum(tokens.values()),
}
here = pathlib.Path(__file__).parent
(here / 'wordfields.json').write_text(json.dumps(out, indent=1))

# --- generate Lean (no hand transcription) ---
def lean_rows(name, rs):
    body = '\n  ,'.join('(' + ','.join(str(x) for x in r) + ')' for r in rs)
    return (f'def {name} : List (Nat × Nat × Nat × Nat × Nat × Nat × Nat) :=\n'
            f'  [{body}]\n')

comp_defs = []
for i, (k, lab, segs) in enumerate(FIELDS):
    body = ', '.join(f'("{s}", {components[s]})' for s in segs)
    comp_defs.append(f'def components_{k} : List (String × Nat) := [{body}]')

col = {0: '·.2.1', 1: '·.2.2.1', 2: '·.2.2.2.1',
       3: '·.2.2.2.2.1', 4: '·.2.2.2.2.2.1', 5: '·.2.2.2.2.2.2'}
theorems = ['theorem table_length : table.length = 150 := by decide',
            'theorem book_table_length : bookTable.length = 5 := by decide']
for i, (k, lab, segs) in enumerate(FIELDS):
    theorems += [
        f'theorem {k}_sum : (table.map ({col[i]})).foldl (· + ·) 0'
        f' = {totals[i]} := by decide',
        f'theorem {k}_book_sum : (bookTable.map ({col[i]})).foldl (· + ·) 0'
        f' = {totals[i]} := by decide',
        f'theorem {k}_components_sum :'
        f' (components_{k}.map (·.2)).foldl (· + ·) 0 = {totals[i]}'
        f' := by decide',
        f'theorem {k}_carrying :'
        f' (table.filter (fun r => 0 < {col[i].replace("·", "r")})).length'
        f' = {carrying[i]} := by decide',
        f'theorem {k}_densest : ∀ r ∈ table,'
        f' {col[i].replace("·", "r")} ≤ {densest[i][0]} := by decide',
        f'theorem {k}_densest_attainers :'
        f' (table.filter (fun r => {col[i].replace("·", "r")}'
        f' = {densest[i][0]})).map (·.1)'
        f' = {densest[i][1]} := by decide',
    ]
theorems += [
    f'theorem all_six_fields : (table.filter (fun r => 0 < r.2.1 ∧'
    f' 0 < r.2.2.1 ∧ 0 < r.2.2.2.1 ∧ 0 < r.2.2.2.2.1 ∧'
    f' 0 < r.2.2.2.2.2.1 ∧ 0 < r.2.2.2.2.2.2)).map (·.1)'
    f' = {all_six} := by decide',
    f'theorem no_field : (table.filter (fun r => r.2.1 = 0 ∧ r.2.2.1 = 0 ∧'
    f' r.2.2.2.1 = 0 ∧ r.2.2.2.2.1 = 0 ∧ r.2.2.2.2.2.1 = 0 ∧'
    f' r.2.2.2.2.2.2 = 0)).map (·.1) = {none} := by decide',
]

lean = f'''/-
Psalter word-field census (David order 2026-12-13 23:00 PST).
Declaration in extract.py: WLC 4.20 Ps.xml freeze f8ca52eb...ec334 via OSHB;
lemma grain = content-lemma segment of the OSHB lemma attribute (full segment
string, homograph subletter kept); superscription in verse 1 included; note
words excluded. Fields are declared segment lists (see extract.py); secondary
panels (word/emet/yashar/rasha/distress) are never merged and are not in this
table. Table columns: (psalm, zion, king, enemy, righteousness, mercy, torah).
Prover limit: theorems are over the extracted tables/component lists, not the
extraction; lemma senses are OSHB's analysis, not adjudicated here.
No axiom, no sorry.
-/
set_option maxRecDepth 16384

{lean_rows('table', rows)}
{lean_rows('bookTable', book_rows)}
{chr(10).join(comp_defs)}

{chr(10).join(theorems)}

#print axioms torah_sum
#print axioms mercy_densest_attainers
'''
(here / 'WordFields.lean').write_text(lean)

print('totals', dict(zip([k for k, _, _ in FIELDS], totals)))
print('carrying', dict(zip([k for k, _, _ in FIELDS], carrying)))
print('book_rows', book_rows)
print('components', {s: components[s] for _, _, segs in FIELDS for s in segs})
print('secondary', secondary_totals,
      {s: components[s] for _, segs in SECONDARY for s in segs})
print('densest', densest)
print('cooccur', cooccur)
print('all_six', all_six, 'none', none)
for n in (1, 2, 18, 23, 51, 68, 78, 89, 119, 122, 136, 150):
    print('ps', n, per_psalm[n])
