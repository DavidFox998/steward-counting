"""Parse Project Gutenberg 62383 (Almeida, Lisboa 1911) into books / chapters / verses with apparatus, by blank-line
blocks. Usage as a module: parse(path) -> dict."""
import re,unicodedata
XREF=re.compile(r'\[(\d+)\]'); ALT=re.compile(r'\[([A-Z]{1,3})\]'); CHRON=re.compile(r'^\[(?:Antes|Anno|Depois|\d+ Annos)[^\]]*\]$')
TQ='[_o_?]'
def clean(s,stats):
    """verse/heading text -> tokens. Callers removed (counted), italics markers removed (spans counted)."""
    if TQ in s: stats['transcriber_query'].append(s[:80]); s=s.replace(TQ,'')
    from callers_alm import drop
    s,n1=drop(s,r'\[\d+\]'); s,n2=drop(s,r'\[[A-Z]{1,3}\]'); stats['xref_callers']+=n1; stats['alt_callers']+=n2
    stats['italic_spans']+=s.count('_')//2
    if s.count('_')%2: stats['odd_italic'].append(s[:120])
    s=s.replace('_','')
    if '[' in s or ']' in s: raise ValueError('bracket left: '+s[:200])
    return s.split()
def parse(path):
    raw=open(path,encoding='utf-8',newline='').read()
    assert raw.count('\r\n')>0
    t=raw.replace('\r\n','\n'); assert '\r' not in t
    assert unicodedata.normalize('NFC',t)==t
    L=t.split('\n')
    start=L.index('*** START OF THE PROJECT GUTENBERG EBOOK 62383 ***'); end=L.index('*** END OF THE PROJECT GUTENBERG EBOOK 62383 ***')
    body=L[start+1:end]
    # blocks: (first_line_no, [lines]) separated by blank lines; record blank-run length before each block
    blocks=[];cur=[];gap=0;ln0=None
    for i,l in enumerate(body):
        if l.strip()=='':
            if cur: blocks.append((ln0,gap,cur)); cur=[]; gap=0
            gap+=1
        else:
            if not cur: ln0=start+2+i
            cur.append(l)
    if cur: blocks.append((ln0,gap,cur))
    return blocks

TITLE_LINES=None
def is_title(lines):
    s=' '.join(x.strip() for x in lines)
    s2=ALT.sub('',s).strip()
    return bool(re.fullmatch(r"[^a-z0-9]+\.",s2)) and len(s2)>4 and not s2.startswith('[') and not s2.startswith('_')
def classify(path):
    blocks=parse(path)
    out=[]
    for ln,gap,lines in blocks:
        s=' '.join(x.strip() for x in lines)
        if re.fullmatch(r'_[^_].*_[.:]?',s) and s.count('_')==2: k='heading'
        elif re.fullmatch(r'_.*_[.:]?',s) and not re.match(r'\d',s): k='heading?'
        elif CHRON.match(s): k='chron'
        elif re.match(r'\[\d+\] ',s): k='xref'
        elif re.match(r'\[[A-Z]{1,3}\] ',s): k='alt'
        elif re.match(r'\d+ ',s): k='verse'
        elif is_title(lines): k='caps'
        else: k='other'
        out.append(dict(ln=ln,gap=gap,k=k,s=s))
    return out
