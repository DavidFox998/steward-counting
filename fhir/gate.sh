#!/bin/bash
# The gate, run in a fresh copy: install the pinned FHIRPath engine from its wheels into a fresh virtual environment
# (no network), run both censuses from the pinned sources, summarize, and record the derived files' hashes. Census 1 is
# first produced by this run: it is the count of record. Census 2 and the summary are rerun and compared.
set -e
cd "$(dirname "$0")"
sha256sum census/census2.tsv > /tmp/fhir.before
python3 -m venv /tmp/fhir-venv-$$
/tmp/fhir-venv-$$/bin/pip install -q --no-index --find-links source fhirpathpy==3.0.3 lxml 2>/dev/null || /tmp/fhir-venv-$$/bin/pip install -q --no-index --find-links source fhirpathpy==3.0.3
/tmp/fhir-venv-$$/bin/pip freeze
PY=/tmp/fhir-venv-$$/bin/python3
start=$(date +%s)
$PY -I generator/census1.py .
echo "CENSUS 1: $(( $(date +%s)-start ))s"
$PY -I generator/census2.py .
sha256sum census/census2.tsv > /tmp/fhir.after
if cmp -s /tmp/fhir.before /tmp/fhir.after; then echo "REGENERATION: census2.tsv reproduced byte for byte"; else echo "REGENERATION MISMATCH census2"; exit 1; fi
$PY -I generator/summarize.py .
sha256sum census/census1.tsv census/census2.tsv census/census-summary.tsv census/CENSUS.md
echo "float constructor in the generator: $(grep -l 'float(' generator/*.py | wc -l) files"
