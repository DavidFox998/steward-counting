#!/usr/bin/env python3
"""Chapter 9.94A census verification (Law Steward, Layer 2). Adapted from verify_9a.py; 9.94A amendments marked
"9.94A:". Original 9A notes follow.

Title 9A census verification — independent layout-extraction parse
plus conservation and recomputation checks against census.json.

Two-ways: extract-layout.txt is segmented by its own typesetting
(body headings indented five spaces; Sections lists as number +
caption on one line), classified by the same kind rules, and compared
per section against the default-extraction census on the canonical
token multiset (hyphen-broken words rejoined and hyphens stripped
for the comparison only; counts never rejoin). Agreement is checked
for the whole unit and per kind. Token-order differences are listed
separately: they do not move counts, and each is named in CENSUS.md.
"""
import json, re
from collections import OrderedDict, Counter

import os
BASE = os.path.dirname(os.path.abspath(__file__))
census = json.load(open(BASE + '/census.json'))

# ---------- independent layout parse ----------
raw_l = open(BASE + '/extract-layout.txt').read().split('\n')
FURN_L = re.compile(r'^Certified on .*Page \d+\s*$')
lines_l = [l for l in raw_l if not FURN_L.match(l.strip())]
CHAP = re.compile(r'^Chapter (9\.94A) RCW$')
PARTHEAD = re.compile(r'^[A-Z][A-Z ,&—-]*[A-Z]$')
chapters_l, cur, name, front_l = OrderedDict(), [], None, []
for l in lines_l:
    m = CHAP.match(l.strip().lstrip('\f'))
    if m:
        if name:
            chapters_l[name] = cur
        name, cur = m.group(1), []
    elif name:
        cur.append(l)
    else:
        front_l.append(l)
if name:
    chapters_l[name] = cur

HISTPAT = re.compile(r'^((19|20)\d\d|Prior code|Formerly)')
# 9.94A: a headed note's lead may contain hyphens and commas and run to 90 characters ("Housing voucher program
# outcome evaluation and benefit-cost analysis—…", after 9.94A.74504's history line).
NOTELEAD = re.compile(
    r"^(\*?Reviser's note:|\[((19|20)\d\d|Prior code|Formerly)"
    r"|[A-Z][A-Za-z0-9'’ ,\-]{2,90}(—|: ))")


def norm(s):
    return re.sub(r'\s*—\s*', '—', ' '.join(s.split()))


def match_norm(s):
    return re.sub(r'[^A-Za-z0-9]', '', s).lower()


def is_heading(l):
    return re.match(r'^ {5}RCW 9\.94A\.\d+(\s|$)', l.lstrip('\f')) is not None


def classify_l(num, cap, span):
    work = [' '.join(l.split()) for l in span]
    joined = ' '.join(work)
    capx = cap[:-1] if cap.endswith('.') else cap
    title = []
    if capx and match_norm(joined).startswith(match_norm(capx)):
        words = joined.split()
        for k in range(1, len(words) + 1):
            if match_norm(' '.join(words[:k])) in (match_norm(capx),
                                                   match_norm(capx) + '.'):
                title = words[:k]
                title[-1] = title[-1].rstrip('.')
                left, new = k, []
                for lt in work:
                    ws = lt.split()
                    if left >= len(ws):
                        left -= len(ws)
                        continue
                    new.append(' '.join(ws[left:]))
                    left = 0
                work = [l for l in new if l]
                break
    full = ' '.join(work)
    ends, acc = [], 0
    for lt in work:
        acc += len(lt) + 1
        ends.append(acc - 1)
    hist, note, body = [], [], full.split()
    for m in re.finditer(r'\[([^\]]*)\]', full):
        if not HISTPAT.match(m.group(1)):
            continue
        at_end = any(abs(m.end() - en) <= 1 for en in ends) or m.end() == len(full)
        after = full[m.end():].strip()
        if at_end and (not after or NOTELEAD.match(after)):
            hist = ('[' + m.group(1) + ']').split()
            note = full[m.end():].split()
            body = full[:m.start()].split()
            break
    return title, body, hist, note


layout = {}
layout_totals = Counter()
layout_apparatus = 0
for ch, cl in chapters_l.items():
    body_start = next(i for i, l in enumerate(cl) if is_heading(l))
    head, body_lines = cl[:body_start], cl[body_start:]
    layout_apparatus += sum(len(l.split()) for l in head)
    # 9.94A: part headings, read from the layout head (all-caps lines standing alone), are apparatus where they stand
    # alone in the body directly before a heading.
    parts_l = [l.strip() for l in head if PARTHEAD.match(l.strip()) and not re.search(r'\d', l)]
    kept = []
    for i, l in enumerate(body_lines):
        if l.strip() in parts_l:
            nxt = next((x for x in body_lines[i + 1:] if x.strip()), '')
            if is_heading(nxt):
                layout_apparatus += len(l.split())
                continue
        kept.append(l)
    body_lines = kept
    listed, cur_num = OrderedDict(), None
    for l in head:
        m = re.match(r'^[\f]?(9\.94A\.\d+)\s{2,}(.*)$', l)
        if m:
            cur_num = m.group(1)
            listed[cur_num] = m.group(2).strip()
        elif PARTHEAD.match(l.strip()) and not re.search(r'\d', l):
            cur_num = None               # 9.94A: a part heading ends the caption before it
        elif cur_num and re.match(r'^ {10,}\S', l):
            listed[cur_num] += ' ' + l.strip()
        elif l.strip() and listed:
            cur_num = None
    spans, cur_num, cur_lines, starts = OrderedDict(), None, [], []
    for l in body_lines:
        if is_heading(l):
            m = re.match(r'^RCW (9\.94A\.\d+)(?:\s+(.*))?$', l.strip())
            starts.append(m.group(1))
            if cur_num:
                spans[cur_num] = cur_lines
            cur_num, cur_lines = m.group(1), [m.group(2) or '']
        elif cur_num:
            cur_lines.append(l.strip())
    if cur_num:
        spans[cur_num] = cur_lines
    secs = {}
    for num, span in spans.items():
        t, b, h, n = classify_l(num, listed.get(num, ''), span)
        secs[num] = {'title': t, 'body': b, 'hist': h, 'note': n}
        layout_totals.update(title=len(t), body=len(b), hist=len(h),
                             note=len(n), sections=1)
    layout[ch] = {'listed': list(listed), 'starts': starts, 'sections': secs}

# ---------- canonical comparison ----------
def canon(tokens):
    out, buf = [], ''
    for t in tokens:
        buf += t
        if buf.endswith('-') and len(buf) > 1:
            continue
        out.append(buf.replace('-', ''))
        buf = ''
    if buf:
        out.append(buf.replace('-', ''))
    return out


whole_diff, kind_diff, count_diff, seq_diff = [], [], [], []
for ch, chd in census['chapters'].items():
    for num, s in chd['sections'].items():
        ls = layout[ch]['sections'][num]
        d_all = s['title_tokens'] + s['body_tokens'] + s['hist_tokens'] + s['note_tokens']
        l_all = ls['title'] + ls['body'] + ls['hist'] + ls['note']
        if Counter(canon(d_all)) != Counter(canon(l_all)):
            whole_diff.append(num)
        for kind in ('title', 'body', 'hist', 'note'):
            if Counter(canon(s[kind + '_tokens'])) != Counter(canon(ls[kind])):
                kind_diff.append((num, kind))
            if s[kind + '_words'] != len(ls[kind]):
                count_diff.append((num, kind, s[kind + '_words'], len(ls[kind])))
        if canon(d_all) != canon(l_all):
            seq_diff.append(num)

print('LAYOUT totals:', dict(layout_totals), 'apparatus', layout_apparatus)
print('whole-unit canonical multiset disagreements:', whole_diff)
print('per-kind canonical multiset disagreements:', kind_diff)
print('kind count differences (hyphen tokenization):', len(count_diff),
      'sections', len(set(x[0] for x in count_diff)))
for x in count_diff:
    print('  countdiff', x)
print('token-order differences (canonical sequence):', seq_diff)

# ---------- section set ----------
listed_all = [n for ch in census['chapters'].values() for n in ch['listed_sections']]
printed_all = [n for ch in census['chapters'].values() for n in ch['sections']]
listed_l = [n for ch in layout.values() for n in ch['listed']]
starts_l = [n for ch in layout.values() for n in ch['starts']]
print('listed (default head):', len(listed_all),
      'printed governing:', len(printed_all),
      'listed-not-printed:', sorted(set(listed_all) - set(printed_all)),
      'printed-not-listed:', sorted(set(printed_all) - set(listed_all)))
print('listed (layout head):', len(listed_l), 'starts (layout):', len(starts_l),
      'sets equal to default listed:', set(listed_l) == set(listed_all),
      'starts order == listed order:', starts_l == listed_all)

# ---------- totals recomputed from census.json ----------
recomp = Counter()
for ch in census['chapters'].values():
    recomp['apparatus'] += ch['apparatus_words']
    recomp['chapters'] += 1
    for s in ch['sections'].values():
        recomp['sections'] += 1
        for kind in ('title', 'body', 'hist', 'note'):
            assert s[kind + '_words'] == len(s[kind + '_tokens']), (kind, s)
            recomp[kind] += len(s[kind + '_tokens'])
    for s in ch['superseded_printings']:
        recomp['superseded_sections'] += 1
        for kind in ('title', 'body', 'hist', 'note'):
            recomp['superseded_' + kind] += len(s[kind + '_tokens'])
print('recomputed from census.json:', dict(recomp))
print('parser grand totals:      ', census['totals'])
assert all(recomp[k] == census['totals'][k] for k in recomp)

# ---------- word conservation, default extraction ----------
raw_d = open(BASE + '/extract-default.txt').read().split('\n')
FURN_D = re.compile(r'^(Certified on .*|Page \d+|Combined Chapter 9\.94A RCW)$')
total_d = sum(len(l.split()) for l in raw_d)
furn_d = sum(len(l.split()) for l in raw_d if FURN_D.match(l.strip()))
chap_head_d = sum(len(l.split()) for l in raw_d
                  if CHAP.match(l.strip().lstrip('\f')))
t = census['totals']
labels_d = 2 * t['sections']
accounted_d = (furn_d + census['front_matter_words'] + chap_head_d
               + t['apparatus'] + labels_d + t['title'] + t['body']
               + t['hist'] + t['note']
               + t['superseded_title'] + t['superseded_body']
               + t['superseded_hist'] + t['superseded_note'])
print(f'CONSERVATION default: total {total_d} = furniture {furn_d} '
      f'+ front matter {census["front_matter_words"]} '
      f'+ chapter headings {chap_head_d} + apparatus {t["apparatus"]} '
      f'+ section labels {labels_d} + title {t["title"]} + body {t["body"]} '
      f'+ hist {t["hist"]} + note {t["note"]} + superseded '
      f'{t["superseded_title"]+t["superseded_body"]+t["superseded_hist"]+t["superseded_note"]}'
      f' = {accounted_d}; residual {total_d - accounted_d}')

# ---------- word conservation, layout extraction ----------
total_l = sum(len(l.split()) for l in raw_l)
furn_l = sum(len(l.split()) for l in raw_l if FURN_L.match(l.strip()))
chap_head_l = sum(len(l.split()) for l in raw_l
                  if CHAP.match(l.strip().lstrip('\f')))
front_l_words = sum(len(l.split()) for l in front_l)
labels_l = 2 * layout_totals['sections']
accounted_l = (furn_l + front_l_words + chap_head_l + layout_apparatus
               + labels_l + layout_totals['title'] + layout_totals['body']
               + layout_totals['hist'] + layout_totals['note'])
print(f'CONSERVATION layout: total {total_l} = furniture {furn_l} '
      f'+ front matter {front_l_words} + chapter headings {chap_head_l} '
      f'+ apparatus {layout_apparatus} + section labels {labels_l} '
      f'+ title {layout_totals["title"]} + body {layout_totals["body"]} '
      f'+ hist {layout_totals["hist"]} + note {layout_totals["note"]}'
      f' = {accounted_l}; residual {total_l - accounted_l}')

# ---------- certification dates from layout footers ----------
cert = {}
for date, ch in re.findall(r'Certified on (\S+)\s+Combined Chapter (9\.94A) RCW',
                           open(BASE + '/extract-layout.txt').read()):
    cert.setdefault(ch, set()).add(date)
bad = {ch: sorted(v) for ch, v in cert.items()
       if v != {census['chapters'][ch]['certified_on']}}
print('certification dates by chapter (layout footers vs census):',
      'agree' if not bad and len(cert) == len(census['chapters']) else bad)
from collections import defaultdict
by_date = defaultdict(list)
for ch in census['chapters']:
    by_date[census['chapters'][ch]['certified_on']].append(ch)
for date in sorted(by_date):
    print(' ', date, len(by_date[date]), ' '.join(by_date[date]))

# ---------- chapter cross-reference apparatus, for the eye ----------
for ch, chd in census['chapters'].items():
    if chd['cross_reference_apparatus']:
        print('XREF', ch, chd['cross_reference_apparatus'])

# ---------- chapter apparatus token multisets, both extractions ----------
def head_counters(path, layout_mode):
    raw = open(path).read().split('\n')
    if layout_mode:
        ls = [l for l in raw if not FURN_L.match(l.strip())]
    else:
        furn = re.compile(r'^(Certified on .*|Page \d+|Combined Chapter 9\.94A RCW)$')
        ls = [l.strip() for l in raw if not furn.match(l.strip())]
    chs, nm, cur = OrderedDict(), None, []
    for l in ls:
        m = CHAP.match(l.strip().lstrip('\f'))
        if m:
            if nm:
                chs[nm] = cur
            nm, cur = m.group(1), []
        elif nm:
            cur.append(l)
    if nm:
        chs[nm] = cur
    out = {}
    for chx, cl in chs.items():
        if layout_mode:
            i = next(i for i, l in enumerate(cl) if is_heading(l))
        else:
            i = next(i for i, l in enumerate(cl)
                     if re.match(r'^RCW 9\.94A\.\d+', l))
        out[chx] = Counter(t.replace('-', '')
                           for t in ' '.join(cl[:i]).split())
    return out


hd = head_counters(BASE + '/extract-default.txt', False)
hl = head_counters(BASE + '/extract-layout.txt', True)
app_diff = [chx for chx in hd if hd[chx] != hl[chx]]
print('chapter apparatus canonical multiset disagreements:', app_diff)
