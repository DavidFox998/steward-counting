import Lake
open Lake DSL

package TokenMapRules

@[default_target]
lean_lib TokenMapRules where
  moreLeanArgs := #["--tstack=4000000"]
