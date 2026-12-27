import zipfile, sys, multiprocessing as mp
from census_engine import run
def chunk(args):
    i,names,defzip,exzip,model=args
    rows=run(defzip,exzip,model=model,only_files=set(names))
    with open(f'part-{i}.tsv','w') as fh:
        for r in rows: fh.write('\t'.join(str(x) for x in r)+'\n')
    return i,len(rows)
if __name__=='__main__':
    defzip,exzip,model,out=sys.argv[1],sys.argv[2],sys.argv[3],sys.argv[4]
    with zipfile.ZipFile(exzip) as f: names=sorted(n.split('/')[-1] for n in f.namelist() if n.endswith('.json'))
    # contiguous chunks preserve order
    W=4; chunks=[names[i::W] for i in range(W)]  # strided; merge sort by file order later
    with mp.Pool(W) as p:
        print(p.map(chunk,[(i,c,defzip,exzip,model) for i,c in enumerate(chunks)]))
    # merge preserving original file order: rows grouped by instance path; sort stable by file index
    idx={n:i for i,n in enumerate(names)}
    allrows=[]
    for i in range(W):
        for line in open(f'part-{i}.tsv'):
            allrows.append(line.rstrip('\n'))
    def key(line):
        path=line.split('\t')[0]
        fname=path.split('/')[0]
        return idx.get(fname,99999)
    allrows.sort(key=key)  # stable within file? strided chunk preserves per-file order, sort stable keeps chunk grouping per file intact
    open(out,'w').write('\n'.join(allrows)+'\n')
    print('total',len(allrows))
