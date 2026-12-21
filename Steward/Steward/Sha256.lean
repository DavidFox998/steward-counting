/-
  Steward.Sha256 — pure-Lean SHA-256 (FIPS 180-4), no dependencies.
  Receipts pin source bytes by this digest; verification must not
  depend on an external tool being present or honest.
-/

namespace Steward.Sha256

private def k : Array UInt32 := #[
  0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1,
  0x923f82a4, 0xab1c5ed5, 0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3,
  0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174, 0xe49b69c1, 0xefbe4786,
  0x0fc19dc6, 0x240ca1cc, 0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da,
  0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147,
  0x06ca6351, 0x14292967, 0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13,
  0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85, 0xa2bfe8a1, 0xa81a664b,
  0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070,
  0x19a4c116, 0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a,
  0x5b9cca4f, 0x682e6ff3, 0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208,
  0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2]

private def rotr (x : UInt32) (n : UInt32) : UInt32 :=
  (x >>> n) ||| (x <<< (32 - n))

private def ch (x y z : UInt32) : UInt32 := (x &&& y) ^^^ ((~~~x) &&& z)
private def maj (x y z : UInt32) : UInt32 :=
  (x &&& y) ^^^ (x &&& z) ^^^ (y &&& z)
private def bigSigma0 (x : UInt32) : UInt32 :=
  rotr x 2 ^^^ rotr x 13 ^^^ rotr x 22
private def bigSigma1 (x : UInt32) : UInt32 :=
  rotr x 6 ^^^ rotr x 11 ^^^ rotr x 25
private def smallSigma0 (x : UInt32) : UInt32 :=
  rotr x 7 ^^^ rotr x 18 ^^^ (x >>> 3)
private def smallSigma1 (x : UInt32) : UInt32 :=
  rotr x 17 ^^^ rotr x 19 ^^^ (x >>> 10)


/-- Padding: 0x80, zeros to 56 mod 64, 64-bit big-endian bit length. -/
def pad (data : ByteArray) : ByteArray := Id.run do
  let bitLen : UInt64 := data.size.toUInt64 * 8
  let mut out := data.push 0x80
  while out.size % 64 != 56 do out := out.push 0
  for i in [0:8] do out := out.push (bitLen >>> (56 - 8 * i.toUInt64)).toUInt8
  return out

private def wordAt (b : ByteArray) (i : Nat) : UInt32 :=
  (b[i]!.toUInt32 <<< 24) ||| (b[i+1]!.toUInt32 <<< 16) |||
  (b[i+2]!.toUInt32 <<< 8) ||| b[i+3]!.toUInt32

private def compress (h : Array UInt32) (block : ByteArray) : Array UInt32 := Id.run do
  let mut w : Array UInt32 := (List.replicate 64 0).toArray
  for i in [0:16] do w := w.set! i (wordAt block (4 * i))
  for i in [16:64] do
    w := w.set! i (smallSigma1 w[i-2]! + w[i-7]! + smallSigma0 w[i-15]! + w[i-16]!)
  let mut a := h[0]!; let mut b := h[1]!; let mut c := h[2]!; let mut d := h[3]!
  let mut e := h[4]!; let mut f := h[5]!; let mut g := h[6]!; let mut hh := h[7]!
  for i in [0:64] do
    let t1 := hh + bigSigma1 e + ch e f g + k[i]! + w[i]!
    let t2 := bigSigma0 a + maj a b c
    hh := g; g := f; f := e; e := d + t1; d := c; c := b; b := a; a := t1 + t2
  return #[h[0]!+a,h[1]!+b,h[2]!+c,h[3]!+d,h[4]!+e,h[5]!+f,h[6]!+g,h[7]!+hh]

/-- SHA-256 digest bytes (32). -/
def digest (data : ByteArray) : ByteArray := Id.run do
  let padded := pad data
  let mut h : Array UInt32 := #[0x6a09e667,0xbb67ae85,0x3c6ef372,0xa54ff53a,
    0x510e527f,0x9b05688c,0x1f83d9ab,0x5be0cd19]
  for n in List.range (padded.size / 64) do
    h := compress h (padded.extract (64*n) (64*n+64))
  let mut out : ByteArray := ByteArray.empty
  for word in h do
    for i in [0:4] do out := out.push (word >>> (24 - 8*i.toUInt32)).toUInt8
  return out

private def hexDigit (n : UInt8) : Char :=
  if n < 10 then Char.ofNat (48 + n.toNat) else Char.ofNat (87 + n.toNat)

/-- Lowercase hex digest. -/
def hexDigest (data : ByteArray) : String :=
  (digest data).foldl (fun acc byte =>
    (acc.push (hexDigit (byte >>> 4))).push (hexDigit (byte &&& 0x0f))) ""

/-- Canonical receipt source pin for exact bytes. -/
def sourcePin (data : ByteArray) : String := "sha256:" ++ hexDigest data

/-- Verify exact bytes against canonical pin; other spellings fail closed. -/
def verifyPin (pin : String) (data : ByteArray) : Bool := pin == sourcePin data

theorem verifyPin_sourcePin (data : ByteArray) :
    verifyPin (sourcePin data) data = true := by unfold verifyPin; simp

/-- NIST vectors, executable checks. Label: Measured by evaluation;
    kernel reduction does not unfold ByteArray operations, so these are
    deliberately not stated as proved theorems. -/
def vectorsPass : Bool :=
  hexDigest "".toUTF8 ==
    "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855" &&
  hexDigest "abc".toUTF8 ==
    "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad" &&
  hexDigest "abcdbcdecdefdefgefghfghighijhijkijkljklmklmnlmnomnopnopq".toUTF8 ==
    "248d6a61d20638b8e5c026930c3e6039a33ce45964ff2167f6ecedd419db06c1"

end Steward.Sha256
