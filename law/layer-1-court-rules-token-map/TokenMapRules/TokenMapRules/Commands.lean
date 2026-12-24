import Lean
open Lean Elab Command Meta

/-! Two small commands, so that very large literal data and large decisions are checked by the kernel directly.

* `kernel_decide n : p` adds `theorem n : p := of_decide_eq_true (Eq.refl true)` — the term `decide` produces —
  type-checked by the kernel only (the elaborator does not evaluate the decision first).
* `str_list n := ["a", "b", …]`, `nat_pairs n := [(1, 2), …]`, `nat_list n := [1, 2, …]` add a definition whose value
  is that literal list, built directly as a term (`List.cons` of string or raw natural-number literals) and
  type-checked by the kernel; the elaborator's per-literal work is skipped.
* `kernel_thm n : T := e` elaborates `e` on its own (no expected type) and adds `theorem n : T := e`, with the kernel
  checking that `e` has type `T`. Used for the composition theorems, whose statements unfold definitionally to the
  conjunction of the checks they are built from.

None of these adds an axiom or skips the kernel: every declaration they add is type-checked by the kernel, exactly as
an ordinary `theorem` or `def` is. -/

syntax (name := kernelDecide) "kernel_decide " ident " : " term : command

@[command_elab kernelDecide] def elabKernelDecide : CommandElab := fun stx => do
  let declName := (← getCurrNamespace) ++ stx[1].getId
  liftTermElabM do
    let type ← Term.elabType stx[3]
    Term.synthesizeSyntheticMVarsNoPostponing
    let type ← instantiateMVars type
    let inst ← synthInstance (mkApp (mkConst ``Decidable) type)
    let pf := mkApp3 (mkConst ``of_decide_eq_true) type inst
      (mkApp2 (mkConst ``Eq.refl [levelOne]) (mkConst ``Bool) (mkConst ``Bool.true))
    addDecl (Declaration.thmDecl { name := declName, levelParams := [], type := type, value := pf })

def mkListExpr (ty : Expr) (xs : Array Expr) : Expr :=
  xs.foldr (fun x acc => mkApp3 (mkConst ``List.cons [levelZero]) ty x acc) (mkApp (mkConst ``List.nil [levelZero]) ty)

def addDataDef (declName : Name) (ty : Expr) (val : Expr) : CommandElabM Unit := do
  let lty := mkApp (mkConst ``List [levelZero]) ty
  let d : DefinitionVal := { name := declName, levelParams := [], type := lty, value := val,
                             hints := ReducibilityHints.regular 0, safety := DefinitionSafety.safe }
  liftCoreM <| addDecl (Declaration.defnDecl d)

syntax (name := strList) "str_list " ident " := " "[" str,* "]" : command
@[command_elab strList] def elabStrList : CommandElab := fun stx => do
  let declName := (← getCurrNamespace) ++ stx[1].getId
  let xs := stx[4].getSepArgs.map fun s => mkStrLit s.isStrLit?.get!
  addDataDef declName (mkConst ``String) (mkListExpr (mkConst ``String) xs)

syntax (name := natPairs) "nat_pairs " ident " := " "[" ("(" num ", " num ")"),* "]" : command
@[command_elab natPairs] def elabNatPairs : CommandElab := fun stx => do
  let declName := (← getCurrNamespace) ++ stx[1].getId
  let pt := mkApp2 (mkConst ``Prod [levelZero, levelZero]) (mkConst ``Nat) (mkConst ``Nat)
  let xs := stx[4].getSepArgs.map fun s =>
    mkApp4 (mkConst ``Prod.mk [levelZero, levelZero]) (mkConst ``Nat) (mkConst ``Nat)
      (mkRawNatLit s[1].isNatLit?.get!) (mkRawNatLit s[3].isNatLit?.get!)
  addDataDef declName pt (mkListExpr pt xs)

syntax (name := natList) "nat_list " ident " := " "[" num,* "]" : command
@[command_elab natList] def elabNatList : CommandElab := fun stx => do
  let declName := (← getCurrNamespace) ++ stx[1].getId
  let xs := stx[4].getSepArgs.map fun s => mkRawNatLit s.isNatLit?.get!
  addDataDef declName (mkConst ``Nat) (mkListExpr (mkConst ``Nat) xs)

syntax (name := kernelThm) "kernel_thm " ident " : " term " := " term : command

@[command_elab kernelThm] def elabKernelThm : CommandElab := fun stx => do
  let declName := (← getCurrNamespace) ++ stx[1].getId
  liftTermElabM do
    let type ← Term.elabType stx[3]
    let val ← Term.elabTerm stx[5] none
    Term.synthesizeSyntheticMVarsNoPostponing
    let type ← instantiateMVars type
    let val ← instantiateMVars val
    addDecl (Declaration.thmDecl { name := declName, levelParams := [], type := type, value := val })
