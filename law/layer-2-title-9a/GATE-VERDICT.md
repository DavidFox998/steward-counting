# Gate verdict — Layer 2, RCW Title 9A (Washington Criminal Code)

**PASS — gated 2026-12-23 by Talitha.**

Return: `law-steward-rcw9a-2026-12-23.zip`, SHA-256
`087472481f8712979769a334920a7e9b7ef7a55d41275460521c17ac44df3f34`,
4,549,037 bytes, 89 files. Internal SHA256SUMS verify with zero
failures.

## What the gate checked

- **Inputs are the gated inputs.** The bundled pin
  (`source/rcw-title-9a.pdf`) hashes to `1fff8b12…` — byte for
  byte the pin Talitha took on 2026-12-22. All seven bundled
  census files match the build order's hash table exactly
  (census.json `280e570a…`, CENSUS.md `574de80b…`, RULES.md
  `9c570c4f…`, parse_9a.py `ab03286d…`, verify_9a.py
  `cb7c74fc…`, extract-default `9073a02b…`, extract-layout
  `7826c402…`).
- **Fresh build.** Built from the extracted zip on the rented
  gate box (i7-14700KF, Lean v4.12.0): 70 targets, build
  completed successfully, 0 errors, 0 warnings.
- **Own axiom audit.** Talitha's own audit run on the box
  (raised thread stack): **2,068 theorems, every one
  axiom-free**, output **byte-identical** to the shipped
  `audit-axioms.out` (SHA-256
  `57ec6a2e38ea7691014f43a1b0d4cb8d6d4795b6b286378f6dabb993c7dddfc9`
  on both sides).
- **Reproducibility.** The generator re-run on the box exits 0,
  prints the gate figures from the data (title 2,092; body
  91,209; hist 6,460; note 12,093; 402 sections; 32 chapters;
  apparatus 2,992), and reproduces every generated file byte
  for byte (recursive diff against the shipped tree: empty).
- **No shortcuts.** sorry 0, native_decide 0 in the sources
  ("admitted" appears only as statute text).

## Gate figures (Title 9A)

- Body 91,209 · titles 2,092 · history 6,460 · notes 12,093 ·
  apparatus 2,992 · superseded 0 sections / 0 words
- 402 sections in 32 chapters; certification dates split
  20 chapters at 7/12/2024, 4 at 8/15/2025, 8 at 7/15/2026
- 2,068 theorems, axiom-free

Layer 2 is open: its first title stands gated. Next in the
plan's order is Title 9.94A (census and build with Claude under
the 2026-12-23 order; the pin is already in Drive), then 10, 9,
13, 46, 69.50, 3.
