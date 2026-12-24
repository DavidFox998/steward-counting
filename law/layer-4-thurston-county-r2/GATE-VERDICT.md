# Gate verdict — Thurston County Code, Layer 4, return r2 (Superseded rebuild)

Gated by Talitha, 2026-12-23. Return: `county-code-2026-12-22.zip` as
rebuilt with the Superseded chapters carried as token data (Claude's
job 1 of the queue, per ORDER-CLAUDE-SUPERSEDED-REBUILD).

## Verdict: PASS

## Checks

- **Zip identity.** SHA-256
  `579f6cb6764272b3542fd76e24b728669c590e0a7693f201daf0901c08ae4acc`,
  4,656,165 bytes — matches the reported values. Internal SHA256SUMS:
  91/91 OK.
- **Bundled census data is the gated data.** census.json `978430dc…`,
  body-tokens-v2 `0413015b…`, apparatus-tokens-v2 `5c3b33cf…`,
  superseded-tokens-v2 `27d1586d…` — all match the gated census hashes.
- **Diff against the gated r1 package.** Among the Lean data modules,
  only `County/Superseded.lean` differs — the rebuild, as ordered.
  Every other generated module is byte-identical to r1. (README,
  STUDY-NOTE, SHA256SUMS, audit files, build.log and the generator
  differ as the rebuild requires; r2 adds
  `census/superseded-tokens-v2.json` and the order file.)
- **Superseded token data.** From the bundled census:
  `superseded_printings` = 14 sections in 2 chapters, titles 39,
  body 1,460, history 72, notes 0, combined 1,571 — reproduced
  exactly by summing `superseded-tokens-v2.json` section by section.
- **Fresh build.** `lake build` (leanprover/lean4:v4.12.0) run fresh
  in the extracted package: 75/75 targets, "Build completed
  successfully", no errors or warnings.
- **Census of the sources.** Zero `sorry`, zero `native_decide` in
  the package's Lean sources.
- **Axiom audit, run by the gate.** `lake env lean
  --tstack=4000000 audit-axioms.lean`: 20,545 theorems, every one
  "does not depend on any axioms", and the output is byte-identical
  to the shipped `audit-axioms.out`. The count reconciles:
  20,474 (r1) − 2 (the two list-length theorems) + 73 (data theorems
  over the 14 rebuilt sections) = 20,545.

## Note (documentation lag, not a defect)

The bundled CENSUS.md hashes to `524b8d44…` — the original edition,
the same file r1 bundled. The corrected edition (`9b662daa…`, with
the 1,460 figure and the 6.76.070 printing note) lives in the census
directory and Drive. The package's data files are the corrected,
gated ones; only the bundled prose lags. Worth sweeping into the
next package revision.

## Standing limits (unchanged)

The two Superior-court printings stand apart in the census, neither
governing; the census binds supplements at three certification
dates. Nothing published, pushed, minted or sent; delivery to Jenna
is David's word alone.
