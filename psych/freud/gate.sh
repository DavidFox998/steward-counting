#!/bin/sh
# Gate for freud/: pins (the scan PDF is pinned by hash and fetched from the Internet Archive, not shipped), regenerate
# the census and the Lean tree and compare byte for byte, build, audit.
set -e
cd "$(dirname "$0")"
if [ -f sources/A_Freud_1937_Ego.pdf ]; then sha256sum -c sources/PINS.sha256 > /dev/null && echo "PINS: all 5 match (scan included)"
else grep -v '\.pdf$' sources/PINS.sha256 | sha256sum -c > /dev/null && echo "PINS: 4 OCR/metadata files match; the scan PDF is pinned by hash only (fetch: https://archive.org/download/a-freud-1937-ego/A_Freud_1937_Ego.pdf)"; fi
T=$(mktemp -d)
python3 -I gen/census_freud.py sources/A_Freud_1937_Ego_djvu.xml $T/census > /dev/null
mkdir -p $T/lean/Freud && cp Freud/Commands.lean $T/lean/Freud/
python3 -I gen/gen_lean_freud.py $T/census $T/lean > /dev/null
n=0
for f in census.json vocab.tsv words.tsv dropped-lines.tsv heading-names.json; do cmp -s census/$f $T/census/$f || { echo "DIFFERS: census/$f"; exit 1; }; n=$((n+1)); done
cmp -s freud-token-map.tsv $T/census/words.tsv || { echo "DIFFERS: freud-token-map.tsv"; exit 1; }; n=$((n+1))
for f in Freud.lean $(cd $T/lean && ls Freud/*.lean | grep -v Commands); do cmp -s $f $T/lean/$f || { echo "DIFFERS: $f"; exit 1; }; n=$((n+1)); done
echo "REGENERATION: all $n derived files reproduced byte for byte"
rm -rf $T
start=$(date +%s); lake build > /dev/null; echo "BUILD: exit 0, $(( $(date +%s)-start ))s"
./audit.sh Freud
