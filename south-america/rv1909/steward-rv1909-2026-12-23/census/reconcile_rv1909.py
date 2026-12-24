"""Witness reconciliation, run before counting: python3 -I census/reconcile_rv1909.py <package-root>
Compares the two witnesses' full token streams book by book and their verse-by-verse token lists, and writes
census/reconcile.json."""
import json,sys,os,tempfile,zipfile
ROOT=os.path.abspath(sys.argv[1]); sys.path.insert(0,os.path.join(ROOT,'census'))
from parse_rv1909 import parse_usfm,parse_usfx
U=tempfile.mkdtemp(); zipfile.ZipFile(os.path.join(ROOT,'source/spaRV1909_usfm.zip')).extractall(U)
A=json.loads(json.dumps(parse_usfm(U)));B=json.loads(json.dumps(parse_usfx(os.path.join(ROOT,'source/spa-rv1909.usfx.xml'))))
out={'books':[],'stream_diffs':[],'verse_diffs':[]}
for a,b in zip(A,B):
    assert a['id']==b['id']
    sa=[t for _,_,ts in a['verses'] for t in ts]; sb=[t for _,_,ts in b['verses'] for t in ts]
    if sa!=sb:
        import difflib
        for op in difflib.SequenceMatcher(None,sa,sb,autojunk=False).get_opcodes():
            if op[0]!='equal': out['stream_diffs'].append([a['id'],op[0],sa[op[1]:op[2]],sb[op[3]:op[4]]])
    va={(c,v):ts for c,v,ts in a['verses']}; vb={(c,v):ts for c,v,ts in b['verses']}
    ka=[(c,v) for c,v,_ in a['verses']]; kb=[(c,v) for c,v,_ in b['verses']]
    for k in ka:
        if k not in vb: out['verse_diffs'].append([a['id'],k,'only_in_A',len(va[k])])
        elif va[k]!=vb[k]: out['verse_diffs'].append([a['id'],k,'tokens_differ',len(va[k]),len(vb[k])])
    for k in kb:
        if k not in va: out['verse_diffs'].append([a['id'],k,'only_in_B',len(vb[k])])
    if len(ka)!=len(set(ka)): out['verse_diffs'].append([a['id'],'dup_keys_A'])
    if ka!=sorted(ka): out['verse_diffs'].append([a['id'],'A_not_sorted'])
json.dump(out,open(os.path.join(ROOT,'census/reconcile.json'),'w'),ensure_ascii=False,indent=0)
print('stream diffs',len(out['stream_diffs']));print('verse diffs',len(out['verse_diffs']))
for d in out['verse_diffs']: print(d)
for d in out['stream_diffs'][:20]: print(d)
