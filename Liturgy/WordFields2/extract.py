#!/usr/bin/env python3
"""Psalter word-field census II (David order 2026-12-13 23:17 PST).

DECLARATION:
Source: WLC 4.20 Ps.xml via OSHB morphhb, freeze SHA-256
  f8ca52eb40aff5bbcc69f5d9a4e6a668d93a5756d616e233986fa6602abec334
  (same freeze as WordFields/DivineNames/Vocabulary). WLC text public
  domain; OSHB morphology CC BY 4.0.
Unit: token = main-text <w> element (note words, ketiv/qere variants,
  excluded); superscription in verse 1 included (primary panel, as
  WordFields/Extremes/Vocabulary).
Lemma grain: content-lemma segment of the OSHB lemma attribute, full
  segment string as identity (homograph subletter kept).
Fields (declared segment lists, Strong number + subletter):
  Sheol/death: 7585 sheol, 4194 mavet (death), 4191 mut (die),
    4192 met (dead), 7845 shachat (pit/corruption), 953 a bor (pit),
    11 avaddon (destruction/Abaddon).
  Temple/sacrifice: 1964 hekhal (temple/palace), 4720 miqdash
    (sanctuary), 2077 zevach (sacrifice), 2076 zavach (sacrifice,
    verb), 5930 a olah (burnt offering), 4503 minchah (offering),
    4196 mizbeach (altar), 3548 kohen (priest).
  Nations/peoples: 1471 a goy (nation), 5971 a am (people),
    3816 leom (people/nation).
  Body/heart/soul: 3820 a lev (heart), 3824 levav (heart),
    5315 nefesh (soul/life), 7307 ruach (spirit/wind/breath),
    1320 basar (flesh), 3027 yad (hand), 5869 a ayin (eye),
    6310 peh (mouth).
  Creation/sea/mountains: 1254 a bara (create), 8064 shamayim
    (heavens), 776 erets (earth/land), 3220 yam (sea), 2022 har
    (mountain), 8415 tehom (deep), 4325 mayim (waters),
    8121 shemesh (sun), 3394 yareach (moon), 3556 kokhav (star),
    5104 nahar (river), 4057 b midbar (wilderness),
    6086 ets (tree/wood).
Secondary panels (counted, NEVER merged):
  bayit: 1004 b (house; temple sense not adjudicated);
  asah: 6213 a (make/do; creation sense not adjudicated);
  chayyim-family: 2416 a/c/d/e (life/living, all subletters);
  adam/ish: 120 + 376 (man/human, generic).
Books: I 1-41, II 42-72, III 73-89, IV 90-106, V 107-150.
Measures: per-psalm and per-book field counts; components; psalms
  carrying; densest psalm per field (raw, attainers exact);
  co-occurrence; all-five and no-field sets.
Prover limit: Lean proves relations over the extracted tables, not
  the extraction. A field is a declared lemma list, not a claim every
  occurrence carries the field's sense (am can be Israel, hekhal a
  palace, ruach wind, erets land, yad power).
"""
import xml.etree.ElementTree as ET, re, json, collections, hashlib, os, pathlib

NS = '{http://www.bibletechnologies.net/2003/OSIS/namespace}'
SHA = 'f8ca52eb40aff5bbcc69f5d9a4e6a668d93a5756d616e233986fa6602abec334'
candidates = [os.environ.get('PS_XML', ''),
              '/home/hatch/workspace/wordfields2-work/Ps.xml',
              '/home/hatch/workspace/acrostics-work/Ps.xml',
              str(pathlib.Path(__file__).parent / 'Ps.xml')]
PS = next(pathlib.Path(c) for c in candidates
          if c and pathlib.Path(c).exists()
          and hashlib.sha256(pathlib.Path(c).read_bytes()).hexdigest() == SHA)

FIELDS = [
    ('sheol', 'Sheol/death',
     ['7585', '4194', '4191', '4192', '7845', '953 a', '11']),
    ('temple', 'Temple/sacrifice',
     ['1964', '4720', '2077', '2076', '5930 a', '4503', '4196', '3548']),
    ('nations', 'Nations/peoples', ['1471 a', '5971 a', '3816']),
    ('body', 'Body/heart/soul',
     ['3820 a', '3824', '5315', '7307', '1320', '3027', '5869 a', '6310']),
    ('creation', 'Creation/sea/mountains',
     ['1254 a', '8064', '776', '3220', '2022', '8415', '4325',
      '8121', '3394', '3556', '5104', '4057 b', '6086']),
]
SECONDARY = [
    ('bayit', ['1004 b']),
    ('asah', ['6213 a']),
    ('chayyim', ['2416 a', '2416 c', '2416 d', '2416 e']),
    ('adam_ish', ['120', '376']),
]
NF = len(FIELDS)
seg_field = {seg: i for i, (_, _, segs) in enumerate(FIELDS) for seg in segs}
seg_secondary = {seg: name for name, segs in SECONDARY for seg in segs}
assert not (set(seg_field) & set(seg_secondary))

def content_segments(lemma_attr):
    return [seg for seg in lemma_attr.split('/')
            if seg and seg[0].isdigit()]

tree = ET.parse(PS)
parent = {c: p for p in tree.getroot().iter() for c in p}
def in_note(w):
    a = w
    while a in parent:
        a = parent[a]
        if a.tag == NS + 'note':
            return True
    return False

per_psalm, tokens = {}, {}
components = collections.Counter()
for ch in tree.getroot().iter(NS + 'chapter'):
    m = re.match(r'Ps\.(\d+)$', ch.get('osisID', ''))
    if not m:
        continue
    n = int(m.group(1))
    counts, ntok = [0] * NF, 0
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

raw = PS.read_text(encoding='utf-8')
raw_nonote = re.sub(r'<note\b.*?</note>', '', raw, flags=re.S)
chunks = re.split(r'<chapter osisID="Ps\.(\d+)"', raw_nonote)
route2 = {}
for i in range(1, len(chunks), 2):
    n = int(chunks[i])
    body = chunks[i + 1].split('</chapter>')[0]
    counts = [0] * NF
    for lemma in re.findall(r'<w [^>]*lemma="([^"]*)"', body):
        for seg in content_segments(lemma):
            if seg in seg_field:
                counts[seg_field[seg]] += 1
    route2[n] = counts
assert route2 == per_psalm, 'route 2 disagrees'

BOOKS = [(1, 41), (42, 72), (73, 89), (90, 106), (107, 150)]
rows = [(n, *per_psalm[n]) for n in range(1, 151)]
book_rows = [(bi + 1, *[sum(per_psalm[n][f] for n in range(a, b + 1))
                         for f in range(NF)])
             for bi, (a, b) in enumerate(BOOKS)]
totals = [sum(per_psalm[n][f] for n in range(1, 151)) for f in range(NF)]
for f in range(NF):
    assert sum(br[f + 1] for br in book_rows) == totals[f]
    assert sum(components[s] for s in FIELDS[f][2]) == totals[f]

carrying = [sum(1 for n in range(1, 151) if per_psalm[n][f] > 0)
            for f in range(NF)]
densest = []
for f in range(NF):
    mx = max(per_psalm[n][f] for n in range(1, 151))
    densest.append((mx, [n for n in range(1, 151) if per_psalm[n][f] == mx]))
cooccur = {}
for i in range(NF):
    for j in range(i + 1, NF):
        cooccur[f'{FIELDS[i][0]}+{FIELDS[j][0]}'] = sum(
            1 for n in range(1, 151)
            if per_psalm[n][i] > 0 and per_psalm[n][j] > 0)
all_five = [n for n in range(1, 151)
            if all(per_psalm[n][f] > 0 for f in range(NF))]
none = [n for n in range(1, 151)
        if all(per_psalm[n][f] == 0 for f in range(NF))]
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
    'rows_psalm_sheol_temple_nations_body_creation': rows,
    'book_rows': book_rows,
    'cooccurrence_psalms': cooccur,
    'all_five_fields_psalms': all_five,
    'no_field_psalms': none,
    'tokens_total': sum(tokens.values()),
}
here = pathlib.Path(__file__).parent
(here / 'wordfields2.json').write_text(json.dumps(out, indent=1))

def lean_rows(name, rs):
    body = '\n  ,'.join('(' + ','.join(str(x) for x in r) + ')' for r in rs)
    return (f'def {name} : List (Nat × Nat × Nat × Nat × Nat × Nat) :=\n'
            f'  [{body}]\n')

comp_defs = []
for i, (k, lab, segs) in enumerate(FIELDS):
    body = ', '.join(f'("{s}", {components[s]})' for s in segs)
    comp_defs.append(f'def components_{k} : List (String × Nat) := [{body}]')

col = {0: '·.2.1', 1: '·.2.2.1', 2: '·.2.2.2.1',
       3: '·.2.2.2.2.1', 4: '·.2.2.2.2.2'}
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
    f'theorem all_five_fields : (table.filter (fun r => 0 < r.2.1 ∧'
    f' 0 < r.2.2.1 ∧ 0 < r.2.2.2.1 ∧ 0 < r.2.2.2.2.1 ∧'
    f' 0 < r.2.2.2.2.2)).map (·.1) = {all_five} := by decide',
    f'theorem no_field : (table.filter (fun r => r.2.1 = 0 ∧ r.2.2.1 = 0 ∧'
    f' r.2.2.2.1 = 0 ∧ r.2.2.2.2.1 = 0 ∧ r.2.2.2.2.2 = 0)).map (·.1)'
    f' = {none} := by decide',
]

lean = f'''/-
Psalter word-field census II (David order 2026-12-13 23:17 PST).
Declaration in extract.py: WLC 4.20 Ps.xml freeze f8ca52eb...ec334 via OSHB;
lemma grain = content-lemma segment of the OSHB lemma attribute (full segment
string, homograph subletter kept); superscription in verse 1 included; note
words excluded. Fields are declared segment lists (see extract.py); secondary
panels (bayit/asah/chayyim/adam_ish) are never merged and are not in this
table. Table columns: (psalm, sheol, temple, nations, body, creation).
Prover limit: theorems are over the extracted tables/component lists, not the
extraction; lemma senses are OSHB's analysis, not adjudicated here.
No axiom, no sorry.
-/
set_option maxRecDepth 16384

{lean_rows('table', rows)}
{lean_rows('bookTable', book_rows)}
{chr(10).join(comp_defs)}

{chr(10).join(theorems)}

#print axioms creation_sum
#print axioms body_densest_attainers
'''
(here / 'WordFields2.lean').write_text(lean)

print('totals', dict(zip([k for k, _, _ in FIELDS], totals)))
print('carrying', dict(zip([k for k, _, _ in FIELDS], carrying)))
print('book_rows', book_rows)
print('components', {s: components[s] for _, _, segs in FIELDS for s in segs})
print('secondary', secondary_totals,
      {s: components[s] for _, segs in SECONDARY for s in segs})
print('densest', densest)
print('cooccur', cooccur)
print('all_five', all_five, 'none', none)
for f in range(NF):
    ranked = sorted(((per_psalm[n][f], n) for n in range(1, 151)),
                    reverse=True)[:8]
    print(FIELDS[f][0], 'top', ranked)
