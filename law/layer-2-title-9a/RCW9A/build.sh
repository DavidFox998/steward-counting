#!/bin/sh
# Builds the modules one at a time (bounded memory), then the whole library.
set -e
for m in $(cat generator/modules.txt); do lake build RCW9A.$m; done
lake build
