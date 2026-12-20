#!/usr/bin/env bash
# One-letter sensitivity (non-vacuity) test. Usage: scripts/sensitivity_test.sh <project_dir> <scratch_dir>
# Runs on a scratch copy only. Spec (expected numbers) is NOT changed; only the scratch pin's text is.
set -u
P=$(realpath "$1"); S="$2"
run() { # $1=label $2=python edit expression applied to the pin line for ref $3, module $4, $5=pin file (default WLC)
  rm -rf "$S"; cp -a "$P" "$S"; cd "$S"
  PIN="${5:-pin/WLC-morphhb-db6c5c9b.tsv}"
  python3 -I - "$3" "$2" "$PIN" <<'PY'
import sys
ref,expr=sys.argv[1],sys.argv[2]
p=sys.argv[3]
L=open(p,encoding='utf-8').read().split('\n')
i=[j for j,l in enumerate(L) if l.startswith(ref+'\t')][0]
f=L[i].split('\t'); old=L[i]
if len(f)==3:
    r,k,q=f; k,q=eval(expr); L[i]='\t'.join([r,k,q])
else:
    r,t=f; t=eval(expr); L[i]='\t'.join([r,t])
assert L[i]!=old, 'edit did not change the line'
open(p,'w',encoding='utf-8').write('\n'.join(L))
print('  edited',ref); print('   before:',old); print('   after: ',L[i])
PY
  echo "  scratch pin sha256: $(sha256sum "$PIN" | cut -c1-64)"
  python3 -I scripts/gen_lean.py . >/dev/null; python3 -I scripts/gen_lean_mam.py . >/dev/null
  out=$(lake build "$4" 2>&1); rc=$?
  echo "  lake build $4 -> exit $rc"
  echo "$out" | grep -E "error: .*lean:[0-9]+" | head -4 | sed 's/^/    /'
  cd - >/dev/null
}
echo "A. ketiv: delete first letter (mem) of Ps 23:1 word 1"
run A 'k.replace("מִ","",1), q' Ps.23.1 Leningrad.Books.Ps.P01
echo "B. ketiv: substitute mem -> nun in Ps 23:1 word 1 (counts unchanged; checksum must catch it)"
run B 'k.replace("מִ","נִ",1), q' Ps.23.1 Leningrad.Books.Ps.P01
echo "C. qere: delete one letter of the qere word at Gen 8:17"
run C 'k, q.replace("י","",1)' Gen.8.17 Leningrad.Books.Gen.P01
echo "D. second witness (MAM): substitute one letter in Lev 11:42 (counts unchanged; checksum must catch it)"
run D 't.replace("ח֜וֹן","ה֜וֹן",1)' Lev.11.42 Leningrad.Witness.MAM.Lev pin/MAM-Torah-morphhb-db6c5c9b.tsv
rm -rf "$S"
