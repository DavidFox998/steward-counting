import Lake
open Lake DSL

package RCW9A

@[default_target]
lean_lib RCW9A where
  moreLeanArgs := #["--tstack=4000000"]
