#!/bin/bash
# The gate, run in a fresh copy: every derived file is regenerated from the pinned sources and must come back
# byte for byte; then the Lean library is built module by module and audited. Writes build.log.
set -e
cd "$(dirname "$0")"
DERIVED="census/reconcile.json census/census.json census/CENSUS.md tokenmap/occurrences.tsv tokenmap/types.tsv generator/modules.txt RV1909.lean audit-axioms.lean $(ls RV1909/*.lean RV1909/Data/*.lean RV1909/Census/*.lean | grep -v Core.lean)"
sha256sum $DERIVED > /tmp/rv1909-derived.before
python3 -I census/reconcile_rv1909.py .
python3 -I census/census_rv1909.py .
python3 -I census/censusmd_rv1909.py .
python3 -I census/tokenmap_rv1909.py .
python3 -I generator/build_rv1909.py .
python3 -I generator/audit_list.py .
rm -rf census/__pycache__
sha256sum $DERIVED > /tmp/rv1909-derived.after
if cmp -s /tmp/rv1909-derived.before /tmp/rv1909-derived.after; then echo "REGENERATION: all $(wc -l < /tmp/rv1909-derived.after) derived files reproduced byte for byte"; else echo "REGENERATION MISMATCH"; diff /tmp/rv1909-derived.before /tmp/rv1909-derived.after; exit 1; fi
# This workspace has no network: use the locally linked Lean 4.12.0 toolchain (named v4120) when it is present.
if command -v elan >/dev/null && elan toolchain list | grep -q '^v4120'; then elan override set v4120 >/dev/null; fi
lean --version
start=$(date +%s)
./build.sh
echo "BUILD: exit 0, $(( $(date +%s)-start ))s"
./audit.sh
echo "sorry tokens in RV1909/: $(grep -rw sorry RV1909 RV1909.lean | wc -l)"
