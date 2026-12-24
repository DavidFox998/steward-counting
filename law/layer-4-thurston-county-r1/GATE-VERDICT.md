# Gate verdict — Thurston County Code package (Claude's return of 2026-12-22)

**PASS**, with one named completion step (the Superseded module,
below). Gated by Talitha, 2026-12-22 ~19:20 PST, in
`~/workspace/law-steward-2026-12-21/gate-county/`.

- Return: `law-steward-county-supp79-2026-12-22.zip`, 4,643,538
  bytes, SHA-256
  `6273975c017d92a9dfd619d9d76b9a92187d77860a60d6eaa1a0e1978afe4410`
  — matches the reported hash. 90 files; internal SHA256SUMS all OK.
- Inputs: the census files bundled in the package are byte-identical
  to the gated Drive files (census.json `978430dc…`, body tokens
  `0413015b…`, apparatus tokens `5c3b33cf…`). Chapter 20.33 stands
  with its 23 sections.
- Build: fresh `lake build` (v4.12.0) from the extracted copy —
  completed successfully, 75/75 targets, ~12 minutes.
- Census: zero `sorry`, zero `native_decide` in code positions
  (the three "admit" hits are words inside quoted code text, as
  reported).
- Axiom audit: Talitha's own run (audit.sh's `--tstack=4000000`,
  one process) is identical to the shipped output — **20,474/20,474
  theorems depend on no axioms**; sorryAx nowhere.
- Totals proved in the package = the gate figures: body 964,735;
  section titles 13,252; history notes 37,394; note paragraphs
  8,619; sections 4,476; chapters 436; titles 26.

## Named completion step (not a failure)

`County/Superseded.lean` records the superseded printings' totals
(14 sections; body 1,460; titles 39; history 72; sum 1,571) as
counts only, because the census files as issued carried no token
lists for them. The lists now exist — generated 2026-12-22 by an
extended census run reproducing the census counts exactly, uploaded
to Drive as `superseded-tokens-v2.json`, SHA-256
`27d1586d1070f7d797f51904a47421e2c97dff88cff16ed5775b693e1d6bd4d7`.
When Claude rebuilds that one module against the lists, the package
is complete at the same standard as the titles.

## Census corrections carried

Claude caught two errors in CENSUS.md's prose against its own data;
both were Talitha's, both are corrected in the file with the
corrections recorded: the superseded paragraph's "1,466" (the figure
is 1,460; 14.35's share 968, 21.64's 492), and 6.76.070 named among
the listed-not-printed (it is printed, body 80). The package followed
the data in both places.
