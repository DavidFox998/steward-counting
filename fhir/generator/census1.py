"""Census 1: every example resource against every invariant its resource type's StructureDefinition states.
Rules (declared in CENSUS-RULES.md before counting):
- Corpus: every file in examples-json.zip (a resource each), and every resource nested inside one (Bundle.entry.resource,
  contained, Parameters.parameter.resource, at any depth). Each is an instance, named <file>#<path>.
- Invariants: the constraint[] entries of the snapshot of the core StructureDefinition (kind = resource, derivation =
  specialization) in profiles-resources.json for the instance's resourceType. Each is evaluated at every node its element
  path selects (the root for the type itself), with %resource = the instance and %rootResource = the file's root. The
  node is typed by its datatype when the element has exactly one complex datatype, by its path otherwise (see ctxbase).
- Engine: fhirpathpy 3.0.3 with its R4 model (pinned in PIN-RECORD.md). A third-party evaluator: its errors are
  printed as UNEVALUATED, never as pass or fail.
- A check is one (instance, invariant) pair. PASS: every node gives [true]. FAIL: some node gives [false] and none
  errs. NONBOOLEAN: some node gives a result that is neither [true] nor [false] (e.g. empty) and none gives [false] or
  errs. UNEVALUATED: some node raised an error. NOT-APPLICABLE: the path selects no node.
Usage: python3 -I generator/census1.py <root>   (writes census/census1.tsv)"""
import sys, os, json, zipfile, io, contextlib
from fhirpathpy import evaluate
from fhirpathpy.models import models
root = sys.argv[1]
M = models['r4']
defs = zipfile.ZipFile(os.path.join(root, 'source', 'definitions.json.zip'))
b = json.loads(defs.read('profiles-resources.json'))
sds = {}
for e in b['entry']:
    r = e['resource']
    if r['resourceType'] == 'StructureDefinition' and r.get('kind') == 'resource' and r.get('derivation') == 'specialization':
        sds[r['type']] = r
types = json.loads(defs.read('profiles-types.json'))
COMPLEX = {e['resource']['type'] for e in types['entry'] if e['resource']['resourceType'] == 'StructureDefinition'
           and e['resource'].get('kind') == 'complex-type' and e['resource'].get('derivation') == 'specialization'}
def ctxbase(el):
    """The FHIRPath type an invariant is evaluated against: the element's datatype when it has exactly one complex
    datatype (fhirpathpy resolves choice elements such as Extension.value[x] only against the type's own name); the
    element path otherwise (backbone elements, the resource root)."""
    ts = [x['code'] for x in el.get('type', [])]
    if len(ts) == 1 and ts[0] in COMPLEX and ts[0] not in ('BackboneElement', 'Element'): return ts[0]
    return el['path']
inv = {t: [(el['path'], k['key'], k['severity'], k['expression'], ctxbase(el)) for el in sd['snapshot']['element'] for k in el.get('constraint', [])]
       for t, sd in sds.items()}
ex = zipfile.ZipFile(os.path.join(root, 'source', 'examples-json.zip'))
def nested(res, where):
    yield where, res
    rt = res.get('resourceType')
    for i, c in enumerate(res.get('contained', []) or []):
        if isinstance(c, dict) and 'resourceType' in c: yield from nested(c, f'{where}/contained[{i}]')
    if rt == 'Bundle':
        for i, e in enumerate(res.get('entry', []) or []):
            if isinstance(e.get('resource'), dict): yield from nested(e['resource'], f'{where}/entry[{i}]')
    if rt == 'Parameters':
        def walk(ps, w):
            for i, p in enumerate(ps or []):
                if isinstance(p.get('resource'), dict): yield from nested(p['resource'], f'{w}/parameter[{i}]')
                yield from walk(p.get('part'), f'{w}/parameter[{i}]/part')
        yield from walk(res.get('parameter'), where)
def ev(node, base, expr, ctx):
    with contextlib.redirect_stdout(io.StringIO()):
        return evaluate(node, {'base': base, 'expression': expr} if base else expr, ctx, M)
out = open(os.path.join(root, 'census', 'census1.tsv'), 'w')
names = sorted(n for n in ex.namelist() if n.endswith('.json'))
for name in names:
    top = json.loads(ex.read(name))
    for where, res in nested(top, name):
        rt = res.get('resourceType')
        if rt not in inv:
            out.write(f'{where}\t{rt}\t-\t-\tNO-DEFINITION\t0\t\n'); continue
        ctx = {'resource': res, 'rootResource': top}
        for path, key, sev, expr, base in inv[rt]:
            try:
                nodes = [res] if '.' not in path else ev(res, None, path, ctx)
            except Exception as e:
                out.write(f'{where}\t{rt}\t{key}\t{sev}\tUNEVALUATED\t0\tpath: {type(e).__name__}\n'); continue
            status, note = ('NOT-APPLICABLE', '') if not nodes else ('PASS', '')
            seen = set()
            for nd in nodes:
                try:
                    r = ev(nd, base, expr, ctx)
                except Exception as e:
                    seen.add('ERR'); note = note or f'{type(e).__name__}: {str(e)[:80]}'.replace('\t', ' ').replace('\n', ' '); continue
                if r == [True]: continue
                seen.add('F' if r == [False] else 'N')
            if 'ERR' in seen: status = 'UNEVALUATED'
            elif 'F' in seen: status = 'FAIL'
            elif 'N' in seen: status = 'NONBOOLEAN'
            out.write(f'{where}\t{rt}\t{key}\t{sev}\t{status}\t{len(nodes)}\t{note}\n')
out.close()
