"""Token map of the Almeida 1911 pin: python3 -I census/tokenmap_alm.py <package-root>
tokenmap/occurrences.tsv: every counted word, in reading order, with its kind and place:
  kind, book, chapter, verse (0 for a unit set over the chapter's verses; for a unit, the verse it stands before),
  pos, word. Front-matter and alternative-note words carry book '-' (front) or their label (alt).
tokenmap/types.tsv: each distinct word exactly as printed, with its count in each kind, and in all.
Totals are checked against census.json; any mismatch stops."""
import json,sys,os,collections
ROOT=os.path.abspath(sys.argv[1]); C=json.load(open(os.path.join(ROOT,'census/census.json'),encoding='utf-8'))
KINDS=['body','title','heading','chronology','superscription','parallels','acrostic','xref','alt','front']
cnt=collections.defaultdict(collections.Counter); per=collections.Counter()
rows=[]
def put(k,b,c,v,ws):
    for i,w in enumerate(ws,1):
        assert '\t' not in w and '\n' not in w
        rows.append(f"{k}\t{b}\t{c}\t{v}\t{i}\t{w}\n"); cnt[w][k]+=1; per[k]+=1
for f in C['front']: put('front','-',0,0,f['tokens'])
for b in C['books']:
    put('title',b['key'],0,0,b['title'])
    for ch in b['chapters']:
        for vv in ch['verses']:
            for u in ch['units']:
                if u['at']==[ch['n'],vv['v']]: put(u['kind'],b['key'],ch['n'],vv['v'],u['tokens'])
            if vv['acrostic']: put('acrostic',b['key'],ch['n'],vv['v'],[vv['acrostic']])
            put('body',b['key'],ch['n'],vv['v'],vv['tokens'])
        for x in ch['xrefs']: put('xref',b['key'],ch['n'],x['n'],x['tokens'])
for n in C['alt_notes']: put('alt',n['label'],0,0,n['tokens'])
T=C['totals']
for k in KINDS: assert per[k]==T[k],(k,per[k],T[k])
with open(os.path.join(ROOT,'tokenmap/occurrences.tsv'),'w',encoding='utf-8',newline='\n') as f:
    f.write('kind\tbook\tchapter\tverse\tpos\tword\n'); f.writelines(rows)
with open(os.path.join(ROOT,'tokenmap/types.tsv'),'w',encoding='utf-8',newline='\n') as f:
    f.write('word\tall\t'+'\t'.join(KINDS)+'\n')
    for w,c in sorted(cnt.items(),key=lambda x:(-sum(x[1].values()),x[0])): f.write(f"{w}\t{sum(c.values())}\t"+'\t'.join(str(c[k]) for k in KINDS)+'\n')
print(json.dumps(dict(occurrences=len(rows),types=len(cnt),by_kind={k:per[k] for k in KINDS}),ensure_ascii=False))
