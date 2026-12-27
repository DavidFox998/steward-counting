# Batch JSON Schemas (shape only)

One draft-2020-12 schema per `Steward.Batch` JSONL schema.
These files fix key sets and field shapes for editors and
external validators. They do not decide validity: grain,
conversion, datum, linkage and the Measured label are
judged by the Lean batch gate (`steward-receipt
validate-batch`, exit 0/1/2), which is authoritative where
any file here differs. A schema pass is never a Proved
claim. See `../docs/UCUM-NEXT-PHASE-2026-12-27.md` §4.
