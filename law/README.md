# Law Steward — gated layers

The Law Steward builds: legal texts pinned, counted, and carried as
Lean 4 theorems, each layer independently gated before placement.
Every layer below is axiom-free in its gate's own terms — the audit
in each package was re-run at the gate and matched the shipped
output. Each folder holds the gated package as shipped, its
`GATE-VERDICT.md`, and a README with the figures of record.

| Layer | Contents | Theorems | Gate |
|---|---|---|---|
| Layer 0 | [Washington State Constitution](layer-0-wa-constitution/) | 640 | PASS 2026-12-21 |
| Layer 0 | [United States Constitution (r2)](layer-0-us-constitution/) | 134 | PASS 2026-12-22 |
| Layer 0 | [United States Constitution token map](layer-0-us-token-map/) | 215 | PASS 2026-12-22 |
| Layer 4 | [Thurston County Code (r1)](layer-4-thurston-county-r1/) | 20,474 | PASS 2026-12-22 |
| Layer 4 | [Thurston County Code (r2, Superseded rebuild)](layer-4-thurston-county-r2/) | 20,545 | PASS 2026-12-23 |
| Layer 1 | [Washington court rules (v3)](layer-1-court-rules/) | 3,336 | PASS 2026-12-22 |
| Layer 1 | [Court rules token map](layer-1-court-rules-token-map/) | 4,110 | PASS 2026-12-23 |
| Layer 2 | [RCW Title 9A](layer-2-title-9a/) | 2,068 | PASS 2026-12-23 |
| Layer 2 | [RCW Title 9.94A](layer-2-title-9.94a/) | 735 | PASS 2026-12-24 |

Layer 2 continues: Title 9.94A (Sentencing Reform Act of 1981) is
placed — gate PASS 2026-12-24: 735 axiom-free theorems; 165
sections; census body 77,483, titles 990, history 5,388, notes
17,934, apparatus 1,221; pin `abb7cd44…`.
