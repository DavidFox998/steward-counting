#!/bin/bash
# The gate, run in a fresh copy: every derived file is regenerated from the pinned sources and must come back
# byte for byte; then the Lean library is built module by module and audited.
set -e
cd "$(dirname "$0")"
DERIVED="census/census.json census/CENSUS.md tokenmap/occurrences.tsv tokenmap/types.tsv generator/modules.txt ALM1911.lean audit-axioms.lean $(ls ALM1911/*.lean ALM1911/Data/*.lean ALM1911/Census/*.lean | grep -v Core.lean)"
sha256sum $DERIVED > /tmp/alm1911-derived.before
python3 -I census/census_alm.py .
python3 -I census/censusmd_alm.py .
python3 -I census/tokenmap_alm.py .
python3 -I generator/build_alm1911.py .
python3 -I generator/audit_list.py .
rm -rf census/__pycache__
sha256sum $DERIVED > /tmp/alm1911-derived.after
if cmp -s /tmp/alm1911-derived.before /tmp/alm1911-derived.after; then echo "REGENERATION: all $(wc -l < /tmp/alm1911-derived.after) derived files reproduced byte for byte"; else echo "REGENERATION MISMATCH"; diff /tmp/alm1911-derived.before /tmp/alm1911-derived.after; exit 1; fi
# This workspace has no network: use the locally linked Lean 4.12.0 toolchain (named v4120) when it is present.
if command -v elan >/dev/null && elan toolchain list | grep -q '^v4120'; then elan override set v4120 >/dev/null; fi
lean --version
start=$(date +%s)
./build.sh
echo "BUILD: exit 0, $(( $(date +%s)-start ))s"
./audit.sh
echo "sorry tokens in ALM1911/: $(grep -rw sorry ALM1911 ALM1911.lean | wc -l)"
