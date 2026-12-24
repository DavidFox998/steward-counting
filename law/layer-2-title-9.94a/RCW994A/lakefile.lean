import Lake
open Lake DSL

package RCW994A

@[default_target]
lean_lib RCW994A where
  moreLeanArgs := #["--tstack=4000000"]
