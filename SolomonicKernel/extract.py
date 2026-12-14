#!/usr/bin/env python3
"""Solomonic Kernel extraction (David order 2026-12-14 06:15 PST).
Declaration: DECLARATION.md, fixed before counting. See it for corpus,
units, lexica, prover limit."""
import xml.etree.ElementTree as ET, re, json, collections, hashlib, pathlib

NS = '{http://www.bibletechnologies.net/2003/OSIS/namespace}'
WLC = pathlib.Path('/home/hatch/workspace/vocabulary-work/morphhb-master/wlc')

BOOKS = [  # (key, file, sha-prefix, chapters or None=all, panel)
    ('Prov', 'Prov.xml', '964f99c0', None, 'primary'),
    ('Eccl', 'Eccl.xml', '2dfc858d', None, 'primary'),
    ('Song', 'Song.xml', '5cd6ae36', None, 'primary'),
    ('1Kgs1-11', '1Kgs.xml', '832ba10f', range(1, 12), 'primary'),
    ('2Chr1-9', '2Chr.xml', '507294e8', range(1, 10), 'secondary'),
]

FIELDS = {
    'wisdom': ['2451','2450','998','8394','995','1847','4148','4209','8454','6195','7922','3374'],
    'folly': ['3684','191','6612','3887','3685','200'],
    'heart': ['3820 a','3824'],
    'righteousness': ['6664','6666','6662','4941','3477'],
    'mercy_truth': ['2617','571','7356 b'],
    'wealth_glory': ['6239','6223','2091','3701','3519','1952'],
    'life_death': ['2416','4194','1892'],
    'king': ['4428','4436','3678'],
}
NAMES = {'Solomon':'8010','David':'1732','YHWH':'3068','Yah':'3050',
         'Elohim':'430','Adonai':'136','El':'410','Qohelet':'6953'}
# per-lemma detail for headline lemmas
DETAIL = ['2451','3374','3820 a','3824','1892','4428','8010','3068','430','6953']

def content_segments(attr):
    return [s for s in attr.split('/') if s and s[0].isdigit()]

def parse(key, fname, chap_range):
    path = WLC / fname
    sha = hashlib.sha256(path.read_bytes()).hexdigest()
    tree = ET.parse(path)
    parent = {c: p for p in tree.getroot().iter() for c in p}
    def in_note(el):
        a = el
        while a in parent:
            a = parent[a]
            if a.tag == NS + 'note':
                return True
        return False
    # chapter of each verse/word via osisID on chapter elements
    verses = tokens = 0
    segs = []
    per_chapter = {}
    for ch in tree.getroot().iter(NS + 'chapter'):
        m = re.search(r'\.(\d+)$', ch.get('osisID', ''))
        if not m:
            continue
        cnum = int(m.group(1))
        if chap_range is not None and cnum not in chap_range:
            continue
        cv = ct = 0
        for v in ch.iter(NS + 'verse'):
            if not in_note(v):
                cv += 1
        for w in ch.iter(NS + 'w'):
            if in_note(w):
                continue
            ct += 1
            segs.extend(content_segments(w.get('lemma', '')))
        per_chapter[cnum] = {'verses': cv, 'tokens': ct}
        verses += cv; tokens += ct
    return sha, verses, tokens, collections.Counter(segs), per_chapter

out = {'books': {}}
for key, fname, prefix, chap_range, panel in BOOKS:
    sha, verses, tokens, counter, per_ch = parse(key, fname, chap_range)
    assert sha.startswith(prefix), (key, sha)
    fields = {f: sum(counter.get(l, 0) for l in lems) for f, lems in FIELDS.items()}
    names = {n: counter.get(l, 0) for n, l in NAMES.items()}
    detail = {l: counter.get(l, 0) for l in DETAIL}
    out['books'][key] = {
        'file': fname, 'sha256': sha, 'panel': panel,
        'chapters': len(per_ch), 'verses': verses, 'tokens': tokens,
        'segments': sum(counter.values()), 'distinct_lemmas': len(counter),
        'fields': fields, 'names': names, 'detail': detail,
        'per_chapter': {str(k): v for k, v in sorted(per_ch.items())},
    }
    print(key, panel, 'ch', len(per_ch), 'vv', verses, 'tok', tokens,
          'seg', sum(counter.values()), 'distinct', len(counter))
    print('  fields', fields)
    print('  names', names)
    print('  detail', detail)

prim = [b for b in out['books'].values() if b['panel'] == 'primary']
out['primary_totals'] = {
    'verses': sum(b['verses'] for b in prim),
    'tokens': sum(b['tokens'] for b in prim),
    'segments': sum(b['segments'] for b in prim),
    'fields': {f: sum(b['fields'][f] for b in prim) for f in FIELDS},
    'names': {n: sum(b['names'][n] for b in prim) for n in NAMES},
}
print('PRIMARY', out['primary_totals'])

# Second route: regex over note-stripped XML, headline totals only.
def regex_route(fname, chap_range):
    text = (WLC / fname).read_text(encoding='utf-8')
    text = re.sub(r'<note\b.*?</note>', '', text, flags=re.S)
    # split by chapter osisID
    parts = re.split(r'<chapter osisID="[^"]*\.(\d+)"', text)
    # parts: [pre, chnum, body, chnum, body, ...]
    verses = tokens = 0; counter = collections.Counter()
    for i in range(1, len(parts), 2):
        cnum = int(parts[i]); body = parts[i+1]
        if chap_range is not None and cnum not in chap_range:
            continue
        verses += len(re.findall(r'<verse\b', body))
        for attr in re.findall(r'<w [^>]*lemma="([^"]*)"', body):
            tokens += 1
            counter.update(content_segments(attr))
    return verses, tokens, counter

for key, fname, prefix, chap_range, panel in BOOKS:
    v, t, c = regex_route(fname, chap_range)
    b = out['books'][key]
    assert (v, t) == (b['verses'], b['tokens']), (key, v, t, b['verses'], b['tokens'])
    for f, lems in FIELDS.items():
        assert sum(c.get(l, 0) for l in lems) == b['fields'][f], (key, f)
    for n, l in NAMES.items():
        assert c.get(l, 0) == b['names'][n], (key, n)
    print('second route OK', key)

pathlib.Path(__file__).with_name('solomonic.json').write_text(
    json.dumps(out, indent=1, ensure_ascii=False))
print('wrote solomonic.json')
