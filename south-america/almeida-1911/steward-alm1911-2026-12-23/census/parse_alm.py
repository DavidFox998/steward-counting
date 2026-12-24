"""Almeida 1911 (Lisboa), primary witness: Project Gutenberg 62383 plain text. Structure parser.
parse_primary(path) -> dict(front, books=[...], notes, excluded, stats)."""
import re,sys,os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from blocks_alm import parse as blocks_of, clean, XREF, ALT, CHRON
KEYS="GEN EXO LEV NUM DEU JOS JDG RUT 1SA 2SA 1KI 2KI 1CH 2CH EZR NEH EST JOB PSA PRO ECC SNG ISA JER LAM EZK DAN HOS JOL AMO OBA JON MIC NAM HAB ZEP HAG ZEC MAL MAT MRK LUK JHN ACT ROM 1CO 2CO GAL EPH PHP COL 1TH 2TH 1TI 2TI TIT PHM HEB JAS 1PE 2PE 1JN 2JN 3JN JUD REV".split()
LETTER=r"(?:ALEPH|BETH|GIMEL|DALETH|HE|VAU|ZAIN|HETH|TETH|JOD|CAPH|LAMED|MEM|NUN|SAMECH|AIN|PE|TSADE|COPH|KOPH|RESCH|SCHIN|TAU)"
def is_title(s):
    s2=ALT.sub('',s).strip()
    return bool(re.fullmatch(r"[^a-z0-9]+\.",s2)) and len(s2)>4 and not s2.startswith('_')
MIDSPLIT={("HOS",11,4)}   # rule R3: the one verse number printed mid-paragraph (Oseas 11:5)
NT_FRONT=("FIM DO VELHO TESTAMENTO.","O NOVO TESTAMENTO DE NOSSO SENHOR JESUS CHRISTO, PELO PADRE JOÃO FERREIRA D’ALMEIDA.","OS LIVROS DO NOVO TESTAMENTO E O NUMERO DE SEUS CAPITULOS.")
def parse_primary(path):
    B=blocks_of(path)
    st=dict(xref_callers=0,alt_callers=0,italic_spans=0,odd_italic=[],transcriber_query=[])
    front=[];books=[];notes=[];excluded=[];anom=[]
    mode='front'; book=None; ch=None; prevk=None; ntfront=False
    boundary=False; seqfix=[]; midsplit=[]
    for ln,gap,lines in B:
        s=' '.join(x.strip() for x in lines)
        if gap>=4: boundary=True
        if s.startswith('End of the Project Gutenberg'): excluded.append((ln,'gutenberg',s)); continue
        if s in ('Nota do transcritor:','Algumas das referências estão erradas. Não foi possível para corrigi-los.'):
            excluded.append((ln,'transcriber_note',s)); continue
        if s=='NOTAS': mode='notas'; notes.append(dict(ln=ln,k='notas_heading',tokens=s.split())); continue
        if mode=='notas':
            m=re.match(r'\[([A-Z]{1,3})\] (.*)$',s)
            if not m: anom.append((ln,'notas?',s)); continue
            notes.append(dict(ln=ln,k='alt_note',label=m.group(1),tokens=clean(m.group(2),st))); continue
        if s in NT_FRONT or (ntfront and not is_title(s)):
            ntfront = not (s=='OS LIVROS DO NOVO TESTAMENTO E O NUMERO DE SEUS CAPITULOS.' and False) or True
            front.append(dict(ln=ln,part='nt',lines=lines)); 
            if s.startswith('OS LIVROS DO NOVO'): ntfront=True
            continue
        if is_title(s) and gap>=4:
            ntfront=False
            m=ALT.match(s); lab=None
            if m: lab=m.group(1); st['alt_callers']+=1; s=ALT.sub('',s,count=1).strip()
            boundary=False; book=dict(key=KEYS[len(books)],ln=ln,title=s.split(),title_alt=lab,chapters=[],units=[]); books.append(book); ch=None; mode='book'; prevk='title'; continue
        if mode=='front': front.append(dict(ln=ln,part='ot',lines=lines)); continue
        # inside a book
        lab=None; head_xref=0
        m=re.match(r'^('+LETTER+r')\. (\[\d+\] )?(\d+ .*)$',s)
        precaller=None
        if m:
            lab=m.group(1); s=m.group(3)
            if m.group(2): st['xref_callers']+=1; precaller=m.group(2).strip()[1:-1]   # caller printed between letter and number
        if re.fullmatch(r'_[^_]+_[.:]?',s) and re.fullmatch(r'_[A-Z][a-z]+\._',s) and book['key']=='PSA':
            book['units'].append(dict(ln=ln,k='acrostic',ch=ch['n'] if ch else None,tokens=[s.strip('_')])); prevk='acrostic'; continue
        if re.fullmatch(r'_.*_[.:]?',s) and not re.match(r'\d',s):
            book['units'].append(dict(ln=ln,k='heading',ch=None,callers=re.findall(r'\[([A-Z]{1,3}|\d+)\]',s),tokens=clean(s,st))); prevk='heading'; continue
        if CHRON.match(s):
            book['units'].append(dict(ln=ln,k='chron',callers=[],tokens=s.split())); prevk='chron'; continue
        if re.match(r'\[\d+\] ',s):
            m2=re.match(r'\[(\d+)\] (.*)$',s)
            if ch is None: anom.append((ln,'xref before chapter',s)); continue
            ch['xrefs'].append(dict(ln=ln,n=int(m2.group(1)),tokens=m2.group(2).split())); prevk='xref'; boundary=True; continue
        m=re.match(r'(\d+) (.*)$',s)
        if m:
            n=int(m.group(1)); text=m.group(2)
            acro=None
            m3=re.match(r'_('+LETTER.replace('(?:','(?:').title()+r'|[A-ZÀ-Ú][a-zà-ú]+)\._ (.*)$',text)
            if m3 and book['key']=='PRO': acro=m3.group(1)+'.'; text=m3.group(2)
            if lab: acro=lab+'.'
            lastv=ch['verses'][-1]['v'] if ch and ch['verses'] else 0
            newch = ch is None or boundary or (n==ch['n']+1 and n!=lastv+1)
            boundary=False
            if newch:
                exp = 1 if ch is None else ch['n']+1
                if n!=exp: anom.append((ln,f'chapter number {n} expected {exp}',s[:80]))
                ch=dict(n=n,verses=[],xrefs=[],pre=[]); book['chapters'].append(ch); vn=1
            else:
                exp=ch['verses'][-1]['v']+1 if ch['verses'] else 1
                vn=exp
                if n!=exp:
                    seqfix.append(dict(book=book['key'],ch=ch['n'],key=exp,printed=n,ln=ln))
                    anom.append((ln,f'{book["key"]} {ch["n"]}: verse {n} expected {exp}',s[:80]))
            # units queued since last verse (headings, chron, superscription) attach to this verse as 'before'
            pend=[u for u in book['units'] if u.get('_pending',True) and 'attached' not in u]
            for u in pend: u['attached']=(ch['n'],vn)
            callers=([precaller] if precaller else [])+re.findall(r'\[(\d+|[A-Z]{1,3})\]',text)
            st['italic_body']=st.get('italic_body',0)+text.count('_')//2
            toks=clean(text,st)
            ch['verses'].append(dict(v=vn,ln=ln,printed_number=n,acrostic=acro,tokens=toks,callers=callers))
            if (book['key'],ch['n'],vn) in MIDSPLIT:
                j=toks.index(str(vn+1)); assert toks[j-1].endswith('.')
                ch['verses'][-1]['tokens']=toks[:j]
                rawpos=text.index(' '+str(vn+1)+' '); c1=re.findall(r'\[(\d+|[A-Z]{1,3})\]',text[:rawpos]); c2=re.findall(r'\[(\d+|[A-Z]{1,3})\]',text[rawpos:])
                ch['verses'][-1]['callers']=c1
                ch['verses'].append(dict(v=vn+1,ln=ln,printed_number=vn+1,acrostic=None,tokens=toks[j+1:],callers=c2,mid_paragraph=True))
                midsplit.append(dict(book=book['key'],ch=ch['n'],v=vn+1,ln=ln))
            prevk='verse'; continue
        # unnumbered prose
        if prevk in ('heading','chron','title','acrostic','xref') or (ch is not None and not ch['verses']):
            if book['key'] in ('MAT','MRK','LUK','JHN','ACT'):
                # rule R5: under a heading in the Gospels and Acts, an unnumbered line is a parallel-passage reference
                book['units'].append(dict(ln=ln,k='parallels',callers=[],tokens=s.split())); prevk='parallels'; continue
            book['units'].append(dict(ln=ln,k='superscription',callers=re.findall(r'\[([A-Z]{1,3}|\d+)\]',s),tokens=clean(s,st))); prevk='superscription'; continue
        if prevk=='verse':
            ch['verses'][-1]['tokens']+=clean(s,st); ch['verses'][-1].setdefault('cont',[]).append(ln); continue
        anom.append((ln,'unplaced',s[:100]))
    return dict(front=front,books=books,notes=notes,excluded=excluded,anomalies=anom,stats=st,seqfix=seqfix,midsplit=midsplit)
if __name__=='__main__':
    R=parse_primary(sys.argv[1])
    import collections
    print(len(R['books']),'books', sum(len(c['verses']) for b in R['books'] for c in b['chapters']),'verses', sum(len(c['chapters']) for c in [b for b in R['books']]),'chapters')
    print(collections.Counter(u['k'] for b in R['books'] for u in b['units']))
    print('anomalies',len(R['anomalies'])); [print(a) for a in R['anomalies'][:60]]
    print({k:(v if isinstance(v,int) else len(v)) for k,v in R['stats'].items()})
    print('cont blocks',sum(len(v.get('cont',[])) for b in R['books'] for c in b['chapters'] for v in c['verses']))
