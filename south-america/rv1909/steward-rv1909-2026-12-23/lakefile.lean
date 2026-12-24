import Lake
open Lake DSL

package RV1909

@[default_target]
lean_lib RV1909 where
  moreLeanArgs := #["--tstack=4000000"]
