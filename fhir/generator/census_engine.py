import zipfile, json, copy, collections, sys
import fhirpathpy
from fhirpathpy.models import models

def load_defs(defzip):
    with zipfile.ZipFile(defzip) as f:
        names=f.namelist()
        pr=json.loads(f.read('profiles-resources.json'))
        pt=json.loads(f.read('profiles-types.json')) if 'profiles-types.json' in names else None
    sds={}
    for e in pr.get('entry',[]):
        r=e.get('resource',{})
        if r.get('resourceType')=='StructureDefinition' and r.get('kind')=='resource' and r.get('derivation')=='specialization':
            sds[r['type']]=r
    complex_types=set()
    if pt:
        for e in pt.get('entry',[]):
            r=e.get('resource',{})
            if r.get('resourceType')=='StructureDefinition' and r.get('kind')=='complex-type':
                complex_types.add(r['type'])
    complex_types |= {'Extension','Meta','Narrative','Reference','Coding','CodeableConcept','Quantity','Period','Identifier','HumanName','Address','ContactPoint','Annotation','Attachment','Range','Ratio','SampledData','Timing','Signature','Money','Count','Age','Distance','Duration','SimpleQuantity','MoneyQuantity'}
    complex_types-={'BackboneElement','Element'}
    return sds, complex_types

def instances(root, fname):
    out=[]
    def rec(res, path):
        out.append((path,res))
        if not isinstance(res,dict): return
        for i,c in enumerate(res.get('contained') or []):
            if isinstance(c,dict): rec(c, f"{path}/contained[{i}]")
        if res.get('resourceType')=='Bundle':
            for i,e in enumerate(res.get('entry') or []):
                if isinstance(e,dict) and isinstance(e.get('resource'),dict):
                    rec(e['resource'], f"{path}/entry[{i}]")
        if res.get('resourceType')=='Parameters':
            for i,p in enumerate(res.get('parameter') or []):
                if isinstance(p,dict) and isinstance(p.get('resource'),dict):
                    rec(p['resource'], f"{path}/parameter[{i}]")
    rec(root,fname)
    return out

def select(inst, path):
    parts=path.split('.')[1:]
    nodes=[inst]
    for part in parts:
        nxt=[]
        for n in nodes:
            if not isinstance(n,dict): continue
            if False:
                pass
            else:
                if part in n:
                    v=n[part]; nxt.extend(v if isinstance(v,list) else [v])
        nodes=nxt
        if not nodes: break
    return nodes

_compiled={}
def eval_expr(expr,node,inst,root,model):
    fn=_compiled.get(expr)
    if fn is None:
        fn=fhirpathpy.compile(expr,model=models[model]); _compiled[expr]=fn
    ctx={'resource':inst,'rootResource':root} if '%' in expr else None
    return fn(node,ctx)
def run(defzip, exzip, model='r4', only_files=None, out=None):
    sds, complex_types = load_defs(defzip)
    rows=[]; stats=collections.Counter(); inst_count=0; files=0
    with zipfile.ZipFile(exzip) as f:
        names=sorted(n for n in f.namelist() if n.endswith('.json'))
        for fname in names:
            base=fname.split('/')[-1]
            if only_files and base not in only_files: continue
            files+=1
            root=json.loads(f.read(fname))
            for path,inst in instances(root,base):
                inst_count+=1
                rtype=inst.get('resourceType') if isinstance(inst,dict) else None
                sd=sds.get(rtype)
                if sd is None:
                    rows.append((path,str(rtype),'-','-','NO-DEFINITION',0,'')); stats['NO-DEFINITION']+=1; continue
                for el in sd.get('snapshot',{}).get('element',[]):
                    cons=el.get('constraint') or []
                    if not cons: continue
                    if '.' in el['path']:
                        try:
                            nodes=eval_expr('.'.join(el['path'].split('.')[1:]),inst,inst,root,model)
                        except Exception:
                            nodes=[]
                    else:
                        nodes=[inst]
                    types=[t.get('code') for t in el.get('type') or []]
                    for c in cons:
                        if not nodes:
                            verdict='NOT-APPLICABLE'
                        else:
                            results=[]; err=False
                            for node in nodes:
                                n=dict(node) if isinstance(node,dict) else node
                                if isinstance(n,dict) and len(types)==1 and types[0] in complex_types:
                                    n=dict(n); n.setdefault('resourceType',types[0])
                                elif isinstance(n,dict) and '.' in el['path']:
                                    # typed by path otherwise (run1 style for non-complex/multi)
                                    n=dict(n); n.setdefault('resourceType',el['path'])
                                try:
                                    r=eval_expr(c['expression'],n,inst,root,model)
                                    results.append(r)
                                except Exception:
                                    err=True; break
                            if err: verdict='UNEVALUATED'
                            elif any(r==[False] for r in results): verdict='FAIL'
                            elif all(r==[True] for r in results): verdict='PASS'
                            else: verdict='NONBOOLEAN'
                        rows.append((path,rtype,c['key'],c.get('severity',''),verdict,len(nodes),''))
                        stats[verdict]+=1
                        if verdict=='FAIL': stats['FAIL-'+c.get('severity','')]+=1
    print('files',files,'instances',inst_count,'checks',len(rows))
    print(dict(stats))
    if out:
        with open(out,'w') as fh:
            for r in rows: fh.write('\t'.join(str(x) for x in r)+'\n')
    return rows

if __name__=='__main__':
    only=set(sys.argv[3].split(',')) if len(sys.argv)>3 and sys.argv[3] else None
    run(sys.argv[1],sys.argv[2],only_files=only,out=sys.argv[4] if len(sys.argv)>4 else None)
