import zipfile, json, collections, sys, re
QTYPES={'Quantity','SimpleQuantity','Age','Count','Distance','Duration','MoneyQuantity'}

def load_sds(defzip):
    sds={}
    with zipfile.ZipFile(defzip) as f:
        for name in f.namelist():
            if not name.endswith('.json'): continue
            try: doc=json.loads(f.read(name))
            except Exception: continue
            entries=doc.get('entry',[]) if isinstance(doc,dict) else []
            for e in entries:
                r=e.get('resource',{})
                if r.get('resourceType')=='StructureDefinition' and r.get('derivation') in ('specialization',None):
                    # prefer core: url hl7.org/fhir/StructureDefinition/<type>
                    if r.get('url','').endswith('/'+str(r.get('type'))):
                        sds[r['type']]=r
    return sds

class Walker:
    def __init__(self,sds):
        self.sds=sds; self.out=[]
        self.children={}
        for t,sd in sds.items():
            ch=collections.defaultdict(list)
            for el in sd.get('snapshot',{}).get('element',[]):
                p=el['path']
                if '.' in p:
                    parent=p.rsplit('.',1)[0]
                    ch[parent].append(el)
            self.children[t]=ch
    def walk_resource(self,node,path):
        if not isinstance(node,dict): return
        t=node.get('resourceType')
        if t in self.sds:
            self.walk_node(node,t,t,path)
        else:
            self.walk_generic(node,path)
    def walk_generic(self,node,path):
        if isinstance(node,dict):
            if 'resourceType' in node and node is not None:
                pass
            for k,v in node.items():
                self.walk_generic(v,f"{path}.{k}")
        elif isinstance(node,list):
            for i,v in enumerate(node): self.walk_generic(v,f"{path}[{i}]")
    def walk_node(self,node,sd_type,elem_path,path):
        # node is dict instance of elem_path in sd_type
        if not isinstance(node,dict): return
        for el in self.children.get(sd_type,{}).get(elem_path,[]):
            seg=el['path'].rsplit('.',1)[1]
            types=[t.get('code') for t in el.get('type') or []]
            if seg.endswith('[x]'):
                base=seg[:-3]
                for k,v in node.items():
                    if k.startswith(base) and len(k)>len(base) and k[len(base)].isupper():
                        suffix=k[len(base):]
                        tname=suffix[0].lower()+suffix[1:] if suffix not in types else suffix
                        # type names: Quantity, string, CodeableConcept, dateTime...
                        cand=[t for t in types if t.lower()==suffix.lower()]
                        tname=cand[0] if cand else suffix
                        self.handle(v,tname,el,sd_type,f"{path}.{k}")
            else:
                if seg not in node: continue
                v=node[seg]
                if seg in ('contained',) or (seg=='resource' and 'Resource' in types):
                    items=v if isinstance(v,list) else [v]
                    for i,item in enumerate(items):
                        p=f"{path}.{seg}[{i}]" if isinstance(v,list) else f"{path}.{seg}"
                        self.walk_resource(item,p)
                    continue
                tname=types[0] if types else None
                prof=(el.get('type') or [{}])[0].get('profile') or []
                for pr in prof:
                    if pr.rsplit('/',1)[-1] in QTYPES: tname=pr.rsplit('/',1)[-1]
                if el.get('contentReference'):
                    items=v if isinstance(v,list) else [v]
                    for i,item in enumerate(items):
                        p=f"{path}.{seg}[{i}]" if isinstance(v,list) else f"{path}.{seg}"
                        self.walk_node(item,sd_type,el['contentReference'].lstrip('#'),p)
                    continue
                self.handle(v,tname,el,sd_type,f"{path}.{seg}")
    def handle(self,v,tname,el,sd_type,path):
        items=v if isinstance(v,list) else [v]
        for i,item in enumerate(items):
            p=f"{path}[{i}]" if isinstance(v,list) else path
            if tname in QTYPES and isinstance(item,dict):
                self.out.append((p,tname,item))
                continue
            if tname=='BackboneElement' or tname=='Element':
                self.walk_node(item,sd_type,el['path'],p)
            elif tname in self.sds:
                self.walk_node(item,tname,tname,p)
            elif isinstance(item,dict) and 'resourceType' in item:
                self.walk_resource(item,p)
            # primitives: nothing

def census(defzip,exzip):
    sds=load_sds(defzip); w=Walker(sds)
    with zipfile.ZipFile(exzip) as f:
        for name in sorted(n for n in f.namelist() if n.endswith('.json')):
            root=json.loads(f.read(name))
            base=name.split('/')[-1]
            w.walk_resource(root,base)
            # generic Ratio fallback for example/SD naming drift, dedupe by path
            seen={p for p,_,_ in w.out}
            def scan(o,path):
                if isinstance(o,dict):
                    if set(o)>={'numerator','denominator'} and all(isinstance(o[k],dict) for k in ('numerator','denominator')):
                        for k in ('numerator','denominator'):
                            p=f"{path}.{k}"
                            if p not in seen:
                                w.out.append((p,'Quantity',o[k])); seen.add(p)
                    for k,v in o.items(): scan(v,f"{path}.{k}")
                elif isinstance(o,list):
                    for i,v in enumerate(o): scan(v,f"{path}[{i}]")
            scan(root,base)
    return w.out

if __name__=='__main__':
    out=census(sys.argv[1],sys.argv[2])
    print(len(out),collections.Counter(t for _,t,_ in out))
    for p,t,o in out[:5]: print(p,t,o)
    if len(sys.argv)>3:
        with open(sys.argv[3],'w') as fh:
            for p,t,o in out: fh.write(f"{p}\t{t}\t{json.dumps(o,sort_keys=True)}\n")
