import math, random, statistics
from collections import Counter
greek_v=[["ουτως","ουν","προσευχεσθε","υμεις","πατερ","ημων","ο","εν","τοις","ουρανοις","αγιασθητω","το","ονομα","σου"],["ελθετω","η","βασιλεια","σου","γενηθητω","το","θελημα","σου","ως","εν","ουρανω","και","επι","γης"],["τον","αρτον","ημων","τον","επιουσιον","δος","ημιν","σημερον"],["και","αφες","ημιν","τα","οφειληματα","ημων","ως","και","ημεις","αφηκαμεν","τοις","οφειλεταις","ημων"],["και","μη","εισενεγκης","ημας","εις","πειρασμον","αλλα","ρυσαι","ημας","απο","του","πονηρου"]]
nasb_v=[["pray","then","in","this","way","our","father","who","is","in","heaven","hallowed","be","your","name"],["your","kingdom","come","your","will","be","done","on","earth","as","it","is","in","heaven"],["give","us","this","day","our","daily","bread"],["and","forgive","us","our","debts","as","we","also","have","forgiven","our","debtors"],["and","do","not","lead","us","into","temptation","but","deliver","us","from","evil"]]
def analyze(name,vs,thou,us):
    words=[w for v in vs for w in v]; N=len(words)
    thou_pos=[i+1 for i,w in enumerate(words) if w in thou]
    us_pos=[i+1 for i,w in enumerate(words) if w in us]
    marks=sorted(thou_pos+us_pos)
    print(name,"N",N,"letters",sum(map(len,words)),"meanlen",sum(map(len,words))/N)
    print(" thou",thou_pos,"us",us_pos,"marks",marks)
    print(" COM thou",statistics.mean(thou_pos),"us",statistics.mean(us_pos),"sep",statistics.mean(us_pos)-statistics.mean(thou_pos),"sep/N",(statistics.mean(us_pos)-statistics.mean(thou_pos))/N)
    scales=[1,2,4,8,16,32]
    def box(pos,s): return len({(p-1)//s for p in pos})
    counts=[box(marks,s) for s in scales]
    print(" box marks",list(zip(scales,counts)))
    # slope log N vs log(1/s)
    xs=[math.log(1/s) for s in scales]; ys=[math.log(c) for c in counts]
    mx,my=statistics.mean(xs),statistics.mean(ys)
    slope=sum((x-mx)*(y-my) for x,y in zip(xs,ys))/sum((x-mx)**2 for x in xs)
    print("  boxdim slope all scales",slope)
    for lo,hi in [(0,4),(1,5),(0,3)]:
        xs2,ys2=xs[lo:hi+1],ys[lo:hi+1]; mx,my=statistics.mean(xs2),statistics.mean(ys2)
        print("   scales",scales[lo:hi+1],"slope",sum((x-mx)*(y-my) for x,y in zip(xs2,ys2))/sum((x-mx)**2 for x in xs2))
    random.seed(1419); sh=[]
    for _ in range(2000):
        pos=sorted(random.sample(range(1,N+1),len(marks)))
        c=[box(pos,s) for s in scales]; ys=[math.log(x) for x in c]; my=statistics.mean(ys)
        sh.append(sum((x-mx)*(y-my) for x,y in zip(xs,ys))/sum((x-mx)**2 for x in xs))
    sh.sort(); print("  shuffle slope mean",statistics.mean(sh),"p5",sh[100],"p95",sh[1900],"frac>=obs",sum(s>=slope for s in sh)/len(sh))
    # word length stats
    lens=[len(w) for w in words]
    print(" len dist",sorted(Counter(lens).items()),"sd",statistics.pstdev(lens),"max",max(lens))
    c=Counter(words); print(" types",len(c),"hapax",sum(1 for v in c.values() if v==1),"TTR",len(c)/N)
    ent=-sum((v/N)*math.log2(v/N) for v in c.values()); print(" entropy bits/word",ent,"maxlog2types",math.log2(len(c)))
    # gaps between marks
    gaps=[b-a for a,b in zip(marks,marks[1:])]; print(" mark gaps",gaps,"mean",statistics.mean(gaps))
    # cumulative letters scaling: letters in first half vs second
    print(" verse letters",[sum(map(len,v)) for v in vs])
    return words
analyze("GREEK",greek_v,{"σου"},{"ημων","ημιν","ημας","ημεις"})
analyze("NASB",nasb_v,{"your"},{"our","us","we"})

print("\nEXTRA")
for name,vs,pet in [("G",greek_v,["αγιασθητω","ελθετω","γενηθητω","δος","αφες","εισενεγκης","ρυσαι"]),("N",nasb_v,["hallowed","come","done","give","forgive","lead","deliver"])]:
    w=[x for v in vs for x in v]
    print(name,"petition pos",[w.index(p)+1 for p in pet],"gaps",[b-a for a,b in zip([w.index(p)+1 for p in pet],[w.index(p)+1 for p in pet][1:])])
    lens=[len(x) for x in w]; pos=list(range(1,len(w)+1))
    print(name,"corr len~pos",statistics.correlation(pos,lens))
    # halves letters
    h=len(w)//2; print(name,"letters first30/31",sum(lens[:30]),sum(lens[30:]))
    # distinct in sliding windows scale
    for s in [5,10,20,30]:
        ttrs=[len(set(w[i:i+s]))/s for i in range(len(w)-s+1)]
        print(name,"window",s,"meanTTR",round(statistics.mean(ttrs),4))
