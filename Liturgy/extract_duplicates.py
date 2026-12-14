# Declaration: WLC freeze f8ca52eb (same as Acrostics/Liturgy), MT verse numbering,
# consonantal tokens as extracted in superscriptions-work/verses.json.
# Grain declared (audit c0c99561): maqqef-split tokens (verses.json splits
# maqqef-joined words); counts are at this grain, not word grain.
# Ps 14/53: drop title tokens only — Ps 14:1 title = first 2 tokens
# (למנצח לדוד), remainder is content; Ps 53:1 is pure title, dropped whole.
# Audit correction: published 60/72 LCS 46 dropped Ps 14:1 content.
# Duplicates measured by exact token LCS; verse scan = exact verse-string identity,
# >=4 tokens, cross-psalm. Selah = token סלה. Refrains = declared strings below.
import json, collections
ps=json.load(open('/home/hatch/workspace/superscriptions-work/verses.json'))
def toks(n,a=1,b=None): return [t for v in ps[str(n)][a-1:b] for t in v.split()]
def lcs(a,b):
    dp=[0]*(len(b)+1)
    for x in a:
        prev=0
        for j,y in enumerate(b,1):
            cur=dp[j]; dp[j]=prev+1 if x==y else max(dp[j],dp[j-1]); prev=cur
    return dp[-1]
pairs=[("Ps14/Ps53",toks(14)[2:],toks(53,2)),("Ps40:14-18/Ps70:2-6",toks(40,14),toks(70,2)),
       ("Ps57:8-12+Ps60:7-14/Ps108:2-14",toks(57,8)+toks(60,7),toks(108,2))]
out={"pairs":[{"name":n,"lenA":len(a),"lenB":len(b),"lcs":lcs(a,b)} for n,a,b in pairs]}
d=collections.defaultdict(list)
for n in range(1,151):
    for i,v in enumerate(ps[str(n)],1):
        if len(v.split())>=4: d[v].append([n,i])
out["exact_dup_verses"]=[{"locs":l,"text":v} for v,l in d.items() if len(l)>1 and len(set(x[0] for x in l))>1]
sel=[[n,i] for n in range(1,151) for i,v in enumerate(ps[str(n)],1) if 'סלה' in v.split()]
out["selah"]=sel
books=[(1,41),(42,72),(73,89),(90,106),(107,150)]
out["selah_by_book"]=[sum(1 for n,_ in sel if lo<=n<=hi) for lo,hi in books]
def find(sub,ns): return [[n,i] for n in ns for i,v in enumerate(ps[str(n)],1) if sub in v]
out["refrains"]={
 "42/43 exact final":find("מה תשתוחחי נפשי ומה תהמי",[42,43]),
 "46 exact":find("יהוה צבאות עמנו משגב לנו אלהי יעקב סלה",[46]),
 "57 near (contains)":find("רומה על",[57]),
 "107 thanksgiving":find("יודו ליהוה חסדו ונפלאותיו לבני אדם",[107]),
 "136 refrain":find("חסדו",[136])}
print(json.dumps(out,ensure_ascii=False,indent=1))
json.dump(out,open('/home/hatch/workspace/push-staging/liturgy-dup/Liturgy/duplicates.json','w'),ensure_ascii=False,indent=1)
