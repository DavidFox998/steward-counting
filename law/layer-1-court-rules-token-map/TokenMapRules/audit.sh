#!/bin/sh
# The axiom audit: one #print axioms per theorem (every theorem, kernel_decide and kernel_thm in the package),
# run in one process with the raised thread stack the build uses.
lake env lean --tstack=4000000 audit-axioms.lean > audit-axioms.out 2>&1
echo "lines: $(wc -l < audit-axioms.out); not axiom-free: $(grep -vc "does not depend on any axioms" audit-axioms.out)"
