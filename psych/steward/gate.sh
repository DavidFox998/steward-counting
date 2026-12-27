#!/bin/sh
# Gate for steward/: pins, regenerate every generated file and compare byte for byte, build, audit.
set -e
cd "$(dirname "$0")"
sha256sum -c --quiet sources/PINS.sha256 && echo "PINS: all $(grep -c . sources/PINS.sha256) source files match"
T=$(mktemp -d); mkdir -p $T/Steward $T/data
python3 -I gen/gen_dmrs.py sources/PMC8555762.xml $T/Steward/Dmrs.lean $T/data > /dev/null
python3 -I gen/gen_ucum.py sources/ucum-essence.xml $T/Steward/UcumTables.lean > /dev/null
python3 -I gen/gen_ucum_agree.py sources/fhir-r6-census2.tsv sources/ucum-essence.xml $T/Steward/UcumAgreement.lean $T/data/ucum-agreement.tsv > /dev/null
python3 -I gen/gen_fhir_codes.py sources/r4-definitions.json.zip $T/Steward/FhirCodes.lean > /dev/null
n=0
for f in Steward/Dmrs.lean Steward/UcumTables.lean Steward/UcumAgreement.lean Steward/FhirCodes.lean data/dmrs-table9.tsv data/dmrs-table9.json data/ucum-agreement.tsv; do
  cmp -s $f $T/$f || { echo "DIFFERS: $f"; exit 1; }; n=$((n+1)); done
echo "REGENERATION: all $n generated files reproduced byte for byte"
rm -rf $T
start=$(date +%s); lake build > /dev/null; echo "BUILD: exit 0, $(( $(date +%s)-start ))s"
./audit.sh Steward
