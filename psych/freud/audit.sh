#!/bin/sh
# Usage: audit.sh <Lib> ; run inside a Lean package. Audits every theorem in <Lib>/ (theorem or kernel_decide), in chunks.
L=$1
python3 -I - "$L" <<'P'
import re, glob, sys
L = sys.argv[1]; names = []
for f in sorted(glob.glob(f'{L}/*.lean')):
    src = open(f, encoding='utf-8').read(); ns = re.findall(r'^namespace (\S+)', src, re.M); pre = (ns[0] + '.') if ns else ''
    for m in re.finditer(r'^(?:theorem|kernel_decide) (\S+)', src, re.M): names.append(pre + m.group(1))
open('audit-axioms.lean', 'w').write(f'import {L}\n' + ''.join(f'#print axioms {n}\n' for n in names))
P
rm -f audit-axioms.out audit-chunk-*
tail -n +2 audit-axioms.lean | split -l 3000 -d -a 3 - audit-chunk-
for c in audit-chunk-*; do { echo "import $L"; cat $c; } > $c.lean; lake env lean $c.lean >> audit-axioms.out 2>&1 || echo "AUDIT-CHUNK-FAILED $c" >> audit-axioms.out; done
rm -f audit-chunk-*
listed=$(grep -c '^#print axioms' audit-axioms.lean); printed=$(grep -c -e 'does not depend on any axioms' -e 'depends on axioms' audit-axioms.out)
echo "AUDIT: listed $listed; printed $printed; axiom-free $(grep -c 'does not depend on any axioms' audit-axioms.out); trio-only $(grep 'depends on axioms' audit-axioms.out | grep -v -c -E 'sorryAx|ofReduceBool|native'); outside the trio $(grep 'depends on axioms' audit-axioms.out | sed 's/.*\[//; s/\]//' | tr ',' '\n' | sed 's/ //g' | grep -v -x -e propext -e Classical.choice -e Quot.sound -c); ofReduceBool $(grep -c ofReduceBool audit-axioms.out); other lines $(grep -v -c -e 'does not depend on any axioms' -e 'depends on axioms' audit-axioms.out)"
echo "sorry in sources: $(grep -rlw sorry $L | wc -l) files; native_decide in sources: $(grep -rl native_decide $L | wc -l) files"
[ "$listed" = "$printed" ] || { echo "AUDIT INCOMPLETE"; exit 1; }
