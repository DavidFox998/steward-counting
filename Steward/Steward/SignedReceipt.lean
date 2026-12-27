/-
  Steward.SignedReceipt — signed receipts and chain resume over
  a caller-declared key socket. Zero dependencies beyond
  `Steward.Sha256`.

  Post-v0.2.0 and unminted: this module is not covered by the
  v0.2.0 DOI (10.5281/zenodo.25501297) until a later version is
  minted on David's word.

  What is declared, and what is not claimed:

  * The key socket is a visible hypothesis, in the house socket
    discipline. The caller declares a signer id, an algorithm
    name, a `sign` function and a `verify` function. No key
    material is bundled, stored, or named here; the algorithm
    name is a label the receipt must match, not an implementation
    this module provides or vouches for.
  * No cryptographic claim is made. This module does not prove
    that any socket is a signature scheme, an HMAC, or anything
    else; whether `verify` actually binds a signature to the
    signing material is the caller's declaration, outside the
    kernel. Where a theorem needs signing to verify, the
    roundtrip property appears as an explicit hypothesis of that
    theorem, never as a standing assumption.
  * What the kernel does decide is the bookkeeping around the
    socket: the payload is bound by its `Steward.Sha256` digest
    (digest equality is checked; collision resistance is not
    proved and not claimed — the payload-tamper theorem is
    conditional on the tampered payload digesting differently),
    signer id and algorithm must match the socket exactly, and
    a chain resumes only at the exact next sequence number, on
    the exact current head hash, under an id never seen before.
  * A refused resume returns the state it was handed, unchanged
    by construction; an accepted resume advances the count by
    exactly one, moves the head to the new entry hash, and
    records the id as seen. Refusals print their reason.

  House discipline: declaration before counting; failures
  printed beside passes; nothing smuggled past the kernel.
  The kernel decides.
-/
import Steward.Sha256

namespace Steward.SignedReceipt

/-! ## The declared key socket -/

/-- A caller-declared signing socket: who claims to sign, under
    what algorithm name, and the caller-supplied `sign` / `verify`
    functions over signing-material strings. There is deliberately
    no key field: key material never enters this module, and the
    functions are declarations the kernel checks receipts against,
    not cryptography this module asserts. -/
structure KeySocket where
  signerId : String
  algorithm : String
  sign : String → String
  verify : String → String → Bool

/-- A socket is declared only when both its identity fields are
    present. An undeclared socket verifies nothing and resumes
    nothing. -/
def declared (k : KeySocket) : Bool :=
  !k.signerId.isEmpty && !k.algorithm.isEmpty

theorem declared_iff (k : KeySocket) :
    declared k = true ↔
      (!k.signerId.isEmpty) = true ∧ (!k.algorithm.isEmpty) = true := by
  simp [declared]

/-! ## The signed receipt -/

/-- One signed receipt in a chain. `payload` is the canonical
    receipt text the caller chose to sign (serializing a claim
    receipt into that text is the caller's declared grain);
    `payloadHash` must be its SHA-256 hex digest. `seq` is the
    zero-based position in the chain and `prevHash` the entry
    hash of the previous receipt, or the declared genesis anchor
    for `seq = 0`. -/
structure SignedReceipt where
  id : String
  seq : Nat
  prevHash : String
  payload : String
  payloadHash : String
  signerId : String
  algorithm : String
  signature : String
deriving DecidableEq, Repr

/-- The payload binding: SHA-256 hex digest of the exact payload
    bytes, by the in-repo implementation. -/
def payloadDigest (payload : String) : String :=
  Steward.Sha256.hexDigest payload.toUTF8

/-- Length-prefixed field encoding, so field boundaries in the
    signing material and the entry hash cannot be shifted by
    embedding separators in a field. -/
def field (s : String) : String :=
  toString s.length ++ ":" ++ s

/-- The exact string a socket signs: receipt id, sequence,
    previous head, payload digest, signer id and algorithm name,
    each length-prefixed. The payload itself enters through its
    digest, which verification recomputes. -/
def materialOf (id : String) (seq : Nat) (prevHash payloadHash
    signerId algorithm : String) : String :=
  field id ++ field (toString seq) ++ field prevHash ++
    field payloadHash ++ field signerId ++ field algorithm

/-- Signing material of a receipt. The signature field is not
    part of the material, by construction. -/
def material (r : SignedReceipt) : String :=
  materialOf r.id r.seq r.prevHash r.payloadHash r.signerId r.algorithm

/-- The chain head after this receipt: SHA-256 hex digest of the
    full canonical encoding, signature included, so the next
    receipt's `prevHash` commits to this exact entry. -/
def entryHash (r : SignedReceipt) : String :=
  Steward.Sha256.hexDigest
    (field r.id ++ field (toString r.seq) ++ field r.prevHash ++
      field r.payload ++ field r.payloadHash ++ field r.signerId ++
      field r.algorithm ++ field r.signature).toUTF8

/-- Sign a payload into a receipt through the declared socket.
    The digest, signer id and algorithm are filled from the
    payload and the socket, so a receipt built here cannot
    misstate them; the signature is whatever the socket's
    declared `sign` returns for the material. -/
def signReceipt (k : KeySocket) (id : String) (seq : Nat)
    (prevHash payload : String) : SignedReceipt where
  id := id
  seq := seq
  prevHash := prevHash
  payload := payload
  payloadHash := payloadDigest payload
  signerId := k.signerId
  algorithm := k.algorithm
  signature := k.sign (materialOf id seq prevHash
    (payloadDigest payload) k.signerId k.algorithm)

theorem signReceipt_payloadHash (k : KeySocket) (id : String)
    (seq : Nat) (prevHash payload : String) :
    (signReceipt k id seq prevHash payload).payloadHash =
      payloadDigest payload := rfl

theorem signReceipt_signer (k : KeySocket) (id : String)
    (seq : Nat) (prevHash payload : String) :
    (signReceipt k id seq prevHash payload).signerId = k.signerId ∧
    (signReceipt k id seq prevHash payload).algorithm =
      k.algorithm := ⟨rfl, rfl⟩

/-! ## Verification against the socket -/

/-- Verify a receipt against a declared socket: socket declared,
    signer id and algorithm matching exactly, payload digest
    recomputed and matching, and the socket's declared `verify`
    accepting the signature over the signing material. Every
    check must pass; any single failure refuses. -/
def verifyReceipt (k : KeySocket) (r : SignedReceipt) : Bool :=
  declared k &&
  (r.signerId == k.signerId) &&
  (r.algorithm == k.algorithm) &&
  (r.payloadHash == payloadDigest r.payload) &&
  k.verify (material r) r.signature

/-- A receipt built by `signReceipt` verifies, provided the
    socket is declared and its roundtrip property holds. The
    roundtrip is a hypothesis of this theorem — the caller's
    declaration to discharge — not a fact this module asserts
    about any real signing scheme. -/
theorem verifyReceipt_signReceipt (k : KeySocket)
    (hd : declared k = true)
    (hround : ∀ m, k.verify m (k.sign m) = true)
    (id : String) (seq : Nat) (prevHash payload : String) :
    verifyReceipt k (signReceipt k id seq prevHash payload) =
      true := by
  simp [verifyReceipt, signReceipt, material, hd, hround]

theorem verifyReceipt_false_of_undeclared (k : KeySocket)
    (r : SignedReceipt) (h : declared k = false) :
    verifyReceipt k r = false := by
  simp [verifyReceipt, h]

theorem verifyReceipt_false_of_signer_mismatch (k : KeySocket)
    (r : SignedReceipt) (h : r.signerId ≠ k.signerId) :
    verifyReceipt k r = false := by
  have hb : (r.signerId == k.signerId) = false := by simp [h]
  simp [verifyReceipt, hb]

theorem verifyReceipt_false_of_algorithm_mismatch (k : KeySocket)
    (r : SignedReceipt) (h : r.algorithm ≠ k.algorithm) :
    verifyReceipt k r = false := by
  have hb : (r.algorithm == k.algorithm) = false := by simp [h]
  simp [verifyReceipt, hb]

/-- A stated payload hash that is not the digest of the stated
    payload refuses, whatever the signature says. -/
theorem verifyReceipt_false_of_payloadHash_mismatch (k : KeySocket)
    (r : SignedReceipt)
    (h : r.payloadHash ≠ payloadDigest r.payload) :
    verifyReceipt k r = false := by
  have hb : (r.payloadHash == payloadDigest r.payload) = false := by
    simp [h]
  simp [verifyReceipt, hb]

/-- Payload tamper, stated at its exact strength: if the payload
    is replaced by one digesting differently from the pinned
    hash, verification fails. No collision-resistance claim is
    made; a replacement digesting to the pinned hash is outside
    what this theorem — or this module — decides. -/
theorem verifyReceipt_false_of_payload_tamper (k : KeySocket)
    (r : SignedReceipt) (tampered : String)
    (h : payloadDigest tampered ≠ r.payloadHash) :
    verifyReceipt k { r with payload := tampered } = false := by
  apply verifyReceipt_false_of_payloadHash_mismatch
  exact fun heq => h heq.symm

theorem verifyReceipt_false_of_signature_rejected (k : KeySocket)
    (r : SignedReceipt)
    (h : k.verify (material r) r.signature = false) :
    verifyReceipt k r = false := by
  simp [verifyReceipt, h]

/-- Everything a passing verification actually established,
    unpacked: declared socket, exact signer and algorithm match,
    payload digest recomputed equal, and the socket's declared
    `verify` accepting. Nothing beyond this is claimed. -/
theorem verifyReceipt_true_components (k : KeySocket)
    (r : SignedReceipt) (h : verifyReceipt k r = true) :
    declared k = true ∧ r.signerId = k.signerId ∧
      r.algorithm = k.algorithm ∧
      r.payloadHash = payloadDigest r.payload ∧
      k.verify (material r) r.signature = true := by
  simp only [verifyReceipt, Bool.and_eq_true, beq_iff_eq] at h
  exact ⟨h.1.1.1.1, h.1.1.1.2, h.1.1.2, h.1.2, h.2⟩

/-! ## Chain resume -/

/-- Where a chain stands: the head hash the next receipt must
    name as its `prevHash`, how many receipts have been accepted
    (so the next `seq` must equal `count`), and every id already
    seen. This is the whole resume state; a caller persisting
    these three fields can resume checking without replaying the
    chain. -/
structure ResumeState where
  headHash : String
  count : Nat
  seenIds : List String
deriving DecidableEq, Repr

/-- The state before any receipt: count zero, no ids seen, and a
    caller-declared anchor string the first receipt must name as
    its `prevHash` (a genesis pin, in the caller's grain). -/
def genesisState (anchor : String) : ResumeState :=
  ⟨anchor, 0, []⟩

theorem genesisState_count (anchor : String) :
    (genesisState anchor).count = 0 ∧
    (genesisState anchor).seenIds = [] := ⟨rfl, rfl⟩

/-- Why a resume was refused. Printed, never silent. -/
inductive Refusal where
  | undeclaredSocket
  | signerMismatch
  | algorithmMismatch
  | duplicateId
  | sequenceGap
  | prevHashMismatch
  | payloadTamper
  | signatureRejected
deriving DecidableEq, Repr

/-- The verdict of one resume step. -/
inductive ResumeVerdict where
  | accepted
  | refused (reason : Refusal)
deriving DecidableEq, Repr

/-- The first refusal a receipt earns against a socket and a
    resume state, in a fixed order: declaration, signer,
    algorithm, duplicate id, sequence gap, previous-head
    mismatch, payload tamper, signature rejection. `none` means
    every check passed. -/
def refusal? (k : KeySocket) (s : ResumeState)
    (r : SignedReceipt) : Option Refusal :=
  if declared k = false then some .undeclaredSocket
  else if r.signerId ≠ k.signerId then some .signerMismatch
  else if r.algorithm ≠ k.algorithm then some .algorithmMismatch
  else if r.id ∈ s.seenIds then some .duplicateId
  else if r.seq ≠ s.count then some .sequenceGap
  else if r.prevHash ≠ s.headHash then some .prevHashMismatch
  else if r.payloadHash ≠ payloadDigest r.payload then
    some .payloadTamper
  else if k.verify (material r) r.signature = false then
    some .signatureRejected
  else none

/-- The state after accepting a receipt: head moves to the
    receipt's entry hash, count advances by exactly one, and the
    id joins the seen set. -/
def advance (s : ResumeState) (r : SignedReceipt) : ResumeState :=
  ⟨entryHash r, s.count + 1, r.id :: s.seenIds⟩

theorem advance_components (s : ResumeState) (r : SignedReceipt) :
    (advance s r).headHash = entryHash r ∧
    (advance s r).count = s.count + 1 ∧
    (advance s r).seenIds = r.id :: s.seenIds :=
  ⟨rfl, rfl, rfl⟩

/-- One resume step. A refusal returns the handed-in state
    unchanged, by construction; acceptance returns the advanced
    state. There is no third outcome and no partial advance. -/
def resumeCheck (k : KeySocket) (s : ResumeState)
    (r : SignedReceipt) : ResumeVerdict × ResumeState :=
  match refusal? k s r with
  | some reason => (.refused reason, s)
  | none => (.accepted, advance s r)

/-- A refused resume leaves the state exactly as it was. -/
theorem resumeCheck_refused_state_unchanged (k : KeySocket)
    (s : ResumeState) (r : SignedReceipt) (reason : Refusal)
    (s' : ResumeState)
    (h : resumeCheck k s r = (.refused reason, s')) :
    s' = s := by
  unfold resumeCheck at h
  cases hr : refusal? k s r with
  | none => simp [hr] at h
  | some reason' => simp [hr] at h; exact h.2.symm

/-- An accepted resume is exactly the advanced state: count up
    by one, head at the new entry hash, id recorded as seen. -/
theorem resumeCheck_accepted_components (k : KeySocket)
    (s : ResumeState) (r : SignedReceipt)
    (h : (resumeCheck k s r).1 = .accepted) :
    (resumeCheck k s r).2 = advance s r ∧
    (resumeCheck k s r).2.count = s.count + 1 ∧
    (resumeCheck k s r).2.headHash = entryHash r ∧
    (resumeCheck k s r).2.seenIds = r.id :: s.seenIds := by
  unfold resumeCheck at h ⊢
  cases hr : refusal? k s r with
  | some reason => simp [hr] at h
  | none => simp [hr, advance]

/-- No refusal means every check passed, unpacked. This is the
    exact content of an acceptance. -/
theorem refusal_none_components (k : KeySocket) (s : ResumeState)
    (r : SignedReceipt) (h : refusal? k s r = none) :
    declared k = true ∧ r.signerId = k.signerId ∧
      r.algorithm = k.algorithm ∧ r.id ∉ s.seenIds ∧
      r.seq = s.count ∧ r.prevHash = s.headHash ∧
      r.payloadHash = payloadDigest r.payload ∧
      k.verify (material r) r.signature = true := by
  unfold refusal? at h
  by_cases h1 : declared k = false
  · simp [h1] at h
  · by_cases h2 : r.signerId ≠ k.signerId
    · simp [h1, h2] at h
    · by_cases h3 : r.algorithm ≠ k.algorithm
      · simp [h1, h2, h3] at h
      · by_cases h4 : r.id ∈ s.seenIds
        · simp [h1, h2, h3, h4] at h
        · by_cases h5 : r.seq ≠ s.count
          · simp [h1, h2, h3, h4, h5] at h
          · by_cases h6 : r.prevHash ≠ s.headHash
            · simp [h1, h2, h3, h4, h5, h6] at h
            · by_cases h7 : r.payloadHash ≠ payloadDigest r.payload
              · simp [h1, h2, h3, h4, h5, h6, h7] at h
              · by_cases h8 :
                  k.verify (material r) r.signature = false
                · simp [h1, h2, h3, h4, h5, h6, h7, h8] at h
                · exact ⟨by simpa using h1, by simpa using h2,
                    by simpa using h3, h4, by simpa using h5,
                    by simpa using h6, by simpa using h7,
                    by simpa using h8⟩

/-- Acceptance and no-refusal are the same fact. -/
theorem resumeCheck_accepted_iff (k : KeySocket) (s : ResumeState)
    (r : SignedReceipt) :
    (resumeCheck k s r).1 = .accepted ↔ refusal? k s r = none := by
  unfold resumeCheck
  cases hr : refusal? k s r with
  | none => simp [hr]
  | some reason => simp [hr]

/-! ### Named refusals, in check order

    Each theorem states the checks ahead of it passing, because
    the first refusal in the fixed order is the one printed. The
    unconditional consequences follow after. -/

theorem refusal_duplicateId (k : KeySocket) (s : ResumeState)
    (r : SignedReceipt) (hd : declared k = true)
    (hs : r.signerId = k.signerId)
    (ha : r.algorithm = k.algorithm) (h : r.id ∈ s.seenIds) :
    refusal? k s r = some .duplicateId := by
  simp [refusal?, hd, hs, ha, h]

theorem refusal_sequenceGap (k : KeySocket) (s : ResumeState)
    (r : SignedReceipt) (hd : declared k = true)
    (hs : r.signerId = k.signerId)
    (ha : r.algorithm = k.algorithm) (hfresh : r.id ∉ s.seenIds)
    (h : r.seq ≠ s.count) :
    refusal? k s r = some .sequenceGap := by
  simp [refusal?, hd, hs, ha, hfresh, h]

theorem refusal_prevHashMismatch (k : KeySocket) (s : ResumeState)
    (r : SignedReceipt) (hd : declared k = true)
    (hs : r.signerId = k.signerId)
    (ha : r.algorithm = k.algorithm) (hfresh : r.id ∉ s.seenIds)
    (hseq : r.seq = s.count) (h : r.prevHash ≠ s.headHash) :
    refusal? k s r = some .prevHashMismatch := by
  simp [refusal?, hd, hs, ha, hfresh, hseq, h]

theorem refusal_payloadTamper (k : KeySocket) (s : ResumeState)
    (r : SignedReceipt) (hd : declared k = true)
    (hs : r.signerId = k.signerId)
    (ha : r.algorithm = k.algorithm) (hfresh : r.id ∉ s.seenIds)
    (hseq : r.seq = s.count) (hprev : r.prevHash = s.headHash)
    (h : r.payloadHash ≠ payloadDigest r.payload) :
    refusal? k s r = some .payloadTamper := by
  simp [refusal?, hd, hs, ha, hfresh, hseq, hprev, h]

theorem refusal_signatureRejected (k : KeySocket) (s : ResumeState)
    (r : SignedReceipt) (hd : declared k = true)
    (hs : r.signerId = k.signerId)
    (ha : r.algorithm = k.algorithm) (hfresh : r.id ∉ s.seenIds)
    (hseq : r.seq = s.count) (hprev : r.prevHash = s.headHash)
    (hhash : r.payloadHash = payloadDigest r.payload)
    (h : k.verify (material r) r.signature = false) :
    refusal? k s r = some .signatureRejected := by
  simp [refusal?, hd, hs, ha, hfresh, hseq, hprev, hhash, h]

/-! ### Unconditional refusals

    Whatever else is wrong with a receipt, a duplicate id, a
    sequence gap, or a previous-head mismatch each alone keep it
    out of the chain, and the state is returned unchanged. -/

theorem resumeCheck_not_accepted_of_duplicate (k : KeySocket)
    (s : ResumeState) (r : SignedReceipt) (h : r.id ∈ s.seenIds) :
    (resumeCheck k s r).1 ≠ .accepted := by
  intro hacc
  have hnone := (resumeCheck_accepted_iff k s r).1 hacc
  exact (refusal_none_components k s r hnone).2.2.2.1 h

theorem resumeCheck_not_accepted_of_gap (k : KeySocket)
    (s : ResumeState) (r : SignedReceipt) (h : r.seq ≠ s.count) :
    (resumeCheck k s r).1 ≠ .accepted := by
  intro hacc
  have hnone := (resumeCheck_accepted_iff k s r).1 hacc
  exact h (refusal_none_components k s r hnone).2.2.2.2.1

theorem resumeCheck_not_accepted_of_prevHash_mismatch
    (k : KeySocket) (s : ResumeState) (r : SignedReceipt)
    (h : r.prevHash ≠ s.headHash) :
    (resumeCheck k s r).1 ≠ .accepted := by
  intro hacc
  have hnone := (resumeCheck_accepted_iff k s r).1 hacc
  exact h (refusal_none_components k s r hnone).2.2.2.2.2.1

theorem resumeCheck_not_accepted_of_payload_tamper
    (k : KeySocket) (s : ResumeState) (r : SignedReceipt)
    (h : r.payloadHash ≠ payloadDigest r.payload) :
    (resumeCheck k s r).1 ≠ .accepted := by
  intro hacc
  have hnone := (resumeCheck_accepted_iff k s r).1 hacc
  exact h (refusal_none_components k s r hnone).2.2.2.2.2.2.1

/-! ## End to end -/

/-- A freshly signed receipt at the exact next position, naming
    the exact current head, under an id never seen, resumes the
    chain: accepted, count up by one, head at its entry hash.
    The socket roundtrip is again an explicit hypothesis. -/
theorem resumeCheck_signReceipt_accepted (k : KeySocket)
    (s : ResumeState) (id payload : String)
    (hd : declared k = true)
    (hround : ∀ m, k.verify m (k.sign m) = true)
    (hfresh : id ∉ s.seenIds) :
    resumeCheck k s
        (signReceipt k id s.count s.headHash payload) =
      (.accepted,
        advance s (signReceipt k id s.count s.headHash payload)) ∧
    (resumeCheck k s
        (signReceipt k id s.count s.headHash payload)).2.count =
      s.count + 1 := by
  have hnone :
      refusal? k s (signReceipt k id s.count s.headHash payload) =
        none := by
    simp [refusal?, signReceipt, material, hd, hfresh, hround,
      payloadDigest]
  constructor
  · unfold resumeCheck
    simp [hnone]
  · have hacc := (resumeCheck_accepted_iff k s
      (signReceipt k id s.count s.headHash payload)).2 hnone
    exact (resumeCheck_accepted_components k s _ hacc).2.1

end Steward.SignedReceipt
