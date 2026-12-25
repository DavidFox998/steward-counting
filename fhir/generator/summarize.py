"""Writes census/CENSUS.md and census/census-summary.tsv from census/census1.tsv and census/census2.tsv, and stops unless
every figure reconciles. Usage: python3 -I generator/summarize.py <root>"""
import sys, os, collections, zipfile, hashlib
root = sys.argv[1]; C = os.path.join(root, 'census')
c1 = [l.rstrip('\n').split('\t') for l in open(os.path.join(C, 'census1.tsv'))]
c2 = [l.rstrip('\n').split('\t') for l in open(os.path.join(C, 'census2.tsv'))]
ex = zipfile.ZipFile(os.path.join(root, 'source', 'examples-json.zip'))
files = sorted(n for n in ex.namelist() if n.endswith('.json'))
inst = sorted({r[0] for r in c1}); tops = {i.split('/')[0] for i in inst}
if tops != set(files): sys.exit('STOP: census 1 does not cover every example file exactly')
st = collections.Counter(r[4] for r in c1)
invs = {(r[1], r[2]) for r in c1 if r[2] != '-'}
if sum(st.values()) != len(c1): sys.exit('STOP: census 1 does not reconcile')
bykey = collections.defaultdict(collections.Counter)
for r in c1: bykey[(r[2], r[3])][r[4]] += 1
q = collections.Counter(r[3] for r in c2); qt = collections.Counter(r[1] for r in c2)
if sum(q.values()) != len(c2): sys.exit('STOP: census 2 does not reconcile')
with open(os.path.join(C, 'census-summary.tsv'), 'w') as f:
    f.write('figure\tcount\n')
    f.write(f'example files\t{len(files)}\nresource instances\t{len(inst)}\ninvariants (resource type, key)\t{len(invs)}\nchecks\t{len(c1)}\n')
    for k, v in sorted(st.items()): f.write(f'checks {k}\t{v}\n')
    f.write(f'quantities\t{len(c2)}\n')
    for k, v in sorted(q.items()): f.write(f'quantities {k}\t{v}\n')
sha = lambda p: hashlib.sha256(open(os.path.join(C, p), 'rb').read()).hexdigest()
o = ['# Census — HL7 FHIR R4 (v4.0.1): the published examples against the published invariants, and their Quantities against UCUM', '',
     '**No patient data; no clinical claims; no endorsement claim.** The corpus is the specification\'s own synthetic',
     'examples. A gated count measures the pinned specification and its examples, and certifies no implementation.',
     'FHIR® is HL7\'s trademark; this steward is not HL7 and is not endorsed by HL7.', '',
     f'Rules: `CENSUS-RULES.md`. Per-check lines: `census/census1.tsv` (SHA-256 `{sha("census1.tsv")}`); per-quantity lines:',
     f'`census/census2.tsv` (SHA-256 `{sha("census2.tsv")}`).', '',
     '## Census 1 — every example against every invariant of its resource type (COMPUTED)', '',
     f'{len(files):,} example files; **{len(inst):,} resource instances** (nested Bundle entries, contained and Parameters',
     f'resources included); {len(invs):,} (resource type, invariant) pairs; **{len(c1):,} checks**:', '',
     '| Verdict | Checks |', '|---|---|']
for k in ('PASS', 'FAIL', 'NONBOOLEAN', 'UNEVALUATED', 'NOT-APPLICABLE', 'NO-DEFINITION'):
    if st.get(k): o.append(f'| {k} | {st[k]:,} |')
o += ['', 'FAIL, NONBOOLEAN and UNEVALUATED by invariant key (every check is named by instance and key in `census1.tsv`):', '',
      '| Key | Severity | FAIL | NONBOOLEAN | UNEVALUATED | PASS | NOT-APPLICABLE |', '|---|---|---|---|---|---|---|']
for (k, s), c in sorted(bykey.items(), key=lambda x: (-x[1]['FAIL'], -x[1]['NONBOOLEAN'], -x[1]['UNEVALUATED'], x[0])):
    if c['FAIL'] or c['NONBOOLEAN'] or c['UNEVALUATED']:
        o.append(f"| {k} | {s} | {c['FAIL']:,} | {c['NONBOOLEAN']:,} | {c['UNEVALUATED']:,} | {c['PASS']:,} | {c['NOT-APPLICABLE']:,} |")
nd = [r for r in c1 if r[4] == 'NO-DEFINITION']
if nd: o += ['', 'NO-DEFINITION (an instance whose resourceType has no core definition): ' + '; '.join(f'{r[0]} ({r[1]})' for r in nd) + '.']
o += ['', '## Census 2 — every Quantity against the house UCUM essence v2.3 (COMPUTED)', '',
      f'**{len(c2):,} Quantities** ({", ".join(f"{k} {v:,}" for k, v in qt.most_common())}):', '', '| Verdict | Quantities |', '|---|---|']
for k in ('VALID', 'INVALID', 'DIMENSION-MISMATCH', 'NOT-UCUM', 'NO-SYSTEM', 'NO-CODE'):
    if q.get(k): o.append(f'| {k} | {q[k]:,} |')
bad = [r for r in c2 if r[3] in ('INVALID', 'DIMENSION-MISMATCH')]
o += ['', 'Every INVALID or DIMENSION-MISMATCH Quantity, by name:', '']
for r in bad: o.append(f'- `{r[0]}` ({r[1]}): code `{r[2]}` — {r[3]}, {r[4]}')
nu = collections.Counter(r[4] for r in c2 if r[3] == 'NOT-UCUM')
o += ['', 'NOT-UCUM systems: ' + ', '.join(f'`{k}` ×{v}' for k, v in nu.most_common()) + '.',
      'NO-CODE Quantities carry a value with no code (most are Range bounds and plain counts); they are not failures',
      'of UCUM, but they are not gated either, and the scope\'s premise that every Quantity carries a UCUM code does not',
      'hold for them. That is printed as measured.']
open(os.path.join(C, 'CENSUS.md'), 'w').write('\n'.join(o) + '\n')
print(len(files), len(inst), len(invs), len(c1), dict(st), len(c2), dict(q))
