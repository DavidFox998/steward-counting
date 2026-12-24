"""Token map of the Reina Valera 1909 pin: python3 -I census/tokenmap_rv1909.py <package-root>
Writes tokenmap/occurrences.tsv (every counted word, in reading order: book, chapter, verse, position, word) and
tokenmap/types.tsv (each distinct word exactly as printed, with its count and first place), from census.json.
Words are exact strings (rule R2): nothing is folded, so `Dios` and `Dios,` are distinct types. Checks the totals
against the census and stops on any mismatch."""
import json,sys,os,collections
ROOT=os.path.abspath(sys.argv[1]); C=json.load(open(os.path.join(ROOT,'census/census.json'),encoding='utf-8'))
cnt=collections.Counter(); first={}; n=0
with open(os.path.join(ROOT,'tokenmap/occurrences.tsv'),'w',encoding='utf-8',newline='\n') as f:
    f.write('book\tchapter\tverse\tpos\tword\n')
    for b in C['books']:
        for ch in b['chapters']:
            for v in ch['verses']:
                for i,w in enumerate(v['tokens'],1):
                    assert '\t' not in w and '\n' not in w
                    f.write(f"{b['id']}\t{ch['n']}\t{v['v']}\t{i}\t{w}\n"); n+=1; cnt[w]+=1
                    first.setdefault(w,f"{b['id']} {ch['n']}:{v['v']}.{i}")
assert n==C['totals']['body'], (n,C['totals']['body'])
with open(os.path.join(ROOT,'tokenmap/types.tsv'),'w',encoding='utf-8',newline='\n') as f:
    f.write('word\tcount\tfirst\n')
    for w,k in sorted(cnt.items(),key=lambda x:(-x[1],x[0])): f.write(f"{w}\t{k}\t{first[w]}\n")
assert sum(cnt.values())==n
print(json.dumps(dict(occurrences=n,types=len(cnt),hapax=sum(1 for k in cnt.values() if k==1),top=cnt.most_common(10)),ensure_ascii=False))
