# Gate verdict — Law Steward Layer 1 (court rules), regenerated v3 package

**GATE PASS.** 2026-12-22, Talitha's own run.

Return gated: `law-steward-court-rules-2026-12-22-v3.zip`, Drive
https://drive.google.com/file/d/1vAldzQXybPEPQ-oP3qRq4ZZcRAeBMrqi/view,
SHA-256 `6cd211861504ed8e559c1414875cb06286c08931ac46f532872d9858b70f9605`
(verified on the downloaded copy), 1,359,503 bytes, 46 files. This
package supersedes the first court-rules zip, which was built
faithfully against the census as first issued.

Checks, all Talitha's own:

- Internal SHA256SUMS: every file OK.
- Bundled census files byte-identical to the corrected (v3) gate
  files: census `dfa55cd7…`, body tokens `f26e8fdc…`, apparatus
  `7f7fd1ac…`, Superior book `2d0b85ab…`, District book `80df8091…`.
- Fresh `lake build` (v4.12.0, lakefile's raised stack): exit 0,
  3m41s on this machine.
- Census scan: 0 sorry, 0 native_decide in code positions.
- Axiom audit, Talitha's own run of the shipped audit script:
  **3,336/3,336 theorems depend on no axioms**; sorryAx nowhere;
  her output is identical to the shipped audit, line for line.
- Proved figures are the corrected census figures: statewide 600
  rules, body 227,518, titles 2,214, history 7,567, notes 9,363;
  Superior combined body 31,674; Superior individual body 32,038
  (the two printings apart, neither governing; their body
  difference still 364); District body 2,613. Examples verified in
  the package: CrR 3.3's body is 1,964 words opening "(a) General
  Provisions.", the one-word change refused; ER 101 is 23 operative
  words with its Comment block proved as a 7-word note.

The correction this package embodies was Claude's catch against the
census data (rule numbers are labels; ER Comment blocks are notes),
verified by Talitha against the data before the census moved. Layer
1 stands built and gated. Nothing published, pushed, minted or
sent.
