#!/bin/sh
# Builds the modules one at a time (bounded memory), then the whole library.
set -e
for m in $(cat generator/modules.txt); do lake build TokenMapUS.$m; done
lake build
