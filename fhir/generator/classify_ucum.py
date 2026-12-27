import xml.etree.ElementTree as ET, re, collections, json, sys
NS='{http://unitsofmeasure.org/ucum-essence}'
tree=ET.parse('/tmp/fhir-reverify/ucum-essence.xml'); root=tree.getroot()
prefixes={}; units={}
for el in root:
    code=el.get('Code')
    if el.tag==NS+'prefix': prefixes[code]=el
    elif el.tag in (NS+'base-unit',NS+'unit'): units[code]=el
BASE={'m':(1,0,0,0,0,0,0),'s':(0,1,0,0,0,0,0),'g':(0,0,1,0,0,0,0),'rad':(0,0,0,1,0,0,0),'K':(0,0,0,0,1,0,0),'C':(0,0,0,0,0,1,0),'cd':(0,0,0,0,0,0,1)}
def add(a,b,s=1): return tuple(x+s*y for x,y in zip(a,b))
def mul(a,n): return tuple(x*n for x in a)
memo={}
def atom_dim(code,seen=()):
    if code in memo: return memo[code]
    if code in BASE: return BASE[code]
    el=units.get(code)
    if el is None: return None
    if el.tag==NS+'base-unit':
        # property determines? base units are BASE keys
        return BASE.get(code)
    val=el.find(NS+'value')
    if val is None: return (0,)*7  # arbitrary/special dimensionless-ish
    expr=val.get('Unit')
    if not expr: return (0,)*7
    m=re.fullmatch(r'[a-z]+\((.+)\)',expr)
    if m: expr=m.group(1).split()[-1] if ' ' in m.group(1) else m.group(1)
    # special-function arg like '5 K/9' -> dimension of K/9 part after coefficient
    d=expr_dim(expr,seen+(code,))
    memo[code]=d
    return d
def split_terms(expr):
    # split on . and / at bracket depth 0, keep ops; annotations {...} attached
    terms=[]; ops=[]; cur=''; depth=0; brace=0
    for ch in expr:
        if ch in '[(': depth+=1
        elif ch in '])': depth-=1
        elif ch=='{': brace+=1
        elif ch=='}': brace-=1
        if depth==0 and brace==0 and ch in './':
            terms.append(cur); ops.append(ch); cur=''
        else: cur+=ch
    terms.append(cur)
    return terms,ops
def term_dim(term,seen=()):
    for ann in re.findall(r'\{([^}]*)\}',term):
        if not ann or any(ord(c)<33 or ord(c)>126 for c in ann): return None
    if term.startswith('(') and term.endswith(')'):
        return expr_dim(term[1:-1],seen)
    # strip annotation
    term=re.sub(r'\{[^}]*\}','',term)
    if term=='' : return (0,)*7
    if re.fullmatch(r'10\*[+-]?\d+',term): return (0,)*7
    if re.fullmatch(r'\d+',term): return (0,)*7
    m=re.fullmatch(r'(.+?)([+-]?\d+)$',term)
    exp=1; base=term
    # exponent only if base part is a known/prefixed atom and suffix digits
    if m and resolve_atom(m.group(1)) is not None:
        base=m.group(1); exp=int(m.group(2))
    code=resolve_atom(base)
    if code is None: return None
    d=atom_dim(code,seen)
    return mul(d,exp) if d is not None else None
def resolve_atom(s):
    if s in units: return s
    # prefix + atom (metric check omitted; census codes simple)
    for p in sorted(prefixes,key=len,reverse=True):
        if s.startswith(p) and s[len(p):] in units:
            return s[len(p):]
    return None
def expr_dim(expr,seen=()):
    terms,ops=split_terms(expr)
    d=(0,)*7
    for i,t in enumerate(terms):
        td=term_dim(t,seen)
        if td is None: return None
        sign=1 if i==0 or ops[i-1]=='.' else -1
        d=add(d,td,sign)
    return d
def valid_code(code):
    if code is None or code=='': return False
    terms,ops=split_terms(code)
    return all(term_dim(t) is not None for t in terms)
def render_dim(d):
    parts=[]
    for n,e in zip(['L','T','M','A','C','Q','J'],d):
        if e: parts.append(n if e==1 else f"{n}{e}")
    return '.'.join(parts) or '1'
EXPECTED={'Age':(0,1,0,0,0,0,0),'Duration':(0,1,0,0,0,0,0),'Distance':(1,0,0,0,0,0,0),'Count':(0,)*7}
def classify(qtype,obj):
    code=obj.get('code'); system=obj.get('system')
    if not code: return 'NO-CODE','-',''
    if system and system!='http://unitsofmeasure.org': return 'NOT-UCUM',code,system
    if not valid_code(code):
        # unknown unit name: first bad term stripped
        bad=code
        for t in split_terms(code)[0]:
            if term_dim(t) is None:
                bad=re.sub(r'\{[^}]*\}','',t); break
        return 'INVALID',code,f'unknown unit "{bad}"'
    if qtype in EXPECTED:
        d=expr_dim(code)
        if d!=EXPECTED[qtype]:
            return 'DIMENSION-MISMATCH',code,render_dim(d)
    note=render_dim(expr_dim(code))
    atoms=[resolve_atom(re.sub(r'\{[^}]*\}','',t)) for t in split_terms(code)[0]]
    if any(a and units[a].get('isSpecial')=='yes' for a in atoms): note+=' [special]'
    if any(a and units[a].get('isArbitrary')=='yes' for a in atoms): note+=' [arbitrary]'
    if '{' in code: note+=' [annotation]'
    return 'VALID',code,note
if __name__=='__main__':
    rows=[]
    for line in open(sys.argv[1]):
        p,t,o=line.rstrip('\n').split('\t',2)
        v,code,note=classify(t,json.loads(o))
        rows.append((p,t,code,v,note))
    print(collections.Counter(r[3] for r in rows))
    if len(sys.argv)>2:
        with open(sys.argv[2],'w') as fh:
            for r in rows: fh.write('\t'.join(r)+'\n')
