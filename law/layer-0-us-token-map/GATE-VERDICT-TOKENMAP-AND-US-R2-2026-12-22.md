# GATE VERDICT — Token map (Job 2) and U.S. package regeneration (Job 1)
**2026-12-22, Talitha's independent gate. BOTH JOBS PASS.**

## Artifacts as received (Drive, downloaded 2026-12-22)
- Job 1: `law-steward-us-constitution-2026-12-21-r2.zip`, 58,709 B,
  SHA-256 `a1c0e63900761a8a802f4d96ee27b644326dae6ef3152187dc03eadd51a909f5`
  — matches the builder's stated hash exactly. 21 files; internal
  SHA256SUMS verify clean.
- Job 2: `token-map-us-2026-12-21.zip`, 131,985 B,
  SHA-256 `aa7cd08c6de66801a6606f4cbeff7f3034f68dbb14347a6afd475aa6e0983bdf`
  — matches exactly. 29 files; internal SHA256SUMS verify clean.

## Job 1 — U.S. package regenerated on the corrected census: PASS
- Bundled census hashes to `fedd9ccc…b4a2`, the corrected census of
  record. Data diff against the first gated package, measured on the
  token strings: **exactly 21 positions differ, every one
  "Section" → "Section."** in Articles.lean; Amendments, Totals and
  Quote data identical; Examples 12 → 15 theorems (the three heading
  examples the order anticipated).
- Fresh `lake build` (v4.12.0): exit 0.
- Census: 0 code-position `sorry`, 0 `native_decide`; 134 decls.
- Talitha's own axiom audit is **identical** to the shipped
  `audit-axioms.out`: **134/134 theorems depend on no axioms.**

## Job 2 — the token map: PASS
- `token-map-us.json` SHA-256 `8363516a…b3e1` as stated. Header
  carries the pin (`4d85f1cb…`, the Congress.gov Literal Print) and
  the corrected census hash (`fedd9ccc…b4a2`).
- **Independent reconstruction:** Talitha rebuilt the concordance
  from the corrected census with her own script — the result is
  identical to the shipped map: **1,569 distinct tokens, 7,403
  occurrences**, unit labels in census order, every occurrence list
  ordered by unit then position, counts summing to the body total.
- Fresh `lake build` (v4.12.0): exit 0, 17/17 targets (7m28s here).
- Census: 0 code-position `sorry`, 0 `native_decide`; 215 decls.
- Talitha's own axiom audit is **identical** to the shipped output:
  **215/215 theorems depend on no axioms.** Soundness, completeness,
  and the 7,403 corollary are among them, as ordered.
- The builder's two judgement calls are confirmed as the order's
  conservative reading: JSON units named by census label, Lean units
  numbered from 0 in census order, positions 1-based in both; tokens
  compared as exact printed text ("Section." ≠ "Section"), any
  merging reserved for a separate declared layer.

**The token map exists and stands gated. The U.S. layer of the Law
Steward is now: corrected-census package (r2) + token map, both
axiom-free.**
