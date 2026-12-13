#!/usr/bin/env python3
"""Extract soprano melody from KLCCL CC0 MuseScore PDFs (Leland SMuFL glyphs).

Method declared in ENCODE-109-DECLARATION.md. Notehead glyph origin y gives
staff step exactly; stem direction separates soprano (up) from alto (down)
in treble staff; whole notes assigned by onset cluster (highest whole where
soprano voice otherwise absent). Accidentals: key signature + explicit
glyphs, measure-local persistence, reset at barlines.
Ticks: whole=8 half=4 quarter=2 eighth=1 dot x1.5 (frozen-41 scale).
"""
import pymupdf, re
from collections import defaultdict

NOTEHEAD = {'\ue0a2': 8, '\ue0a3': 4, '\ue0a4': 2, '\ue0a1': 16}  # whole half black breve
ACC = {'\ue260': -1, '\ue261': 0, '\ue262': 1, '\ue263': 2, '\ue264': -2}
LETTER_MIDI = {'C':0,'D':2,'E':4,'F':5,'G':7,'A':9,'B':11}
# diatonic index: C0=0 ... letter order C D E F G A B
DIA = {'C':0,'D':1,'E':2,'F':3,'G':4,'A':5,'B':6}
SHARP_ORDER = 'FCGDAEB'; FLAT_ORDER = 'BEADGCF'

def dia_to_midi_nat(d):
    octv, idx = divmod(d, 7)
    letter = 'CDEFGAB'[idx]
    return 12*(octv+1) + LETTER_MIDI[letter], letter

def glyphs(page):
    out = []
    d = page.get_text('rawdict')
    for b in d['blocks']:
        if b['type'] != 0: continue
        for l in b['lines']:
            for s in l['spans']:
                if 'Leland' not in s['font']: continue
                for c in s['chars']:
                    out.append({'ch': c['c'], 'x0': c['bbox'][0], 'y0': c['bbox'][1],
                                'x1': c['bbox'][2], 'y1': c['bbox'][3],
                                'ox': c['origin'][0], 'oy': c['origin'][1],
                                'size': s['size']})
    return out

def staves(page):
    """Staff = drawing with 5 horizontal line items. Merge x-segments same y."""
    groups = {}
    for dr in page.get_drawings():
        items = dr['items']
        if len(items) == 5 and all(it[0] == 'l' and abs(it[1].y - it[2].y) < 0.01
                                   and it[2].x - it[1].x > 40 for it in items):
            ys = sorted(it[1].y for it in items)
            if max(abs((ys[i+1]-ys[i]) - (ys[1]-ys[0])) for i in range(4)) > 0.05:
                continue
            key = round(ys[0], 1)
            g = groups.setdefault(key, {'top': ys[0], 'space': ys[1]-ys[0],
                                        'x0': 1e9, 'x1': -1e9})
            g['x0'] = min(g['x0'], dr['rect'].x0); g['x1'] = max(g['x1'], dr['rect'].x1)
    return [groups[k] for k in sorted(groups)]

def verticals(page):
    """Vertical line segments (stems, barlines): x, y0, y1, width."""
    out = []
    for dr in page.get_drawings():
        for it in dr['items']:
            if it[0] == 'l' and abs(it[1].x - it[2].x) < 0.6 and abs(it[2].y-it[1].y) > 5:
                out.append({'x': (it[1].x+it[2].x)/2, 'y0': min(it[1].y, it[2].y),
                            'y1': max(it[1].y, it[2].y), 'w': dr['width'] or 0})
    return out

def beams(page):
    """Filled thick horizontal-ish rects = beams."""
    out = []
    for dr in page.get_drawings():
        r = dr['rect']
        if dr['fill'] and 1.5 < r.height < 6 and r.width > 8:
            out.append(r)
    return out

def tie_curves(page):
    """Small filled curve paths near noteheads = ties/slurs. Return rects."""
    out = []
    for dr in page.get_drawings():
        r = dr['rect']
        if dr['fill'] and 4 < r.width < 60 and r.height < 8 and \
           any(it[0] == 'c' for it in dr['items']):
            out.append(r)
    return out

def extract(path):
    doc = pymupdf.open(path)
    systems = []   # list of treble staff dicts in reading order, with page
    all_notes = []
    key_sig = {}   # letter -> alter, from first system
    for pno, page in enumerate(doc):
        gl = glyphs(page)
        sts = staves(page)
        verts = verticals(page)
        bms = beams(page)
        ties = tie_curves(page)
        # clef assignment: glyph E050 treble / E062 bass near staff left
        for st in sts:
            st['page'] = pno; st['clef'] = None
            for g in gl:
                if g['ch'] in ('\ue050', '\ue062') and g['ox'] < st['x0'] + 40 and \
                   st['top'] - 3*st['space'] < g['oy'] < st['top'] + 7*st['space']:
                    st['clef'] = 'treble' if g['ch'] == '\ue050' else 'bass'
        # infer missing clefs by alternation within page (T,B,T,B...)
        expect = 'treble'
        for st in sts:
            if st['clef'] is None:
                st['clef'] = expect
            expect = 'bass' if st['clef'] == 'treble' else 'treble'
        treble = [st for st in sts if st['clef'] == 'treble']
        for st in treble:
            systems.append(st)
            sp = st['space']; top = st['top']
            def step_of(oy): return round((top - oy) / (sp/2))
            # barlines: verticals spanning staff height at this staff
            bars = sorted(v['x'] for v in verts
                          if v['y0'] <= top + 0.6 and v['y1'] >= top + 4*sp - 0.6
                          and st['x0'] - 2 <= v['x'] <= st['x1'] + 2)
            # noteheads on this staff
            heads = []
            for g in gl:
                if g['ch'] in NOTEHEAD and st['x0'] - 4 <= g['ox'] <= st['x1'] + 4:
                    step = step_of(g['oy'])
                    if -13 <= step <= 9 and abs((top - g['oy']) - step*sp/2) < 0.35:
                        heads.append({**g, 'step': step, 'ticks': NOTEHEAD[g['ch']]})
            heads.sort(key=lambda h: (h['ox'], -h['step']))
            if not heads:
                continue
            # key signature: accidentals left of first head (and left of x0+55)
            first_x = min(h['ox'] for h in heads)
            ks_acc = [g for g in gl if g['ch'] in ACC and g['ox'] < first_x - 2
                      and st['x0'] - 4 <= g['ox'] and -13 <= step_of(g["oy"]) <= 9
                      and abs((top-g['oy']) - step_of(g['oy'])*sp/2) < 0.35]
            if ks_acc and not key_sig:
                alters = [ACC[g['ch']] for g in ks_acc]
                if all(a == 1 for a in alters):
                    for L in SHARP_ORDER[:len(alters)]: key_sig[L] = 1
                elif all(a == -1 for a in alters):
                    for L in FLAT_ORDER[:len(alters)]: key_sig[L] = -1
            # explicit accidentals (not key sig): map (measure, step) via position
            accs = []
            for g in gl:
                if g['ch'] in ACC and g['ox'] >= first_x - 16 and \
                   st['x0'] - 4 <= g['ox'] <= st['x1'] + 4:
                    step = step_of(g['oy'])
                    if -13 <= step <= 9 and abs((top-g['oy']) - step*sp/2) < 0.35:
                        accs.append({'x': g['ox'], 'step': step, 'alter': ACC[g['ch']]})
            # dots
            dots = [g for g in gl if g['ch'] == '\ue1e7'
                    and st['x0'] - 4 <= g['ox'] <= st['x1'] + 8
                    and top - 4*sp < g['oy'] < top + 8*sp]
            # flags
            flags = [g for g in gl if g['ch'] in ('\ue240', '\ue241', '\ue242', '\ue243')
                     and st['x0'] - 4 <= g['ox'] <= st['x1'] + 8
                     and top - 6*sp < g['oy'] < top + 10*sp]
            # stems per head
            for h in heads:
                up = down = False
                for v in verts:
                    if abs(v['x'] - (h['x1'] - 0.4)) < 1.2 and v['y1'] >= h['oy'] - 1.5 \
                       and v['y0'] < h['oy'] - 3:
                        up = True
                    if abs(v['x'] - (h['x0'] + 0.4)) < 1.2 and v['y0'] <= h['oy'] + 1.5 \
                       and v['y1'] > h['oy'] + 3:
                        down = True
                h['stem'] = 'both' if up and down else 'up' if up else 'down' if down else 'none'
                # eighth: flag near stem end or beam touching stem
                h['eighth'] = False
                if h['ticks'] == 2:
                    for f in flags:
                        if abs(f['ox'] - h['x1']) < 4 and f['oy'] < h['oy']:
                            h['eighth'] = True
                    for r in bms:
                        if r.x0 - 2 <= h['x1'] <= r.x1 + 2 and r.y1 < h['oy'] - 2 \
                           and top - 6*sp < r.y0:
                            h['eighth'] = True
                    if h['eighth']:
                        h['ticks'] = 1
                # dot
                for dt in dots:
                    if 0 < dt['ox'] - h['x1'] < 7 and abs(dt['oy'] - h['oy']) < sp:
                        h['ticks'] = h['ticks'] * 3 // 2
            # soprano selection: stem up/both; whole/breve by onset cluster
            soprano = [h for h in heads if h['stem'] in ('up', 'both')]
            wholes = [h for h in heads if h['stem'] == 'none']
            # cluster wholes by x; soprano whole = highest in cluster unless a
            # stem-up note already occupies that onset (x within 6)
            clusters = defaultdict(list)
            for h in wholes:
                clusters[round(h['ox'] / 6)].append(h)
            for k, cl in clusters.items():
                cx = sum(h['ox'] for h in cl) / len(cl)
                if any(abs(h['ox'] - cx) < 7 for h in soprano):
                    continue
                soprano.append(max(cl, key=lambda h: h['step']))
            soprano.sort(key=lambda h: h['ox'])
            # accidentals with measure persistence
            state = {}
            prev_bar = -1e9
            notes = []
            for h in soprano:
                bar = max([b for b in bars if b < h['ox'] - 2], default=-1e9)
                if bar != prev_bar:
                    state = {}; prev_bar = bar
                # explicit accidental just left of head, same step
                exp = [a for a in accs if 0 < h['ox'] - a['x'] < 16
                       and a['step'] == h['step'] and a['x'] > bar]
                dia = 7*5 + 3 + h['step']  # treble top line F5: dia = 5*7+3
                midi_nat, letter = dia_to_midi_nat(dia)
                if exp:
                    alter = exp[-1]['alter']; state[h['step']] = alter
                elif h['step'] in state:
                    alter = state[h['step']]
                else:
                    alter = key_sig.get(letter, 0)
                notes.append({'x': h['ox'], 'midi': midi_nat + alter,
                              'ticks': h['ticks'], 'step': h['step'],
                              'page': pno, 'sys_top': top,
                              'tie_rects': [r for r in ties
                                            if top - 4*sp < r.y0 < top + 8*sp]})
            # ties: curve between consecutive same-pitch notes, x between heads
            merged = []
            for n in notes:
                if merged and merged[-1]['midi'] == n['midi']:
                    px = merged[-1]['x']
                    same_sys = merged[-1]['sys_top'] == n['sys_top'] and \
                        merged[-1]['page'] == n['page']
                    tied = same_sys and any(
                        px < r.x0 and r.x1 < n['x'] + 8 and r.x0 < n['x']
                        for r in n['tie_rects'])
                    # double-whole phrase-final notation (two whole noteheads,
                    # one long note) normalized to frozen scale ticks=8
                    double_whole = merged[-1]['ticks'] == 8 and n['ticks'] == 8
                    if double_whole:
                        merged[-1]['x'] = n['x']
                        merged[-1]['dw'] = merged[-1].get('dw', 0) + 1
                        continue
                    if tied:
                        merged[-1]['ticks'] += n['ticks']
                        merged[-1]['x'] = n['x']
                        continue
                merged.append(dict(n))
            for n in merged:
                n.pop('tie_rects', None)
            all_notes.extend(merged)
    return all_notes, key_sig

if __name__ == '__main__':
    import sys
    notes, ks = extract(sys.argv[1])
    print('key', ks, 'n', len(notes))
    print('midi ', [n['midi'] for n in notes])
    print('ticks', [n['ticks'] for n in notes])
