import wave, numpy as np, json, collections, math
w=wave.open('/home/hatch/workspace/abun-work/abun.wav'); sr=w.getframerate(); n=w.getnframes()
x=np.frombuffer(w.readframes(n),dtype=np.int16).astype(float)/32768
print(sr,len(x)/sr, np.sqrt((x**2).mean()))
W,H=2048,256
frames=[]
for s in range(0,len(x)-W,H):
    seg=x[s:s+W]*np.hanning(W); rms=np.sqrt((seg**2).mean())
    ac=np.correlate(seg,seg,'full')[W-1:]; ac/= (ac[0]+1e-12)
    lo,hi=int(sr/400),int(sr/75)
    lag=lo+np.argmax(ac[lo:hi]); clarity=ac[lag]
    # parabolic interp
    if 0<lag<len(ac)-1:
        d=0.5*(ac[lag-1]-ac[lag+1])/(ac[lag-1]-2*ac[lag]+ac[lag+1]+1e-12); lag2=lag+d
    else: lag2=lag
    lag2=max(lo,min(hi,lag2)); f=sr/lag2; midi=69+12*math.log2(f/440)
    frames.append((s/sr,rms,clarity,f,midi))
# voiced: rms and clarity thresholds adaptive
rmss=np.array([f[1] for f in frames]); print('rms pct',np.percentile(rmss,[10,50,90,99]))
voiced=[f for f in frames if f[1]>0.02 and f[2]>0.55]
print('voiced frames',len(voiced),'/',len(frames))
midis=np.array([f[4] for f in voiced]); print('midi pct',np.percentile(midis,[1,5,25,50,75,95,99]))
print('rounded hist',collections.Counter(np.round(midis).astype(int)).most_common())
# median filter midi over voiced sequence in time (fill unvoiced as nan)
seq=[]
for t,rms,cl,f,m in frames:
    seq.append(m if (rms>0.02 and cl>0.55) else np.nan)
seq=np.array(seq,float)
med=np.copy(seq)
for i in range(len(seq)):
    win=seq[max(0,i-2):i+3]; win=win[~np.isnan(win)]
    if len(win)>=3: med[i]=np.median(win)
# segments of rounded midi, merge gaps <=3 frames, min dur 0.12s
segs=[]; i=0
while i<len(med):
    if np.isnan(med[i]): i+=1; continue
    j=i; note=round(med[i])
    gap=0
    while j+1<len(med):
        nxt=med[j+1]
        if np.isnan(nxt):
            gap+=1
            if gap>3: break
        elif round(nxt)==note: gap=0
        else: break
        j+=1
    dur=(j-i+1)*H/sr
    if dur>=0.12:
        vals=med[i:j+1]; vals=vals[~np.isnan(vals)]
        segs.append(dict(start=round(i*H/sr,2),end=round((j+1)*H/sr,2),dur=round(dur,2),midi=int(note),median=round(float(np.median(vals)),2)))
    i=j+1
# merge adjacent same midi separated <0.25s
merged=[]
for s in segs:
    if merged and merged[-1]['midi']==s['midi'] and s['start']-merged[-1]['end']<0.25:
        merged[-1]['end']=s['end']; merged[-1]['dur']=round(s['end']-merged[-1]['start'],2)
    else: merged.append(dict(s))
for s in merged: print(s)
print('notes',len(merged),'pitch set',sorted(set(s['midi'] for s in merged)))
print('dur-weighted hist',collections.Counter({k:round(sum(s['dur'] for s in merged if s['midi']==k),1) for k in sorted(set(s['midi'] for s in merged))}))
json.dump(merged,open('/home/hatch/workspace/abun-work/segments.json','w'),indent=1)
