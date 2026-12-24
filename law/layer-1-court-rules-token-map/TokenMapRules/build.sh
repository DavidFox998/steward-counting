#!/bin/sh
# Builds the data modules one at a time, then the checks (two at a time, as lake schedules them), then the proofs.
# About 35-40 minutes on two cores; each module stays under about 2 GB.
set -e
for m in $(grep -E '^(Commands|Core|Data\.)' generator/modules.txt); do lake build TokenMapRules.$m; done
lake build
