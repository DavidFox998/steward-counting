#!/usr/bin/env python3
"""Steward Pattern Index v1.

Declaration: DECLARATION.md (2026-12-13 01:31 PST, before queries).
David's design: canonicalizer / pin store / matcher (exact,
cross-dimension, near) / Lean prover. House pins: pair (L, T),
Lite (L, S mod 1,000,003). Text table house a1z26 word values
(draft sha256 word-hash not adopted — see declaration).

Loads: frozen 41 Genevan psalm tunes (goudimel.json, SHA verified),
declared examples (Ode to Joy, Psalms 23/36/68/98/118), hymn
partials vs clean pool divisions for the near-matcher.
Outputs: index-41.tsv, query-results.tsv. Verifies index lookups
against brute-force pairwise recount; asserts exact agreement.
"""
import csv, hashlib, json, os, re, unicodedata
from collections import defaultdict
from dataclasses import dataclass, field
from typing import Dict, List, Optional, Tuple

MOD = 1000003
OUT = os.path.dirname(os.path.abspath(__file__))
WS = os.path.expanduser('~/workspace')

# ---------- pins and tables ----------
def pin(values):
    """House pins: pair (L, T), Lite (L, S mod MOD)."""
    L = len(values); T = sum(values)
    S = sum((i + 1) * v for i, v in enumerate(values)) % MOD
    return (L, T), (L, S)

def word_values(text):
    t = unicodedata.normalize('NFKD', text.lower().replace('œ', 'oe'))
    t = ''.join(c for c in t if not unicodedata.combining(c))
    words = re.findall(r"[a-z]+", t)
    return tuple(sum(ord(c) - 96 for c in w) for w in words)

@dataclass(frozen=True)
class Statement:
    corpus: str
    freeze: str
    stmt_id: str
    text_units: Tuple[str, ...] = ()       # words, if text frozen
    pitch_units: Tuple[int, ...] = ()      # MIDI, A4=69
    rhythm_units: Tuple[int, ...] = ()     # ticks as frozen
    legibility: float = 1.0
    provenance: str = ""

    def table_values(self, table):
        if table == 'text':
            return word_values(' '.join(self.text_units)) if self.text_units else None
        if table == 'interval':
            p = self.pitch_units
            return (0,) + tuple(b - a for a, b in zip(p, p[1:])) if p else None
        if table == 'rhythm':
            return self.rhythm_units or None
        if table == 'absolute':
            return self.pitch_units or None
        raise KeyError(table)

TABLES = ('text', 'interval', 'rhythm', 'absolute')

@dataclass
class PinStore:
    statements: Dict[str, Statement] = field(default_factory=dict)
    pins: Dict[str, Dict[str, object]] = field(default_factory=dict)
    index: Dict[Tuple[str, object], List[str]] = field(
        default_factory=lambda: defaultdict(list))

    def add(self, stmt: Statement):
        assert stmt.stmt_id not in self.statements, stmt.stmt_id
        self.statements[stmt.stmt_id] = stmt
        d = {}
        for name in TABLES:
            vals = stmt.table_values(name)
            if vals is None:
                continue
            pair, lite = pin(vals)
            d[name] = {'pair': pair, 'lite': lite, 'values': vals}
            self.index[(name, lite)].append(stmt.stmt_id)
            self.index[(name + '_pair', pair)].append(stmt.stmt_id)
        joint_dims = tuple(d[t]['lite'] for t in ('text', 'interval', 'rhythm') if t in d)
        d['joint'] = joint_dims
        d['joint_key'] = hashlib.sha256(
            json.dumps(joint_dims).encode()).hexdigest()[:16]
        self.index[('joint', joint_dims)].append(stmt.stmt_id)
        self.pins[stmt.stmt_id] = d

    def exact(self, stmt_id, table):
        """Lookup, not scan: same Lite pin, same table."""
        key = self.pins[stmt_id]['joint'] if table == 'joint' \
            else self.pins[stmt_id][table]['lite']
        return sorted(k for k in self.index[(table, key)] if k != stmt_id)

    def query(self, stmt_id):
        fam = {t: self.exact(stmt_id, t) for t in TABLES
               if t in self.pins[stmt_id]}
        return {
            'statement': stmt_id,
            'pattern_family': fam,
            'joint_collisions': self.exact(stmt_id, 'joint'),
            'reading': ' / '.join(
                f"same {t}: {', '.join(v) if v else 'none'}"
                for t, v in fam.items()),
        }

# ---------- near matcher ----------
def levenshtein(a, b):
    if len(a) < len(b):
        a, b = b, a
    prev = list(range(len(b) + 1))
    for i, x in enumerate(a, 1):
        cur = [i]
        for j, y in enumerate(b, 1):
            cur.append(min(prev[j] + 1, cur[j - 1] + 1,
                           prev[j - 1] + (x != y)))
        prev = cur
    return prev[-1]

NEAR_BAND = 0.10  # declared: normalized distance <= 0.10

def near(a_vals, b_vals):
    d = levenshtein(a_vals, b_vals)
    return d, d / max(len(a_vals), len(b_vals))

# ---------- loaders ----------
def parse_tiny(s):
    """Goudimel tinyNotation, same rule as psalms build."""
    base = {'c': 0, 'd': 2, 'e': 4, 'f': 5, 'g': 7, 'a': 9, 'b': 11}
    notes, rests = [], 0
    for tok in s.split():
        if tok.startswith('r'):
            rests += 1; continue
        m = re.fullmatch(r"([a-gA-G])([#\-]*)('*)([12]?)(\.?)", tok)
        if not m:
            raise ValueError('bad token ' + tok)
        letter, acc, primes, dur, dot = m.groups()
        octave = (4 if letter.islower() else 3) + len(primes)
        midi = 12 * (octave + 1) + base[letter.lower()] \
            + acc.count('#') - acc.count('-')
        ticks = {'1': 8, '2': 4, '': 2}[dur]
        if dot:
            ticks = ticks * 3 // 2
        notes.append((midi, ticks))
    return notes, rests

def load_frozen_41(store):
    path = os.path.join(WS, 'psalms-work', 'goudimel.json')
    raw = open(path, 'rb').read()
    sha = hashlib.sha256(raw).hexdigest()
    assert sha == '3706574825920839061b93f7be8db275d1a84061d93e38adc1ee5be0cef7f170', sha
    data = json.loads(raw)
    ids = []
    for e in data:
        if 'tenor' not in e:
            continue
        notes, rests = parse_tiny(e['tenor'])
        sid = f"psalm-{e['psalm_number']}"
        store.add(Statement(
            corpus='genevan-psalter-41', freeze='goudimel.json:' + sha[:12],
            stmt_id=sid,
            pitch_units=tuple(m for m, _ in notes),
            rhythm_units=tuple(t for _, t in notes),
            provenance=f"tenor cantus firmus; title={e['title']!r}; rests={rests}"))
        ids.append(sid)
    assert len(ids) == 41, len(ids)
    return sorted(ids, key=lambda s: int(s.split('-')[1]))

def load_examples(store):
    # Ode to Joy theme + transposed +5 (declared example)
    rows = list(csv.DictReader(open(os.path.join(
        WS, 'push-staging/steward-music/Music/note-list.tsv')), delimiter='\t'))
    midi = tuple(int(r['midi']) for r in rows)
    ticks = tuple(int(r['ticks']) for r in rows)
    store.add(Statement('ode-to-joy', 'Music/note-list.tsv', 'ode-theme',
                        pitch_units=midi, rhythm_units=ticks,
                        provenance='declared example'))
    store.add(Statement('ode-to-joy', 'Music/note-list.tsv', 'ode-theme+5',
                        pitch_units=tuple(m + 5 for m in midi),
                        rhythm_units=ticks, provenance='transposed control'))
    # Psalms declared examples
    lists = {}
    for r in csv.DictReader(open(os.path.join(
            WS, 'push-staging/steward-psalms/PsalmsMusic/note-text-lists.tsv')),
            delimiter='\t'):
        lists.setdefault(r['item'], {})[r['kind']] = r['values']
    name = {'A_ps23_st1': 'ps23-st1', 'B_ps23_st2': 'ps23-st2',
            'C_ps36_st1': 'ps36-ex', 'D_ps68_st1': 'ps68-ex',
            'E_ps98_tune': 'ps98-ex', 'E_ps118_tune': 'ps118-ex',
            'F_ps23_transposed': 'ps23-transposed'}
    for item, sid in name.items():
        notes = [tuple(map(int, p.split(',')))
                 for p in lists[item]['notes_midi_ticks'].split()]
        words = tuple(lists[item]['words'].split()) if 'words' in lists[item] else ()
        store.add(Statement('psalms-examples', 'PsalmsMusic/note-text-lists.tsv',
                            sid, text_units=words,
                            pitch_units=tuple(m for m, _ in notes),
                            rhythm_units=tuple(t for _, t in notes),
                            provenance='declared example'))

# ---------- collision rates + independent recount ----------
def collision_classes(store, ids, table):
    groups = defaultdict(list)
    for sid in ids:
        if table == 'joint':
            groups[store.pins[sid]['joint']].append(sid)
        elif table in store.pins[sid]:
            groups[store.pins[sid][table]['lite']].append(sid)
    classes = {k: sorted(v) for k, v in groups.items() if len(v) > 1}
    n_colliding = sum(len(v) for v in classes.values())
    return classes, n_colliding

def recount_bruteforce(store, ids, table):
    """Independent pairwise recount; must agree with index classes."""
    pairs = set()
    for i, a in enumerate(ids):
        for b in ids[i + 1:]:
            ka = store.pins[a]['joint'] if table == 'joint' else \
                store.pins[a].get(table, {}).get('lite')
            kb = store.pins[b]['joint'] if table == 'joint' else \
                store.pins[b].get(table, {}).get('lite')
            if ka is not None and ka == kb:
                pairs.add(tuple(sorted((a, b))))
    return pairs

def main():
    store = PinStore()
    ids41 = load_frozen_41(store)
    load_examples(store)

    # index-41.tsv
    with open(os.path.join(OUT, 'index-41.tsv'), 'w') as fh:
        fh.write('stmt_id\tcorpus\tfreeze\tn_notes\tinterval_pair\tinterval_lite'
                 '\trhythm_pair\trhythm_lite\tabsolute_pair\tabsolute_lite'
                 '\tjoint_key\tprovenance\n')
        for sid in ids41:
            s, p = store.statements[sid], store.pins[sid]
            fh.write('\t'.join(map(str, [
                sid, s.corpus, s.freeze, len(s.pitch_units),
                p['interval']['pair'], p['interval']['lite'],
                p['rhythm']['pair'], p['rhythm']['lite'],
                p['absolute']['pair'], p['absolute']['lite'],
                p['joint_key'], s.provenance])) + '\n')

    # collision rates over the 41 (subset) + brute-force verification
    rates = {}
    for table in ('interval', 'rhythm', 'absolute', 'joint'):
        classes, n_coll = collision_classes(store, ids41, table)
        bf = recount_bruteforce(store, ids41, table)
        idx_pairs = set()
        for v in classes.values():
            for i, a in enumerate(v):
                for b in v[i + 1:]:
                    idx_pairs.add(tuple(sorted((a, b))))
        assert bf == idx_pairs, (table, bf ^ idx_pairs)
        rates[table] = (classes, n_coll)

    # queries
    queries = {}
    for sid in ('psalm-36', 'psalm-98', 'psalm-23', 'ps23-st1',
                'ode-theme', 'ps36-ex'):
        if sid in store.statements:
            queries[sid] = store.query(sid)
    # Q3: ps23-st1 (example) against frozen 41 only
    q3 = [k for k in store.exact('ps23-st1', 'interval') if k in ids41]

    # near: 98/118
    near_rows = []
    for a, b, table in [('psalm-98', 'psalm-118', 'interval'),
                        ('psalm-98', 'psalm-118', 'rhythm')]:
        d, nd = near(store.pins[a][table]['values'],
                     store.pins[b][table]['values'])
        near_rows.append((a, b, table, d, round(nd, 4), nd <= NEAR_BAND))

    # near: hymn partials vs clean pool divisions (wedge values)
    clean = []
    for r in csv.DictReader(open(os.path.join(
            WS, 'push-staging/cuneiform-pool-count/Cuneiform/pool-statements.tsv')),
            delimiter='\t'):
        if r['counted'] == '1':
            clean.append((f"{r['text_id']}/{r['division']}",
                          tuple(map(int, r['vals'].split()))))
    partials = []
    for r in csv.DictReader(open(os.path.join(
            WS, 'push-staging/cuneiform-partial/Cuneiform/partial-statements.tsv')),
            delimiter='\t'):
        if r['counted_partial'] == '1':
            partials.append((f"{r['text_id']}/{r['division']}",
                             tuple(map(int, r['legible_vals'].split())),
                             float(r['legibility'])))
    partial_near = []
    for pid, pvals, leg in partials:
        best = min(((near(pvals, cvals)[1], near(pvals, cvals)[0], cid)
                    for cid, cvals in clean))
        partial_near.append((pid, leg, best[2], best[1], round(best[0], 4),
                             best[0] <= NEAR_BAND))
    partial_near.sort(key=lambda r: r[4])

    # query-results.tsv
    with open(os.path.join(OUT, 'query-results.tsv'), 'w') as fh:
        fh.write('kind\tstatement\ttable\tresult\n')
        for sid, q in queries.items():
            for t, v in q['pattern_family'].items():
                fh.write(f"exact\t{sid}\t{t}\t{','.join(v) if v else 'none'}\n")
            fh.write(f"exact\t{sid}\tjoint\t"
                     f"{','.join(q['joint_collisions']) if q['joint_collisions'] else 'none'}\n")
        fh.write(f"exact-vs-41\tps23-st1\tinterval\t{','.join(q3) if q3 else 'none'}\n")
        for table, (classes, n_coll) in rates.items():
            fh.write(f"collision-rate-41\t{table}\t{len(ids41)}\t"
                     f"{n_coll} colliding in {len(classes)} classes: "
                     + '; '.join(','.join(v) for v in classes.values()) + '\n')
        for a, b, table, d, nd, ok in near_rows:
            fh.write(f"near\t{a}~{b}\t{table}\td={d} norm={nd} in_band={ok}\n")
        for pid, leg, cid, d, nd, ok in partial_near:
            fh.write(f"near-partial\t{pid}\twedge\tnearest={cid} d={d} "
                     f"norm={nd} legibility={leg} in_band={ok}\n")

    # console summary for README numbers
    print('41 ids:', ids41)
    for table, (classes, n_coll) in rates.items():
        print(table, 'colliding', n_coll, '/', len(ids41),
              'classes', list(classes.values()))
    for sid, q in queries.items():
        print(sid, '->', q['reading'], '| joint:',
              q['joint_collisions'] or 'none')
    print('Q3 ps23 vs 41 interval:', q3 or 'none')
    print('near 98/118:', near_rows)
    in_band = [r for r in partial_near if r[5]]
    norms = sorted(r[4] for r in partial_near)
    print(f'partials {len(partials)} clean {len(clean)} '
          f'in_band {len(in_band)} median_norm {norms[len(norms)//2]}')
    print('nearest partials:', partial_near[:5])
    print('farthest partials:', partial_near[-3:])

if __name__ == '__main__':
    main()
