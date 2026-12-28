/-
  UCUMCompound — systematic compound-expression measurement.

  Atom coverage (320/320 against the pinned UCUM essence) does
  not measure compound expressions. This harness declares a
  generated universe BEFORE counting, then measures parse,
  canonical form, canonical round-trip/idempotence, and
  conversion over every generated expression — no sampling.

  Declared universe (denominators are the generation rules):
  * atoms    = every code in Steward.Measure.unitTable
               (331 entries: the 320 essence atoms plus declared
               aliases such as `l`, `Ohm`, `ly`).
  * core     = 24 common codes listed below.
  * prefixes = every entry of Steward.Measure.prefixTable (24).

  Strata:
    pairProduct        a.b            atoms × atoms
    pairQuotient       a/b            atoms × atoms
    tripleCore         a.b/c          core × core × core
    tripleParen        a/(b.c)        core × core × core
    prefixedAtom       p·a            prefixes × atoms
    prefixedQuotient   p·a/b          prefixes × core × core
    exponentAtom       a2 a-1 a+2 a+1  4 × atoms (UCUM §9; `^` is not an operator)
    exponentPair       a2/b, a/b2     2 × core × core
    annotation         a{x}, a{x}/b, a/b{x}
    coefficient        10*3a, 2a, 10*3a/b

  Per expression, measured (Measured, not Proved — this is a
  counted run of the parser, printed with its denominator):
    parse        Measure.parseUnit succeeds
    canonical    canonicalOfParsed of the parse is defined
    roundtrip    canonical re-parses to same dimension,
                 annotation, and cross-equal factor
    kindRoundtrip / familyRoundtrip
                 canonical re-parses to same kind / same
                 quantity-kind family (added 2026-12-22;
                 previously a printed gap)
    idempotent   canonical of canonical = canonical
    convertSelf  convert 1·u to u succeeds (fenced kinds
                 refuse by design; that refusal is counted,
                 not hidden)
    pure         canonicalFormPure succeeds (validExpr +
                 parseUnit + canonicalOfParsed) — added
                 2026-12-21: the earlier counts measure
                 parseUnit re-parse only, never validExpr
                 re-validation of the canonical form
    pureIdem     canonicalFormPure canon = some canon, the
                 pure idempotence property itself, counted
                 over the same declared universe

  Conversion strata (from → to, value must be exactly 1):
    commuteProduct   a.b → b.a        atoms × atoms
    quotientExponent a/b → a.b-1     atoms × atoms

  Parse failures in the pair strata are classified by declared
  priority: affine in compound, logarithmic in compound,
  special in compound, grammar-character atom code, fenced
  denominator (quotient
  only), more than one fenced factor, other. (Priority puts the
  special-unit fences first so a logarithmic bracket atom such
  as `B[10.nV]` counts as logarithmic, not grammar.)
  The residual "other" count is printed; a nonzero residual is
  a finding, not a rounding error.

  Run: lake exe ucum-compound   (compiled; the generated
  universe is ~272k expressions and the interpreter is too
  slow for it — that limit is printed here, not hidden)
  No axiom, no sorry. License fence as in Steward.Measure:
  independent subset implementation, essence not transcribed.
-/
import Steward

open Steward.Measure
open Steward.UCUMCanonical (canonicalOfParsed canonicalFormPure crossEqBool)

namespace UCUMCompound

/-- 24 common codes for triple/prefix/annotation strata. -/
def core : List String := [
  "m", "g", "s", "A", "K", "mol", "cd", "L", "Hz", "N",
  "Pa", "J", "W", "V", "C", "Ohm", "min", "h", "d", "bar",
  "Cel", "[pH]", "[IU]", "eq"
]

def atoms : List UnitDef := unitTable
def codes : List String := atoms.map UnitDef.code
def prefixes : List String :=
  prefixTable.map (fun p => String.mk p.1)

/-! ## Per-expression measurement -/

structure Counts where
  total : Nat := 0
  parsed : Nat := 0
  canonical : Nat := 0
  roundtrip : Nat := 0
  kindRoundtrip : Nat := 0
  familyRoundtrip : Nat := 0
  idempotent : Nat := 0
  convertSelf : Nat := 0
  pure : Nat := 0
  pureIdem : Nat := 0
deriving Repr

def bump (b : Bool) (n : Nat) : Nat := if b then n + 1 else n

def measureOne (c : Counts) (expr : String) : Counts :=
  let c := { c with total := c.total + 1 }
  let c := match canonicalFormPure expr with
    | some canon =>
      { c with pure := c.pure + 1,
               pureIdem := bump (canonicalFormPure canon = some canon)
                 c.pureIdem }
    | none => c
  match parseUnit expr with
  | none => c
  | some u =>
    let c := { c with parsed := c.parsed + 1 }
    let selfOk := (convert ⟨Exact.one, u⟩ u).isSome
    let c := { c with convertSelf := bump selfOk c.convertSelf }
    match canonicalOfParsed u with
    | none => c
    | some canon =>
      let c := { c with canonical := c.canonical + 1 }
      match parseUnit canon with
      | none => c
      | some u₂ =>
        let rt := u.dim = u₂.dim && u.annotation = u₂.annotation
          && crossEqBool u.factor u₂.factor
        let idem := canonicalOfParsed u₂ = some canon
        { c with roundtrip := bump rt c.roundtrip,
                 kindRoundtrip :=
                   bump (u.kind = u₂.kind) c.kindRoundtrip,
                 familyRoundtrip :=
                   bump (u.family = u₂.family) c.familyRoundtrip,
                 idempotent := bump idem c.idempotent }

def measure (exprs : List String) : Counts :=
  exprs.foldl measureOne {}

def pct (n d : Nat) : String :=
  if d = 0 then "n/a"
  else
    let bp := n * 10000 / d
    s!"{bp / 100}.{bp % 100}%" |>.replace ".0%" ".00%"
    -- basis-point rendering; exact counts are the record

def line (name : String) (c : Counts) : String :=
  s!"{name}: total={c.total} parse={c.parsed} ({pct c.parsed c.total}) "
  ++ s!"canonical={c.canonical} roundtrip={c.roundtrip} "
  ++ s!"kindRoundtrip={c.kindRoundtrip} familyRoundtrip={c.familyRoundtrip} "
  ++ s!"idempotent={c.idempotent} convertSelf={c.convertSelf} "
  ++ s!"pure={c.pure} pureIdem={c.pureIdem}"

/-! ## Generated strata -/

def pairProduct : List String :=
  (codes.map fun a => codes.map fun b => a ++ "." ++ b).join

def pairQuotient : List String :=
  (codes.map fun a => codes.map fun b => a ++ "/" ++ b).join

def tripleCore : List String :=
  (core.map fun a => (core.map fun b =>
    core.map fun c => a ++ "." ++ b ++ "/" ++ c).join).join

def tripleParen : List String :=
  (core.map fun a => (core.map fun b =>
    core.map fun c => a ++ "/(" ++ b ++ "." ++ c ++ ")").join).join

def prefixedAtom : List String :=
  (prefixes.map fun p => codes.map fun a => p ++ a).join

def prefixedQuotient : List String :=
  (prefixes.map fun p => (core.map fun a =>
    core.map fun b => p ++ a ++ "/" ++ b).join).join

def exponentAtom : List String :=
  (codes.map fun a =>
    [a ++ "2", a ++ "-1", a ++ "+2", a ++ "+1"]).join

def exponentPair : List String :=
  ((core.map fun a => core.map fun b => a ++ "2/" ++ b)
   ++ (core.map fun a => core.map fun b => a ++ "/" ++ b ++ "2")).join

def annotation : List String :=
  (codes.map fun a => a ++ "{x}")
  ++ (core.map fun a => core.map fun b => a ++ "{beats}/" ++ b).join
  ++ (core.map fun a => core.map fun b => a ++ "/" ++ b ++ "{cells}").join

def coefficient : List String :=
  (codes.map fun a => ["10*3" ++ a, "2" ++ a]).join
  ++ (core.map fun a => core.map fun b => "10*3" ++ a ++ "/" ++ b).join

/-! ## Conversion strata: from → to, exact value 1 -/

structure ConvCounts where
  total : Nat := 0
  bothParse : Nat := 0
  converted : Nat := 0
  exactOne : Nat := 0
deriving Repr

def measureConv (pairs : List (String × String)) : ConvCounts :=
  pairs.foldl (fun c p =>
    let c := { c with total := c.total + 1 }
    match parseUnit p.1, parseUnit p.2 with
    | some u, some v =>
      let c := { c with bothParse := c.bothParse + 1 }
      match convert ⟨Exact.one, u⟩ v with
      | some q =>
        { c with converted := c.converted + 1,
                 exactOne := bump (crossEqBool q.value Exact.one)
                   c.exactOne }
      | none => c
    | _, _ => c) {}

def commuteProduct : List (String × String) :=
  (codes.map fun a => codes.map fun b =>
    (a ++ "." ++ b, b ++ "." ++ a)).join

def quotientExponent : List (String × String) :=
  (codes.map fun a => codes.map fun b =>
    (a ++ "/" ++ b, a ++ "." ++ b ++ "-1")).join

def convLine (name : String) (c : ConvCounts) : String :=
  s!"{name}: total={c.total} bothParse={c.bothParse} "
  ++ s!"converted={c.converted} exactOne={c.exactOne}"

/-! ## Parse-failure classification (pair strata)

Declared priority order; first matching class wins. -/

def grammarChar (code : String) : Bool :=
  code.toList.any (fun ch =>
    ch = '.' || ch = '/' || ch = '(' || ch = ')'
    || ch = '^' || ch = '*' || ch = '{' || ch = '}')
  || (match code.toList with
      | c :: _ => '0' ≤ c && c ≤ '9'
      | [] => false)

structure FailCounts where
  failures : Nat := 0
  grammarAtom : Nat := 0
  affine : Nat := 0
  logarithmic : Nat := 0
  special : Nat := 0
  multiFenced : Nat := 0
  denominatorFenced : Nat := 0
  other : Nat := 0
deriving Repr

def classifyPair (sep : String) : FailCounts :=
  (atoms.map fun a => atoms.map fun b => (a, b)).join
  |>.foldl (fun c p =>
    if (parseUnit (p.1.code ++ sep ++ p.2.code)).isSome then c
    else
      let c := { c with failures := c.failures + 1 }
      if p.1.kind = .affine || p.2.kind = .affine then
        { c with affine := c.affine + 1 }
      else if p.1.kind = .logarithmic
          || p.2.kind = .logarithmic then
        { c with logarithmic := c.logarithmic + 1 }
      else if p.1.kind = .special || p.2.kind = .special then
        { c with special := c.special + 1 }
      else if grammarChar p.1.code || grammarChar p.2.code then
        { c with grammarAtom := c.grammarAtom + 1 }
      else if sep = "/" && p.2.kind ≠ .linear then
        -- Legacy class, kept printed: fenced denominators
        -- (L/[IU], m/eq) parse since the 2026-12-21 fix, so a
        -- nonzero count here is a finding, not a boundary.
        { c with denominatorFenced := c.denominatorFenced + 1 }
      else if p.1.kind ≠ .linear && p.2.kind ≠ .linear then
        { c with multiFenced := c.multiFenced + 1 }
      else { c with other := c.other + 1 }) {}

def failLine (name : String) (c : FailCounts) : String :=
  s!"{name} failures={c.failures} grammarAtom={c.grammarAtom} "
  ++ s!"affine={c.affine} logarithmic={c.logarithmic} "
  ++ s!"special={c.special} "
  ++ s!"multiFenced={c.multiFenced} "
  ++ s!"denominatorFenced={c.denominatorFenced} other={c.other}"

/-! ## Report -/

def report : String :=
  let strata : List (String × List String) := [
    ("pairProduct", pairProduct),
    ("pairQuotient", pairQuotient),
    ("tripleCore", tripleCore),
    ("tripleParen", tripleParen),
    ("prefixedAtom", prefixedAtom),
    ("prefixedQuotient", prefixedQuotient),
    ("exponentAtom", exponentAtom),
    ("exponentPair", exponentPair),
    ("annotation", annotation),
    ("coefficient", coefficient)
  ]
  let measured := strata.map (fun s => (s.1, measure s.2))
  let lines := measured.map (fun s => line s.1 s.2)
  let grand := measured.foldl
    (fun acc s =>
      let c := s.2
      { total := acc.total + c.total,
        parsed := acc.parsed + c.parsed,
        canonical := acc.canonical + c.canonical,
        roundtrip := acc.roundtrip + c.roundtrip,
        kindRoundtrip := acc.kindRoundtrip + c.kindRoundtrip,
        familyRoundtrip := acc.familyRoundtrip + c.familyRoundtrip,
        idempotent := acc.idempotent + c.idempotent,
        convertSelf := acc.convertSelf + c.convertSelf,
        pure := acc.pure + c.pure,
        pureIdem := acc.pureIdem + c.pureIdem })
    ({} : Counts)
  String.intercalate "\n" (
    [s!"atoms={atoms.length} core={core.length} "
     ++ s!"prefixes={prefixes.length}"]
    ++ lines
    ++ [line "TOTAL" grand,
        convLine "commuteProduct" (measureConv commuteProduct),
        convLine "quotientExponent" (measureConv quotientExponent),
        failLine "pairProduct" (classifyPair "."),
        failLine "pairQuotient" (classifyPair "/")])

/-- Declared denominators, kernel-decided where the kernel
    reaches; atoms.length = 331 is printed in the report
    header (decide on the full table hits maxRecDepth, and
    native_decide is not house style). -/
theorem core_count : core.length = 24 := by decide
theorem prefixes_count : prefixes.length = 24 := by decide

end UCUMCompound

def main : IO Unit := IO.println UCUMCompound.report
