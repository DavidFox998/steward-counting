"""Second route: recompute counts/pins from frozen corpora.
Greek: steward-counting Corpus/Editions/nt TSVs (local checkout paths
below; pins in Lean are the frozen record). Peshitta: ETCBC/syrnt
plain/0.1 word text, consonant values alaph=1..taw=400.
"""
import csv, re, statistics
VALS={'ܐ':1,'ܒ':2,'ܓ':3,'ܕ':4,'ܗ':5,'ܘ':6,'ܙ':7,'ܚ':8,'ܛ':9,'ܝ':10,'ܟ':20,'ܠ':30,'ܡ':40,'ܢ':50,'ܣ':60,'ܥ':70,'ܦ':80,'ܨ':90,'ܩ':100,'ܪ':200,'ܫ':300,'ܬ':400}
def lite(vs): return (len(vs), sum((i+1)*v for i,v in enumerate(vs)) % 1000003)
def greek(path, refs):
    rows={r['ref']:r for r in csv.DictReader(open(path),delimiter='\t')}
    return [(ref,len(rows[ref]['letters'].split()),lite(list(map(int,rows[ref]['std_stream'].split()))),int(rows[ref]['std_total'])) for ref in refs]
def pesh(book, refs):
    ch=None; d={}
    for ln in open(f'/home/hatch/workspace/k4-syrnt/plain/0.1/{book}.txt',encoding='utf-8'):
        m=re.match(r'^(?:Matt|Luke) (\d+)$',ln.strip())
        if m: ch=int(m.group(1)); continue
        m=re.match(r'^(\d+) (.*)$',ln)
        if m and ch: d[(ch,int(m.group(1)))]=m.group(2).strip()
    out=[]
    for c,v in refs:
        s=d[(c,v)]; vs=[VALS[x] for x in s if x in VALS]
        out.append((f'{book} {c}:{v}',len(s.split()),lite(vs),sum(vs)))
    return out
for name,rows in [
 ('GreekMt',greek('/home/hatch/workspace/steward-counting-test/Corpus/Editions/nt/01-Mt.tsv',[f'Matthew 6:{i}' for i in range(9,14)])),
 ('GreekLk',greek('/home/hatch/workspace/steward-counting-test/Corpus/Editions/nt/03-Lk.tsv',[f'Luke 11:{i}' for i in range(2,5)])),
 ('PeshittaMt',pesh('Matthew',[(6,i) for i in range(9,14)])),
 ('PeshittaLk',pesh('Luke',[(11,i) for i in range(2,5)]))]:
    print(name,rows,'words',sum(r[1] for r in rows),'letters',sum(r[2][0] for r in rows),'total',sum(r[3] for r in rows))
