"""Writes audit-axioms.lean: one #print axioms line per theorem in the library, in module order."""
import re,sys
from pathlib import Path
root=Path(sys.argv[1]); out=["import ALM1911"]
for m in (root/"generator/modules.txt").read_text().split():
    src=(root/"ALM1911"/(m.replace(".","/")+".lean")).read_text(encoding="utf-8")
    ns="ALM1911.Examples" if m=="Examples" else "ALM1911"
    for name in re.findall(r"^theorem (\S+)",src,re.M): out.append(f"#print axioms {ns}.{name}")
(root/"audit-axioms.lean").write_text("\n".join(out)+"\n",encoding="utf-8")
print(len(out)-1,"theorems")
