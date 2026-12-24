"""Second witness: seven1m/open-bibles por-arc1911.usfx.xml. parse_second(path) -> books with headings (s1),
superscriptions (s2), verses (tokens, italics stripped, footnotes removed) and each verse's cross-reference notes."""
import re,sys,os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
def strip(s,st):
    xr=re.findall(r'<f caller="\+"><ft>(.*?)</ft></f>',s,re.S); st['xref']+=len(xr)
    from callers_alm import drop
    s,_=drop(s,r'<f caller="\+"><ft>.*?</ft></f>')
    st['it']+=s.count('<it>'); s=re.sub(r'</?it>','',s)
    if '<' in s: raise ValueError(s[:200])
    s=s.replace('&amp;','&').replace('&lt;','<').replace('&gt;','>').replace('&quot;','"').replace('&apos;',"'")
    def note(x):
        st['it_note']=st.get('it_note',0)+x.count('<it>'); x=re.sub(r'</?it>','',x)
        return x.replace('&amp;','&').split()
    return s.split(),[note(x) for x in xr]
def parse_second(path):
    t=open(path,encoding='utf-8-sig').read(); st=dict(xref=0,it=0); books=[]
    for bm in re.finditer(r'<book id="(\w+)">(.*?)</book>',t,re.S):
        bid,body=bm.group(1),bm.group(2); chs=[]
        h=re.search(r'<h>(.*?)</h>',body).group(1)
        for cm in re.finditer(r'<c id="(\d+)" />(.*?)(?=<c id=|$)',body,re.S):
            ch=dict(n=int(cm.group(1)),verses=[],units=[])
            for m in re.finditer(r'<s style="(s\d)">(.*?)</s>|<v id="(\d+)"[^>]*/>(.*?)<ve />',cm.group(2),re.S):
                if m.group(1):
                    toks,xr=strip(m.group(2),st); ch['units'].append(dict(k=m.group(1),before=len(ch['verses'])+1,tokens=toks,xrefs=xr))
                else:
                    toks,xr=strip(m.group(4),st); ch['verses'].append(dict(v=int(m.group(3)),tokens=toks,xrefs=xr))
            chs.append(ch)
        books.append(dict(key=bid,h=h,chapters=chs))
    return dict(books=books,stats=st)
