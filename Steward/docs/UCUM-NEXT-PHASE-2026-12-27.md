# UCUM next phase — 2026-12-27

David's word Dec 27 13:34 PST: continue UCUM another phase
(build from the clone, authorized 10:48). Post-v0.2.0,
unminted, nothing posted or sent. Measured, never relabelled
Proved. Failures and limits printed beside passes.

## 1. SpecialSocket registry + demonstrator

`Steward.SpecialSocket.Registry` is a plain list of declared
sockets. `registryValid` requires every entry `complete`
(declared id/declarer/domain, canonical pin, genuinely
special source, parseable target) and every id unique.
`applyById` fails closed: invalid registry, unknown id,
incomplete socket and out-of-domain input all refuse.
`demonstratorRegistry` carries five synthetic fixture
sockets (`example.invalid`, all-zero pins): the [pH]
identity fixture plus the affine and logarithmic legs
below. Theorems: lookup membership/id, successful apply
implies valid registry + Measured label, duplicate-id and
incomplete-entry registries invalid.

Limit: the kernel checks declaration completeness and id
uniqueness, never that a declared `eval` is the true
function for its unit. A real contribution replaces every
fixture field (pin, declarer, domain) per the paper §11
route; no proprietary table is bundled.

## 2. Affine/log composition sockets

`compose` chains two complete sockets whose codes meet
(`s.targetCode = t.unitCode`) under a fresh `ComposeDecl`
(id, declarer, canonical pin, domain). Mismatched codes or
an incomplete leg refuse. The composed socket is complete
(source specialness from the first leg, target parse from
the second), applies as function composition, and domain
refusal at either leg propagates. Demonstrators: affine
Cel -> [degF] -> K (0 Cel is 5463/20 K by
cross-multiplication; below-domain refuses) and logarithmic
[pH] -> B -> 1 (synthetic identity legs; 15 refuses).

This is declared composition, never compound algebra:
`Cel/s` still does not parse and remains unsocketable.
No temperature-rate or other compound special unit is
created by this tranche.

## 3. Batch streaming / resume

`Steward.Batch.StreamState` makes the CLI stream a pure
state machine (`step`, `runLines`). Resume law proved:
`runLines st (a ++ b) = runLines (runLines st a) b` for any
split and starting state. Blank lines count as read,
evaluate nothing, preserve the chain. Stats invariant
(evaluated = passed + semanticFails + schemaErrors) is
preserved by step and run. `Checkpoint` binds stats,
seen-node count and a SHA-256 digest of seen receipt
hashes in stream order; `resumeChecked` refuses a state
that does not match its checkpoint (tampered-count
demonstrator included) and split-checkpoint-resume equals
the whole run.

Memory policy, printed: stats are constant-size; the chain
seen list grows by one node per passing pipeline node and
is never evicted (parent linkage + duplicate detection
need it); non-pipeline lines do not grow it. No throughput
number is claimed.

Limit: a checkpoint verifies a handed-in state; it does
not serialize it. Cross-process resume needs a serialized
ChainState format — not built here, because a checkpoint
alone cannot reconstruct parent locks and pretending
otherwise would silently break linkage.

## 4. JSON Schema decision — implemented, shape only

Decision: implement. `Steward/schemas/` holds one
draft-2020-12 JSON Schema per batch schema (measure, time,
geo, geo-shift, geojson, cf, cf-time, pipeline-v1,
pipeline-v2): exact key sets (`additionalProperties:
false`), field types, canonical pin pattern, exact-rational
magnitude pattern, `claimLabel` shape mirroring the Lean
schema phase (Measured/Proved; the semantic phase refuses
Proved). Pipeline-v2 nested sample/lock/socket shapes stay
Lean-checked; its file fixes the top-level key set and
says so. Every file states: shape only, the Lean batch
gate is authoritative for semantics; where they differ,
Lean decides and the difference is a bug to print. The
schemas are hand-maintained beside `Steward.Batch`, not
generated from Lean definitions — generation remains open
and drift is possible until then.

## 5. API stability note

Stable for importers (narrow surface, `import Steward.UCUM`
and friends): module names `Steward.Measure`, `Steward.UCUM`,
`Steward.UCUMCanonical`, `Steward.FHIRUCUM`,
`Steward.SpecialSocket`, `Steward.Batch`, `Steward.Pipeline`;
the batch schema names `steward-*-v1`/`v2` and their exact
key sets; CLI exit codes 0/1/2 and the
`claimLabel=Measured` summary; `Exact` cross-multiplication
semantics (pairs unnormalized); grain fences ({beats}/min
never erases). A schema key-set change is a new schema
version, never an edit to v1. Everything else — internal
helpers, fixture sockets, demonstrator registries, docs
counts — may change in any post-v0.2.0 tranche without a
deprecation cycle until v0.3.0 is tagged on David's word;
after a tag, renames of the stable surface get one release
of deprecated alias. Versioning: package version stays
0.2.0 in lakefile/pyproject until the v0.3.0 mint decision;
schema versions are independent of package version.

## 6. CI example builds

An examples step for `.github/workflows/steward-gate.yml`
(Quickstart, UCUMSmoke, TimeSmoke,
ScriptureMeasurementAdapter, Example elaborated on every
push/PR; broken example fails the build) is staged in the
clone and all five examples verified locally 2026-12-27
(exit 0 each), but the workflow-file push was refused
403 "Resource not accessible by integration" — the GitHub
integration cannot write workflow paths (same wall as
2026-12-21). The step is NOT live until David copies it
into the workflow. UCUMConformance/UCUMCompound remain
lake exes, not in the examples step.

## 7. Python packaging prep

Root `pyproject.toml` packages `scripts/steward_gate.py`
as the single-module `steward-gate` distribution
(setuptools, stdlib only, version 0.2.0 locked to the
schema versions it emits). Prep only: nothing published,
PyPI decision is David's, and the Lean binary is still
required at validation time (no prebuilt binaries yet).

## Counts

Audit 552 -> 583 (+31), StewardBench 81 -> 85 tasks
(max 340, +4 `ucum-next`). Modules unchanged at 40
(registry/composition live in SpecialSocket, streaming in
Batch).

## Remaining ledger (honest)

- Cross-process ChainState serialization for batch resume.
- JSON Schema generation from Lean definitions (hand-kept
  files can drift; Lean authoritative meanwhile).
- Real contributed sockets with real pins (fixtures only).
- Wild-traffic denominator (published examples only).
- CI examples step live (workflow push 403; David copy needed).
- Prebuilt steward-receipt binaries; PyPI publish decision.
- v0.3.0 tag/mint on David's word only, after essence-pin
  recheck and Talitha gate on the exact tag commit.
