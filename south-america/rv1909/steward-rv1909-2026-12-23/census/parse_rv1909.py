import re,glob,os,json,sys,unicodedata
def strip_usfm(s):
    s=re.sub(r'\\\+?w ([^|\\]*)\|[^\\]*\\\+?w\*',r'\1',s)
    s=re.sub(r'\\\+?w ([^\\]*)\\\+?w\*',r'\1',s)
    s=s.replace('\\add* ','\x01 ').replace('\\add ','').replace('\\add*','')
    s=s.replace('\x01','')
    if '\\' in s: raise ValueError('residual marker: '+s[:200])
    return s
def parse_usfm(d):
    books=[]
    for f in sorted(glob.glob(d+'/*.usfm')):
        L=open(f,encoding='utf-8').read().split('\n')
        bid=L[0].split()[1]; meta={}; verses=[]; ch=None; cur=None
        for ln in L:
            if ln.startswith('\\c '): ch=int(ln.split()[1]); cur=None; continue
            m=re.match(r'\\v (\d+)\s(.*)$',ln)
            if m:
                cur=[ch,int(m.group(1)),strip_usfm(m.group(2))]; verses.append(cur); continue
            if ln.startswith('\\p') or ln.strip()=='' : continue
            m=re.match(r'\\(id|h|toc1|toc2|mt1)\s+(.*)$',ln)
            if m: meta.setdefault(m.group(1),[]).append(m.group(2).strip()); continue
            if cur is not None: cur[2]+=' '+strip_usfm(ln); continue
            raise ValueError(f'{f}: unhandled line {ln[:100]}')
        books.append(dict(id=bid,meta=meta,verses=[(c,v,t.split()) for c,v,t in verses]))
    return books
def parse_usfx(path):
    t=open(path,encoding='utf-8-sig').read()
    books=[]
    for bm in re.finditer(r'<book id="(\w+)">(.*?)</book>',t,re.S):
        bid,body=bm.group(1),bm.group(2)
        meta={'h':re.findall(r'<h>(.*?)</h>',body,re.S),'mt':re.findall(r'<p sfm="mt">(.*?)</p>',body,re.S)}
        verses=[]
        for cm in re.finditer(r'<c id="(\d+)" />(.*?)(?=<c id=|$)',body,re.S):
            ch=int(cm.group(1))
            for vm in re.finditer(r'<v id="(\d+)" />(.*?)(?=<ve ?/>|<v id=|$)',cm.group(2),re.S):
                s=vm.group(2)
                s=re.sub(r'</?(w|add)( [^>]*)?>','',s); s=re.sub(r'</?p( [^>]*)?>',' ',s)
                if '<' in s: raise ValueError(f'{bid} {ch}:{vm.group(1)} residual tag {s[:200]}')
                s=s.replace('&amp;','&')
                verses.append((ch,int(vm.group(1)),s.split()))
        books.append(dict(id=bid,meta=meta,verses=verses))
    return books
if __name__=='__main__':
    a=parse_usfm(sys.argv[1]); b=parse_usfx(sys.argv[2])
    json.dump(a,open(sys.argv[3],'w'),ensure_ascii=False); json.dump(b,open(sys.argv[4],'w'),ensure_ascii=False)
    for n,x in (('A',a),('B',b)):
        print(n,len(x),'books',sum(len(k['verses']) for k in x),'verses',sum(len(t) for k in x for _,_,t in k['verses']),'tokens')
