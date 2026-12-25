"""Census 2: every Quantity in the example corpus, gated against the house UCUM essence v2.3.
Rules (declared in CENSUS-RULES.md before counting):
- A Quantity is any JSON object that the R4 StructureDefinitions type as Quantity or one of its specialisations
  (SimpleQuantity, Age, Count, Distance, Duration, MoneyQuantity), found by walking each example resource by its
  type's snapshot (profiles-resources.json), into datatypes by their snapshots (profiles-types.json), into
  extensions by Extension's value[x], into nested resources by their own types. Choice elements are matched by
  their typed JSON names (valueQuantity, …).
- Classes, each printed: NO-CODE (no `code`); NOT-UCUM (a code whose system is not http://unitsofmeasure.org);
  NO-SYSTEM (a code with no system); and, for UCUM codes, VALID or INVALID by the essence (generator/ucum.py), with
  the dimension printed. Where the datatype states a dimension — Duration and Age (time, T), Distance (length, L),
  Count (dimensionless, 1) — a VALID code of another dimension is DIMENSION-MISMATCH.
Usage: python3 -I generator/census2.py <root>   (writes census/census2.tsv)"""
import sys, os, json, zipfile
sys.path.insert(0, os.path.join(sys.argv[1], 'generator'))
import ucum
root = sys.argv[1]
E = ucum.Essence(os.path.join(root, 'essence', 'ucum-essence.xml'))
defs = zipfile.ZipFile(os.path.join(root, 'source', 'definitions.json.zip'))
SD = {}
for f in ('profiles-types.json', 'profiles-resources.json'):
    for e in json.loads(defs.read(f))['entry']:
        r = e['resource']
        if r['resourceType'] == 'StructureDefinition' and r.get('derivation') == 'specialization' and r.get('kind') != 'logical':
            SD[r['type']] = r
    for e in json.loads(defs.read(f))['entry']:   # constraint profiles of datatypes (SimpleQuantity, MoneyQuantity)
        r = e['resource']
        if r['resourceType'] == 'StructureDefinition' and r.get('derivation') == 'constraint' and r.get('kind') == 'complex-type':
            SD.setdefault(r['name'], r)
QTYPES = {'Quantity', 'SimpleQuantity', 'Age', 'Count', 'Distance', 'Duration', 'MoneyQuantity'}
EXPECT = {'Duration': 'T', 'Age': 'T', 'Distance': 'L', 'Count': '1'}
PRIM = lambda t: t[:1].islower() or t.startswith('http://hl7.org/fhirpath')
children = {}
def kids(t):
    """{element name: [(json key, type code, path)]} for the direct children of every path in type t's snapshot."""
    if t in children: return children[t]
    out = {}
    for el in SD[t]['snapshot']['element']:
        p = el['path']
        if '.' not in p: continue
        parent, name = p.rsplit('.', 1)
        ts = [x['code'] for x in el.get('type', [])]
        prof = [x.get('profile', []) for x in el.get('type', [])]
        if name.endswith('[x]'):
            for tc in ts:
                out.setdefault(parent, []).append((name[:-3] + tc[0].upper() + tc[1:], tc, p))
        else:
            tc = ts[0] if ts else None
            if tc in ('Quantity',) and prof and prof[0] and prof[0][0].endswith('SimpleQuantity'): tc = 'SimpleQuantity'
            if el.get('contentReference'): tc = '#' + el['contentReference'][1:]
            out.setdefault(parent, []).append((name, tc, p))
    children[t] = out
    return out
rows = []
def walk(obj, t, path, where):
    """obj is a JSON object of type t; path is the snapshot path inside t's definition."""
    if t in QTYPES:
        rows.append((where, t, obj)); return
    if t == 'Resource' or t is None:
        rt = obj.get('resourceType')
        if rt in SD: walk(obj, rt, rt, where)
        return
    if t not in SD or PRIM(t): return
    k = kids(t)
    for key, tc, p in k.get(path, []):
        if key not in obj: continue
        vals = obj[key] if isinstance(obj[key], list) else [obj[key]]
        for i, v in enumerate(vals):
            if not isinstance(v, dict): continue
            w = f'{where}.{key}' + (f'[{i}]' if isinstance(obj[key], list) else '')
            if tc is None: continue
            if tc.startswith('#'):
                walk(v, t, tc[1:], w)
            elif tc in ('BackboneElement', 'Element') and p.startswith(t + '.') and p in k:
                walk(v, t, p, w)
            elif tc == 'Resource':
                walk(v, 'Resource', None, w)
            elif tc in QTYPES:
                rows.append((w, tc, v))
            elif tc in SD:
                walk(v, tc, tc, w)
    for key in ('extension', 'modifierExtension'):   # extensions are walked even where the snapshot has no slice
        for i, x in enumerate(obj.get(key, []) or []):
            if isinstance(x, dict) and not any(kk == key for kk, _, _ in k.get(path, [])):
                walk(x, 'Extension', 'Extension', f'{where}.{key}[{i}]')
ex = zipfile.ZipFile(os.path.join(root, 'source', 'examples-json.zip'))
for name in sorted(n for n in ex.namelist() if n.endswith('.json')):
    walk(json.loads(ex.read(name)), 'Resource', None, name)
UCUM = 'http://unitsofmeasure.org'
with open(os.path.join(root, 'census', 'census2.tsv'), 'w') as f:
    for where, t, q in rows:
        code, system = q.get('code'), q.get('system')
        if code is None: st, detail = 'NO-CODE', ''
        elif system is None: st, detail = 'NO-SYSTEM', ''
        elif system != UCUM: st, detail = 'NOT-UCUM', system
        else:
            st, detail, flags = E.check(code)
            if st == 'VALID':
                if t in EXPECT and detail != EXPECT[t]: st = 'DIMENSION-MISMATCH'
                detail = detail + (' [' + ','.join(sorted(flags)) + ']' if flags else '')
        clean = lambda s: str(s).replace('\t', ' ').replace('\n', ' ')
        f.write(f'{where}\t{t}\t{clean(code) if code is not None else "-"}\t{st}\t{clean(detail)}\n')
print(len(rows), 'quantities')
