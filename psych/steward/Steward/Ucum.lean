import Steward.UcumTables

/-! # The UCUM fence

A validity check for case-sensitive UCUM codes, ported rule for rule from the house's gated checker
(`gen/ucum_house.py`, the FHIR Steward's `generator/ucum.py`, built on the pinned UCUM essence 2.3). It decides only
validity, not dimension.

The grammar, as that checker reads it:
- every character in ASCII 33–126;
- an optional leading `/`, then a term: components joined by `.` or `/`;
- a component is `( term )`, an annotation `{…}`, or a symbol (a maximal run of characters outside `./(){}`),
  optionally followed by an annotation;
- a symbol is valid if it is all digits (a factor), or is a unit, or is a unit followed by a signed integer exponent;
- a unit is an atom, or a prefix followed by a base unit or a metric unit;
- an annotation runs from `{` to the first `}` and holds no `{`.

`Steward.Ledger` uses `valid` as the fence on dose units. Agreement with the gated checker is checked for every unit
string the FHIR census met (`Steward.UcumAgreement`). -/
namespace Steward.Ucum

def isAtom (s : String) : Bool := baseUnits.contains s || (units.map Prod.fst).contains s

/-- An atom a prefix may stand on: a base unit, or a unit marked metric. -/
def prefixable (s : String) : Bool := baseUnits.contains s || ((units.filter (·.2)).map Prod.fst).contains s

/-- A unit: an atom, or a prefix followed by a prefixable atom. -/
def isUnit (s : String) : Bool :=
  isAtom s || prefixes.any (fun p => p.isPrefixOf s && prefixable (s.drop p.length))

def isDigit (c : Char) : Bool := '0' ≤ c && c ≤ '9'

/-- The house checker's exponent split: the longest suffix of the form `[+-]?digits`, leaving a non-empty base. -/
def expSplit (cs : List Char) : Option (List Char) :=
  let r := cs.reverse
  let ds := r.takeWhile isDigit
  if ds.isEmpty then none else
  let rest := r.drop ds.length
  let rest := match rest with
    | c :: t => if c = '+' || c = '-' then t else rest
    | [] => []
  if rest.isEmpty then none else some rest.reverse

def symbolOk (cs : List Char) : Bool :=
  (!cs.isEmpty && cs.all isDigit) || isUnit (String.mk cs) ||
    (match expSplit cs with | some b => isUnit (String.mk b) | none => false)

def special (c : Char) : Bool := c = '.' || c = '/' || c = '(' || c = ')' || c = '{' || c = '}'

/-- Skip an annotation body: after `{`, to the first `}`; fails on a nested `{` or no `}`. -/
def annot : List Char → Option (List Char)
  | [] => none
  | '}' :: rest => some rest
  | '{' :: _ => none
  | _ :: rest => annot rest

def annotTail (cs : List Char) : Option (List Char) :=
  match cs with
  | '{' :: rest => annot rest
  | _ => some cs

mutual
  /-- Parse a term; return the unconsumed input. `fuel` bounds the nesting. -/
  def term : Nat → List Char → Option (List Char)
    | 0, _ => none
    | n + 1, cs => match component n cs with
      | some rest => termTail n rest
      | none => none
  def termTail : Nat → List Char → Option (List Char)
    | 0, _ => none
    | n + 1, cs => match cs with
      | '.' :: rest => (component n rest).bind (termTail n)
      | '/' :: rest => (component n rest).bind (termTail n)
      | _ => some cs
  def component : Nat → List Char → Option (List Char)
    | 0, _ => none
    | n + 1, cs => match cs with
      | '(' :: rest => match term n rest with
        | some (')' :: r2) => annotTail r2
        | _ => none
      | '{' :: rest => annot rest
      | _ =>
        let sym := cs.takeWhile (fun c => !special c)
        if sym.isEmpty then none else
        if symbolOk sym then annotTail (cs.drop sym.length) else none
end

/-- A UCUM code is valid when every character is in 33–126 and the whole code parses as a term (after an optional `/`). -/
def validChars (cs : List Char) : Bool := cs.all (fun c => 33 ≤ c.toNat && c.toNat ≤ 126)

def validList (cs : List Char) : Bool :=
  !cs.isEmpty && validChars cs &&
    (let body := match cs with | '/' :: rest => rest | _ => cs
     match term (2 * cs.length + 4) body with
     | some [] => true
     | _ => false)

def valid (s : String) : Bool := validList s.data

end Steward.Ucum
