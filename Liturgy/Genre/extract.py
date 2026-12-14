import json,re,collections
# Declared primary genre partition, Gunkel/Westermann tradition-labeled, contested assignments noted in RESULTS.
G={
'lament':[3,5,6,7,10,12,13,17,22,25,26,28,31,35,38,39,41,42,43,44,51,52,54,55,56,57,58,59,60,61,63,64,69,70,71,74,77,79,80,83,85,86,88,90,94,102,109,120,123,126,129,130,137,140,141,142,143],
'thanksgiving':[9,30,32,34,40,66,75,92,107,116,118,124,138],
'hymn':[8,24,29,33,46,47,48,50,65,67,68,76,81,87,93,95,96,97,98,99,100,103,104,105,106,108,111,113,114,115,117,122,134,135,136,139,145,146,147,148,149,150],
'wisdom':[1,14,15,19,36,37,49,53,73,78,112,119,127,128,133],
'royal':[2,18,20,21,45,72,89,101,110,132,144],
'trust':[4,11,16,23,27,62,84,91,121,125,131],
'other':[82],
}
allp=[p for v in G.values() for p in v]
assert sorted(allp)==list(range(1,151)), (sorted(set(range(1,151))-set(allp)),[x for x,c in collections.Counter(allp).items() if c>1])
books=[(1,41),(42,72),(73,89),(90,106),(107,150)]
def book(p): return next(i for i,(a,b) in enumerate(books) if a<=p<=b)
census=json.load(open('/home/hatch/workspace/push-staging/divine-names/Liturgy/DivineNames/census.json'))
keys=census['keys']; per=census['per_psalm']
src=open('/home/hatch/workspace/push-staging/contrafactum-census/PsalterKernel/StewardPsalterKernel.lean').read()
tunes={}
for m in re.finditer(r'def psalm(\d+) : Tune := \[(.*?)\]\n',src):
    tunes[int(m.group(1))]=[(int(a),int(b)) for a,b in re.findall(r'\((-?\d+), (\d+)\)',m.group(2))]
assert len(tunes)==150
def meter(t):
    out=[];c=0
    for _,d in t:
        c+=1
        if d>=8: out.append(c);c=0
    if c: out.append(c)
    return tuple(out)
meters={n:meter(t) for n,t in tunes.items()}
rows={}
for g,ps in G.items():
    names=[sum(per[str(p)][i] for p in ps) for i in range(len(keys))]
    rows[g]={'n':len(ps),'books':[sum(1 for p in ps if book(p)==i) for i in range(5)],
      'names':dict(zip(keys,names)),'distinct_meters':len(set(meters[p] for p in ps)),
      'shared_meter_psalms':len(ps)-len(set(meters[p] for p in ps)),
      'notes':sum(len(tunes[p]) for p in ps)}
    print(g,rows[g])
json.dump({'genres':G,'rows':rows},open('/home/hatch/workspace/push-staging/genre/Liturgy/Genre/genre.json','w'),indent=1)
# Lean
def lst(ps): return '['+', '.join(map(str,ps))+']'
lean=f"""/-
Genre census of the Psalter — declaration before counting (2026-12-13, David order).
TRADITION, LABELED: primary genre per psalm below follows the received
Gunkel/Westermann form-critical tradition, declared as a partition (each psalm
exactly one primary genre). Genre assignment is scholarly tradition, NOT proved
by this kernel; contested psalms (e.g. 14/53 wisdom vs lament, 18 royal vs
thanksgiving, 89 royal vs lament, 106/108/139 hymn) take the declared primary
and the contest is printed in RESULTS.md. Theorems are only about where the
declared lists fall against structure already proved in this series: five books
(Liturgy b7eb11de), divine-name census (cc95dd02), Genevan meter signatures
(43a9bca6, phrase-length vector, phrase ends on long note ticks >= 8).
Royal list is the same declared list as Liturgy. Enthronement [47,93,96,97,98,99]
is a secondary tag inside hymn here, not a primary genre.
Prover limit: placement/counts of declared lists over declared extracted data;
no theorem proves genre, date, authorship, or historical use.
No axiom, no sorry. The kernel decides.
-/
def lament : List Nat := {lst(G['lament'])}
def thanksgiving : List Nat := {lst(G['thanksgiving'])}
def hymn : List Nat := {lst(G['hymn'])}
def wisdom : List Nat := {lst(G['wisdom'])}
def royal : List Nat := {lst(G['royal'])}
def trust : List Nat := {lst(G['trust'])}
def other : List Nat := {lst(G['other'])}
def genres : List (List Nat) := [lament, thanksgiving, hymn, wisdom, royal, trust, other]
/-- Per-genre counts by book I..V, order as `genres`. -/
def byBook : List (List Nat) := {lst([r['books'] for r in rows.values()]).replace("'",'')}
"""
# fix byBook formatting manually
lean=lean.split('/-- Per-genre')[0]+"/-- Per-genre counts by book I..V, order as `genres`. -/\ndef byBook : List (List Nat) := ["+", ".join(lst(r['books']) for r in rows.values())+"]\n"
lean+=f"""/-- Per-genre divine-name totals [YHWH, Elohim, Adonai, El, Yah], order as `genres`
    (DivineNames census cc95dd02, lemma counts). -/
def nameTotals : List (List Nat) := ["""+", ".join(lst([r['names'][k] for k in ['YHWH','Elohim','Adonai','El','Yah']]) for r in rows.values())+"""]
/-- Per-genre distinct Genevan meter signatures, order as `genres` (43a9bca6 definition). -/
def distinctMeters : List Nat := """+lst([r['distinct_meters'] for r in rows.values()])+"""
theorem genre_counts : genres.map List.length = """+lst([r['n'] for r in rows.values()])+""" := by decide
theorem partition_total : (genres.map List.length).foldl (·+·) 0 = 150 := by decide
theorem partition_nodup : (lament ++ thanksgiving ++ hymn ++ wisdom ++ royal ++ trust ++ other).Nodup := by decide
theorem byBook_row_sums : byBook.map (fun r => r.foldl (·+·) 0) = genres.map List.length := by decide
theorem byBook_col_sums : [0,1,2,3,4].map (fun i => (byBook.map (fun r => r.getD i 0)).foldl (·+·) 0) = [41,31,17,17,44] := by decide
theorem yhwh_total : (nameTotals.map (fun r => r.getD 0 0)).foldl (·+·) 0 = 687 := by decide
theorem elohim_total : (nameTotals.map (fun r => r.getD 1 0)).foldl (·+·) 0 = 362 := by decide
theorem distinct_meters_declared : distinctMeters = """+lst([r['distinct_meters'] for r in rows.values()])+""" := by decide
#print axioms partition_nodup
#print axioms yhwh_total
"""
open('/home/hatch/workspace/push-staging/genre/Liturgy/Genre/Genre.lean','w').write(lean)
print('ok')
