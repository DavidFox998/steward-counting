/-
  Steward.Adapter.GeoJSON — RFC 7946 dimensional & datum adapter.

  Reconciled with house discipline (the pasted skeleton used Rat
  and String labels): magnitudes are Steward.Measure.Exact, the
  receipt label is ClaimLabel.measured by construction, and the
  source pin must be canonical. One correction is substantive:
  a legacy pre-RFC-7946 `crs` member is refused even when a
  datumBridgePin is supplied. A pin names a transform; it does
  not perform one, and coordinates in a legacy CRS are not
  WGS84 lon/lat, so bounds-checking them as if they were would
  be exactly the silent frame collision this adapter exists to
  refuse. Transform first, under a declared socket, then receipt
  the WGS84 result.

  Elevation/depth properties require an explicit verticalDatum
  and a UCUM length unit; a bare height scalar is refused.
  Position z values likewise require the datum lock.
  Zero dependencies, no axiom, no sorry. Failures printed.
-/
import Steward.Measure
import Steward.ReceiptJson

namespace Steward.Adapter.GeoJSON

open Steward.Measure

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

/-- Declared elevation length subset, exact factors to metres.
    International foot 381/1250 m and US survey foot 1200/3937 m
    are distinct rationals; neither is rounded into the other. -/
inductive ElevationUnit where
  | meter
  | intlFoot
  | usSurveyFoot
deriving DecidableEq, Repr

def ElevationUnit.parse? : String → Option ElevationUnit
  | "m" => some .meter
  | "[ft_i]" => some .intlFoot
  | "[ft_us]" => some .usSurveyFoot
  | _ => none

def ElevationUnit.code : ElevationUnit → String
  | .meter => "m"
  | .intlFoot => "[ft_i]"
  | .usSurveyFoot => "[ft_us]"

def ElevationUnit.toMetersFactor : ElevationUnit → Exact
  | .meter => Exact.one
  | .intlFoot => ⟨381, 1250⟩
  | .usSurveyFoot => ⟨1200, 3937⟩

structure RawPosition where
  lon : Exact
  lat : Exact
  z? : Option Exact := none
deriving Repr

structure RawElevationProp where
  magnitude : Exact
  unitStr : String
  verticalDatum? : Option String
deriving Repr

structure RawFeature where
  featureId : String
  sourcePin : String
  hasLegacyCrs : Bool := false
  legacyCrsName? : Option String := none
  datumBridgePin? : Option String := none
  positions : List RawPosition
  elevationProp? : Option RawElevationProp := none
deriving Repr

/-- Bounds witnesses are kernel-decided Booleans carried in the
    type: a VerifiedPosition cannot be built out of bounds. -/
structure VerifiedPosition where
  lon : Exact
  lat : Exact
  z? : Option Exact
  h_lon : (Exact.le ⟨-180, 1⟩ lon && Exact.le lon ⟨180, 1⟩) = true
  h_lat : (Exact.le ⟨-90, 1⟩ lat && Exact.le lat ⟨90, 1⟩) = true

structure VerifiedElevation where
  rawMagnitude : Exact
  rawUnit : ElevationUnit
  verticalDatum : VerticalDatum
  metersValue : Exact
deriving Repr

inductive Failure where
  | legacyCrsForbidden (crsName : String) (bridgePinDeclared : Bool)
  | invalidSourcePin (featureId : String)
  | lonOutOfBounds (idx : Nat) (lon : Exact)
  | latOutOfBounds (idx : Nat) (lat : Exact)
  | missingVerticalDatum (featureId : String)
  | unknownVerticalDatum (datumStr : String)
  | unsupportedElevationUnit (unitStr : String)
  | emptyGeometry (featureId : String)
deriving Repr

def Failure.describe : Failure → String
  | .legacyCrsForbidden crs pinned =>
      s!"legacy pre-RFC-7946 'crs' member ({crs}) refused" ++
      (if pinned then
        "; a datumBridgePin names a transform, it does not perform one — transform to WGS84 first, then receipt"
       else "; no datumBridgePin declared")
  | .invalidSourcePin fid =>
      s!"feature '{fid}' sourcePin is not canonical sha256:<64 lowercase hex>"
  | .lonOutOfBounds idx lon =>
      s!"position[{idx}] longitude {lon.num}/{lon.den} outside RFC 7946 [-180, 180]"
  | .latOutOfBounds idx lat =>
      s!"position[{idx}] latitude {lat.num}/{lat.den} outside RFC 7946 [-90, 90]"
  | .missingVerticalDatum fid =>
      s!"feature '{fid}' carries elevation/z without mandatory verticalDatum lock"
  | .unknownVerticalDatum d =>
      s!"unrecognized verticalDatum '{d}' (NAVD88, NGVD29, MLLW, MSL, MHHW, WGS84_ELLIPSOID)"
  | .unsupportedElevationUnit u =>
      s!"elevation unit '{u}' outside declared subset (m, [ft_i], [ft_us])"
  | .emptyGeometry fid =>
      s!"feature '{fid}' contains zero coordinate positions"

structure FeatureReceipt where
  schema : String := "steward-geojson-v1"
  label : ClaimLabel := .measured
  featureId : String
  sourcePin : String
  horizontalCrs : String := "EPSG:4326"
  pointCount : Nat
  elevation? : Option VerifiedElevation
deriving Repr

def verifyPosition (idx : Nat) (p : RawPosition) :
    Except Failure VerifiedPosition :=
  if hLon : (Exact.le ⟨-180, 1⟩ p.lon &&
      Exact.le p.lon ⟨180, 1⟩) = true then
    if hLat : (Exact.le ⟨-90, 1⟩ p.lat &&
        Exact.le p.lat ⟨90, 1⟩) = true then
      .ok { lon := p.lon, lat := p.lat, z? := p.z?,
            h_lon := hLon, h_lat := hLat }
    else .error (.latOutOfBounds idx p.lat)
  else .error (.lonOutOfBounds idx p.lon)

def verifyPositionsAux (idx : Nat) :
    List RawPosition → Except Failure (List VerifiedPosition)
  | [] => .ok []
  | p :: ps => do
      let vp ← verifyPosition idx p
      let vps ← verifyPositionsAux (idx + 1) ps
      return vp :: vps

def verifyElevationProp (fid : String) (ep : RawElevationProp) :
    Except Failure VerifiedElevation := do
  let dStr ← match ep.verticalDatum? with
    | some s => .ok s
    | none => .error (.missingVerticalDatum fid)
  let vDatum ← match VerticalDatum.parse? dStr with
    | some d => .ok d
    | none => .error (.unknownVerticalDatum dStr)
  let u ← match ElevationUnit.parse? ep.unitStr with
    | some unit => .ok unit
    | none => .error (.unsupportedElevationUnit ep.unitStr)
  return { rawMagnitude := ep.magnitude, rawUnit := u,
           verticalDatum := vDatum,
           metersValue := ep.magnitude.mul u.toMetersFactor }

/-- Feature gate: canonical pin, legacy CRS refused outright,
    WGS84 bounds, datum lock on elevation and on any z. -/
def verifyFeature (feat : RawFeature) :
    Except Failure FeatureReceipt := do
  if !ReceiptJson.canonicalSourcePin feat.sourcePin then
    .error (.invalidSourcePin feat.featureId)
  if feat.hasLegacyCrs then
    .error (.legacyCrsForbidden
      (feat.legacyCrsName?.getD "unspecified-crs")
      feat.datumBridgePin?.isSome)
  if feat.positions.isEmpty then
    .error (.emptyGeometry feat.featureId)
  if feat.positions.any (fun p => p.z?.isSome) &&
      feat.elevationProp?.isNone then
    .error (.missingVerticalDatum feat.featureId)
  let vPositions ← verifyPositionsAux 0 feat.positions
  let vElev? ← match feat.elevationProp? with
    | none => .ok none
    | some ep => do
        let ve ← verifyElevationProp feat.featureId ep
        .ok (some ve)
  return { featureId := feat.featureId, sourcePin := feat.sourcePin,
           pointCount := vPositions.length, elevation? := vElev? }

private def fixturePin : String :=
  "sha256:0000000000000000000000000000000000000000000000000000000000000000"

theorem legacy_crs_trapped :
    (verifyFeature {
      featureId := "wa-spn-01", sourcePin := fixturePin,
      hasLegacyCrs := true,
      legacyCrsName? := some "urn:ogc:def:crs:EPSG::2285",
      positions := [{ lon := ⟨-124, 1⟩, lat := ⟨46, 1⟩ }] }).isOk
      = false := by decide

/-- A bridge pin does not transform: legacy CRS stays refused. -/
theorem legacy_crs_pin_not_transform :
    (verifyFeature {
      featureId := "wa-spn-01", sourcePin := fixturePin,
      hasLegacyCrs := true,
      legacyCrsName? := some "urn:ogc:def:crs:EPSG::2285",
      datumBridgePin? := some fixturePin,
      positions := [{ lon := ⟨-124, 1⟩, lat := ⟨46, 1⟩ }] }).isOk
      = false := by decide

theorem unlabelled_elevation_refused :
    (verifyFeature {
      featureId := "gauge-westport-01", sourcePin := fixturePin,
      positions := [{ lon := ⟨-1241052, 10000⟩,
                      lat := ⟨469047, 10000⟩ }],
      elevationProp? := some
        { magnitude := ⟨1245, 100⟩, unitStr := "[ft_i]",
          verticalDatum? := none } }).isOk = false := by decide

theorem z_without_datum_refused :
    (verifyFeature {
      featureId := "gauge-westport-01", sourcePin := fixturePin,
      positions := [{ lon := ⟨-124, 1⟩, lat := ⟨46, 1⟩,
                      z? := some ⟨3, 1⟩ }] }).isOk = false := by decide

/-- 12.45 [ft_i] MLLW = 3.79476 m exactly (381/1250 factor). -/
theorem valid_mllw_gauge_verified :
    (verifyFeature {
      featureId := "gauge-westport-01", sourcePin := fixturePin,
      positions := [{ lon := ⟨-1241052, 10000⟩,
                      lat := ⟨469047, 10000⟩ }],
      elevationProp? := some
        { magnitude := ⟨1245, 100⟩, unitStr := "[ft_i]",
          verticalDatum? := some "MLLW" } }).toOption.map
        (fun r => r.elevation?.map (·.metersValue)) =
      some (some ⟨474345, 125000⟩) := by decide

/-- Survey foot is not international foot: factors differ. -/
theorem survey_foot_distinct :
    ElevationUnit.usSurveyFoot.toMetersFactor.crossEq
      ElevationUnit.intlFoot.toMetersFactor = False := by decide

theorem out_of_bounds_refused :
    (verifyFeature {
      featureId := "bad-01", sourcePin := fixturePin,
      positions := [{ lon := ⟨-181, 1⟩, lat := ⟨46, 1⟩ }] }).isOk
      = false := by decide

end Steward.Adapter.GeoJSON
