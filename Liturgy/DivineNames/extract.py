#!/usr/bin/env python3
"""Divine-name census, whole Psalter (David order 2026-12-13 22:44 PST).

DECLARATION (before counting):
Source: WLC 4.20 Ps.xml via OSHB morphhb, freeze SHA-256
  f8ca52eb40aff5bbcc69f5d9a4e6a668d93a5756d616e233986fa6602abec334
  (same freeze as Acrostics/Superscriptions/Liturgy). WLC text public domain;
  OSHB morphology CC BY 4.0.
Unit: main-text <w> elements only; words inside <note> (ketiv/qere variant
  readings, 70 words) excluded. (Checked: no declared-lexicon count changes
  except one duplicated Tzevaot-a variant in Ps 148.)
Method: OSHB lemma (Strong number) segment match. A word counts once per
  declared lemma segment it carries; inseparable prefixes (l-, b-, m-, k-,
  c-, d-, s-) are separate lemma segments, so prefixed forms (ליהוה,
  באלהים, לאדני ...) count. This is why totals exceed the earlier
  token-prefix panel in Liturgy (which missed prefixed forms).
Declared lexicon (primary panel, 9 names):
  YHWH    3068        יהוה
  Yah     3050        יה (incl. יה of הללו יה, two words in the data)
  Elohim  430         אלהים / אלהי + suffixes (אלהינו, אלהיך, ...)
  Eloah   433         אלוה / אלוהי
  Adonai  136         אדני (form count; referent not adjudicated)
  El      410         אל / אלי / אלים (lemma separates Name from prep. אל)
  Shaddai 7706        שדי
  Elyon   5945 b      עליון as divine title (OSHB sublexeme b)
  Tzevaot 6635 b      צבאות epithet (OSHB sublexeme b; incl. Ps 68:13
                      מלכי צבאות, printed as data gives)
Secondary panels (declared, kept separate, never merged into primary):
  Adon    113         אדון / אדני (incl. Ps 110:1 לאדני, the king)
  Elyon-a 5945 a      עליון adjective (89:28 king; 97:9 YHWH)
  Tzevaot-a 6635 a    צבא/צבאות literal hosts/armies
Books: I 1-41, II 42-72, III 73-89, IV 90-106, V 107-150.
Elohistic section 42-83 reported for reconciliation with Liturgy panel.
Prover limit: counts are of declared lemma data in the frozen file;
  Lean proves arithmetic/relations over the extracted table, not the
  extraction itself. Form counts, not referent theology: אלהים can denote
  other gods (e.g. 82:6, 97:9), אלים likewise; printed, not adjudicated.
"""
import xml.etree.ElementTree as ET, re, json, collections, hashlib, pathlib

SRC = '/home/hatch/workspace/acrostics-work/Ps.xml'
NS = '{http://www.bibletechnologies.net/2003/OSIS/namespace}'
sha = hashlib.sha256(open(SRC, 'rb').read()).hexdigest()
assert sha == 'f8ca52eb40aff5bbcc69f5d9a4e6a668d93a5756d616e233986fa6602abec334', sha

# (key, strong, sublexeme or None)
LEX = [
    ('YHWH', '3068', None), ('Yah', '3050', None), ('Elohim', '430', None),
    ('Eloah', '433', None), ('Adonai', '136', None), ('El', '410', None),
    ('Shaddai', '7706', None), ('Elyon', '5945', 'b'), ('Tzevaot', '6635', 'b'),
    ('Adon', '113', None), ('ElyonA', '5945', 'a'), ('TzevaotA', '6635', 'a'),
]
KEYS = [k for k, _, _ in LEX]
PRIMARY = KEYS[:9]

tree = ET.parse(SRC)
parent = {c: p for p in tree.getroot().iter() for c in p}
def in_note(w):
    a = w
    while a in parent:
        a = parent[a]
        if a.tag == NS + 'note':
            return True
    return False

per_psalm = {n: collections.Counter() for n in range(1, 151)}
forms = collections.defaultdict(collections.Counter)
for ch in tree.getroot().iter(NS + 'chapter'):
    m = re.match(r'Ps\.(\d+)$', ch.get('osisID', ''))
    if not m:
        continue
    n = int(m.group(1))
    for w in ch.iter(NS + 'w'):
        if in_note(w):
            continue
        for seg in w.get('lemma', '').split('/'):
            parts = seg.split()
            if not parts:
                continue
            for key, strong, sub in LEX:
                if parts[0] == strong and (sub is None or (len(parts) > 1 and parts[1] == sub)):
                    per_psalm[n][key] += 1
                    txt = ''.join(c for c in ''.join(w.itertext()) if '\u05d0' <= c <= '\u05ea')
                    forms[key][txt] += 1

BOOKS = [(1, 41), (42, 72), (73, 89), (90, 106), (107, 150)]
def section(lo, hi):
    c = collections.Counter()
    for n in range(lo, hi + 1):
        c.update(per_psalm[n])
    return {k: c[k] for k in KEYS}

out = {
    'source_sha256': sha,
    'keys': KEYS, 'primary': PRIMARY,
    'per_psalm': {str(n): [per_psalm[n][k] for k in KEYS] for n in range(1, 151)},
    'books': [section(lo, hi) for lo, hi in BOOKS],
    'elohistic_42_83': section(42, 83),
    'book1_1_41': section(1, 41),
    'close_90_150': section(90, 150),
    'total': section(1, 150),
    'forms': {k: dict(forms[k].most_common()) for k in KEYS},
}
pathlib.Path('/home/hatch/workspace/divine-names-work/census.json').write_text(
    json.dumps(out, ensure_ascii=False, indent=1))

print('TOTAL', out['total'])
for i, b in enumerate(out['books'], 1):
    print('Book', i, b)
print('Elohistic 42-83', out['elohistic_42_83'])
print('90-150', out['close_90_150'])
# checks
for k in KEYS:
    assert sum(per_psalm[n][k] for n in range(1, 151)) == out['total'][k]
    assert sum(b[k] for b in out['books']) == out['total'][k]
zero = [n for n in range(1, 151) if sum(per_psalm[n][k] for k in PRIMARY) == 0]
print('psalms with zero primary names:', zero)
for k in PRIMARY:
    top = sorted(range(1, 151), key=lambda n: -per_psalm[n][k])[:5]
    print(k, 'top', [(n, per_psalm[n][k]) for n in top],
          'psalms containing:', sum(1 for n in range(1, 151) if per_psalm[n][k] > 0))
print('forms', json.dumps(out['forms'], ensure_ascii=False))
