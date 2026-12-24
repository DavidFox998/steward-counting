import Lake
open Lake DSL

package ALM1911

@[default_target]
lean_lib ALM1911 where
  moreLeanArgs := #["--tstack=4000000"]
