/-
  Steward.Geo — geodesy & vertical-datum kernel (roadmap Step 2).

  Datum collisions are the spatial twin of unit erasure: a height
  without a vertical datum, a coordinate without a CRS, and a foot
  without saying which foot are all numbers whose frame was
  silently dropped. This module makes the frame part of the value:

  - horizontal CRS grain tags (WGS84/EPSG:4326, NAD83/EPSG:4269,
    NAD27/EPSG:4267, ETRS89/EPSG:4258) with axis order declared:
    the EPSG axis order for these CRSs is latitude-longitude,
    while GeoJSON (RFC 7946) order is longitude-latitude. Both
    are named; neither is assumed from the other.
  - vertical datum grain tags (NAVD88, NGVD29, MLLW, MHHW, MSL,
    WGS84 ellipsoid) classified orthometric / tidal / ambiguous
    mean-sea-level / ellipsoidal. "MSL" alone does not identify
    a datum surface (epoch and station matter); it parses so the
    ambiguity is receipted, and shifting through it still needs
    a declared socket like every other datum change.
  - exact rational foot definitions: international foot
    381/1250 m (= 0.3048 m exactly) vs US survey foot 1200/3937 m.
    Their ratio is 1500000/1499997, about 2 ppm: distinct, and
    never rounded into each other. (The US survey foot was
    deprecated for federal use after 2022-12-31; it still parses
    here because legacy surveys are written in it, and refusing
    to read them would erase exactly the distinction that
    matters.)
  - DMS <-> decimal degrees exact, hemisphere sign declared.
  - elevation arithmetic only within one datum; a difference
    across datums is a printed refusal, not a number.
  - datum shift only via a caller-declared, hash-pinned transform
    socket (declarer + pin + offset). No datum-shift grids, no
    geoid model, and no CRS transform parameters are bundled:
    a pin names a transform, it does not perform one, and
    Steward does not claim a declared offset is geodetically
    true — it verifies frame, arithmetic, and provenance.
  - ellipsoidal <-> orthometric height only via a declared
    geoid-separation socket (H = h - N, sign convention stated
    in the socket), never by treating ellipsoid height as
    elevation.
  - realization/epoch frame tags: coordinates combine only under
    identical CRS + realization + epoch declarations.

  Magnitudes are Measure.Exact; labels are Core.ClaimLabel;
  runtime receipts are Measured, never Proved.
  Zero dependencies, no axiom, no sorry, no native_decide.
  Failures printed beside passes.
-/
import Steward.Measure
import Steward.ReceiptJson

namespace Steward.Geo

open Steward.Measure

/-! ## Horizontal CRS grain -/

inductive AxisOrder where
  | latLon
  | lonLat
deriving DecidableEq, Repr

/-- Declared horizontal CRS subset. Anything else arrives via a
    caller-declared `CrsSocket`, never by guessing a code. -/
inductive HorizontalCrs where
  | wgs84
  | nad83
  | nad27
  | etrs89
deriving DecidableEq, Repr

def HorizontalCrs.code : HorizontalCrs → String
  | .wgs84 => "EPSG:4326"
  | .nad83 => "EPSG:4269"
  | .nad27 => "EPSG:4267"
  | .etrs89 => "EPSG:4258"

def HorizontalCrs.name : HorizontalCrs → String
  | .wgs84 => "WGS84"
  | .nad83 => "NAD83"
  | .nad27 => "NAD27"
  | .etrs89 => "ETRS89"

/-- EPSG axis order for the declared geographic CRSs is
    latitude first. GeoJSON order is the opposite; see
    `geoJsonAxisOrder`. A coordinate pair without a declared
    order is ambiguous, and this kernel refuses to pick one. -/
def HorizontalCrs.epsgAxisOrder : HorizontalCrs → AxisOrder
  | _ => .latLon

def geoJsonAxisOrder : AxisOrder := .lonLat

def HorizontalCrs.parse? : String → Option HorizontalCrs
  | "EPSG:4326" | "WGS84" => some .wgs84
  | "EPSG:4269" | "NAD83" => some .nad83
  | "EPSG:4267" | "NAD27" => some .nad27
  | "EPSG:4258" | "ETRS89" => some .etrs89
  | _ => none

theorem crs_parse_code_roundtrip (c : HorizontalCrs) :
    HorizontalCrs.parse? c.code = some c := by cases c <;> decide

theorem epsg_order_is_not_geojson_order (c : HorizontalCrs) :
    c.epsgAxisOrder ≠ geoJsonAxisOrder := by cases c <;> decide

/-! ## Vertical datum grain -/

inductive VerticalDatum where
  | navd88
  | ngvd29
  | mllw
  | msl
  | mhhw
  | wgs84Ellipsoid
deriving DecidableEq, Repr

def VerticalDatum.parse? : String → Option VerticalDatum
  | "NAVD88" => some .navd88
  | "NGVD29" => some .ngvd29
  | "MLLW" => some .mllw
  | "MSL" => some .msl
  | "MHHW" => some .mhhw
  | "WGS84_ELLIPSOID" => some .wgs84Ellipsoid
  | _ => none

def VerticalDatum.code : VerticalDatum → String
  | .navd88 => "NAVD88"
  | .ngvd29 => "NGVD29"
  | .mllw => "MLLW"
  | .msl => "MSL"
  | .mhhw => "MHHW"
  | .wgs84Ellipsoid => "WGS84_ELLIPSOID"

theorem datum_parse_code_roundtrip (d : VerticalDatum) :
    VerticalDatum.parse? d.code = some d := by cases d <;> decide

/-- What kind of surface a datum names. Ellipsoidal height is
    not elevation; tidal datums are local and epoch-bound;
    bare "MSL" is ambiguous until station/epoch are declared. -/
inductive DatumKind where
  | orthometric
  | tidal
  | ambiguousMeanSeaLevel
  | ellipsoidal
deriving DecidableEq, Repr

def VerticalDatum.kind : VerticalDatum → DatumKind
  | .navd88 => .orthometric
  | .ngvd29 => .orthometric
  | .mllw => .tidal
  | .mhhw => .tidal
  | .msl => .ambiguousMeanSeaLevel
  | .wgs84Ellipsoid => .ellipsoidal

theorem ellipsoid_is_not_orthometric :
    VerticalDatum.wgs84Ellipsoid.kind ≠ .orthometric := by decide

theorem msl_ambiguity_printed :
    VerticalDatum.msl.kind = .ambiguousMeanSeaLevel := by decide

/-! ## Elevation length units: which foot -/

/-- Declared elevation length subset, exact factors to metres.
    International foot 381/1250 m and US survey foot 1200/3937 m
    are distinct rationals; neither is rounded into the other. -/
inductive LengthUnit where
  | meter
  | intlFoot
  | usSurveyFoot
deriving DecidableEq, Repr

def LengthUnit.parse? : String → Option LengthUnit
  | "m" => some .meter
  | "[ft_i]" => some .intlFoot
  | "[ft_us]" => some .usSurveyFoot
  | _ => none

def LengthUnit.code : LengthUnit → String
  | .meter => "m"
  | .intlFoot => "[ft_i]"
  | .usSurveyFoot => "[ft_us]"

def LengthUnit.toMetersFactor : LengthUnit → Exact
  | .meter => Exact.one
  | .intlFoot => ⟨381, 1250⟩
  | .usSurveyFoot => ⟨1200, 3937⟩

theorem length_unit_parse_code_roundtrip (u : LengthUnit) :
    LengthUnit.parse? u.code = some u := by cases u <;> decide

/-- Survey foot is not international foot: factors differ.
    Roadmap Step 2 exit proof, first half. -/
theorem survey_foot_distinct :
    LengthUnit.usSurveyFoot.toMetersFactor.crossEq
      LengthUnit.intlFoot.toMetersFactor = False := by decide

/-- The exact ratio, about 2 ppm: 1500000/1499997. Over a
    10 km baseline the two feet disagree by about 2 cm; that is
    the size of the error silent foot erasure buys. -/
theorem survey_intl_ratio_exact :
    (LengthUnit.usSurveyFoot.toMetersFactor.div
      LengthUnit.intlFoot.toMetersFactor).crossEq
        ⟨1500000, 1499997⟩ := by decide

/-! ## Failures, printed -/

inductive Failure where
  | unknownCrs (code : String)
  | unknownDatum (code : String)
  | unknownLengthUnit (code : String)
  | latOutOfBounds (lat : Exact)
  | lonOutOfBounds (lon : Exact)
  | datumMismatch (expected actual : VerticalDatum)
  | crsMismatch (expected actual : HorizontalCrs)
  | frameMismatch (field expected actual : String)
  | missingTransformSocket (fromDatum toDatum : VerticalDatum)
  | incompleteSocket (field : String)
  | socketDatumMismatch (socketFrom socketTo actual : VerticalDatum)
  | sameDatumShift (datum : VerticalDatum)
  | dmsOutOfRange (field : String)
  | hemisphereMismatch (detail : String)
deriving Repr

def Failure.describe : Failure → String
  | .unknownCrs c =>
      s!"unknown horizontal CRS '{c}' (declared subset EPSG:4326/4269/4267/4258; anything else needs a declared CrsSocket)"
  | .unknownDatum c =>
      s!"unknown vertical datum '{c}' (NAVD88, NGVD29, MLLW, MSL, MHHW, WGS84_ELLIPSOID; anything else needs a declared socket)"
  | .unknownLengthUnit c =>
      s!"unknown elevation unit '{c}' (declared subset m, [ft_i], [ft_us])"
  | .latOutOfBounds lat =>
      s!"latitude {lat.num}/{lat.den} outside [-90, 90]"
  | .lonOutOfBounds lon =>
      s!"longitude {lon.num}/{lon.den} outside [-180, 180]; wrapping is an explicit operation, never silent"
  | .datumMismatch e a =>
      s!"vertical datum mismatch: expected {e.code}, actual {a.code}; heights in different datums do not combine"
  | .crsMismatch e a =>
      s!"horizontal CRS mismatch: expected {e.code}, actual {a.code}; coordinates in different CRSs do not combine"
  | .frameMismatch f e a =>
      s!"frame mismatch at {f}: expected {e}, actual {a}"
  | .missingTransformSocket f t =>
      s!"datum shift {f.code} -> {t.code} refused: no declared transform socket (declarer + canonical pin + offset required); no shift grid is bundled"
  | .incompleteSocket f =>
      s!"transform socket incomplete at {f}; refused rather than guessed"
  | .socketDatumMismatch sf st a =>
      s!"transform socket is {sf.code} -> {st.code} but the height is in {a.code}"
  | .sameDatumShift d =>
      s!"datum shift within {d.code} is not a shift; convert units instead"
  | .dmsOutOfRange f =>
      s!"DMS component out of range at {f} (minutes and seconds must be < 60)"
  | .hemisphereMismatch d =>
      s!"hemisphere/sign mismatch: {d}"

/-! ## Coordinates with frame -/

/-- A geodetic coordinate: CRS is part of the value. Decimal
    degrees, exact. Axis order is not stored because fields are
    named; order matters only at serialization boundaries,
    where `epsgAxisOrder` / `geoJsonAxisOrder` must be declared. -/
structure GeodeticCoord where
  crs : HorizontalCrs
  latDeg : Exact
  lonDeg : Exact
deriving Repr

/-- Bounds witnesses carried in the type. -/
structure VerifiedCoord where
  coord : GeodeticCoord
  h_lat : (Exact.le ⟨-90, 1⟩ coord.latDeg &&
    Exact.le coord.latDeg ⟨90, 1⟩) = true
  h_lon : (Exact.le ⟨-180, 1⟩ coord.lonDeg &&
    Exact.le coord.lonDeg ⟨180, 1⟩) = true

def verifyCoord (c : GeodeticCoord) :
    Except Failure VerifiedCoord :=
  if hLat : (Exact.le ⟨-90, 1⟩ c.latDeg &&
      Exact.le c.latDeg ⟨90, 1⟩) = true then
    if hLon : (Exact.le ⟨-180, 1⟩ c.lonDeg &&
        Exact.le c.lonDeg ⟨180, 1⟩) = true then
      .ok { coord := c, h_lat := hLat, h_lon := hLon }
    else .error (.lonOutOfBounds c.lonDeg)
  else .error (.latOutOfBounds c.latDeg)

/-- Explicit longitude wrap into [-180, 180). Named, receipted
    by the caller, never applied silently by verification:
    `verifyCoord` refuses 181 degrees; this function is how a
    caller declares that wrapping is what they mean. -/
def wrapLongitude (lon : Exact) : Exact :=
  let shifted := lon.add ⟨180, 1⟩
  -- turns = floor(shifted / 360), by integer division on the
  -- exact pair (denominator positive in all produced values)
  let turns : Int := (shifted.num) / ((360 : Int) * (shifted.den : Int))
  lon.sub ⟨360 * turns, 1⟩

theorem wrap_longitude_examples :
    (wrapLongitude ⟨181, 1⟩).crossEq ⟨-179, 1⟩ ∧
    (wrapLongitude ⟨-181, 1⟩).crossEq ⟨179, 1⟩ ∧
    (wrapLongitude ⟨540, 1⟩).crossEq ⟨-180, 1⟩ ∧
    (wrapLongitude ⟨-1241052, 10000⟩).crossEq
      ⟨-1241052, 10000⟩ := by decide

theorem verify_coord_refuses_unwrapped :
    (verifyCoord { crs := .wgs84, latDeg := ⟨46, 1⟩, lonDeg := ⟨181, 1⟩ }).isOk = false := by decide

/-- Coordinates combine (difference, distance inputs, window)
    only under one CRS. Returns the shared CRS as witness. -/
def sameCrs (a b : GeodeticCoord) :
    Except Failure HorizontalCrs :=
  if a.crs == b.crs then .ok a.crs
  else .error (.crsMismatch a.crs b.crs)

theorem wgs84_nad83_do_not_combine :
    (sameCrs { crs := .wgs84, latDeg := ⟨46, 1⟩, lonDeg := ⟨-124, 1⟩ }
      { crs := .nad83, latDeg := ⟨46, 1⟩, lonDeg := ⟨-124, 1⟩ }).isOk
      = false := by decide

/-! ## Realization / epoch frame tags -/

/-- A coordinate frame declaration: CRS plus optional
    realization and epoch (decimal year, exact). Realizations
    are caller-declared strings — no realization table is
    bundled — but equality is enforced: NAD83(2011) at epoch
    2010.0 does not silently combine with an undeclared NAD83. -/
structure FrameTag where
  crs : HorizontalCrs
  realization? : Option String := none
  epochYear? : Option Exact := none
deriving Repr

def FrameTag.sameFrame (a b : FrameTag) : Except Failure Unit :=
  if a.crs != b.crs then .error (.crsMismatch a.crs b.crs)
  else if a.realization? != b.realization? then
    .error (.frameMismatch "realization"
      (a.realization?.getD "undeclared")
      (b.realization?.getD "undeclared"))
  else if (a.epochYear?.map (fun e => (e.num, e.den))) !=
      (b.epochYear?.map (fun e => (e.num, e.den))) then
    .error (.frameMismatch "epoch" "declared epoch" "different epoch")
  else .ok ()

theorem realization_mismatch_refused :
    (FrameTag.sameFrame
      { crs := .nad83, realization? := some "NAD83(2011)", epochYear? := some ⟨2010, 1⟩ }
      { crs := .nad83 }).isOk = false := by decide

/-! ## DMS <-> decimal degrees, exact -/

inductive Hemisphere where
  | north | south | east | west
deriving DecidableEq, Repr

def Hemisphere.sign : Hemisphere → Int
  | .north | .east => 1
  | .south | .west => -1

def Hemisphere.isLatitude : Hemisphere → Bool
  | .north | .south => true
  | .east | .west => false

/-- Degrees-minutes-seconds with declared hemisphere. Seconds
    are exact (survey seconds are rarely integers). -/
structure Dms where
  degrees : Nat
  minutes : Nat
  seconds : Exact
  hemisphere : Hemisphere
deriving Repr

def Dms.valid (d : Dms) : Bool :=
  d.minutes < 60 &&
  Exact.le Exact.zero d.seconds &&
  !Exact.le ⟨60, 1⟩ d.seconds &&
  (if d.hemisphere.isLatitude then d.degrees ≤ 90
   else d.degrees ≤ 180)

def Dms.toDecimal (d : Dms) : Except Failure Exact :=
  if d.minutes ≥ 60 then .error (.dmsOutOfRange "minutes")
  else if !Exact.le Exact.zero d.seconds ||
      Exact.le ⟨60, 1⟩ d.seconds then
    .error (.dmsOutOfRange "seconds")
  else if d.hemisphere.isLatitude && d.degrees > 90 then
    .error (.dmsOutOfRange "latitude degrees")
  else if !d.hemisphere.isLatitude && d.degrees > 180 then
    .error (.dmsOutOfRange "longitude degrees")
  else
    let magnitude := (Exact.ofNat d.degrees).add
      ((Exact.ofNat d.minutes).div ⟨60, 1⟩) |>.add
      (d.seconds.div ⟨3600, 1⟩)
    .ok (if d.hemisphere.sign < 0 then magnitude.neg else magnitude)

/-- Decimal degrees to DMS for a declared hemisphere. The sign
    must agree with the hemisphere; a negative latitude labelled
    N is refused, not flipped. -/
def Dms.fromDecimal (hemisphere : Hemisphere) (x : Exact) :
    Except Failure Dms :=
  if (hemisphere.sign < 0 && x.num > 0) ||
      (hemisphere.sign > 0 && x.num < 0) then
    .error (.hemisphereMismatch
      "decimal sign disagrees with declared hemisphere")
  else
    let a : Exact := ⟨x.num.natAbs, x.den⟩
    let deg : Nat := a.num.natAbs / a.den
    let remDeg := a.sub (Exact.ofNat deg)
    let minExact := remDeg.mul ⟨60, 1⟩
    let min : Nat := minExact.num.natAbs / minExact.den
    let sec := (minExact.sub (Exact.ofNat min)).mul ⟨60, 1⟩
    let dms : Dms := { degrees := deg, minutes := min, seconds := sec, hemisphere := hemisphere }
    if dms.valid then .ok dms
    else .error (.dmsOutOfRange "degrees")

/-- Westport-area latitude 46°54'16.92"N = 46.9047 exactly,
    and back. Kernel-decided both ways. -/
theorem dms_decimal_roundtrip_example :
    (Dms.toDecimal { degrees := 46, minutes := 54, seconds := ⟨1692, 100⟩, hemisphere := .north }).toOption.any
      (fun v => v.crossEq ⟨469047, 10000⟩) ∧
    (Dms.fromDecimal .west ⟨-1241052, 10000⟩).toOption.any
      (fun d => d.degrees = 124 && d.minutes = 6 &&
        d.seconds.crossEq ⟨1872, 100⟩) := by decide

theorem dms_minutes_60_refused :
    (Dms.toDecimal { degrees := 46, minutes := 60, seconds := Exact.zero, hemisphere := .north }).isOk
      = false := by decide

theorem dms_hemisphere_sign_refused :
    (Dms.fromDecimal .north ⟨-46, 1⟩).isOk = false := by decide

/-! ## Elevation: magnitude + unit + datum, indivisible -/

structure Elevation where
  magnitude : Exact
  unit : LengthUnit
  datum : VerticalDatum
deriving Repr

def Elevation.toMeters (e : Elevation) : Exact :=
  e.magnitude.mul e.unit.toMetersFactor

/-- Unit conversion preserves the datum by construction:
    there is no field in the output where a new datum could
    be smuggled in. -/
def Elevation.convertUnit (e : Elevation) (target : LengthUnit) :
    Elevation :=
  { magnitude := e.toMeters.div target.toMetersFactor, unit := target, datum := e.datum }

theorem convert_unit_preserves_datum (e : Elevation)
    (t : LengthUnit) : (e.convertUnit t).datum = e.datum := rfl

/-- 12.45 [ft_i] MLLW = 3.79476 m MLLW, exact; and the same
    reading in survey feet is a different height. -/
theorem elevation_feet_exact :
    (Elevation.toMeters { magnitude := ⟨1245, 100⟩, unit := .intlFoot, datum := .mllw }).crossEq
      ⟨474345, 125000⟩ ∧
    ¬ (Elevation.toMeters { magnitude := ⟨1245, 100⟩, unit := .usSurveyFoot, datum := .mllw }).crossEq
      ⟨474345, 125000⟩ := by decide

/-- Difference of two heights: metres, only within one datum.
    ft[MLLW] - ft[NAVD88] is a printed refusal (roadmap fence). -/
def Elevation.differenceMeters (a b : Elevation) :
    Except Failure Exact :=
  if a.datum == b.datum then
    .ok (a.toMeters.sub b.toMeters)
  else .error (.datumMismatch a.datum b.datum)

theorem cross_datum_difference_refused :
    (Elevation.differenceMeters
      { magnitude := ⟨1245, 100⟩, unit := .intlFoot, datum := .mllw }
      { magnitude := ⟨3, 1⟩, unit := .meter, datum := .navd88 }).isOk
      = false := by decide

theorem same_datum_difference_exact :
    (Elevation.differenceMeters
      { magnitude := ⟨1245, 100⟩, unit := .intlFoot, datum := .mllw }
      { magnitude := ⟨245, 100⟩, unit := .intlFoot, datum := .mllw }
      ).toOption.any (fun v => v.crossEq ⟨381, 125⟩) := by decide

/-! ## Datum shift: declared socket or refusal -/

/-- Caller-declared datum transform socket. The offset is in
    metres, added to the height in `fromDatum` to obtain the
    height in `toDatum`, at the declared place/epoch the
    declarer names in `applicability`. Steward verifies the
    socket is complete and the arithmetic exact; the geodetic
    truth of the offset is the declarer's, pinned by
    `transformPin`, never bundled or claimed here. -/
structure DatumShiftSocket where
  fromDatum : VerticalDatum
  toDatum : VerticalDatum
  offsetMeters : Exact
  transformPin : String
  declarer : String
  applicability : String
deriving Repr

/-- A declaration is text, not whitespace: a declarer of
    `" "` names nobody. Char-list check so examples decide. -/
def declaredText (t : String) : Bool :=
  t.toList.any (fun c =>
    c != ' ' && c != '\t' && c != '\n' && c != '\r')

def DatumShiftSocket.complete (s : DatumShiftSocket) : Bool :=
  s.fromDatum != s.toDatum &&
  ReceiptJson.canonicalSourcePin s.transformPin &&
  declaredText s.declarer && declaredText s.applicability

structure ShiftReceipt where
  label : ClaimLabel := .measured
  fromDatum : VerticalDatum
  toDatum : VerticalDatum
  offsetMeters : Exact
  transformPin : String
  declarer : String
  applicability : String
  resultMeters : Exact
deriving Repr

/-- Shift a height through a declared socket. Output is metres
    in the target datum, with the receipt naming the socket. -/
def shiftDatum (socket : DatumShiftSocket) (e : Elevation) :
    Except Failure (Elevation × ShiftReceipt) :=
  if socket.fromDatum == socket.toDatum then
    .error (.sameDatumShift socket.fromDatum)
  else if !socket.complete then
    .error (.incompleteSocket
      "declarer/applicability/canonical transformPin required")
  else if e.datum != socket.fromDatum then
    .error (.socketDatumMismatch socket.fromDatum
      socket.toDatum e.datum)
  else
    let result := e.toMeters.add socket.offsetMeters
    .ok ({ magnitude := result, unit := .meter, datum := socket.toDatum },
         { fromDatum := socket.fromDatum, toDatum := socket.toDatum, offsetMeters := socket.offsetMeters, transformPin := socket.transformPin, declarer := socket.declarer, applicability := socket.applicability, resultMeters := result })

/-- The only datum-change entry point when a socket may be
    absent: absence is a printed refusal. Roadmap Step 2 exit
    proof, second half. -/
def convertDatum (socket? : Option DatumShiftSocket)
    (target : VerticalDatum) (e : Elevation) :
    Except Failure (Elevation × ShiftReceipt) :=
  match socket? with
  | none => .error (.missingTransformSocket e.datum target)
  | some socket =>
      if socket.toDatum != target then
        .error (.socketDatumMismatch socket.fromDatum
          socket.toDatum e.datum)
      else shiftDatum socket e

theorem mllw_navd88_without_socket_refused :
    (convertDatum none .navd88
      { magnitude := ⟨1245, 100⟩, unit := .intlFoot, datum := .mllw }).isOk = false := by decide

private def fixturePin : String :=
  "sha256:0000000000000000000000000000000000000000000000000000000000000000"

/-- Synthetic fixture socket, labelled synthetic: the offset
    is invented for arithmetic verification, not a VDatum
    value, and no real transform is claimed. -/
def syntheticMllwNavd88Socket : DatumShiftSocket where
  fromDatum := .mllw
  toDatum := .navd88
  offsetMeters := ⟨-118262, 100000⟩
  transformPin := fixturePin
  declarer := "synthetic fixture (Steward.Geo test)"
  applicability := "synthetic fixture; not a real station or epoch"

theorem shift_with_declared_socket_exact :
    (convertDatum (some syntheticMllwNavd88Socket) .navd88
      { magnitude := ⟨1245, 100⟩, unit := .intlFoot, datum := .mllw }).toOption.any
      (fun p => p.1.datum = .navd88 &&
        p.1.magnitude.crossEq ⟨130607, 50000⟩ &&
        p.2.label = .measured) := by decide

theorem incomplete_socket_refused :
    (shiftDatum { syntheticMllwNavd88Socket with
        declarer := "" }
      { magnitude := ⟨1, 1⟩, unit := .meter, datum := .mllw }).isOk
      = false := by decide

theorem whitespace_declarer_refused :
    (shiftDatum { syntheticMllwNavd88Socket with
        declarer := "  " }
      { magnitude := ⟨1, 1⟩, unit := .meter, datum := .mllw }).isOk
      = false := by decide

/-- Inverse socket: offset negated, datums swapped, same pin
    and declarer. Round-trip through both returns the height. -/
def DatumShiftSocket.inverse (s : DatumShiftSocket) :
    DatumShiftSocket :=
  { s with fromDatum := s.toDatum, toDatum := s.fromDatum, offsetMeters := s.offsetMeters.neg }

theorem shift_inverse_roundtrip_example :
    ((do
      let (shifted, _) ← shiftDatum syntheticMllwNavd88Socket
        { magnitude := ⟨1245, 100⟩, unit := .intlFoot, datum := .mllw }
      let (back, _) ← shiftDatum
        syntheticMllwNavd88Socket.inverse shifted
      return back.magnitude : Except Failure Exact)).toOption.any
      (fun v => v.crossEq ⟨474345, 125000⟩) := by decide

/-- Compose two sockets whose middle datum matches. The
    composed transform is a new declaration: it needs its own
    pin and declarer, supplied by the caller, because neither
    parent pin names the composition. -/
def composeSockets (a b : DatumShiftSocket)
    (pin declarer applicability : String) :
    Except Failure DatumShiftSocket :=
  if a.toDatum != b.fromDatum then
    .error (.datumMismatch a.toDatum b.fromDatum)
  else if !a.complete || !b.complete then
    .error (.incompleteSocket "parent socket incomplete")
  else
    let composed : DatumShiftSocket :=
      { fromDatum := a.fromDatum, toDatum := b.toDatum, offsetMeters := a.offsetMeters.add b.offsetMeters, transformPin := pin, declarer := declarer, applicability := applicability }
    if composed.complete then .ok composed
    else .error (.incompleteSocket
      "composed socket needs its own canonical pin and declarer")

/-! ## Geoid separation: ellipsoid height is not elevation -/

/-- Declared geoid-separation socket. Sign convention, stated
    once: `undulationMeters` is N in H = h - N, where h is
    ellipsoidal height and H orthometric height, at the
    declared place/epoch. No geoid model is bundled. -/
structure GeoidSocket where
  orthometricDatum : VerticalDatum
  undulationMeters : Exact
  modelPin : String
  declarer : String
  applicability : String
deriving Repr

def GeoidSocket.complete (s : GeoidSocket) : Bool :=
  s.orthometricDatum.kind == .orthometric &&
  ReceiptJson.canonicalSourcePin s.modelPin &&
  !s.declarer.isEmpty && !s.applicability.isEmpty

/-- Ellipsoidal height to orthometric height, only through a
    declared geoid socket. -/
def ellipsoidalToOrthometric (socket : GeoidSocket)
    (h : Elevation) : Except Failure Elevation :=
  if h.datum != .wgs84Ellipsoid then
    .error (.datumMismatch .wgs84Ellipsoid h.datum)
  else if !socket.complete then
    .error (.incompleteSocket
      "orthometric target, declarer, applicability, canonical modelPin required")
  else
    .ok { magnitude := h.toMeters.sub socket.undulationMeters, unit := .meter, datum := socket.orthometricDatum }

theorem geoid_socket_exact_example :
    (ellipsoidalToOrthometric
      { orthometricDatum := .navd88, undulationMeters := ⟨-25, 1⟩, modelPin := fixturePin, declarer := "synthetic fixture (Steward.Geo test)", applicability := "synthetic fixture; not a real geoid model" }
      { magnitude := ⟨10, 1⟩, unit := .meter, datum := .wgs84Ellipsoid }).toOption.any
      (fun e => e.datum = .navd88 &&
        e.magnitude.crossEq ⟨35, 1⟩) := by decide

/-! ## CRS transform socket -/

/-- Caller-declared CRS transform. The transform function is
    the declarer's (parameters pinned, not bundled); Steward
    verifies the output carries the target CRS and is in
    bounds, and receipts the declaration as Measured. -/
structure CrsTransformSocket where
  fromCrs : HorizontalCrs
  toCrs : HorizontalCrs
  transformPin : String
  declarer : String
  transform : GeodeticCoord → GeodeticCoord

def CrsTransformSocket.complete (s : CrsTransformSocket) : Bool :=
  s.fromCrs != s.toCrs &&
  ReceiptJson.canonicalSourcePin s.transformPin &&
  !s.declarer.isEmpty

def transformCoord (socket? : Option CrsTransformSocket)
    (target : HorizontalCrs) (c : GeodeticCoord) :
    Except Failure VerifiedCoord :=
  match socket? with
  | none =>
      .error (.frameMismatch "horizontalCrs" target.code
        (c.crs.code ++ " (no declared transform socket)"))
  | some socket =>
      if !socket.complete then
        .error (.incompleteSocket
          "declarer and canonical transformPin required")
      else if c.crs != socket.fromCrs then
        .error (.crsMismatch socket.fromCrs c.crs)
      else if socket.toCrs != target then
        .error (.crsMismatch target socket.toCrs)
      else
        let out := socket.transform c
        if out.crs != socket.toCrs then
          .error (.crsMismatch socket.toCrs out.crs)
        else verifyCoord out

theorem crs_transform_without_socket_refused :
    (transformCoord none .nad83
      { crs := .wgs84, latDeg := ⟨46, 1⟩, lonDeg := ⟨-124, 1⟩ }).isOk = false := by decide

/-! ## Receipt -/

structure GeoReceipt where
  label : ClaimLabel := .measured
  sourcePin : String
  crsCode : String
  datumCode : String
  statement : String
  failures : List String
deriving Repr

def GeoReceipt.complete (r : GeoReceipt) : Bool :=
  ReceiptJson.canonicalSourcePin r.sourcePin &&
  (HorizontalCrs.parse? r.crsCode).isSome &&
  (VerticalDatum.parse? r.datumCode).isSome &&
  !r.statement.isEmpty

theorem geo_receipt_measured :
    ({ sourcePin := fixturePin, crsCode := "EPSG:4269", datumCode := "MLLW", statement := "gauge height receipted in declared frame", failures := [] } : GeoReceipt).label = .measured ∧
    ({ sourcePin := fixturePin, crsCode := "EPSG:4269", datumCode := "MLLW", statement := "gauge height receipted in declared frame", failures := [] } : GeoReceipt).complete = true := by decide

end Steward.Geo
