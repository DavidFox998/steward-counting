#!/usr/bin/env python3
"""Regenerate the MT/LXX piece list and counts. Declaration in
LXXMap.lean header / RESULTS.md, fixed before counting."""
from collections import Counter
import json

pieces = [(n, n) for n in range(1, 9)]
pieces += [(9, 9), (10, 9)]                      # merge MT 9+10 = LXX 9
pieces += [(n, n - 1) for n in range(11, 114)]   # LXX one behind
pieces += [(114, 113), (115, 113)]               # merge = LXX 113
pieces += [(116, 114), (116, 115)]               # split MT 116
pieces += [(n, n - 1) for n in range(117, 147)]  # LXX one behind
pieces += [(147, 146), (147, 147)]               # split MT 147
pieces += [(n, n) for n in range(148, 151)]      # identical close
# LXX 151: outside the numbered 150, no MT counterpart, not a piece.

mc, lc = Counter(m for m, _ in pieces), Counter(l for _, l in pieces)
special = {9, 10, 114, 115, 116, 147}
print("pieces", len(pieces))
print("mt coverage", sorted(mc) == list(range(1, 151)),
      "lxx coverage", sorted(lc) == list(range(1, 151)))
print("mt splits", [n for n in range(1, 151) if mc[n] == 2])
print("lxx merges", [n for n in range(1, 151) if lc[n] == 2])
print("identical segment", sum(1 for m, l in pieces if m not in special and m == l))
print("shifted segment", sum(1 for m, l in pieces if m not in special and m == l + 1))
print("special pieces", sum(1 for m, _ in pieces if m in special))
print("diff 0/1/2", [sum(1 for m, l in pieces if m - l == d) for d in (0, 1, 2)])
print("diff2 pieces", [(m, l) for m, l in pieces if m - l == 2])
json.dump({"pieces": [{"mt": m, "lxx": l} for m, l in pieces],
           "splits": [{"mt": 116, "verses": 19, "lxx": [[114, 1, 9], [115, 10, 19]]},
                      {"mt": 147, "verses": 20, "lxx": [[146, 1, 11], [147, 12, 20]]}],
           "merges": [{"lxx": 9, "mt": [9, 10]}, {"lxx": 113, "mt": [114, 115]}],
           "lxx151": "outside the numbered 150; no MT counterpart in this map"},
          open("lxxmap.json", "w"), indent=1)
