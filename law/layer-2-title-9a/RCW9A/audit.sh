#!/bin/sh
# The axiom audit: one #print axioms per theorem, run in one process with the raised thread stack
# (the same flag the lakefile passes to the build).
lake env lean --tstack=4000000 audit-axioms.lean > audit-axioms.out 2>&1
echo "lines: $(wc -l < audit-axioms.out); not axiom-free: $(grep -vc "does not depend on any axioms" audit-axioms.out)"
