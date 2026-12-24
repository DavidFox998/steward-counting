#!/bin/sh
# The axiom audit: one #print axioms per theorem. Run in one process, 20,474 commands need a larger thread stack
# (a single theorem audited alone needs none).
lake env lean --tstack=4000000 audit-axioms.lean > audit-axioms.out 2>&1
echo "lines: $(wc -l < audit-axioms.out); not axiom-free: $(grep -vc "does not depend on any axioms" audit-axioms.out)"
