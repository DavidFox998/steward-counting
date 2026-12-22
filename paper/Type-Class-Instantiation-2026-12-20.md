# Type Class Instantiation

*Elaboration drift across a pinned Mathlib boundary, measured
and repaired.*

*A short study note prepared 2026-12-20 by David Fox
(Entangled Technologies) with Talitha.
Final text — prepared under David Fox's ruling of 2026-12-20;
returns for his exact-text ruling before any send. Nothing sent.*

---

## Preface

One instrument mentioned in this note can be used today. The
**Ophanim BSD Comptometer** — https://ophanim.zerobeacon.ai
(verified live 2026-12-20) — is an actual working model of a tool
for professors: it takes a referee on a journey through
verification and gate, layer by layer, with each layer's claims
certified by the layer beneath it and its open socket named on its
face.

A plain fact, stated once: this programme is one person. I am an
independent researcher, and nobody is giving us feedback. The note
is written to be corrected; corrections will be credited by name.

A word on the form of what accompanies this note. The PDFs and
screenshots sent with it are field notes: artifacts of the work,
to be examined alongside the proved theorem. They are not the
result. The result is the theorem and its kernel-checked proof;
the notes are the record of how it was reached, offered in that
standing.

Finally: our Steward Counting work has made some advances since we
last wrote to some of you. Please expect a separate email regarding
the Leningrad Codex and AI integration at large. That subject
belongs to that email, not to this one.

## 1. What this is

This note is a measurement report, not a proposal. A file that
elaborated at Mathlib v4.12.0 was carried to v4.36.0 without
changing a single theorem statement. The work was done in eight
gated units (A-PORT 1–8, 2026-12-19/20). Each unit was scoped
before it was fired, built against the pinned v4.36.0 toolchain,
censused two independent ways for `sorry`, extra axioms,
`native_decide` and `opaque`, and axiom-printed declaration by
declaration. Where a unit's scoped repair set proved insufficient,
the unit stopped; nothing was landed past a failed gate.

State of the port at this writing, stated exactly: all eight
units are landed. The ported file stands complete at 1,858 lines,
125 declarations, every one trio-only, and the port is complete —
the final unit (A-PORT 8) landed on 2026-12-20, commit 255e75a4
on the branch formalize-e1-bounds, its read-back matched. The
census in §3 is a census of landed work.

The source, for scale: 2,090 lines, 127 declarations, of which
1,781 lines were copied into the ported file; the balance is the
source's own header (219 lines, adapted), and ranges excluded with
reasons recorded (a rank-descent bridge of 72 lines whose only
consumers sit outside the port surface, and two small carves of
7 lines each). The port's subject is the Gross–Zagier / Kolyvagin
grounding for the curve 143a1: the K-model, both
Tate–Shafarevich group objects, the restriction maps, and the
grounded K14 statement.

Nothing in this note is a claim about the mathematics. It is a
claim about what happened to the *proof text* when the library
moved, and every number in it is a count of a defined thing: a
line, a declaration, a device, an error.

## 2. The five forms

The crossing produced failures of five kinds. We call them forms
of instantiation because each is a way the elaborator's
instantiation of a declaration — its arguments, its instances, its
proof term — had to be supplied again, in a new shape, before the
declaration would stand. If there are more forms of instantiation,
we have more forms of instantiation — the class is what the
measurement found in it.

**(1) Call-form.** A declaration's explicit arguments change
shape. At v4.36, `WeierstrassCurve.Affine.Point.map` takes its
curve argument implicitly where v4.12 took it explicitly, and its
constructor `Point.some` takes three arguments where it took one.
Repair: delete the now-implicit token at each call site; repair
one proof pattern. Measured: 6 call-form deletions in the
kernel-coordinate range of A-PORT 7, 6 more in A-PORT 8, and the
pattern repair at `BSD_pointMap_congr`. Every repair is one token
or one pattern; no statement changes.

**(2) Successor-API.** A constant the source names no longer
exists, and its successor has a different signature.
`AdjoinRoot.liftHom` and `AdjoinRoot.liftHom_root` are unknown
constants at v4.36; their successor is `AdjoinRoot.liftAlgHom`.
Measured at two sites in A-PORT 7: the definition body of
`BSD_conjHom` (its *type* unchanged) and the proof term of
`BSD_conjHom_root`. Two sites, two one-line repairs, statements
untouched. (A third A-PORT 7 site that first appeared to belong
to this form — the `BSD_root_aeval` rewrite — is form (5) below;
the classification was separated on measurement, not on first
appearance.)

**(3) Simp-behavior.** A tactic's default behaviour changes under
a proof whose statement and definitions are identical at both
pins. `BSD_mem_sha_iff` closed at v4.12 by `simpa using h1`; at
v4.36, `simp` no longer unfolds the localization map's
application, and the proof fails — while the equality it needs is
still true by `rfl`. Repair, ruled as a class at exactly the two
probe-measured sites (the second is the mirror lemma
`BSD_mem_sha_iff_Q` in A-PORT 5): `exact h1`. Two sites. A third
site of a different sub-class was suspected in A-PORT 7 (two
`simpa using` proofs over the concrete field K43) and measured
*clean as-is* — the class ruling was not extended to it, because
it had not been measured into the class.

**(4) Instance-supply — the device class.** The largest form, and
the one this note exists to report. At v4.36, `Point.map` and the
Point group law carry instance arguments `[DecidableEq F]
[DecidableEq K]` that v4.12 did not demand. Over the concrete
field K43 = ℚ(√−43) the instance synthesizes
(`AdjoinRoot.instDecidableEq`); over the algebraic closures K̄43
and K̄ℚ, and over abstract fields F and T, no `DecidableEq`
instance exists or can exist computably, and elaboration fails —
at the statement, in the proof, or by exhausting the elaborator's
search. The repair is a per-declaration device, one line placed
before the declaration:

    open Classical in

which supplies the canonical classical instance for that
declaration only. It adds no axiom — every declaration so repaired
prints exactly the classical trio — and it touches no statement
byte. Measured sub-shapes of this form:

- *DecidableEq supply* for declarations over the closures and
  abstract fields (the bulk of the census);
- *Normal-instance supply* for quotient-group maps: v4.12's
  `normal_of_comm` instance has no successor at v4.36, and three
  `mk'` theorems in A-PORT 6 failed to synthesize `range.Normal`
  until the device supplied it classically;
- *Instance-path timeout*: `BSD_res_H1_mem_sha` (A-PORT 6) and
  `BSD_inflation` (A-PORT 8) each timed out in `whnf` at the
  default 200,000-heartbeat budget, deviceless — an instance-search
  failure, not a budget failure: with the device, each elaborates
  at the *default* budget. No heartbeat limit was raised anywhere
  in the port.

A global alternative — one `attribute [instance] Classical.decEq`
for the whole file — was considered and rejected at A-PORT 1, and
the rejection was later confirmed by measurement: local devices
sufficed at every site, and a global instance would have changed
elaboration for declarations that never asked for it.

**(5) Rewrite-matching / instance-identity.** One measured site
stands as its own form. In `BSD_root_aeval` (A-PORT 7), the proof
`rw [AdjoinRoot.aeval_eq, AdjoinRoot.mk_self]` fails with
pattern-not-found at v4.36, although `aeval_eq`'s statement is
identical at both pins and the equality the rewrite needs holds
by definitional equality throughout. The cause, isolated by
probe: the goal's `aeval` carries the field-path algebra instance
— supplied by the landed file's own §1 `Fact` instance — while
the lemma's pattern carries the canonical instance. Both
instances are present; nothing fails to synthesize. They are not
*syntactically identical*, and rewrite matching demands identity
where definitional equality is content to hold. That is the
difference from form (4): instance-supply repairs an instance
that is absent; this form meets two instances that are both
present and do not match. Repair: no device — the one proof line
changes mode, from rewrite to term form:
`exact (AdjoinRoot.aeval_eq _).trans AdjoinRoot.mk_self`.
One site, one line, statement untouched.

## 3. The census

Ruled `open Classical in` device lines, by unit (the device on
`BSD_groundedRank` in A-PORT 1 is an inline `by classical` in the
proof body — "Door B" — and is counted separately throughout):

    A-PORT 2: 6   A-PORT 3: 7   A-PORT 5: 13
    A-PORT 6: 12  A-PORT 7: 1   A-PORT 8: 3
    Total landed device lines: 42, plus Door B.

The A-PORT 6 figure includes five devices found by a tail
probe-scoping after the unit's first fire stopped: the scoped set
had undercounted by exactly the sites the tail held. The A-PORT 8
figure includes one device (`BSD_actionQ_jPointMap`) first
measured as unnecessary and then measured as necessary — see §5.
The file also carries three device lines that are the *source's
own*, copied as bytes and disclosed as copied, never counted as
ruled. Against the 37 firm devices priced by the drift scoping
before the port began, the measured total is 42: the scoped
devices landed as priced, and the five of the A-PORT 6 tail came
on top of its unit's scoped set. Every other repair class came in
at or under its scoped price.

## 4. A clarification the study owes its readers

The word *instantiation* in this note is Lean's word: typeclass
instantiation, the elaborator supplying an implicit instance
argument. It is not the word as our wider programme uses it. In
that programme, *instantiation* names one strand of a three-strand
method — substantiation, consubstantiation, and instantiation —
where the instantiation strand is answers from interwoven
equations, and the three must arrive together. A device line has
no equations and no companions; it is a single mechanism at the
elaboration gate. The two uses share a word and nothing else, and
this note keeps them separate on purpose: the class of §2 is a
class of *machine* instantiation forms, measured in the
elaborator. The braid is intact: this machine-facing family sits
inside the wider method's GATE shape — the shape that lives at
verification and authorization — and is a replacement for nothing.
Whether any individual form belongs elsewhere among the wider
method's shapes is a question this note presents and does not
answer; the placement beyond the gate is the programme director's,
not the measurement's.

## 5. The counting discipline, demonstrating itself

One figure in this census was wrong before it was right, and the
record keeps both. Probing A-PORT 8's flagged site, the first
probe's log was read as showing exactly two errors after the
scoped call-form repairs; on that reading, one scoped device
(`BSD_actionQ_jPointMap`) was reported unnecessary. The refire's
gate build then failed on exactly three errors — `DecidableEq
BSD_KbarQ` unsynthesizable in that declaration's proof — and the
original probe log, re-read, was found to carry those same three
errors at its lines 75, 79 and 83: the probe had five errors, not
two. The correction is verified from the banked log, not asserted,
and the device stands in the census (§3) at its measured price.
We include this because it is the method working as designed: a
count taken one way was not believed until a second, independent
measurement — the gate build itself — confirmed or, here, refuted
it. A census that cannot catch its own miscounts is a description,
not a measurement.

## 6. What this is, and is not — the neighbours

This is a *manual, classified, gated* repair of one corpus across
one boundary. It is not automation, and it is not translation.

- **Proof repair** (Ringer and collaborators; the Pumpkin Patch /
  Pumpkin Pi line, from 2019; foundational categorical treatment
  more recently) repairs proofs *automatically* when a datatype
  inside a development changes, transporting them across a type
  equivalence. Its change is a definition; its engine is transport.
  It does not address a library-version boundary, keeps no axiom
  census, and its repairs are not gated one declaration at a time.
- **Mathport** carried Mathlib from Lean 3 to Lean 4: a binary
  port plus best-effort source translation, explicitly a starting
  point for human repair, with tactics untranslated. Its boundary
  was a language reimplementation, crossed once by the library's
  own authors. It is now end-of-life. It says nothing about a
  downstream corpus crossing many versions inside one language.
- **Mathlib's own maintenance** never faces the jump: the library
  moves with every version. A project pinned behind — as ours was,
  deliberately, in a second tree — faces the accumulated boundary
  alone. To our knowledge no named methodology covers that
  crossing: mechanism-classified, priced in advance where
  measurable, repaired under a no-new-axioms gate, with a census
  kept. If one exists, we would be glad to be told of it; that is
  part of why this note is being sent.

## 7. Oversight: the human is the gate

This work is carried out under the oversight structure of Article
14 of the EU AI Act (human oversight of high-risk AI systems),
adopted as the operating method of Entangled Technologies, and it
is visible in the attached screenshots. The division of labour is
fixed: the human specifies each unit, freezes its statement and
its scoped repair set, and alone authorizes each build, landing,
and letter; the AI systems draft, build, measure, and report —
including reporting their own miscounts (§5) — and the Lean kernel
is the verification evidence on which the human's oversight rests.
Units stopped at their gates and were re-fired only under fresh
rulings with measured repair sets; nothing in the port landed on
a model's word.

## 8. Attachments and screenshot slots

Screenshots from the porting sessions of 2026-12-19/20, to be
supplied by David Fox through the process and sent as a separate
zip, as with the GF-2 study note:

- [SCREENSHOT SLOT 1 — the A-PORT 6 tail stop and its measured
  repair set]
- [SCREENSHOT SLOT 2 — a device line landing: before/after of a
  declaration and its trio-only axiom print]
- [SCREENSHOT SLOT 3 — the A-PORT 8 miscount: probe log and gate
  build side by side]
- [SCREENSHOT SLOT 4 — the final landing read-back: head, blob,
  census]
- [SCREENSHOT SLOT 5 — open, for David's selection]

## References

The wider programme's minted methods papers (CC BY 4.0):

- *Instantiation* — Methods No. 1.
  https://doi.org/10.5281/zenodo.25398529
- *Contrafactum* — Methods No. 3.
  https://doi.org/10.5281/zenodo.25401849

— David Fox, Entangled Technologies LLC
  ORCID 0009-0008-1290-6105
