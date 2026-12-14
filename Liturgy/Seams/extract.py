#!/usr/bin/env python3
"""
Seam Psalms 1, 2 (gateway) and 150 (close) — DECLARATION BEFORE COUNTING
(2026-12-13, David order 22:44 PST).

Source: WLC 4.20 Ps.xml freeze SHA-256
  f8ca52eb40aff5bbcc69f5d9a4e6a668d93a5756d616e233986fa6602abec334
(same freeze as Acrostics / Superscriptions / Liturgy), public-domain text,
via superscriptions-work/verses.json (consonantal extraction from that Ps.xml).

Declared method (fixed before any count below is read):
- Token: consonantal word, split on whitespace AND maqqef (U+05BE).
- Normalization: final letters folded ךםןףץ -> כמנפצ. No other stemming,
  no prefix stripping, no lemma/Strong's merging. אשרי stays אשרי;
  ובדרך and דרך are DIFFERENT types under this method (printed as such).
- Type = distinct normalized token. Vocabulary of a psalm = its type set.
- Overlap matrix entries: |A∩B| (shared types), |A∪B|, Jaccard |A∩B|/|A∪B|
  kept as exact (numerator, denominator) pair; containment |A∩B|/min(|A|,|B|).
- Sets measured: Ps 1, Ps 2, gateway G = 1∪2 (types) with token count summed,
  Ps 150; pairs (1,2), (1,150), (2,150), (G,150).
- Ashrei frame: occurrences of exact type אשרי, with verse and token position;
  first token of Ps 1, position of אשרי in Ps 2's final verse, count in Ps 150,
  and whole-book count of psalms containing אשרי (context, same method).
- Frame tokens: first and last token of Ps 1, 2, 150 as extracted.
- Baseline (declared): Jaccard for every adjacent pair (n,n+1), n=1..149,
  same method; rank of (1,2) and of (149,150) in that distribution,
  ties counted explicitly. Lengths differ across psalms, so Jaccard is
  reported beside raw shared-type counts, never alone.
- Shared-type lists printed in full for (1,2), (1,150), (2,150), (G,150).

Prover limit: Lean proves arithmetic/relations over these extracted counts
and lists; extraction itself is script-computed from the frozen source.
"Gateway"/"twin pillars"/"close" are traditional framings, labeled;
theorems are about declared data. No axiom, no sorry.
"""
import json, collections, hashlib

ps = json.load(open('/home/hatch/workspace/superscriptions-work/verses.json'))
FINALS = str.maketrans('ךםןףץ', 'כמנפצ')

def toks(n):
    out = []
    for v in ps[str(n)]:
        for t in v.replace('־', ' ').split():
            out.append(t.translate(FINALS))
    return out

def types(n):
    return set(toks(n))

def pair(a, b):
    A, B = types(a), types(b)
    inter, union = A & B, A | B
    return dict(a=a, b=b, shared=len(inter), union=len(union),
                jaccard=[len(inter), len(union)],
                containment=[len(inter), min(len(A), len(B))],
                shared_types=sorted(inter))

res = {}
for n in (1, 2, 150):
    t = toks(n)
    res[f'ps{n}'] = dict(verses=len(ps[str(n)]), tokens=len(t),
                         types=len(set(t)), first=t[0], last=t[-1],
                         ashrei=t.count('אשרי'),
                         yhwh=sum(1 for x in t if x.startswith('יהוה')),
                         haleluyah=t.count('הללויה'))
G_tokens = toks(1) + toks(2)
G_types = types(1) | types(2)
res['gateway'] = dict(tokens=len(G_tokens), types=len(G_types),
                      ashrei=G_tokens.count('אשרי'))
res['pairs'] = [pair(1, 2), pair(1, 150), pair(2, 150)]
g150 = G_types & types(150)
res['gateway150'] = dict(shared=len(g150), union=len(G_types | types(150)),
                         jaccard=[len(g150), len(G_types | types(150))],
                         shared_types=sorted(g150))
# ashrei positions
for n in (1, 2, 150):
    pos = []
    for vi, v in enumerate(ps[str(n)], 1):
        vt = [t.translate(FINALS) for t in v.replace('־', ' ').split()]
        for ti, t in enumerate(vt, 1):
            if t == 'אשרי':
                pos.append([vi, ti, len(vt)])
    res[f'ps{n}']['ashrei_positions'] = pos
res['ashrei_book'] = dict(
    occurrences=sum(toks(n).count('אשרי') for n in range(1, 151)),
    psalms=sum(1 for n in range(1, 151) if 'אשרי' in types(n)))
# adjacent baseline
adj = []
for n in range(1, 150):
    A, B = types(n), types(n + 1)
    adj.append((n, len(A & B), len(A | B)))
def rank(pair_n):
    _, s, u = adj[pair_n - 1]
    greater = sum(1 for _, s2, u2 in adj if s2 * u > s * u2)
    equal = sum(1 for _, s2, u2 in adj if s2 * u == s * u2)
    return dict(pair=[pair_n, pair_n + 1], shared=s, union=u,
                greater=greater, equal_incl_self=equal, of=149)
res['adjacent_rank_1_2'] = rank(1)
res['adjacent_rank_149_150'] = rank(149)
res['adjacent_top'] = sorted(adj, key=lambda x: x[1] / x[2], reverse=True)[:5]
print(json.dumps(res, ensure_ascii=False, indent=1))
json.dump(res, open('/home/hatch/workspace/seams-work/seams.json', 'w'),
          ensure_ascii=False, indent=1)
