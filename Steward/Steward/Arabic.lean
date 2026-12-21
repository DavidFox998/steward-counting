/-
  Steward.Arabic — Arabic text kernel + tabular Hijri calendar.

  Operation No Quarter foundation layer. Declared normalization
  levels (nothing is folded silently: every fold is an explicit
  option in the receipt), dediacritization with the original
  preserved, Arabic-Indic numerals, abjad values, token addresses,
  root/pattern as a declared socket (never inferred), and
  Hijri↔Gregorian conversion on the tabular (civil) calendar.

  License fences: no corpus text is bundled. Qur'an/K-series
  material lives in its own packages with its own rights rows;
  this kernel is text machinery only. The tabular Hijri calendar
  is arithmetic, not observation: religious observance dates are
  determined by the relevant authorities, and this module makes
  no claim about them. Code here is Apache-2.0 (see root LICENSE /
  NOTICE / LICENSE-MATRIX.md).

  House discipline: declaration before counting; failures printed;
  no axiom, no sorry. The kernel decides.
-/
import Steward.Core

namespace Steward.Arabic

/-! ## Character classes (declared ranges) -/

def isArabicLetter (c : Char) : Bool :=
  (0x0621 ≤ c.toNat && c.toNat ≤ 0x064A) ||
  (0x066E ≤ c.toNat && c.toNat ≤ 0x06D3) ||
  (0x06FA ≤ c.toNat && c.toNat ≤ 0x06FC) ||
  (0x06FF ≤ c.toNat && c.toNat ≤ 0x06FF)

/-- Vowel marks and related diacritics (tashkeel). -/
def isDiacritic (c : Char) : Bool :=
  (0x064B ≤ c.toNat && c.toNat ≤ 0x0652) ||
  c.toNat = 0x0670 ||
  (0x0653 ≤ c.toNat && c.toNat ≤ 0x0655) ||
  (0x06D6 ≤ c.toNat && c.toNat ≤ 0x06DC) ||
  (0x06DF ≤ c.toNat && c.toNat ≤ 0x06E4) ||
  (0x06E7 ≤ c.toNat && c.toNat ≤ 0x06E8) ||
  (0x06EA ≤ c.toNat && c.toNat ≤ 0x06ED)

/-- Tatweel/kashida (U+0640): elongation, not a letter. -/
def isTatweel (c : Char) : Bool := c.toNat = 0x0640

def isArabicIndicDigit (c : Char) : Bool :=
  0x0660 ≤ c.toNat && c.toNat ≤ 0x0669

def isExtendedArabicIndicDigit (c : Char) : Bool :=
  0x06F0 ≤ c.toNat && c.toNat ≤ 0x06F9

/-- Digit value across ASCII, Arabic-Indic, and extended
    Arabic-Indic ranges; `none` otherwise. -/
def digitValue (c : Char) : Option Nat :=
  if '0' ≤ c && c ≤ '9' then some (c.toNat - '0'.toNat)
  else if isArabicIndicDigit c then some (c.toNat - 0x0660)
  else if isExtendedArabicIndicDigit c then some (c.toNat - 0x06F0)
  else none

/-- Parse a numeral in any of the three digit ranges. Mixed
    ranges are accepted and receipted by the caller; empty or
    non-digit input is `none`. -/
def parseNumeral (s : String) : Option Nat :=
  match s.toList with
  | [] => none
  | chars =>
    chars.foldl (fun acc c =>
      acc.bind (fun n => (digitValue c).map (fun d => n * 10 + d)))
      (some 0)

/-! ## Declared normalization

Nothing folds silently. Each fold is an option; the receipt
carries the options used, and the original is preserved by the
caller. `rawOptions` is the identity. -/

structure NormOptions where
  stripDiacritics : Bool
  stripTatweel : Bool
  foldHamza : Bool
  foldYa : Bool
  foldTaMarbuta : Bool
deriving DecidableEq, Repr

def rawOptions : NormOptions := ⟨false, false, false, false, false⟩

/-- The common search fold: diacritics and tatweel stripped,
    hamza/ya/ta-marbuta folded. Declared, not default. -/
def searchOptions : NormOptions := ⟨true, true, true, true, true⟩

private def foldChar (o : NormOptions) (c : Char) : Char :=
  if o.foldHamza && (c = 'أ' || c = 'إ' || c = 'آ' || c = 'ٱ') then 'ا'
  else if o.foldHamza && c = 'ؤ' then 'و'
  else if o.foldHamza && c = 'ئ' then 'ي'
  else if o.foldYa && c = 'ى' then 'ي'
  else if o.foldTaMarbuta && c = 'ة' then 'ه'
  else c

def normalizeChars (o : NormOptions) (chars : List Char) :
    List Char :=
  (chars.filter (fun c =>
    !(o.stripDiacritics && isDiacritic c) &&
    !(o.stripTatweel && isTatweel c))).map (foldChar o)

def normalize (o : NormOptions) (s : String) : String :=
  String.mk (normalizeChars o s.toList)

theorem normalize_raw_chars (chars : List Char) :
    normalizeChars rawOptions chars = chars := by
  induction chars with
  | nil => rfl
  | cons c rest ih =>
      simp [normalizeChars, rawOptions, foldChar] at ih ⊢
      exact ih

theorem normalize_length_le (o : NormOptions) (chars : List Char) :
    (normalizeChars o chars).length ≤ chars.length := by
  simp only [normalizeChars, List.length_map]
  exact List.length_filter_le _ _

/-! ## Abjad values

The classical abjad order, declared as a table. Variants fold to
their base letter's value only through `foldChar` options the
caller declares; the table itself assigns hamza forms the value
of alif, as is conventional. -/

def abjadValue (c : Char) : Nat :=
  match c with
  | 'ا' | 'أ' | 'إ' | 'آ' | 'ٱ' => 1
  | 'ب' => 2
  | 'ج' => 3
  | 'د' => 4
  | 'ه' | 'ة' => 5
  | 'و' | 'ؤ' => 6
  | 'ز' => 7
  | 'ح' => 8
  | 'ط' => 9
  | 'ي' | 'ى' | 'ئ' => 10
  | 'ك' => 20
  | 'ل' => 30
  | 'م' => 40
  | 'ن' => 50
  | 'س' => 60
  | 'ع' => 70
  | 'ف' => 80
  | 'ص' => 90
  | 'ق' => 100
  | 'ر' => 200
  | 'ش' => 300
  | 'ت' => 400
  | 'ث' => 500
  | 'خ' => 600
  | 'ذ' => 700
  | 'ض' => 800
  | 'ظ' => 900
  | 'غ' => 1000
  | _ => 0

def abjadSum (s : String) : Nat :=
  (s.toList.map abjadValue).foldl (· + ·) 0

/-! ## Token addresses -/

structure TokenAddr where
  index : Nat
  start : Nat
  length : Nat
  text : String
deriving Repr

private def tokenizeAux :
    List Char → Nat → Nat → List Char → List TokenAddr →
    List TokenAddr
  | [], _, start, cur, acc =>
      if cur.isEmpty then acc
      else acc ++ [⟨acc.length, start, cur.length,
        String.mk cur.reverse⟩]
  | c :: rest, pos, start, cur, acc =>
      if c = ' ' || c = '\t' || c = '\n' then
        if cur.isEmpty then tokenizeAux rest (pos + 1) (pos + 1) [] acc
        else tokenizeAux rest (pos + 1) (pos + 1) []
          (acc ++ [⟨acc.length, start, cur.length,
            String.mk cur.reverse⟩])
      else
        tokenizeAux rest (pos + 1)
          (if cur.isEmpty then pos else start) (c :: cur) acc

/-- Whitespace tokenization with character addresses. The grain
    is declared: maximal non-whitespace runs. -/
def tokenize (s : String) : List TokenAddr :=
  tokenizeAux s.toList 0 0 [] []

/-! ## Root/pattern socket

Root-and-pattern analysis is declared by the caller, never
inferred by this kernel. A socket value receipts who declared
the root and under what scheme. -/

structure RootPattern where
  root : List Char
  pattern : String
  scheme : String
  declaredBy : String
deriving Repr

/-! ## Tabular Hijri calendar

Civil/tabular arithmetic: 30-year cycle, 11 leap years.
Conversion goes through Julian Day Number. Observational
calendars may differ by a day; that difference is printed in
receipts, not repaired. -/

structure HijriDate where
  year : Int
  month : Nat
  day : Nat
deriving DecidableEq, Repr

structure GregorianDate where
  year : Int
  month : Nat
  day : Nat
deriving DecidableEq, Repr

def hijriLeap (year : Int) : Bool :=
  ((11 * year + 14) % 30) < 11

def hijriMonthLength (year : Int) (month : Nat) : Nat :=
  if month % 2 = 1 then 30
  else if month = 12 && hijriLeap year then 30
  else 29

def hijriValid (d : HijriDate) : Bool :=
  1 ≤ d.month && d.month ≤ 12 &&
  1 ≤ d.day && d.day ≤ hijriMonthLength d.year d.month

/-- Hijri date to Julian Day Number (tabular). -/
def hijriToJDN (d : HijriDate) : Int :=
  (d.day : Int)
    + (29 * ((d.month : Int) - 1) + ((d.month : Int) / 2))
    + (d.year - 1) * 354
    + (3 + 11 * d.year) / 30
    + 1948439

/-- Gregorian date to Julian Day Number (Fliegel–Van Flandern). -/
def gregorianToJDN (d : GregorianDate) : Int :=
  let a := (14 - (d.month : Int)) / 12
  let y := d.year + 4800 - a
  let m := (d.month : Int) + 12 * a - 3
  (d.day : Int) + (153 * m + 2) / 5 + 365 * y + y / 4 - y / 100
    + y / 400 - 32045

/-- Julian Day Number to Gregorian date (Fliegel–Van Flandern). -/
def jdnToGregorian (jdn : Int) : GregorianDate :=
  let a := jdn + 32044
  let b := (4 * a + 3) / 146097
  let c := a - (146097 * b) / 4
  let d := (4 * c + 3) / 1461
  let e := c - (1461 * d) / 4
  let m := (5 * e + 2) / 153
  ⟨100 * b + d - 4800 + m / 10,
   (m + 3 - 12 * (m / 10)).toNat,
   (e - (153 * m + 2) / 5 + 1).toNat⟩

/-- Julian Day Number to tabular Hijri date. Year is estimated
    from the 10631-day cycle, then corrected by bounded search
    against `hijriToJDN` itself — the definition decides. -/
def jdnToHijri (jdn : Int) : HijriDate :=
  let estYear := (30 * (jdn - 1948439)) / 10631 + 1
  let year :=
    if hijriToJDN ⟨estYear + 1, 1, 1⟩ ≤ jdn then estYear + 1
    else if jdn < hijriToJDN ⟨estYear, 1, 1⟩ then estYear - 1
    else estYear
  let dayOfYear := (jdn - hijriToJDN ⟨year, 1, 1⟩).toNat
  -- month from day-of-year: odd months 30, even 29 (except leap 12)
  let month := min 12 (dayOfYear / 29 + 1)
  let monthStart :=
    (hijriToJDN ⟨year, month, 1⟩ - hijriToJDN ⟨year, 1, 1⟩).toNat
  let (month, monthStart) :=
    if dayOfYear < monthStart then
      (month - 1,
       (hijriToJDN ⟨year, month - 1, 1⟩
         - hijriToJDN ⟨year, 1, 1⟩).toNat)
    else if month < 12 &&
        hijriToJDN ⟨year, month + 1, 1⟩ ≤ jdn then
      (month + 1,
       (hijriToJDN ⟨year, month + 1, 1⟩
         - hijriToJDN ⟨year, 1, 1⟩).toNat)
    else (month, monthStart)
  ⟨year, month, dayOfYear - monthStart + 1⟩

def hijriToGregorian (d : HijriDate) : GregorianDate :=
  jdnToGregorian (hijriToJDN d)

def gregorianToHijri (d : GregorianDate) : HijriDate :=
  jdnToHijri (gregorianToJDN d)

/-! ## Receipts -/

structure ArabicReceipt where
  original : String
  normalized : String
  options : NormOptions
  tokenCount : Nat
  label : ClaimLabel
  failures : List String
deriving Repr

def receiptOf (o : NormOptions) (s : String) : ArabicReceipt :=
  ⟨s, normalize o s, o, (tokenize s).length, .measured,
   ["tabular Hijri arithmetic only; observational dates may differ",
    "root/pattern declared by caller, never inferred"]⟩

/-! ## Conformance examples (kernel-decided) -/

theorem abjad_muhammad : abjadSum "محمد" = 92 := by decide

theorem abjad_basmala_letters :
    abjadSum "بسم" = 102 ∧ abjadSum "الله" = 66 := by
  constructor <;> decide

theorem numeral_arabic_indic :
    parseNumeral "١٢٣" = some 123 ∧
    parseNumeral "۱۲۳" = some 123 ∧
    parseNumeral "123" = some 123 ∧
    parseNumeral "" = none := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide

/-- Dediacritization strips marks, keeps letters. -/
theorem dediacritize_example :
    normalize searchOptions "بِسْمِ" = "بسم" := by
  decide

/-- Raw options are the identity, marks included. -/
theorem normalize_raw_example :
    normalize rawOptions "بِسْمِ" = "بِسْمِ" := by
  decide

theorem tokenize_example :
    (tokenize "بسم الله الرحمن").length = 3 ∧
    (tokenize "بسم الله").map TokenAddr.start = [0, 4] := by
  constructor <;> decide

/-- 1 Muharram 1 AH (tabular) is JDN 1948440. -/
theorem hijri_epoch :
    hijriToJDN ⟨1, 1, 1⟩ = 1948440 := by decide

/-- Round trips through JDN, both directions. -/
theorem hijri_roundtrip :
    jdnToHijri (hijriToJDN ⟨1447, 6, 15⟩) = ⟨1447, 6, 15⟩ ∧
    jdnToHijri (hijriToJDN ⟨1446, 12, 29⟩) = ⟨1446, 12, 29⟩ ∧
    gregorianToHijri (hijriToGregorian ⟨1447, 1, 1⟩) = ⟨1447, 1, 1⟩ := by
  refine ⟨?_, ?_, ?_⟩ <;> decide

theorem gregorian_roundtrip :
    jdnToGregorian (gregorianToJDN ⟨2026, 12, 21⟩) =
      ⟨2026, 12, 21⟩ ∧
    hijriToGregorian (gregorianToHijri ⟨2026, 12, 21⟩) =
      ⟨2026, 12, 21⟩ := by
  constructor <;> decide

theorem hijri_validity :
    hijriValid ⟨1447, 12, 30⟩ = (hijriLeap 1447) ∧
    hijriValid ⟨1447, 13, 1⟩ = false := by
  constructor <;> decide

end Steward.Arabic
