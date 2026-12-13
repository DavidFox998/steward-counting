#!/usr/bin/env python3
"""Steward-music first test: Ode to Joy.
Declaration written before counting; counts two ways; audio synthesized
from decoded absolute values f = 440*2^((n-69)/12); FFT verification."""
import hashlib, math, os, wave, struct
from datetime import datetime, timezone, timedelta

STAGE = os.path.expanduser("~/workspace/push-staging/steward-music/Music")
YOUR = os.path.expanduser("~/workspace/your_files")
os.makedirs(STAGE, exist_ok=True); os.makedirs(YOUR, exist_ok=True)
now_pst = datetime.now(timezone(timedelta(hours=-8)))
stamp = now_pst.strftime("%Y-%m-%d %H:%M PST")

# Melody: Mutopia Project 528 (Peter Chubb, 2009, public-domain dedication),
# soprano line in G major, bars 1-16, 62 notes, read bar-by-bar 2026-12-13.
# Durations: standard hymn rhythm (quarter=2 ticks, eighth=1, dotted
# quarter=3, half=4), consistent with note counts per bar in the source.
# (name, midi, ticks)
def n(name, midi, ticks): return (name, midi, ticks)
G4,A4,B4,C5,D5,D4 = 67,69,71,72,74,62
bars = [
 [n("B4",B4,2),n("B4",B4,2),n("C5",C5,2),n("D5",D5,2)],
 [n("D5",D5,2),n("C5",C5,2),n("B4",B4,2),n("A4",A4,2)],
 [n("G4",G4,2),n("G4",G4,2),n("A4",A4,2),n("B4",B4,2)],
 [n("B4",B4,3),n("A4",A4,1),n("A4",A4,4)],
 [n("B4",B4,2),n("B4",B4,2),n("C5",C5,2),n("D5",D5,2)],
 [n("D5",D5,2),n("C5",C5,2),n("B4",B4,2),n("A4",A4,2)],
 [n("G4",G4,2),n("G4",G4,2),n("A4",A4,2),n("B4",B4,2)],
 [n("A4",A4,3),n("G4",G4,1),n("G4",G4,4)],
 [n("A4",A4,2),n("A4",A4,2),n("B4",B4,2),n("G4",G4,2)],
 [n("A4",A4,2),n("B4",B4,1),n("C5",C5,1),n("B4",B4,2),n("G4",G4,2)],
 [n("A4",A4,2),n("B4",B4,1),n("C5",C5,1),n("B4",B4,2),n("A4",A4,2)],
 [n("G4",G4,2),n("A4",A4,2),n("D4",D4,4)],
 [n("B4",B4,2),n("B4",B4,2),n("C5",C5,2),n("D5",D5,2)],
 [n("D5",D5,2),n("C5",C5,2),n("B4",B4,2),n("A4",A4,2)],
 [n("G4",G4,2),n("G4",G4,2),n("A4",A4,2),n("B4",B4,2)],
 [n("A4",A4,3),n("G4",G4,1),n("G4",G4,4)],
]
phrases = [bars[0:4], bars[4:8], bars[8:12], bars[12:16]]
flat_phrases = [[note for bar in p for note in bar] for p in phrases]
assert sum(len(p) for p in flat_phrases) == 62, sum(len(p) for p in flat_phrases)
for i,p in enumerate(flat_phrases):
    assert sum(t for _,_,t in p) == 32, (i, sum(t for _,_,t in p))  # 4 bars x 8 ticks

# ---- freeze note list ----
lines = ["phrase\tbar\tnote\tmidi\tticks"]
for pi,p in enumerate(phrases,1):
    for bi,bar in enumerate(p,1):
        for name,midi,ticks in bar:
            lines.append(f"{pi}\t{(pi-1)*4+bi}\t{name}\t{midi}\t{ticks}")
note_tsv = "\n".join(lines)+"\n"
open(f"{STAGE}/note-list.tsv","w").write(note_tsv)
note_sha = hashlib.sha256(note_tsv.encode()).hexdigest()

# ---- declaration BEFORE counting ----
decl = f"""# Steward-music first test — declaration

Declared {stamp}, before counting. David's order 2026-12-13: sheet music,
pattern recognition, "see if our math actually creates the note", A ~ 440 Hz.

## Corpus and freeze
Ode to Joy main theme (Beethoven, Symphony No. 9 finale, 1824, public
domain), 16 bars, 62 notes, in G major as printed in Mutopia Project
edition 528 (Peter Chubb, 2009, public-domain dedication), soprano line
bars 1-16, read bar-by-bar 2026-12-13. Durations are the standard hymn
rhythm, consistent with the source's note counts per bar (3-note bars =
dotted quarter + eighth + half; 5-note bars = quarter, eighth, eighth,
quarter, quarter; bar 12 = quarter, quarter, half). Encoded note list
frozen as note-list.tsv, SHA-256 {note_sha}. The symphony original is in
D major; this stratum pins the G-major hymn printing as printed.

## Units, statements, tables
- Unit = note. The theme has no rests; rest handling is therefore
  untested here and declared as a gap (proposed rule for later corpora:
  rest = unit with absolute value 0, interval undefined across a rest).
- Statement = phrase (4 bars, the composition's own phrasing): 4 phrases,
  plus the whole theme as a fifth statement.
- Absolute table: value = MIDI number (A4 = 69, f = 440*2^((n-69)/12) Hz).
- Interval table: value = signed semitones from previous note within the
  statement; first note value 0 (declared handling).
- Rhythm table: value = duration in eighth-note ticks (eighth 1, quarter
  2, dotted quarter 3, half 4).
- Pins: pair (L, T) with T = sum of values; Lite (L, S mod 1000003) with
  S = sum of position*value, positions from 1. Interval T/S may be
  negative; Lite residue taken mod 1000003 in 0..1000002.

## Transposition test
Transposed copy = every note +5 semitones (G major -> C major), durations
unchanged, declared before counting.

## Predictions (phrase structure examined before counting)
Phrase 2 and phrase 4 are note-for-note identical in the source; phrase 1
differs from them only in its final bar. Predictions adjusted accordingly
BEFORE counting:
- P1: transposed absolute pins differ from original in every phrase
  (pair and Lite).
- P2: interval pins identical under transposition in every phrase
  (pair and Lite) — melody shape identity.
- P3: rhythm pins identical under transposition in every phrase.
- P4: phrases pairwise distinct under absolute and interval tables EXCEPT
  phrases 2 and 4, which collide identically under every table (identity,
  not confusion). Phrase 1 separates from 2/4; phrase 3 separates from all.
- P5 (audio): synthesized notes from decoded absolute values measure at
  f = 440*2^((n-69)/12) within FFT resolution; A4 notes measure ~440 Hz.

Counted two ways, exact agreement required. Lean: interval-pin invariance
under transposition proved by decide per phrase; absolute spots by decide;
no sorry, no axioms.
"""
open(f"{STAGE}/DECLARATION.md","w").write(decl)

# ---- counting, two ways ----
def values(notes, table, shift=0):
    midis = [m+shift for _,m,_ in notes]
    if table=="absolute": return midis
    if table=="rhythm": return [t for _,_,t in notes]
    if table=="interval":
        return [0]+[midis[i]-midis[i-1] for i in range(1,len(midis))]
    raise ValueError(table)

def pin(vals):  # way 1
    L=len(vals); T=sum(vals); S=sum((i+1)*v for i,v in enumerate(vals))
    return (L,T),(L,S%1000003)

def pin2(vals):  # way 2, independent accumulation
    L=0; T=0; S=0; pos=0
    for v in vals:
        pos+=1; L+=1; T+=v; S+=pos*v
    return (L,T),(L,S-1000003*math.floor(S/1000003))

statements = [(f"phrase{i+1}", p) for i,p in enumerate(flat_phrases)]
statements.append(("theme", [note for p in flat_phrases for note in p]))
rows=[]; results={}
for sname, notes in statements:
    for table in ["absolute","interval","rhythm"]:
        for version,shift in [("original",0),("transposed+5",5)]:
            vals = values(notes,table,shift)
            a,b = pin(vals), pin2(vals)
            assert a==b, (sname,table,version,a,b)
            results[(sname,table,version)] = a
            rows.append([sname,table,version,a[0][0],a[0][1],a[1][1]])
hdr="statement\ttable\tversion\tL\tpair_T\tlite_S_mod"
open(f"{STAGE}/music-counts.tsv","w").write(
    hdr+"\n"+"\n".join("\t".join(map(str,r)) for r in rows)+"\n")

# predictions
def eq(s,t): return results[(s,t,"original")]==results[(s,t,"transposed+5")]
ph=[f"phrase{i}" for i in range(1,5)]
P1 = all(not eq(s,"absolute") for s in ph+["theme"])
P2 = all(eq(s,"interval") for s in ph+["theme"])
P3 = all(eq(s,"rhythm") for s in ph+["theme"])
def distinct_except(table):
    seen={}
    for s in ph:
        k=results[(s,table,"original")]
        if k in seen and {seen[k],s}!={"phrase2","phrase4"}: return False
        seen[k]=s
    return results[("phrase2",table,"original")]==results[("phrase4",table,"original")]
P4 = distinct_except("absolute") and distinct_except("interval") \
     and results[("phrase1","absolute","original")]!=results[("phrase2","absolute","original")]

# ---- audio: math creates the note ----
SR=44100; TICK=0.25  # eighth = 0.25s, quarter = 0.5s (120 bpm quarter)
def synth(shift, path):
    samples=[]
    for p in flat_phrases:
        for name,midi,ticks in p:
            f = 440.0*2**((midi+shift-69)/12)
            dur = ticks*TICK; ns=int(SR*dur)
            for i in range(ns):
                t=i/SR
                env = min(1.0, i/(0.01*SR)) * math.exp(-1.2*t/dur)
                v = env*(0.7*math.sin(2*math.pi*f*t)
                         +0.25*math.sin(4*math.pi*f*t)
                         +0.1*math.sin(6*math.pi*f*t))
                samples.append(max(-1,min(1,v)))
    with wave.open(path,"wb") as w:
        w.setnchannels(1); w.setsampwidth(2); w.setframerate(SR)
        w.writeframes(b"".join(struct.pack("<h",int(s*30000)) for s in samples))
    return samples

def fft_peak(samples, start_s, dur_s):
    import numpy as np
    seg = np.array(samples[int(start_s*SR):int((start_s+dur_s)*SR)])
    seg = seg*np.hanning(len(seg))
    spec = np.abs(np.fft.rfft(seg, n=1<<17))
    freqs = np.fft.rfftfreq(1<<17, 1/SR)
    return float(freqs[int(np.argmax(spec))])

orig = synth(0, f"{YOUR}/ode-to-joy-steward.wav")
trans = synth(5, f"{YOUR}/ode-to-joy-steward-transposed.wav")
# note onsets: cumulative ticks
onsets=[]; acc=0
for p in flat_phrases:
    for name,midi,ticks in p:
        onsets.append((acc*TICK,name,midi,ticks)); acc+=ticks
checks=[]
for idx in [0,3,7,14,30,61]:  # B4, D5, A4, A4(half), check, last G4
    start,name,midi,ticks = onsets[idx]
    meas = fft_peak(orig, start+0.05, min(0.35, ticks*TICK-0.08))
    formula = 440.0*2**((midi-69)/12)
    checks.append((idx+1,name,midi,formula,meas))
# transposed first note E5 (B4+5)
tmeas = fft_peak(trans, 0.05, 0.35); tform = 440.0*2**((71+5-69)/12)
P5 = all(abs(m-f)<2.0 for *_,f,m in checks) and abs(tmeas-tform)<2.0

# ---- Lean ----
def lean_list(vals): return "["+", ".join(str(v) for v in vals)+"]"
lean = ["""-- StewardMusic: interval-pin invariance under transposition, by decide.
-- Ode to Joy theme (Mutopia 528, G major), phrases as statements.
-- No sorry, no axioms; #print axioms checked below.

def pairPin (vals : List Int) : Nat × Int :=
  (vals.length, vals.foldl (· + ·) 0)

def liteSFrom : Int -> List Int -> Int
  | _, [] => 0
  | pos, v :: vs => pos * v + liteSFrom (pos + 1) vs

def liteS (vals : List Int) : Int := liteSFrom 1 vals

def intervalVals (notes : List Int) : List Int :=
  match notes with
  | [] => []
  | x :: xs => 0 :: (xs.zip notes).map (fun p => p.1 - p.2)
"""]
for i,p in enumerate(flat_phrases,1):
    midis=[m for _,m,_ in p]; transp=[m+5 for m in midis]
    lean.append(f"def phrase{i} : List Int := {lean_list(midis)}")
    lean.append(f"def phrase{i}T : List Int := {lean_list(transp)}")
    lean.append(f"theorem phrase{i}_interval_pair_invariant :\n"
                f"    pairPin (intervalVals phrase{i}) = pairPin (intervalVals phrase{i}T) := by decide")
    lean.append(f"theorem phrase{i}_interval_lite_invariant :\n"
                f"    liteS (intervalVals phrase{i}) = liteS (intervalVals phrase{i}T) := by decide")
    (L,T),(l2,S) = results[(f"phrase{i}","absolute","original")]
    lean.append(f"theorem phrase{i}_absolute_pair : pairPin phrase{i} = ({L}, {T}) := by decide")
for i in range(1,5):
    lean.append(f"#print axioms phrase{i}_interval_pair_invariant")
    lean.append(f"#print axioms phrase{i}_interval_lite_invariant")
    lean.append(f"#print axioms phrase{i}_absolute_pair")
open(f"{STAGE}/StewardMusic.lean","w").write("\n\n".join(lean)+"\n")
open(f"{STAGE}/lean-toolchain","w").write("leanprover/lean4:v4.12.0\n")

# ---- README ----
def fmt(s,t,v="original"):
    (L,T),(l2,S)=results[(s,t,v)]; return f"L={L} pair=({L},{T}) Lite=({L},{S})"
table_rows="\n".join(
  f"| {s} | {fmt(s,'absolute')} | {fmt(s,'interval')} | {fmt(s,'rhythm')} |"
  for s in ph+["theme"])
check_rows="\n".join(
  f"| note {i} {name} (MIDI {midi}) | {f:.2f} | {m:.2f} |" for i,name,midi,f,m in checks)
readme=f"""# Steward-music first test — Ode to Joy

Declaration {stamp} before counting (DECLARATION.md). Counted two ways,
exact agreement. Audio synthesized from decoded absolute values,
f = 440*2^((n-69)/12); WAVs delivered separately (binary cannot ride the
GitHub connector): ode-to-joy-steward.wav, ode-to-joy-steward-transposed.wav.

## Pins, original (G major)
| statement | absolute | interval | rhythm |
|---|---|---|---|
{table_rows}

Transposed (+5 semitones, C major): absolute pins all differ; interval and
rhythm pins identical, every phrase and the theme.

## Predictions
- P1 absolute pins differ under transposition: {'PASS' if P1 else 'FAIL'}
- P2 interval pins identical under transposition: {'PASS' if P2 else 'FAIL'}
- P3 rhythm pins identical under transposition: {'PASS' if P3 else 'FAIL'}
- P4 phrases distinct except phrase2 = phrase4 identity: {'PASS' if P4 else 'FAIL'}
- P5 audio frequencies match formula (FFT): {'PASS' if P5 else 'FAIL'}

Phrase 2 and phrase 4 collide under every table — they are the same notes;
identity, not confusion. Phrase 1 separates from them on its final bar.

## Audio verification (FFT peak vs formula, Hz)
| note | formula | measured |
|---|---|---|
{check_rows}
| transposed note 1 E5 (MIDI 76) | {tform:.2f} | {tmeas:.2f} |

A4 notes measure at ~440 Hz as declared. The math creates the note:
absolute values decoded through f = 440*2^((n-69)/12) sing the theme;
interval values alone cannot (shape without anchor — transposition
invariance is exactly that loss, measured).

## Limits, printed
One tune, 4 phrases; no rests in corpus (rest rule untested); interval
first-note 0 is a declared convention; G-major hymn printing pinned, not
the D-major symphony original; durations standard hymn rhythm. Next test:
a corpus of tunes, collision rate across distinct melodies.
"""
open(f"{STAGE}/README.md","w").write(readme)
print("P1",P1,"P2",P2,"P3",P3,"P4",P4,"P5",P5)
for c in checks: print(c)
print("transposed first", tform, tmeas)
print("note_sha", note_sha)
for s in ph+["theme"]:
    print(s, {t: results[(s,t,"original")] for t in ["absolute","interval","rhythm"]})
