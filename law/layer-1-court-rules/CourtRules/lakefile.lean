import Lake
open Lake DSL

package Rules

-- The full-body quotation of CrR 3.3 (1,966 words) is checked by one `decide`, which needs a larger thread stack
-- than Lean's default; the same flag the axiom audit uses.
@[default_target]
lean_lib Rules where
  moreLeanArgs := #["--tstack=4000000"]
