#!/usr/bin/env python3
"""Psalms multidimensional steward test. Declaration: DECLARATION.md
(2026-12-13 01:25 PST, before counting). Counts pair/Lite pins for
text / interval / rhythm / absolute tables + joint pin, two ways;
synthesizes Psalm 23 tune WAV and FFT-checks frequencies; emits Lean."""
import json, math, re, struct, unicodedata, wave, hashlib, os

MOD = 1000003
WORK = os.path.expanduser('~/workspace/psalms-work')
OUT = os.path.dirname(os.path.abspath(__file__))

# ---- frozen texts (French, Marot/Beza, PD; see DECLARATION.md) ----
TEXTS = {
 'A_ps23_st1': """Mon Dieu me paist soubs sa puissance haulte,
C'est mon berger, de rien je n'auray faulte.
En tect bien seur, joignant les beaulx herbages,
Coucher me faict, me meine aux clairs rivages,
Traicte ma vie en doulceur treshumaine,
Et pour son Nom, par droicts sentiers me meine""",
 'B_ps23_st2': """Si seurement, que quand au val viendroye
D'umbre de mort, rien de mal ne craindroye,
Car avec moy tu es à chascune heure:
Puis ta houlette, et conduicte m'asseure.
Tu enrichys de vivres necessaires
Ma table, aux yeulx de touts mes adversaires.""",
 'C_ps36_st1': """Du malin le meschant vouloir
Parle en mon cœur, et me fait voir,
Qu'il n'a de Dieu la crainte:
Car tant se plaist en son erreur,
Que l'avoir en haine et horreur
C'est bien force et contrainte.
Son parler est nuisant et fin:
Doctrine va fuyant, à fin
De jamais bien ne faire:
Songe en son lict meschanceté,
Au chemin tors est arresté,
A nul mal n'est contraire.""",
 'D_ps68_st1': """Que Dieu se monstre seulement
Et on verra soudainement
Abandonner la place
Le camp des ennemis espars
Et ses haineux de toutes parts
Fuir devant sa face.
Dieu les fera tous s'enfuir
Ainsi qu'on voit s'esvanouir
Un amas de fumée
Comme la cire auprès du feu
Ainsi des meschans devant Dieu
La force est consumée.""",
}

# ---- frozen Psalm 23 tune (eye-transcribed, see freeze-notes) ----
PS23_LINES = [
 [(66,2),(67,1),(67,1),(62,2),(62,2),(64,1),(66,1),(67,1),(66,1),(64,2),(64,3)],
 [(71,2),(69,2),(67,2),(66,2),(62,2),(64,1),(66,1),(67,1),(66,1),(64,2),(64,3)],
 [(71,2),(74,1),(74,1),(66,2),(69,2),(71,1),(69,1),(67,1),(66,1),(64,2),(59,1)],
 [(66,1),(66,1),(64,1),(62,2),(62,2),(64,1),(62,1),(64,1),(66,1),(67,2),(66,3)],
 [(71,2),(69,1),(67,1),(66,2),(62,2),(64,1),(66,1),(67,1),(66,1),(64,2),(59,3)],
 [(71,2),(69,1),(67,1),(66,2),(64,2),(62,1),(66,1),(69,1),(67,1),(66,2),(64,4)],
]
PS23 = [n for line in PS23_LINES for n in line]

# ---- Goudimel tenor tinyNotation ----
def parse_tiny(s):
    """Return (notes [(midi,ticks)], rests). Suffix 1=8, 2=4, none=2 ticks, dot x1.5."""
    base = {'c':0,'d':2,'e':4,'f':5,'g':7,'a':9,'b':11}
    notes, rests = [], 0
    for tok in s.split():
        if tok.startswith('r'):
            rests += 1
            continue
        m = re.fullmatch(r"([a-gA-G])([#\-]*)('*)([12]?)(\.?)", tok)
        if not m:
            raise ValueError('bad token ' + tok)
        letter, acc, primes, dur, dot = m.groups()
        octave = 4 if letter.islower() else 3
        octave += len(primes)
        midi = 12*(octave+1) + base[letter.lower()]
        midi += acc.count('#') - acc.count('-')
        ticks = {'1':8, '2':4, '':2}[dur]
        if dot:
            ticks = ticks*3//2
        notes.append((midi, ticks))
    return notes, rests

data = json.load(open(os.path.join(WORK, 'goudimel.json')))
tenor = {}
for n in (36, 68, 98, 118):
    e = [x for x in data if x['psalm_number'] == n][0]
    tenor[n] = parse_tiny(e['tenor'])

# ---- tables ----
def word_values(text):
    t = unicodedata.normalize('NFKD', text.lower().replace('œ', 'oe'))
    t = ''.join(c for c in t if not unicodedata.combining(c))
    words = re.findall(r"[a-z]+", t)
    return [sum(ord(c)-96 for c in w) for w in words], words

def interval_values(notes):
    return [0] + [notes[i][0]-notes[i-1][0] for i in range(1, len(notes))]

def pin(vals):
    L = len(vals); T = sum(vals)
    S = sum((i+1)*v for i, v in enumerate(vals)) % MOD
    return (L, T), (L, S)

def pin2(vals):  # independent recount
    L = 0; T = 0; S = 0
    for i, v in enumerate(vals):
        L += 1; T += v; S = (S + (i+1)*v) % MOD
    return (L, T), (L, S)

items = {}
for key, psalm_notes in [('A_ps23_st1', PS23), ('B_ps23_st2', PS23),
                         ('C_ps36_st1', tenor[36][0]), ('D_ps68_st1', tenor[68][0])]:
    wv, words = word_values(TEXTS[key])
    items[key] = {
        'text': wv, 'words': words,
        'interval': interval_values(psalm_notes),
        'rhythm': [t for _, t in psalm_notes],
        'absolute': [m for m, _ in psalm_notes],
        'notes': psalm_notes,
    }
items['E_ps98_tune'] = {'interval': interval_values(tenor[98][0]),
                        'rhythm': [t for _, t in tenor[98][0]],
                        'absolute': [m for m, _ in tenor[98][0]], 'notes': tenor[98][0]}
items['E_ps118_tune'] = {'interval': interval_values(tenor[118][0]),
                         'rhythm': [t for _, t in tenor[118][0]],
                         'absolute': [m for m, _ in tenor[118][0]], 'notes': tenor[118][0]}
transposed = [(m+5, t) for m, t in PS23]
items['F_ps23_transposed'] = {'interval': interval_values(transposed),
                              'rhythm': [t for _, t in transposed],
                              'absolute': [m for m, _ in transposed], 'notes': transposed}

results = {}
rows = []
for key, it in items.items():
    results[key] = {}
    for table in ('text', 'interval', 'rhythm', 'absolute'):
        if table not in it:
            continue
        p, l = pin(it[table]); p2, l2 = pin2(it[table])
        assert (p, l) == (p2, l2), (key, table)
        results[key][table] = {'pair': p, 'lite': l}
        rows.append([key, table, p[0], p[1], l[1]])
    if 'text' in it:
        results[key]['joint_lite'] = tuple(results[key][t]['lite'] for t in ('text', 'interval', 'rhythm'))
        results[key]['joint_pair'] = tuple(results[key][t]['pair'] for t in ('text', 'interval', 'rhythm'))

def lite(k, t): return results[k][t]['lite']
def pair(k, t): return results[k][t]['pair']
A, B, C, D = 'A_ps23_st1', 'B_ps23_st2', 'C_ps36_st1', 'D_ps68_st1'
pred = {}
pred['P1'] = len({lite(k, 'text') for k in (A, B, C, D)}) == 4
pred['P2'] = lite(A,'interval') == lite(B,'interval') and lite(C,'interval') == lite(D,'interval') \
             and lite(A,'interval') != lite(C,'interval')
pred['P3'] = lite(A,'rhythm') == lite(B,'rhythm') and lite(C,'rhythm') == lite(D,'rhythm')
pred['P4'] = len({results[k]['joint_lite'] for k in (A, B, C, D)}) == 4
pred['P5'] = lite('E_ps98_tune','interval') != lite('E_ps118_tune','interval')
pred['P6'] = lite('F_ps23_transposed','interval') == lite(A,'interval') \
             and lite('F_ps23_transposed','rhythm') == lite(A,'rhythm') \
             and lite('F_ps23_transposed','absolute') != lite(A,'absolute')

# ---- audio: Psalm 23 tune, quarter = 0.45 s, sine + harmonics ----
SR = 44100; Q = 0.45
def synth(notes, path):
    samples = []
    for midi, ticks in notes:
        f = 440.0 * 2**((midi-69)/12)
        dur = ticks * Q
        n = int(SR * dur)
        for i in range(n):
            t = i / SR
            env = min(1.0, i/(0.02*SR)) * math.exp(-1.2*t/dur)
            v = (math.sin(2*math.pi*f*t) + 0.4*math.sin(4*math.pi*f*t)
                 + 0.15*math.sin(6*math.pi*f*t)) * env * 0.55
            samples.append(max(-1.0, min(1.0, v)))
        samples.extend([0.0]*int(SR*0.03))
    with wave.open(path, 'wb') as w:
        w.setnchannels(1); w.setsampwidth(2); w.setframerate(SR)
        w.writeframes(b''.join(struct.pack('<h', int(s*32767)) for s in samples))
    return samples

wav_path = os.path.expanduser('~/workspace/your_files/psalm23-genevan-steward.wav')
samples = synth(PS23, wav_path)

# FFT spot checks (numpy if present, else Goertzel scan)
spots = []
try:
    import numpy as np
    # note start offsets
    offs = []; acc = 0
    for midi, ticks in PS23:
        offs.append(acc); acc += int(SR*ticks*Q) + int(SR*0.03)
    for idx in (0, 11, 13, 65):
        midi, ticks = PS23[idx]
        seg = np.array(samples[offs[idx]+2000: offs[idx]+2000+32768])
        seg = seg * np.hanning(len(seg))
        spec = np.abs(np.fft.rfft(seg)); freqs = np.fft.rfftfreq(len(seg), 1/SR)
        lo, hi = 150, 900
        mask = (freqs > lo) & (freqs < hi)
        k = int(np.argmax(spec[mask])); fidx = np.where(mask)[0][k]
        a,b,c = spec[fidx-1], spec[fidx], spec[fidx+1]
        shift = 0.5*(a-c)/(a-2*b+c) if (a-2*b+c)!=0 else 0.0
        f_meas = float(freqs[fidx] + shift*(freqs[1]-freqs[0]))
        f_form = 440.0 * 2**((midi-69)/12)
        spots.append((idx, midi, f_form, f_meas))
except ImportError:
    spots = []
pred['P7'] = bool(spots) and all(abs(m-f) < 1.0 for _, _, f, m in spots)

# ---- outputs ----
with open(os.path.join(OUT, 'psalms-music-counts.tsv'), 'w') as fh:
    fh.write('item\ttable\tL\tT\tlite_S\n')
    for r in rows:
        fh.write('\t'.join(map(str, r)) + '\n')
with open(os.path.join(OUT, 'note-text-lists.tsv'), 'w') as fh:
    fh.write('item\tkind\tvalues\n')
    for k, it in items.items():
        if 'notes' in it:
            fh.write(f"{k}\tnotes_midi_ticks\t{' '.join(f'{m},{t}' for m,t in it['notes'])}\n")
        if 'words' in it:
            fh.write(f"{k}\twords\t{' '.join(it['words'])}\n")
            fh.write(f"{k}\tword_values\t{' '.join(map(str,it['text']))}\n")

def lean_list(vals):
    return '[' + ', '.join(str(v) for v in vals) + ']'

lean = ['-- Steward Psalms music: joint-pin / interval-invariance spots by decide.',
        '-- Declaration 2026-12-13 01:25 PST. No sorry, no axioms.', '']
lean.append('def liteS (vals : List Int) : Int :=')
lean.append('  ((vals.zipIdx).map (fun p => (p.2 + 1 : Int) * p.1)).foldl (· + ·) 0 % 1000003')
# zipIdx may not exist in core 4.12 (Ode to Joy build hit this); use recursive
lean = ['-- Steward Psalms music: joint-pin / interval-invariance spots by decide.',
        '-- Declaration 2026-12-13 01:25 PST. No sorry, no axioms.', '',
        'set_option maxRecDepth 10000',
        'def liteAux : List Int -> Int -> Int',
        '  | [], _ => 0',
        '  | v :: vs, i => i * v + liteAux vs (i + 1)',
        'def liteS (vals : List Int) : Int := liteAux vals 1 % 1000003', '']
defs = {}
for name, vals in [('ps23Interval', items[A]['interval']),
                   ('ps23TransposedInterval', items['F_ps23_transposed']['interval']),
                   ('ps36Interval', items[C]['interval']),
                   ('ps68Interval', items[D]['interval']),
                   ('ps23TextA', items[A]['text']),
                   ('ps23TextB', items[B]['text'])]:
    lean.append(f'def {name} : List Int := {lean_list(vals)}')
    defs[name] = vals
lean += ['',
 'theorem interval_transposition_invariant :',
 '    liteS ps23Interval = liteS ps23TransposedInterval := by decide',
 'theorem contrafactum_36_68_interval_identical :',
 '    liteS ps36Interval = liteS ps68Interval := by decide',
 'theorem ps23_stanzas_text_separate :',
 '    liteS ps23TextA ≠ liteS ps23TextB := by decide',
 f"theorem ps23_interval_lite_spot : liteS ps23Interval = {lite(A,'interval')[1]} := by decide",
 f"theorem ps36_interval_lite_spot : liteS ps36Interval = {lite(C,'interval')[1]} := by decide",
 '',
 '#print axioms interval_transposition_invariant',
 '#print axioms contrafactum_36_68_interval_identical',
 '#print axioms ps23_stanzas_text_separate',
 '#print axioms ps23_interval_lite_spot',
 '#print axioms ps36_interval_lite_spot', '']
open(os.path.join(OUT, 'StewardPsalmsMusic.lean'), 'w').write('\n'.join(lean))
open(os.path.join(OUT, 'lean-toolchain'), 'w').write('leanprover/lean4:v4.12.0\n')

summary = {
 'predictions': pred,
 'results': {k: {t: {'pair': v['pair'], 'lite': v['lite']} for t, v in r.items()
                 if isinstance(v, dict)} for k, r in results.items()},
 'joint_lite': {k: results[k]['joint_lite'] for k in (A, B, C, D)},
 'rests': {str(n): tenor[n][1] for n in tenor},
 'note_counts': {str(n): len(tenor[n][0]) for n in tenor},
 'ps23_notes': len(PS23),
 'fft_spots': spots,
 'wav': wav_path,
 'wav_sha256': hashlib.sha256(open(wav_path, 'rb').read()).hexdigest(),
 'wav_bytes': os.path.getsize(wav_path),
}
print(json.dumps(summary, indent=1, default=str))
