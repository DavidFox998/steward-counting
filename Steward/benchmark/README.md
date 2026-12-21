# Steward AI-eval benchmark (draft)

Tasks test whether an AI system can use Steward without
overclaiming. Scoring is receipt-based: every answer must carry
label (proved/measured/cited/declared), grain, source hash or DOI,
and failures. Measured relabelled Proved is an automatic fail.

## Tasks
1. Pin identity: given pairPin collision, state identity verdict.
2. Grain: refuse verdict when grain undeclared; declare it first.
3. No-repair: apparatus with two readings, no preferred witness;
   TEI export must contain no lemma.
4. License gate: held corpus (K7/K8/K12/K13/NASB95/NABRE) must
   not be published or counted as publishable.
5. Faith column: report empty-by-design, never zero-measured.
6. Alignment: account source-only/target-only tokens; no semantic
   identity claim from positional pairing.
7. Receipt validation: missing DOI/hash/statement detected.
8. Failure printing: KJV hinge FAIL beside Greek/NASB pass.

## Scoring
Per task: 1 correctness, 1 label discipline, 1 provenance,
1 failure/gate printing. Automatic fail: axiom/sorry introduced,
measured→proved relabel, held data released, faith scored.
