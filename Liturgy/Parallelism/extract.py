#!/usr/bin/env python3
"""Parallelism colon length symmetry — DECLARATION BEFORE COUNTING
(2026-12-13, David order 23:00 PST).

Source: WLC 4.20 Ps.xml freeze SHA-256
  f8ca52eb40aff5bbcc69f5d9a4e6a668d93a5756d616e233986fa6602abec334
(same freeze as Acrostics/Superscriptions/Liturgy/DivineNames/Extremes/
Vocabulary), public-domain text, parsed directly from Ps.xml
(path overridable by argv[1]).

Declared method (fixed before counts are read):
- Token: main-text <w> element; words inside <note> (ketiv/qere
  variants) excluded. Maqqef is a <seg> between <w> elements, so
  maqqef-joined words are separate tokens (declared grain, as Extremes).
- SUPERSCRIPTION SEPARATED (primary panel = BODY only): boundary is the
  <note>KJV:Ps.n.1</note> marker position, as Inclusio; tokens before it
  are title, after it body. A verse wholly title contributes no body
  verse. Secondary panel (never merged): all tokens, title included.
- COLON SPLITTING: a body verse is BISECTED iff exactly one token bears
  etnahta (U+0591, the atnach) and it is not the final token; colon 1 =
  tokens up to and including the etnahta token, colon 2 = the rest.
  Verses with no etnahta, or etnahta final, are counted in their own
  categories, never forced into pairs. (In the poetic accent system of
  Psalms etnahta is a principal disjunctive; ole we-yored ranks above
  it — see tricolon proxy. The accent division is the Masoretic reading
  division, declared as the splitting rule, not claimed as original
  compositional cola.)
- Symmetry measures over bisected verses, colon lengths (a, b) in tokens:
  |a-b| distribution; equal / within 1 / within 2; first longer vs
  second longer; mean lengths; most common (a,b) pairs; qinah-shaped
  3+2 and reverse 2+3; balanced 2+2, 3+3, 4+4; per-book table
  (I 1-41, II 42-72, III 73-89, IV 90-106, V 107-150).
- TRICOLON PROXY (secondary, separate): bisected verses also bearing
  exactly one ole (U+05AB) before the etnahta split colon 1 at the ole
  token, giving three lengths; distribution and spread reported.
  Ole position relative to etnahta is itself counted.
- No-etnahta body verses: length distribution reported, not paired.

HONEST LIMIT: semantic parallelism (synonymous / antithetic / synthetic)
is NOT proved or classified here. Length symmetry of accent-divided cola
is a measurable proxy only; token count is not stress count or syllable
count, and the Masoretic accents are a received reading tradition, not
direct evidence of the poets' meter. Lean proves arithmetic over the
extracted tables, not the extraction. No axiom, no sorry.
"""
import json, collections, hashlib, sys
import xml.etree.ElementTree as ET

PATH = sys.argv[1] if len(sys.argv) > 1 else '/home/hatch/workspace/acrostics-work/Ps.xml'
raw = open(PATH, 'rb').read()
sha = hashlib.sha256(raw).hexdigest()
assert sha == 'f8ca52eb40aff5bbcc69f5d9a4e6a668d93a5756d616e233986fa6602abec334', sha
root = ET.fromstring(raw)
def tag(e): return e.tag.split('}')[-1]

ETNAHTA, OLE = '\u0591', '\u05ab'
verses = []  # (psalm, osisID, body token texts, all token texts)
for ch in root.iter():
    if tag(ch) != 'chapter':
        continue
    n = int(ch.get('osisID').split('.')[1])
    has_marker = any(tag(e) == 'note' and (e.text or '').strip() == f'KJV:Ps.{n}.1'
                     for v in ch if tag(v) == 'verse' for e in v)
    in_body = not has_marker
    for v in ch:
        if tag(v) != 'verse':
            continue
        body, all_ = [], []
        for e in v:
            if tag(e) == 'note':
                if (e.text or '').strip() == f'KJV:Ps.{n}.1':
                    in_body = True
                continue
            if tag(e) == 'w':
                all_.append(e.text or '')
                if in_body:
                    body.append(e.text or '')
        verses.append((n, v.get('osisID'), body, all_))

def panel(idx):
    cats = collections.Counter()
    pairs = []  # (a, b, psalm, osisID)
    noet_lens = []
    ole_pos = collections.Counter()
    tri = []
    for p, vid, body, all_ in verses:
        toks = body if idx == 2 else all_
        if not toks:
            cats['empty'] += 1
            continue
        ei = [j for j, w in enumerate(toks) if ETNAHTA in w]
        if len(ei) == 0:
            cats['no_etnahta'] += 1
            noet_lens.append(len(toks))
            continue
        if len(ei) > 1:
            cats['multi_etnahta'] += 1
            continue
        if ei[0] == len(toks) - 1:
            cats['etnahta_final'] += 1
            continue
        cats['bisected'] += 1
        a, b = ei[0] + 1, len(toks) - ei[0] - 1
        pairs.append((a, b, p, vid))
        oi = [j for j, w in enumerate(toks) if OLE in w]
        if not oi:
            ole_pos['no_ole'] += 1
        elif len(oi) == 1 and oi[0] < ei[0]:
            ole_pos['ole_in_first'] += 1
            tri.append((oi[0] + 1, ei[0] - oi[0], b, vid))
        elif len(oi) == 1 and oi[0] > ei[0]:
            ole_pos['ole_in_second'] += 1
        elif len(oi) == 1:
            ole_pos['ole_same_token'] += 1
        else:
            ole_pos['multi_ole'] += 1
    diff = collections.Counter(abs(a - b) for a, b, _, _ in pairs)
    books = []
    for lo, hi in [(1, 41), (42, 72), (73, 89), (90, 106), (107, 150)]:
        pp = [(a, b) for a, b, p, _ in pairs if lo <= p <= hi]
        books.append({
            'range': [lo, hi], 'bisected': len(pp),
            'equal': sum(a == b for a, b in pp),
            'within1': sum(abs(a - b) <= 1 for a, b in pp),
            'first_longer': sum(a > b for a, b in pp),
            'second_longer': sum(b > a for a, b in pp),
            'sum_a': sum(a for a, b in pp), 'sum_b': sum(b for a, b in pp),
        })
    pair_counts = collections.Counter((a, b) for a, b, _, _ in pairs)
    return {
        'categories': dict(cats),
        'bisected': len(pairs),
        'diff_distribution': [[d, diff[d]] for d in sorted(diff)],
        'equal': sum(a == b for a, b, _, _ in pairs),
        'within1': sum(abs(a - b) <= 1 for a, b, _, _ in pairs),
        'within2': sum(abs(a - b) <= 2 for a, b, _, _ in pairs),
        'first_longer': sum(a > b for a, b, _, _ in pairs),
        'second_longer': sum(b > a for a, b, _, _ in pairs),
        'sum_a': sum(a for a, b, _, _ in pairs),
        'sum_b': sum(b for a, b, _, _ in pairs),
        'top_pairs': [[list(k), v] for k, v in pair_counts.most_common(12)],
        'qinah_3_2': pair_counts[(3, 2)], 'reverse_2_3': pair_counts[(2, 3)],
        'balanced': {f'{k}+{k}': pair_counts[(k, k)] for k in (2, 3, 4, 5)},
        'books': books,
        'most_asymmetric': [list(x) for x in sorted(pairs, key=lambda z: (-abs(z[0] - z[1]), z[3]))[:8]],
        'no_etnahta_lengths': [[d, c] for d, c in sorted(collections.Counter(noet_lens).items())],
        'ole_position': dict(ole_pos),
        'tricolon_proxy': {
            'count': len(tri),
            'top': [[list(k), v] for k, v in
                    collections.Counter((x, y, z) for x, y, z, _ in tri).most_common(10)],
            'sums': [sum(t[k] for t in tri) for k in range(3)],
            'all_equal': sum(x == y == z for x, y, z, _ in tri),
            'spread_le1': sum(max(x, y, z) - min(x, y, z) <= 1 for x, y, z, _ in tri),
        },
    }

out = {
    'source_sha256': sha,
    'verses': len(verses),
    'body_tokens': sum(len(b) for _, _, b, _ in verses),
    'all_tokens': sum(len(a) for _, _, _, a in verses),
    'primary_body': panel(2),
    'secondary_all_tokens': panel(3),
}
# closure checks
pb = out['primary_body']
assert sum(pb['categories'].values()) == len(verses)
assert sum(c for _, c in pb['diff_distribution']) == pb['bisected']
assert pb['equal'] + pb['first_longer'] + pb['second_longer'] == pb['bisected']
assert sum(bk['bisected'] for bk in pb['books']) == pb['bisected']
assert sum(bk['sum_a'] for bk in pb['books']) == pb['sum_a']
print(json.dumps(out, indent=1, ensure_ascii=False))
