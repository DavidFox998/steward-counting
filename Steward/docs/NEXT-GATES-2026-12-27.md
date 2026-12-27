# Next gates — 2026-12-27 (post-v0.2.0, unminted)

David: "Let's do it" (12:18 PST), after befcd20f (audit 525).

## Signed receipts + chain resume — Steward.SignedReceipt (500 lines, 27 theorems)
Declared key socket only: signerId, algorithm label, caller-declared
sign/verify. No key bundled, no crypto/HMAC claim; roundtrip is an
explicit hypothesis where needed. Payload digest recomputed via
Steward.Sha256; length-prefixed signing material; tamper, signer/
algorithm mismatch, undeclared socket all verify false. Tamper
theorem conditional on digest differing — no collision-resistance
claim. ResumeState head/count/seenIds; fixed refusal order
(undeclared, signer, algorithm, duplicate, gap, prevHash, payload
tamper, signature); refusal returns handed-in state unchanged.

## Wild denominator — published examples, not wild traffic
See WILD-DENOMINATOR-2026-12-27.md. R4 Quantities 1,893:
VALID 501/526 UCUM-coded (95.25%), NO-CODE 1,278. R6 2,236:
VALID 661/664 (99.55%), NO-CODE 1,464. Editors' synthetic
examples only; no patient/hospital/vendor data; authored 180
conformance denominator separate; wild traffic remains unmeasured.

## v0.3.0 prep — staged, NOT tagged, NOT minted
See V0.3.0-PREP-2026-12-27.md and root CHANGELOG.md. lakefile
still 0.2.0. Bump/tag/mint only on David's word, after essence-pin
recheck and Talitha gate rerun on exact tag commit.

Counts: modules 40, audit 552, StewardBench 81/324.
