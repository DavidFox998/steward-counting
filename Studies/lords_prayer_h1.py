import math
greek="ουτως ουν προσευχεσθε υμεις πατερ ημων ο εν τοις ουρανοις αγιασθητω το ονομα σου ελθετω η βασιλεια σου γενηθητω το θελημα σου ως εν ουρανω και επι γης τον αρτον ημων τον επιουσιον δος ημιν σημερον και αφες ημιν τα οφειληματα ημων ως και ημεις αφηκαμεν τοις οφειλεταις ημων και μη εισενεγκης ημας εις πειρασμον αλλα ρυσαι ημας απο του πονηρου".split()
nasb="pray then in this way our father who is in heaven hallowed be your name your kingdom come your will be done on earth as it is in heaven give us this day our daily bread and forgive us our debts as we also have forgiven our debtors and do not lead us into temptation but deliver us from evil".split()
g=[i+1 for i,w in enumerate(greek) if w in {"σου","ημων","ημιν","ημας","ημεις"}]
n=[i+1 for i,w in enumerate(nasb) if w in {"your","our","us","we"}]
print("g",g); print("n",n)
print("norms2",len(g),len(n),"inner",len(set(g)&set(n)),"cos",len(set(g)&set(n))/math.sqrt(len(g)*len(n)),"dist2",len(set(g)^set(n)))
for name,v in [("g",g),("n",n)]: print(name,"hinge",[sum(p<31 for p in v),sum(p==31 for p in v),sum(p>31 for p in v)])
# one-flip: toggle one coordinate of g in span 6..58
from collections import Counter
c=Counter(); inside=0
for p in range(6,59):
    a=[x for x in g if x!=p] if p in g else g+[p]
    cos=len(set(a)&set(n))/math.sqrt(len(a)*len(n))
    c[round(cos,6)]+=1; inside+= 0.45<=cos<=0.55
print("one-flip cosine distribution",dict(sorted(c.items())),"in [0.45,0.55]:",inside,"/53")
