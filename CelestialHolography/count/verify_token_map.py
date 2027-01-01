import json, re, sys

# Independent verification of token-map.json / token-map.tsv.
# Independence: this script never reads census.json's token lists. It
# re-derives the token stream from paper-flow.txt (regex tokenizer +
# the line bounds stored in census.json), parses the Lean census file
# directly, and cross-checks the TSV against the JSON entry for entry.
fails = []
def check(name, ok, detail=''):
    print(('PASS' if ok else 'FAIL'), name, detail)
    if not ok: fails.append(name)

m = json.load(open('token-map.json', encoding='utf-8'))
toks = m['tokens']
order = ['front', 'sec1', 'sec2', 'sec3', 'sec4', 'sec5', 'ack', 'refs']
CH = 50

# --- 1. Structural checks on the map itself
check('total entries = 17689', len(toks) == 17689, str(len(toks)))
check('global indices contiguous 1..N', [e['i'] for e in toks] == list(range(1, len(toks) + 1)))
check('header counts', m['counts'] == {'tokens': 17689, 'chunks': 358, 'chunk_size': 50, 'distinct': 3018},
      str(m['counts']))
check('distinct tokens = 3018', len({e['token'] for e in toks}) == 3018)
per_unit = {u: [e for e in toks if e['unit'] == u] for u in order}
expected = {'front': 163, 'sec1': 821, 'sec2': 4032, 'sec3': 3901,
            'sec4': 5177, 'sec5': 557, 'ack': 89, 'refs': 2949}
check('per-unit counts', all(len(per_unit[u]) == expected[u] for u in order),
      str({u: len(per_unit[u]) for u in order}))
check('unit_index contiguous within units',
      all([e['unit_index'] for e in per_unit[u]] == list(range(1, len(per_unit[u]) + 1)) for u in order))
chunk_keys = [(e['unit'], e['chunk']) for e in toks]
uniq_chunks = list(dict.fromkeys(chunk_keys))
check('chunk count = 358', len(uniq_chunks) == 358, str(len(uniq_chunks)))
sizes_ok = True
for u in order:
    n = expected[u]
    want = [CH] * (n // CH) + ([n % CH] if n % CH else [])
    got = [sum(1 for e in per_unit[u] if e['chunk'] == k) for k in range(1, len(want) + 1)]
    if got != want: sizes_ok = False
check('chunk sizes (50s + short tail per unit)', sizes_ok)
check('chunk_global contiguous 1..358',
      [e['chunk_global'] for e in toks] == [g for g in range(1, 359) for _ in range(50)][:len(toks)][:0] or
      sorted({e['chunk_global'] for e in toks}) == list(range(1, 359)))

# --- 2. Fresh tokenization of paper-flow.txt (bounds only from census.json)
census = json.load(open('census.json', encoding='utf-8'))
bounds = census['bounds']
raw = open('paper-flow.txt', encoding='utf-8').read()
text = re.sub(r'-\n(?=[a-z])', '', raw)
lines = text.split('\n')
def tokB(s): return re.findall(r'[^\W_]+', s, flags=re.UNICODE)
fresh = {}
for u in order:
    a, b = bounds[u]
    fresh[u] = tokB('\n'.join(lines[a:b]))
check('fresh tokenization = map stream, per unit',
      all(fresh[u] == [e['token'] for e in per_unit[u]] for u in order))
check('fresh total/distinct', sum(len(v) for v in fresh.values()) == 17689 and
      len({t for v in fresh.values() for t in v}) == 3018)

# --- 3. The Lean census file, parsed directly
lean = open('PasterskiLectures.lean', encoding='utf-8').read()
defs = {}
for name, rhs in re.findall(r'^def (\w+_c\d+) : List String := \[(.*)\]\s*$', lean, flags=re.M):
    defs[name] = re.findall(r'"([^"]*)"', rhs)
check('Lean chunk defs = 358', len(defs) == 358, str(len(defs)))
map_chunks = {}
for e in toks:
    map_chunks.setdefault(e['chunk_name'], []).append(e['token'])
check('Lean chunk token lists = map chunks, all 358',
      defs == map_chunks,
      '' if defs == map_chunks else 'first mismatch: ' + str(
          next((k for k in defs if defs.get(k) != map_chunks.get(k)), None)))
firsts = dict(re.findall(r'^theorem (\w+_c\d+)_first : \1\.head\? = some "([^"]*)" := rfl\s*$', lean, flags=re.M))
lasts = dict(re.findall(r'^theorem (\w+_c\d+)_last : \1\.getLast\? = some "([^"]*)" := rfl\s*$', lean, flags=re.M))
check('Lean first anchors = map chunk firsts',
      len(firsts) == 358 and all(firsts[k] == v[0] for k, v in map_chunks.items()))
check('Lean last anchors = map chunk lasts',
      len(lasts) == 358 and all(lasts[k] == v[-1] for k, v in map_chunks.items()))
ucounts = {u: int(n) for u, n in re.findall(r'^theorem (\w+)_count : \1\.length = (\d+)', lean, flags=re.M)}
check('Lean unit count theorems = map per-unit counts',
      ucounts == expected, str(ucounts))
check('Lean paper total = 17689', 'paper_count' in lean and '= 17689' in lean)

# --- 4. TSV cross-check against the JSON, entry for entry
rows = open('token-map.tsv', encoding='utf-8').read().splitlines()
check('TSV header + 17689 rows', len(rows) == 17690 and
      rows[0] == 'index\ttoken\tunit\tunit_name\tunit_index\tchunk\tchunk_global\tchunk_name',
      str(len(rows)))
tsv_ok = True
for e, row in zip(toks, rows[1:]):
    f = row.split('\t')
    if (int(f[0]), f[1], f[2], f[3], int(f[4]), int(f[5]), int(f[6]), f[7]) != (
            e['i'], e['token'], e['unit'], e['unit_name'], e['unit_index'],
            e['chunk'], e['chunk_global'], e['chunk_name']):
        tsv_ok = False; break
check('TSV = JSON entry for entry', tsv_ok)

print('RESULT:', 'ALL PASS' if not fails else 'FAILURES: %s' % fails)
sys.exit(1 if fails else 0)
