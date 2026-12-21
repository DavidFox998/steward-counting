/-
  Steward.ReceiptJson — strict JSON receipt schema v1.
  Exact key sets, no duplicates, no unknown fields, no coercions:
  a receipt that almost parses does not parse. Source pins must be
  canonical `sha256:<64 lowercase hex>` and can be verified against
  exact source bytes with Steward.Sha256.
-/
import Steward.Core
import Steward.Receipt
import Steward.Sha256

namespace Steward.ReceiptJson

/-- JSON values sufficient for strict receipt parsing. Numbers keep
    their raw spelling so schema checks never coerce. -/
inductive Json where
  | null
  | bool (b : Bool)
  | number (raw : String)
  | string (s : String)
  | array (items : List Json)
  | object (fields : List (String × Json))
deriving Repr

private def isWs (c : Char) : Bool :=
  c == ' ' || c == '\n' || c == '\r' || c == '\t'

private def skipWs : List Char → List Char
  | c :: rest => if isWs c then skipWs rest else c :: rest
  | [] => []

private def hexVal (c : Char) : Option Nat :=
  if '0' ≤ c && c ≤ '9' then some (c.toNat - 48)
  else if 'a' ≤ c && c ≤ 'f' then some (c.toNat - 87)
  else if 'A' ≤ c && c ≤ 'F' then some (c.toNat - 55)
  else none

private def parseHex4 : List Char → Option (Nat × List Char)
  | a :: b :: c :: d :: rest => do
      let w ← hexVal a; let x ← hexVal b
      let y ← hexVal c; let z ← hexVal d
      return (w * 4096 + x * 256 + y * 16 + z, rest)
  | _ => none

/-- Parse a JSON string body after the opening quote. Rejects raw
    control characters and lone surrogates. -/
private def parseStringBody : Nat → List Char → String →
    Option (String × List Char)
  | 0, _, _ => none
  | _ + 1, '"' :: rest, acc => some (acc, rest)
  | fuel + 1, '\\' :: esc :: rest, acc =>
      match esc with
      | '"' => parseStringBody fuel rest (acc.push '"')
      | '\\' => parseStringBody fuel rest (acc.push '\\')
      | '/' => parseStringBody fuel rest (acc.push '/')
      | 'b' => parseStringBody fuel rest (acc.push '\x08')
      | 'f' => parseStringBody fuel rest (acc.push '\x0c')
      | 'n' => parseStringBody fuel rest (acc.push '\n')
      | 'r' => parseStringBody fuel rest (acc.push '\r')
      | 't' => parseStringBody fuel rest (acc.push '\t')
      | 'u' =>
          match parseHex4 rest with
          | some (n, rest') =>
              if 0xD800 ≤ n && n ≤ 0xDBFF then
                match rest' with
                | '\\' :: 'u' :: rest'' =>
                    match parseHex4 rest'' with
                    | some (m, rest''') =>
                        if 0xDC00 ≤ m && m ≤ 0xDFFF then
                          parseStringBody fuel rest'''
                            (acc.push (Char.ofNat
                              (0x10000 + (n - 0xD800) * 0x400 + (m - 0xDC00))))
                        else none
                    | none => none
                | _ => none
              else if 0xDC00 ≤ n && n ≤ 0xDFFF then none
              else parseStringBody fuel rest' (acc.push (Char.ofNat n))
          | none => none
      | _ => none
  | fuel + 1, c :: rest, acc =>
      if c.toNat < 0x20 then none
      else parseStringBody fuel rest (acc.push c)
  | _ + 1, [], _ => none

private def parseString (chars : List Char) :
    Option (String × List Char) :=
  match chars with
  | '"' :: rest => parseStringBody (rest.length + 1) rest ""
  | _ => none

private def isDigit (c : Char) : Bool := '0' ≤ c && c ≤ '9'

private def takeDigits : List Char → List Char × List Char
  | c :: rest =>
      if isDigit c then
        let (ds, rest') := takeDigits rest
        (c :: ds, rest')
      else ([], c :: rest)
  | [] => ([], [])

/-- Strict JSON number grammar; raw spelling retained. -/
private def parseNumber (chars : List Char) :
    Option (String × List Char) := do
  let (sign, chars) ← match chars with
    | '-' :: rest => some ("-", rest)
    | _ => some ("", chars)
  let (intPart, chars) ← match chars with
    | '0' :: rest => some ("0", rest)
    | c :: _ =>
        if '1' ≤ c && c ≤ '9' then
          let (ds, rest) := takeDigits chars
          some (String.mk ds, rest)
        else none
    | [] => none
  let (fracPart, chars) ← match chars with
    | '.' :: rest =>
        let (ds, rest') := takeDigits rest
        if ds.isEmpty then none else some ("." ++ String.mk ds, rest')
    | _ => some ("", chars)
  let (expPart, chars) ← match chars with
    | e :: rest =>
        if e == 'e' || e == 'E' then
          let (esign, rest) := match rest with
            | '+' :: r => ("+", r)
            | '-' :: r => ("-", r)
            | r => ("", r)
          let (ds, rest') := takeDigits rest
          if ds.isEmpty then none
          else some (String.mk [e] ++ esign ++ String.mk ds, rest')
        else some ("", chars)
    | [] => some ("", chars)
  return (sign ++ intPart ++ fracPart ++ expPart, chars)

mutual
private def parseValue : Nat → List Char → Option (Json × List Char)
  | 0, _ => none
  | fuel + 1, chars =>
      match skipWs chars with
      | 'n' :: 'u' :: 'l' :: 'l' :: rest => some (.null, rest)
      | 't' :: 'r' :: 'u' :: 'e' :: rest => some (.bool true, rest)
      | 'f' :: 'a' :: 'l' :: 's' :: 'e' :: rest => some (.bool false, rest)
      | '"' :: _ =>
          match parseString (skipWs chars) with
          | some (s, rest) => some (.string s, rest)
          | none => none
      | '[' :: rest => parseArray fuel (skipWs rest) []
      | '{' :: rest => parseObject fuel (skipWs rest) []
      | c :: _ =>
          if c == '-' || isDigit c then
            match parseNumber (skipWs chars) with
            | some (raw, rest) => some (.number raw, rest)
            | none => none
          else none
      | [] => none

private def parseArray : Nat → List Char → List Json →
    Option (Json × List Char)
  | 0, _, _ => none
  | _ + 1, ']' :: rest, acc => some (.array acc.reverse, rest)
  | fuel + 1, chars, acc =>
      match parseValue fuel chars with
      | some (value, rest) =>
          match skipWs rest with
          | ',' :: rest' => parseArray fuel (skipWs rest') (value :: acc)
          | ']' :: rest' => some (.array (value :: acc).reverse, rest')
          | _ => none
      | none => none

private def parseObject : Nat → List Char → List (String × Json) →
    Option (Json × List Char)
  | 0, _, _ => none
  | _ + 1, '}' :: rest, acc => some (.object acc.reverse, rest)
  | fuel + 1, chars, acc =>
      match parseString chars with
      | some (key, rest) =>
          match skipWs rest with
          | ':' :: rest' =>
              match parseValue fuel rest' with
              | some (value, rest'') =>
                  match skipWs rest'' with
                  | ',' :: rest''' =>
                      parseObject fuel (skipWs rest''') ((key, value) :: acc)
                  | '}' :: rest''' =>
                      some (.object ((key, value) :: acc).reverse, rest''')
                  | _ => none
              | none => none
          | _ => none
      | none => none
end

/-- Parse one complete JSON document; trailing non-whitespace fails. -/
def parse (input : String) : Option Json :=
  let chars := input.toList
  match parseValue (chars.length + 1) chars with
  | some (value, rest) => if (skipWs rest).isEmpty then some value else none
  | none => none

private def keys (fields : List (String × Json)) : List String :=
  fields.map Prod.fst

private def exactKeys (expected : List String)
    (fields : List (String × Json)) : Bool :=
  fields.length == expected.length &&
  expected.all (fun key => (keys fields).count key == 1)

private def field (name : String) (fields : List (String × Json)) :
    Option Json :=
  (fields.find? (fun entry => entry.1 == name)).map Prod.snd

private def asString : Json → Option String
  | .string s => some s
  | _ => none

private def asStringList : Json → Option (List String)
  | .array items => items.mapM asString
  | _ => none

private def parseLabel : String → Option ClaimLabel
  | "proved" => some .proved
  | "measured" => some .measured
  | "cited" => some .cited
  | "declared" => some .declared
  | _ => none

/-- Canonical source pin spelling: `sha256:` + 64 lowercase hex.
    Checked on the char list: `String.startsWith` does not reduce
    in the kernel, so the previous spelling was runtime-only and
    no conformance example could be kernel-decided (same reason
    as Measure's prefix table and Time's leap pin). -/
def canonicalSourcePin (pin : String) : Bool :=
  match pin.toList with
  | 's' :: 'h' :: 'a' :: '2' :: '5' :: '6' :: ':' :: hex =>
      hex.length == 64 &&
      hex.all (fun c =>
        ('0' ≤ c && c ≤ '9') || ('a' ≤ c && c ≤ 'f'))
  | _ => false

theorem canonical_pin_decides :
    canonicalSourcePin
      "sha256:0000000000000000000000000000000000000000000000000000000000000000"
      = true ∧
    canonicalSourcePin "sha256:XYZ" = false ∧
    canonicalSourcePin "" = false := by decide

/-- Schema v1 receipt. `schemaVersion` must be the JSON number `1`
    exactly; every other field is a string, the grain object, or the
    failures string array. No extra, missing, or duplicate keys. -/
def receiptOfJson : Json → Option Receipt
  | .object fields =>
      if exactKeys ["schemaVersion", "packageName", "versionDOI",
          "grain", "label", "sourceHash", "statement", "failures"] fields then
        do
          let version ← field "schemaVersion" fields
          if !(match version with | .number "1" => true | _ => false) then none else
          let packageName ← (field "packageName" fields).bind asString
          let versionDOI ← (field "versionDOI" fields).bind asString
          let grainFields ← match field "grain" fields with
            | some (.object gf) => some gf
            | _ => none
          if !exactKeys ["unit", "inclusion", "exclusion"] grainFields then
            none
          else
          let unit ← (field "unit" grainFields).bind asString
          let inclusion ← (field "inclusion" grainFields).bind asString
          let exclusion ← (field "exclusion" grainFields).bind asString
          let label ← ((field "label" fields).bind asString).bind parseLabel
          let sourceHash ← (field "sourceHash" fields).bind asString
          let statement ← (field "statement" fields).bind asString
          let failures ← (field "failures" fields).bind asStringList
          if packageName.isEmpty || versionDOI.isEmpty || unit.isEmpty ||
              statement.isEmpty || !canonicalSourcePin sourceHash then
            none
          else
            return {
              packageName := packageName
              versionDOI := versionDOI
              grain := ⟨unit, inclusion, exclusion⟩
              label := label
              sourceHash := sourceHash
              statement := statement
              failures := failures }
      else none
  | _ => none

/-- Parse and schema-validate a receipt document. -/
def parseReceipt (input : String) : Option Receipt :=
  (parse input).bind receiptOfJson

private def escapeChar (c : Char) : String :=
  match c with
  | '"' => "\\\""
  | '\\' => "\\\\"
  | '\n' => "\\n"
  | '\r' => "\\r"
  | '\t' => "\\t"
  | '\x08' => "\\b"
  | '\x0c' => "\\f"
  | _ =>
      if c.toNat < 0x20 then
        let digits := "0123456789abcdef".toList
        "\\u00" ++ String.mk [digits[c.toNat / 16]!, digits[c.toNat % 16]!]
      else String.mk [c]

private def quote (s : String) : String :=
  "\"" ++ (s.toList.map escapeChar).foldl (· ++ ·) "" ++ "\""

private def labelName : ClaimLabel → String
  | .proved => "proved"
  | .measured => "measured"
  | .cited => "cited"
  | .declared => "declared"

/-- Canonical schema-v1 encoding: fixed key order, two-space indent.
    Encoding a receipt whose sourceHash is not a canonical pin
    produces a document `parseReceipt` will reject — by design. -/
def encodeReceipt (r : Receipt) : String :=
  "{\n" ++
  "  \"schemaVersion\": 1,\n" ++
  "  \"packageName\": " ++ quote r.packageName ++ ",\n" ++
  "  \"versionDOI\": " ++ quote r.versionDOI ++ ",\n" ++
  "  \"grain\": {\n" ++
  "    \"unit\": " ++ quote r.grain.unit ++ ",\n" ++
  "    \"inclusion\": " ++ quote r.grain.inclusion ++ ",\n" ++
  "    \"exclusion\": " ++ quote r.grain.exclusion ++ "\n" ++
  "  },\n" ++
  "  \"label\": " ++ quote (labelName r.label) ++ ",\n" ++
  "  \"sourceHash\": " ++ quote r.sourceHash ++ ",\n" ++
  "  \"statement\": " ++ quote r.statement ++ ",\n" ++
  "  \"failures\": [" ++
    (r.failures.map quote).foldl
      (fun acc item => if acc.isEmpty then item else acc ++ ", " ++ item) "" ++
  "]\n}\n"

/-- Verify a receipt's source pin against exact source bytes. -/
def verifySource (r : Receipt) (source : ByteArray) : Bool :=
  Sha256.verifyPin r.sourceHash source

theorem verifySource_of_pin (r : Receipt) (source : ByteArray)
    (h : r.sourceHash = Sha256.sourcePin source) :
    verifySource r source = true := by
  unfold verifySource Sha256.verifyPin
  rw [h]; simp

/-- JSON Schema (draft 2020-12) for receipt v1, for external tools.
    The Lean parser above is authoritative where they differ. -/
def jsonSchema : String :=
  "{\n" ++
  "  \"$schema\": \"https://json-schema.org/draft/2020-12/schema\",\n" ++
  "  \"$id\": \"https://github.com/DavidFox998/steward-counting/Steward/benchmark/receipt-v1.schema.json\",\n" ++
  "  \"title\": \"Steward receipt v1\",\n" ++
  "  \"type\": \"object\",\n" ++
  "  \"additionalProperties\": false,\n" ++
  "  \"required\": [\"schemaVersion\", \"packageName\", \"versionDOI\", \"grain\", \"label\", \"sourceHash\", \"statement\", \"failures\"],\n" ++
  "  \"properties\": {\n" ++
  "    \"schemaVersion\": {\"const\": 1},\n" ++
  "    \"packageName\": {\"type\": \"string\", \"minLength\": 1},\n" ++
  "    \"versionDOI\": {\"type\": \"string\", \"minLength\": 1},\n" ++
  "    \"grain\": {\n" ++
  "      \"type\": \"object\", \"additionalProperties\": false,\n" ++
  "      \"required\": [\"unit\", \"inclusion\", \"exclusion\"],\n" ++
  "      \"properties\": {\n" ++
  "        \"unit\": {\"type\": \"string\", \"minLength\": 1},\n" ++
  "        \"inclusion\": {\"type\": \"string\"},\n" ++
  "        \"exclusion\": {\"type\": \"string\"}\n" ++
  "      }\n" ++
  "    },\n" ++
  "    \"label\": {\"enum\": [\"proved\", \"measured\", \"cited\", \"declared\"]},\n" ++
  "    \"sourceHash\": {\"type\": \"string\", \"pattern\": \"^sha256:[0-9a-f]{64}$\"},\n" ++
  "    \"statement\": {\"type\": \"string\", \"minLength\": 1},\n" ++
  "    \"failures\": {\"type\": \"array\", \"items\": {\"type\": \"string\"}}\n" ++
  "  }\n" ++
  "}\n"

/-! ## Canonical encoding (content addressing)

    Compact, object keys sorted, string escaping byte-identical
    to Python `json.dumps(..., separators=(",", ":"),
    sort_keys=True)` with its default ASCII escaping, so a
    receiptHash computed by `scripts/steward_gate.py` recomputes
    identically here. Numbers keep their raw spelling; schemas
    that content-address (steward-pipeline-v1) admit no raw
    numbers except none at all, so no float spelling can enter
    a hash. -/

private def hex4 (n : Nat) : String :=
  let digits := "0123456789abcdef".toList
  "\\u" ++ String.mk
    [digits[n / 4096 % 16]!, digits[n / 256 % 16]!,
     digits[n / 16 % 16]!, digits[n % 16]!]

private def canonicalEscapeChar (c : Char) : String :=
  match c with
  | '"' => "\\\""
  | '\\' => "\\\\"
  | '\n' => "\\n"
  | '\r' => "\\r"
  | '\t' => "\\t"
  | '\x08' => "\\b"
  | '\x0c' => "\\f"
  | _ =>
      let n := c.toNat
      if n < 0x20 || n == 0x7f then hex4 n
      else if n < 0x80 then String.mk [c]
      else if n ≤ 0xffff then hex4 n
      else
        let m := n - 0x10000
        hex4 (0xd800 + m / 0x400) ++ hex4 (0xdc00 + m % 0x400)

private def canonicalQuote (s : String) : String :=
  "\"" ++ (s.toList.map canonicalEscapeChar).foldl (· ++ ·) "" ++ "\""

mutual
/-- JSON nesting depth, structural: the canonical encoder's
    fuel budget. -/
private def Json.depth : Json → Nat
  | .null => 1
  | .bool _ => 1
  | .number _ => 1
  | .string _ => 1
  | .array items => depthList items + 1
  | .object fields => depthFields fields + 1

private def depthList : List Json → Nat
  | [] => 0
  | item :: rest => max item.depth (depthList rest)

private def depthFields : List (String × Json) → Nat
  | [] => 0
  | (_, value) :: rest => max value.depth (depthFields rest)
end

/-- Lexicographic key order on char lists. `List.mergeSort`
    and `String` ≤ do not reduce in the kernel, so canonical
    sorting is a structural insertion sort the kernel can
    decide on examples. -/
private def cmpChars : List Char → List Char → Ordering
  | [], [] => .eq
  | [], _ :: _ => .lt
  | _ :: _, [] => .gt
  | a :: as, b :: bs =>
      if a < b then .lt
      else if b < a then .gt
      else cmpChars as bs

private def keyLe (a b : String) : Bool :=
  cmpChars a.toList b.toList != .gt

private def insertField (entry : String × Json) :
    List (String × Json) → List (String × Json)
  | [] => [entry]
  | head :: rest =>
      if keyLe entry.1 head.1 then entry :: head :: rest
      else head :: insertField entry rest

private def sortFields : List (String × Json) →
    List (String × Json)
  | [] => []
  | entry :: rest => insertField entry (sortFields rest)

/-- Fuel-bounded canonical encoder: fuel is the JSON depth
    budget, supplied by `Json.depth`, so termination is
    structural on fuel and the encoding is total on every
    parsed value. -/
private def canonicalEncodeFuel : Nat → Json → String
  | 0, _ => ""
  | _ + 1, .null => "null"
  | _ + 1, .bool true => "true"
  | _ + 1, .bool false => "false"
  | _ + 1, .number raw => raw
  | _ + 1, .string s => canonicalQuote s
  | fuel + 1, .array items =>
      "[" ++ (items.map (canonicalEncodeFuel fuel)).foldl
        (fun acc item =>
          if acc.isEmpty then item else acc ++ "," ++ item)
        "" ++ "]"
  | fuel + 1, .object fields =>
      let sorted := sortFields fields
      "{" ++ (sorted.map (fun e =>
          canonicalQuote e.1 ++ ":" ++
            canonicalEncodeFuel fuel e.2)).foldl
        (fun acc item =>
          if acc.isEmpty then item else acc ++ "," ++ item)
        "" ++ "}"

/-- Canonical compact encoding of a JSON value: sorted object
    keys, no whitespace. Duplicate keys are preserved here;
    schema layers reject them before hashing. -/
def canonicalEncode (value : Json) : String :=
  canonicalEncodeFuel (value.depth + 1) value

theorem canonical_encode_sorted_compact :
    canonicalEncode (.object
      [("b", .number "1"), ("a", .string "x")]) =
      "{\"a\":\"x\",\"b\":1}" := by decide

end Steward.ReceiptJson
