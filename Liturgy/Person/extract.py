#!/usr/bin/env python3
"""Psalter person census (David order 2026-12-13 23:17 PST).

DECLARATION (fixed before counting):
Source: WLC 4.20 Ps.xml via OSHB morphhb, freeze SHA-256
  f8ca52eb40aff5bbcc69f5d9a4e6a668d93a5756d616e233986fa6602abec334
  (same freeze as Acrostics/Liturgy/DivineNames/Vocabulary).
  WLC text public domain; OSHB morphology CC BY 4.0.
Unit: token = main-text <w> element (words inside <note>, ketiv/qere
  variants, excluded — same rule as DivineNames/Extremes/Vocabulary).
  Superscription included where it stands in verse 1.
Morphology segments: the OSHB morph attribute is '/'-separated; a
  leading 'H' (Hebrew language tag) on the first segment is stripped.
Three first-person channels, counted separately, never silently merged:
  (1) independent pronouns: segment Pp1cs / Pp1cp;
  (2) pronominal suffixes: segment Sp1cs / Sp1cp (on nouns, verbs,
      prepositions, particles — wherever OSHB segments one);
  (3) finite-verb person: segment V<stem><conj>1cs / 1cp, conj in
      p (perfect), q (sequential perfect), i (imperfect), w (wayyiqtol),
      h (cohortative), j (jussive), v (imperative, 2nd person only).
      Participles (r/s) and infinitives (c/a) carry no person and are
      excluded from channel (3); a participle's suffix still counts in (2).
Marker total per psalm = sum of the three channels (declared sum; one
  token may contribute in two channels, e.g. a 1cs verb with a suffix —
  the suffix there is normally another person, but the sum is of
  markers, not tokens, and is labeled so).
Secondary context panel (never merged into first-person totals):
  all-person totals for pronouns / suffixes / finite verbs, 1/2/3 x s/p.
Books: I 1-41, II 42-72, III 73-89, IV 90-106, V 107-150.
Genre: the declared primary-genre partition of Liturgy/Genre
  (commit 434a4b0d), tradition-labeled, reproduced below.
Voice classes per psalm (declared thresholds on marker totals):
  singular-only (1cp markers = 0, 1cs > 0), plural-only (converse),
  mixed (both > 0), neither (both = 0); singular-dominant = 1cs >= 4x
  1cp among mixed; plural-dominant = 1cp > 1cs among mixed.
Density: first-person markers per token, ranked by exact
  cross-multiplication; decimals display only.
Prover limit: Lean proves census relations over the extracted per-psalm
  table, book table, and genre table, not the extraction itself.
  Person is OSHB's morphological analysis; referent (who the "I" is)
  is not adjudicated — morphology counts voice, not identity.
"""
import xml.etree.ElementTree as ET, re, json, collections, hashlib, pathlib
from fractions import Fraction

NS = '{http://www.bibletechnologies.net/2003/OSIS/namespace}'
PS = pathlib.Path('/home/hatch/workspace/acrostics-work/Ps.xml')
sha = hashlib.sha256(PS.read_bytes()).hexdigest()
assert sha == 'f8ca52eb40aff5bbcc69f5d9a4e6a668d93a5756d616e233986fa6602abec334', sha

GENRES = {
 'lament': [3,5,6,7,10,12,13,17,22,25,26,28,31,35,38,39,41,42,43,44,51,52,54,55,56,57,58,59,60,61,63,64,69,70,71,74,77,79,80,83,85,86,88,90,94,102,109,120,123,126,129,130,137,140,141,142,143],
 'thanksgiving': [9,30,32,34,40,66,75,92,107,116,118,124,138],
 'hymn': [8,24,29,33,46,47,48,50,65,67,68,76,81,87,93,95,96,97,98,99,100,103,104,105,106,108,111,113,114,115,117,122,134,135,136,139,145,146,147,148,149,150],
 'wisdom': [1,14,15,19,36,37,49,53,73,78,112,119,127,128,133],
 'royal': [2,18,20,21,45,72,89,101,110,132,144],
 'trust': [4,11,16,23,27,62,84,91,121,125,131],
 'other': [82],
}
assert sorted(sum(GENRES.values(), [])) == list(range(1, 151))
BOOKS = [(1,41),(42,72),(73,89),(90,106),(107,150)]
def book(n):
    return next(i for i,(a,b) in enumerate(BOOKS) if a <= n <= b)

def segments(morph):
    out = []
    for i, s in enumerate(morph.split('/')):
        if i == 0 and len(s) > 1 and s[0] == 'H' and s[1].isupper():
            s = s[1:]
        out.append(s)
    return out

tree = ET.parse(PS)
parent = {c: p for p in tree.getroot().iter() for c in p}
def in_note(w):
    a = w
    while a in parent:
        a = parent[a]
        if a.tag == NS + 'note':
            return True
    return False

# per psalm: tokens, pron1s, pron1p, suff1s, suff1p, verb1s, verb1p
rows = {}
allperson = {ch: collections.Counter() for ch in ('pron','suff','verb')}
for ch_el in tree.getroot().iter(NS + 'chapter'):
    m = re.match(r'Ps\.(\d+)$', ch_el.get('osisID', ''))
    if not m:
        continue
    n = int(m.group(1))
    r = dict(tokens=0, pron1s=0, pron1p=0, suff1s=0, suff1p=0, verb1s=0, verb1p=0)
    for w in ch_el.iter(NS + 'w'):
        if in_note(w):
            continue
        r['tokens'] += 1
        for s in segments(w.get('morph', '')):
            mm = re.fullmatch(r'Pp([123])[mfc]([sp])', s)
            if mm:
                allperson['pron'][mm.group(1)+mm.group(2)] += 1
                if mm.group(1) == '1':
                    r['pron1'+mm.group(2)] += 1
            mm = re.fullmatch(r'Sp([123])[mfc]([sp])', s)
            if mm:
                allperson['suff'][mm.group(1)+mm.group(2)] += 1
                if mm.group(1) == '1':
                    r['suff1'+mm.group(2)] += 1
            mm = re.fullmatch(r'V.[pqiw hjv]([123])[mfc]([sp])'.replace(' ',''), s)
            if mm:
                allperson['verb'][mm.group(1)+mm.group(2)] += 1
                if mm.group(1) == '1':
                    r['verb1'+mm.group(2)] += 1
    r['mark1s'] = r['pron1s'] + r['suff1s'] + r['verb1s']
    r['mark1p'] = r['pron1p'] + r['suff1p'] + r['verb1p']
    rows[n] = r
assert sorted(rows) == list(range(1, 151))

def agg(ns):
    keys = ['tokens','pron1s','pron1p','suff1s','suff1p','verb1s','verb1p','mark1s','mark1p']
    return {k: sum(rows[n][k] for n in ns) for k in keys}

total = agg(range(1,151))
books = [agg(range(a,b+1)) for a,b in BOOKS]
genres = {g: dict(n=len(ns), **agg(ns)) for g, ns in GENRES.items()}

classes = collections.defaultdict(list)
for n in range(1,151):
    s, p = rows[n]['mark1s'], rows[n]['mark1p']
    if s == 0 and p == 0: classes['neither'].append(n)
    elif p == 0: classes['singular_only'].append(n)
    elif s == 0: classes['plural_only'].append(n)
    else:
        classes['mixed'].append(n)
        if s >= 4*p: classes['mixed_singular_dominant'].append(n)
        if p > s: classes['mixed_plural_dominant'].append(n)

dens = sorted(range(1,151),
    key=lambda n: Fraction(rows[n]['mark1s']+rows[n]['mark1p'], rows[n]['tokens']),
    reverse=True)
dens_s = sorted(range(1,151),
    key=lambda n: Fraction(rows[n]['mark1s'], rows[n]['tokens']), reverse=True)
dens_p = sorted(range(1,151),
    key=lambda n: Fraction(rows[n]['mark1p'], rows[n]['tokens']), reverse=True)
most_p = sorted(range(1,151), key=lambda n: rows[n]['mark1p'], reverse=True)

out = dict(total=total, books=books, genres=genres,
           allperson={k: dict(sorted(v.items())) for k,v in allperson.items()},
           classes={k: v for k,v in classes.items()},
           rows={str(n): rows[n] for n in rows},
           densest=dens[:10], densest_s=dens_s[:10], densest_p=dens_p[:10],
           most_plural_markers=most_p[:10])
pathlib.Path(__file__).with_name('person.json').write_text(json.dumps(out, indent=1))
print(json.dumps({k: out[k] for k in
      ('total','books','genres','allperson','densest','densest_s','densest_p','most_plural_markers')}, indent=1))
print({k: (len(v), v) for k,v in classes.items()})
for n in dens[:5]+dens_p[:5]+most_p[:5]:
    print(n, rows[n])
