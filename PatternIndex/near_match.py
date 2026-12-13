#!/usr/bin/env python3
"""Subsequence near-matcher: hymn partials vs clean divisions.
Declaration: PatternIndex/NEAR-DECLARATION.md (2026-12-13 01:44 PST, before counting).
Rule: partial legible sequence aligns to a contiguous window of clean sequence
with <=1 edit (sub/ins/del) on legible units. Alphabets: sign tokens (primary),
wedge values (secondary). Secondary measure: longest common contiguous run.
"""
import csv, json, random
import numpy as np
from collections import defaultdict

POOL = '/home/hatch/workspace/push-staging/cuneiform-pool-count/Cuneiform/pool-statements.tsv'
PART = '/home/hatch/workspace/push-staging/cuneiform-partial/Cuneiform/partial-statements.tsv'
OUT_TSV = '/home/hatch/workspace/push-staging/pattern-index-near/PatternIndex/near-matches.tsv'
OUT_JSON = '/home/hatch/workspace/pattern-index-near-work/near-results.json'

def load():
    pool = list(csv.DictReader(open(POOL), delimiter='\t'))
    part = list(csv.DictReader(open(PART), delimiter='\t'))
    clean = [r for r in pool if r['counted'] == '1']
    partials = [r for r in part if r['counted_partial'] == '1']
    assert len(clean) == 37 and len(partials) == 38, (len(clean), len(partials))
    return clean, partials

# ---------- semi-global edit distance (P vs any substring of C), numpy ----------
def semiglobal_edit(P, C):
    """min over substrings W of C of Levenshtein(P, W). P, C: int arrays."""
    m, n = len(P), len(C)
    if m == 0:
        return 0
    # dp over C positions 0..n for current prefix of P; dp0[j]=0 (free start)
    dp = np.zeros(n + 1, dtype=np.int64)
    ar = np.arange(n + 1)
    for i in range(1, m + 1):
        cost = np.empty(n + 1, dtype=np.int64)
        cost[0] = 1  # placeholder, handled below
        cost[1:] = (C != P[i - 1]).astype(np.int64)
        base = np.minimum(dp + 1, np.concatenate(([10**9], dp[:-1])) + cost)
        base[0] = i  # P[:i] vs empty substring
        # insertion chain: dp_new[j] = min_k<=j base[k] + (j-k)
        dp = ar + np.minimum.accumulate(base - ar)
    return int(dp.min())

def naive_semiglobal(P, C):
    m, n = len(P), len(C)
    dp = [0] * (n + 1)
    for i in range(1, m + 1):
        ndp = [i] + [0] * n
        for j in range(1, n + 1):
            ndp[j] = min(dp[j] + 1, ndp[j - 1] + 1, dp[j - 1] + (0 if P[i-1] == C[j-1] else 1))
        dp = ndp
    return min(dp)

def brute_window_edit(P, C):
    """Independent check: Levenshtein(P, C[a:b]) minimised over all windows
    with length in [len(P)-2, len(P)+2] (any window within edit d of P has
    length within d; for d<=2 this covers the minimum if it is <=2; caller
    also checks exact substring). Returns (dist, a, b)."""
    m, n = len(P), len(C)
    best = (10**9, None, None)
    for a in range(n + 1):
        for ln in range(max(0, m - 2), m + 3):
            b = a + ln
            if b > n:
                continue
            W = C[a:b]
            # naive Levenshtein P vs W
            dp = list(range(len(W) + 1))
            for i in range(1, m + 1):
                ndp = [i] + [0] * len(W)
                for j in range(1, len(W) + 1):
                    ndp[j] = min(dp[j] + 1, ndp[j-1] + 1,
                                 dp[j-1] + (0 if P[i-1] == W[j-1] else 1))
                dp = ndp
            d = dp[len(W)]
            if d < best[0]:
                best = (d, a, b)
    return best

# ---------- longest common substring via suffix automaton of C ----------
class SAM:
    def __init__(self, s):
        self.link = [-1]; self.length = [0]; self.next = [dict()]; self.endpos = [-1]
        last = 0
        for idx, ch in enumerate(s):
            cur = len(self.length)
            self.length.append(self.length[last] + 1)
            self.link.append(0); self.next.append(dict()); self.endpos.append(idx)
            p = last
            while p != -1 and ch not in self.next[p]:
                self.next[p][ch] = cur
                p = self.link[p]
            if p == -1:
                self.link[cur] = 0
            else:
                q = self.next[p][ch]
                if self.length[p] + 1 == self.length[q]:
                    self.link[cur] = q
                else:
                    clone = len(self.length)
                    self.length.append(self.length[p] + 1)
                    self.next.append(dict(self.next[q]))
                    self.link.append(self.link[q])
                    self.endpos.append(self.endpos[q])
                    while p != -1 and self.next[p].get(ch) == q:
                        self.next[p][ch] = clone
                        p = self.link[p]
                    self.link[q] = self.link[cur] = clone
            last = cur
    def longest_match(self, t):
        """Return (length, end_index_in_t) of longest substring of t in the SAM text."""
        v, l, best, best_end = 0, 0, 0, -1
        for i, ch in enumerate(t):
            if ch in self.next[v]:
                v = self.next[v][ch]; l += 1
            else:
                while v != -1 and ch not in self.next[v]:
                    v = self.link[v]
                if v == -1:
                    v, l = 0, 0
                    continue
                l = self.length[v] + 1
                v = self.next[v][ch]
            if l > best:
                best, best_end = l, i
        return best, best_end

def naive_lcs_substring(P, C):
    best = 0
    sC = set()
    # brute via DP for verification on demand (small/nearest pairs only)
    prev = [0] * (len(C) + 1)
    for i in range(1, len(P) + 1):
        cur = [0] * (len(C) + 1)
        for j in range(1, len(C) + 1):
            if P[i-1] == C[j-1]:
                cur[j] = prev[j-1] + 1
                best = max(best, cur[j])
        prev = cur
    return best

def selftest():
    rng = random.Random(20261213)
    for _ in range(300):
        P = [rng.randint(0, 3) for _ in range(rng.randint(0, 12))]
        C = [rng.randint(0, 3) for _ in range(rng.randint(0, 14))]
        a = semiglobal_edit(np.array(P), np.array(C))
        b = naive_semiglobal(P, C)
        assert a == b, (P, C, a, b)
        sam = SAM(C)
        l, _ = sam.longest_match(P)
        assert l == naive_lcs_substring(P, C), (P, C, l)
    print('selftest OK: numpy semiglobal == naive DP; SAM == naive LCS-substring (300 random cases)')

def main():
    selftest()
    clean, partials = load()
    sign_id = {}
    def enc_signs(tokens):
        out = []
        for t in tokens:
            if t not in sign_id:
                sign_id[t] = len(sign_id) + 1
            out.append(sign_id[t])
        return out
    C = []
    for r in clean:
        C.append({
            'id': f"{r['text_id']} {r['division']}",
            'signs': enc_signs(r['signs'].split()),
            'vals': [int(x) for x in r['vals'].split()],
        })
    P = []
    for r in partials:
        P.append({
            'id': f"{r['text_id']} {r['division']}",
            'legibility': float(r['legibility']),
            'signs': enc_signs(r['legible_signs'].split()),
            'vals': [int(x) for x in r['legible_vals'].split()],
            'sign_tokens': r['legible_signs'].split(),
        })
    # SAMs per clean per alphabet
    for c in C:
        c['sam_signs'] = SAM(c['signs'])
        c['sam_vals'] = SAM(c['vals'])
        c['signs_np'] = np.array(c['signs']); c['vals_np'] = np.array(c['vals'])

    rows = []
    for p in P:
        p_signs_np = np.array(p['signs']); p_vals_np = np.array(p['vals'])
        for c in C:
            e_sign = semiglobal_edit(p_signs_np, c['signs_np'])
            e_val = semiglobal_edit(p_vals_np, c['vals_np'])
            run_sign, end_sign = c['sam_signs'].longest_match(p['signs'])
            run_val, _ = c['sam_vals'].longest_match(p['vals'])
            rows.append({
                'partial': p['id'], 'clean': c['id'],
                'legibility': p['legibility'], 'legible_len': len(p['signs']),
                'clean_len': len(c['signs']),
                'edit_sign': e_sign, 'run_sign': run_sign,
                'score_sign': run_sign / len(p['signs']) if p['signs'] else 0.0,
                'run_sign_end_in_partial': end_sign,
                'edit_val': e_val, 'run_val': run_val,
                'score_val': run_val / len(p['vals']) if p['vals'] else 0.0,
                'match_sign': int(e_sign <= 1), 'match_val': int(e_val <= 1),
            })
    assert len(rows) == 38 * 37

    with open(OUT_TSV, 'w', newline='') as f:
        w = csv.DictWriter(f, delimiter='\t', fieldnames=[
            'partial','clean','legibility','legible_len','clean_len',
            'edit_sign','run_sign','score_sign','edit_val','run_val','score_val',
            'match_sign','match_val'])
        w.writeheader()
        for r in rows:
            w.writerow({k: (f"{r[k]:.4f}" if isinstance(r[k], float) else r[k])
                        for k in w.fieldnames})

    matches_sign = [r for r in rows if r['match_sign']]
    matches_val = [r for r in rows if r['match_val']]

    # per-partial best
    by_partial = defaultdict(list)
    for r in rows:
        by_partial[r['partial']].append(r)
    best = []
    for pid, rs in by_partial.items():
        b_run = max(rs, key=lambda r: (r['score_sign'], r['run_sign']))
        b_edit = min(rs, key=lambda r: r['edit_sign'])
        best.append({'partial': pid, 'legibility': rs[0]['legibility'],
                     'legible_len': rs[0]['legible_len'],
                     'best_score_sign': b_run['score_sign'], 'best_run_sign': b_run['run_sign'],
                     'best_run_clean': b_run['clean'],
                     'min_edit_sign': b_edit['edit_sign'], 'min_edit_clean': b_edit['clean']})
    scores = sorted(b['best_score_sign'] for b in best)
    def pct(q):
        return scores[min(len(scores)-1, int(q * len(scores)))]
    summary = {
        'pairs': len(rows),
        'matches_sign': [{k: r[k] for k in ('partial','clean','edit_sign','legible_len')} for r in matches_sign],
        'matches_val': [{k: r[k] for k in ('partial','clean','edit_val','legible_len')} for r in matches_val],
        'best_score_sign_distribution': {
            'min': scores[0], 'q1': pct(0.25), 'median': pct(0.5),
            'q3': pct(0.75), 'max': scores[-1]},
        'min_edit_sign_overall': min(r['edit_sign'] for r in rows),
        'min_edit_val_overall': min(r['edit_val'] for r in rows),
        'best_per_partial': sorted(best, key=lambda b: -b['best_score_sign']),
        'nearest_by_edit_sign': sorted(
            [{k: r[k] for k in ('partial','clean','edit_sign','legible_len','run_sign','score_sign')}
             for r in rows], key=lambda r: r['edit_sign'])[:10],
        'nearest_by_score_sign': sorted(
            [{k: r[k] for k in ('partial','clean','edit_sign','legible_len','run_sign','score_sign')}
             for r in rows], key=lambda r: -r['score_sign'])[:10],
    }

    # ---- independent verification: brute-force windows on matches + nearest ----
    pmap = {p['id']: p for p in P}; cmap = {c['id']: c for c in C}
    verify = []
    targets = {(r['partial'], r['clean']) for r in matches_sign + matches_val}
    targets |= {(r['partial'], r['clean']) for r in summary['nearest_by_edit_sign'][:5]}
    targets |= {(r['partial'], r['clean']) for r in summary['nearest_by_score_sign'][:5]}
    rowmap = {(r['partial'], r['clean']): r for r in rows}
    for pid, cid in sorted(targets):
        p, c = pmap[pid], cmap[cid]
        d_sign, a, b = brute_window_edit(p['signs'], c['signs'])
        # brute window search only covers dist<=2 exactly; if scan said >2, brute must agree >2 or equal
        scan = rowmap[(pid, cid)]['edit_sign']
        agree_edit = (d_sign == scan) if scan <= 2 else (d_sign > 2)
        run_naive = naive_lcs_substring(p['signs'], c['signs'])
        verify.append({'partial': pid, 'clean': cid, 'scan_edit_sign': scan,
                       'brute_edit_sign': d_sign, 'brute_window': [a, b],
                       'edit_agree': bool(agree_edit),
                       'scan_run_sign': rowmap[(pid, cid)]['run_sign'],
                       'naive_run_sign': run_naive,
                       'run_agree': bool(run_naive == rowmap[(pid, cid)]['run_sign'])})
    summary['verification'] = verify
    assert all(v['edit_agree'] and v['run_agree'] for v in verify), verify

    json.dump(summary, open(OUT_JSON, 'w'), indent=1)
    print(json.dumps({k: summary[k] for k in
          ('pairs','matches_sign','matches_val','best_score_sign_distribution',
           'min_edit_sign_overall','min_edit_val_overall')}, indent=1))
    print('nearest by edit:', summary['nearest_by_edit_sign'][:5])
    print('nearest by score:', summary['nearest_by_score_sign'][:5])
    print('verification pairs:', len(verify), 'all agree')

if __name__ == '__main__':
    main()
