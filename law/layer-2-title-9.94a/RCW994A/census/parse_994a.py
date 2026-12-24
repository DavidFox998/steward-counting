#!/usr/bin/env python3
"""Chapter 9.94A census (Law Steward, Layer 2) — default extraction. Adapted from the Title 9A parser
(parse_9a.py), whose rules govern; the amendments 9.94A required are marked "9.94A:" below and recorded in RULES.md.

Original 9A notes follow.

Title 9A census — Method A final (default extraction).

Spine = the chapters' listed order. A section span starts only at a
body-bearing heading: a heading-shaped line ("RCW 9A.xx.xxx ...")
whose following text matches the section's listed caption (dash-space
and hyphen-strip normalization). Heading-shaped cross-references
inside another section's body therefore stay in that body. If a
section ever prints more than once body-bearing, the LAST printing
governs and earlier printings are counted apart as superseded
(the county rule); in Title 9A at this pin every section prints
exactly once body-bearing, so superseded = 0.

List captions are assigned by backtracking consumption of the
caption stream's period-bound segments, driven by the body-span
matcher: a caption may consume more than one segment when its own
text contains a period (9A.44.902 "Effective date—1979 ex.s. c 244."),
which keeps 9A.44.903/.904 aligned. Segments left over after the
last caption are the chapter's cross-reference apparatus.

HIST = the first history-pattern bracket ending a line and followed
by notes or span end; NOTE = everything after it. A note may open
with a history-pattern bracket (NOTELEAD alternative). The default
extraction displaces a bracket head that begins at the end of a
page-top line to after the bracket's tail line; such a displaced
head line is moved back before its tail before classification
(9A.46.055, 9A.48.020, 9A.56.360, 9A.68.010, 9A.90.110 at this pin).
9A.98.010 is the one hand-rule (see classify). RULES.md governs.
"""
import json, re
from collections import OrderedDict
from functools import lru_cache

import os
BASE = os.path.dirname(os.path.abspath(__file__))
TXT = BASE + '/extract-default.txt'
raw = open(TXT).read().split('\n')
FURN = re.compile(r'^(Certified on .*|Page \d+|Combined Chapter 9\.94A RCW)$')
lines = [l.strip() for l in raw if not FURN.match(l.strip())]
CHAP = re.compile(r'^Chapter (9\.94A) RCW$')
# 9.94A: a heading may print its number alone on the line, its caption following (the four table sections).
SECSTART = re.compile(r'^RCW (9\.94A\.\d+)(?:\s+(.*))?$')
NUMONLY = re.compile(r'^9\.94A\.\d+$')
# 9.94A: part headings (all-caps lines such as SENTENCING, PROSECUTORIAL STANDARDS) group the Sections list and print
# again in the body before each part's first section. They are chapter apparatus, never section text.
PARTHEAD = re.compile(r'^[A-Z][A-Z ,&—-]*[A-Z]$')
HISTPAT = re.compile(r'^((19|20)\d\d|Prior code|Formerly)')
# 9.94A: a headed note's lead may contain hyphens and commas and run to 90 characters ("Housing voucher program
# outcome evaluation and benefit-cost analysis—…", after 9.94A.74504's history line).
NOTELEAD = re.compile(
    r"^(\*?Reviser's note:|\[((19|20)\d\d|Prior code|Formerly)"
    r"|[A-Z][A-Za-z0-9'’ ,\-]{2,90}(—|: ))")
BRACKET_HEAD = re.compile(r'^\[((19|20)\d\d|Prior code|Formerly)[^\]]*$')

# Per-chapter certification dates from the page furniture, as printed.
cert_dates = {}
_last_cert = None
for l in raw:
    s = l.strip()
    m = re.match(r'^Certified on (\S+)$', s)
    if m:
        _last_cert = m.group(1)
    m = re.match(r'^Combined Chapter (9\.94A) RCW$', s)
    if m:
        cert_dates.setdefault(m.group(1), set()).add(_last_cert)

chapters = OrderedDict()
cur, name = [], None
front_matter = []
for l in lines:
    m = CHAP.match(l)
    if m:
        if name:
            chapters[name] = cur
        name, cur = m.group(1), []
    elif name:
        cur.append(l)
    else:
        front_matter.append(l)
if name:
    chapters[name] = cur


def norm(s):
    return re.sub(r'\s*—\s*', '—', ' '.join(s.split()))


def match_norm(s):
    """Caption-match normalization: dash-space, plus hyphen-strip
    fallback (listed "no-contact" vs body "nocontact", 9A.44.210)."""
    return re.sub(r'[^A-Za-z0-9]', '', s).lower()


def caption_matches(cap, heading_text):
    cap = cap[:-1] if cap.endswith('.') else cap
    if not cap:
        return False
    return match_norm(heading_text).startswith(match_norm(cap))


def parse_chapter_head(cl):
    """Chapter head (apparatus), listed numbers, caption segments,
    and every heading-shaped occurrence in the body region."""
    body_start = next((i for i, l in enumerate(cl) if SECSTART.match(l)), None)
    head = cl[:body_start] if body_start is not None else cl
    body_lines = cl[body_start:] if body_start is not None else []
    nums, cap_lines, mode, parts = [], [], None, []
    for l in head:
        if l == 'Sections':
            mode = 'caps'
            continue
        if mode == 'caps' and l:
            if NUMONLY.match(l):
                nums.append(l)
            elif PARTHEAD.match(l):
                parts.append(l)          # 9.94A: part heading, apparatus
            else:
                cap_lines.append(l)
    apparatus = sum(len(l.split()) for l in head)
    stream = ' '.join(' '.join(cap_lines).split())
    # Period-bound segments of the caption stream (caption text plus
    # the cross-reference lines that follow it in the head).
    segments, pos = [], 0
    for m in re.finditer(r'\.(?=\s|$)', stream):
        segments.append(stream[pos:m.end()].strip())
        pos = m.end()
    if stream[pos:].strip():
        segments.append(stream[pos:].strip())
    # Heading-shaped occurrences: number -> [heading text, ...].
    occurrences = {}
    for i, l in enumerate(body_lines):
        m = SECSTART.match(l)
        if m:
            for text, _ in heading_variants(body_lines, i, m):
                occurrences.setdefault(m.group(1), []).append(text)
    # 9.94A: a part heading in the body is apparatus when it is exactly a listed part heading and the next non-blank
    # line is a section heading; it is removed from the body region and counted in apparatus.
    kept, part_body = [], []
    for i, l in enumerate(body_lines):
        if l in parts:
            nxt = next((x for x in body_lines[i + 1:] if x), '')
            if SECSTART.match(nxt):
                part_body.append(l)
                continue
        kept.append(l)
    body_lines = kept
    apparatus += sum(len(l.split()) for l in part_body)
    PART_LOG.append((parts, part_body))
    return nums, segments, apparatus, body_lines, occurrences


PART_LOG = []


def heading_variants(body_lines, i, m):
    """The heading text as extracted; and, for a heading printed with its number alone (9.94A), the text with the
    first two non-blank following lines swapped, to test a caption fragment the default extraction displaced."""
    yield ' '.join([m.group(2) or ''] + body_lines[i + 1:i + 7]), None
    if not m.group(2):
        nb = [k for k in range(i + 1, min(len(body_lines), i + 8)) if body_lines[k]]
        if len(nb) >= 2:
            a, b = nb[0], nb[1]
            sw = list(body_lines)
            sw[a], sw[b] = sw[b], sw[a]
            yield ' '.join([''] + sw[i + 1:i + 7]), (a, b)


CAPTION_REPAIRS = []


def assign_captions(nums, segments, occurrences):
    """Backtracking caption consumption driven by the body-span
    matcher. Each listed section consumes >=1 segment; a caption
    that matches a body-bearing heading occurrence of its number
    scores; leftover segments after the last section are the
    chapter's cross-reference apparatus. Maximize matched captions,
    then minimize leftover."""
    n, m = len(nums), len(segments)

    @lru_cache(maxsize=None)
    def best(i, j):
        # sections i.., segments j.. -> (matches, -leftover, choices)
        if i == n:
            return (0, -(m - j), ())
        best_res = None
        for k in range(j + 1, m + 1):
            cap = ' '.join(segments[j:k])
            hit = any(caption_matches(cap, t)
                      for t in occurrences.get(nums[i], []))
            sub = best(i + 1, k)
            if sub is None:
                continue
            res = (sub[0] + (1 if hit else 0), sub[1], (k,) + sub[2])
            if best_res is None or res[:2] > best_res[:2]:
                best_res = res
        return best_res

    res = best(0, 0)
    listed, pos = OrderedDict(), 0
    for num, k in zip(nums, res[2]):
        listed[num] = ' '.join(segments[pos:k])
        pos = k
    leftover = ' '.join(segments[pos:]).strip()
    return listed, leftover, res[0]


def segment_body(body_lines, listed):
    """Collect body-bearing spans per listed number, in print order.
    A span starts only where the heading text matches the listed
    caption; heading-shaped cross-references stay in the host span
    and are recorded as findings."""
    # 9.94A: displaced caption fragments. Where a heading printed with its number alone matches its listed caption only
    # with the first two non-blank following lines swapped, the default extraction displaced a fragment ahead of the
    # caption; the swap is restored before segmentation (tokens unchanged, order only) and recorded.
    body_lines = list(body_lines)
    for i, l in enumerate(body_lines):
        m = SECSTART.match(l)
        if m and m.group(1) in listed:
            vs = list(heading_variants(body_lines, i, m))
            if not caption_matches(listed[m.group(1)], vs[0][0]) and len(vs) > 1 and \
                    caption_matches(listed[m.group(1)], vs[1][0]):
                a, b = vs[1][1]
                CAPTION_REPAIRS.append((m.group(1), body_lines[a], body_lines[b]))
                body_lines[a], body_lines[b] = body_lines[b], body_lines[a]
    spans = OrderedDict()   # num -> [span_lines, ...]
    order = []
    cross_refs = []
    cur_num, cur_lines = None, []
    for i, l in enumerate(body_lines):
        m = SECSTART.match(l)
        started = False
        if m and m.group(1) in listed:
            text = ' '.join([m.group(2) or ''] + body_lines[i + 1:i + 7])
            if caption_matches(listed[m.group(1)], text):
                if cur_num:
                    spans.setdefault(cur_num, []).append(cur_lines)
                cur_num, cur_lines = m.group(1), [m.group(2) or '']
                order.append(cur_num)
                started = True
            else:
                cross_refs.append(m.group(1))
        elif m:
            cross_refs.append(m.group(1))
        if not started and cur_num:
            cur_lines.append(l)
    if cur_num:
        spans.setdefault(cur_num, []).append(cur_lines)
    return spans, order, cross_refs


def repair_displaced_bracket_head(work):
    """Move a displaced history-bracket head line back before its
    tail line. Returns (lines, repaired_bool)."""
    out = list(work)
    for i, l in enumerate(out):
        if BRACKET_HEAD.match(l):
            j = i - 1
            while j >= 0 and not out[j]:
                j -= 1
            if j >= 0 and out[j].endswith(']') and '[' not in out[j]:
                head = out.pop(i)
                out.insert(j, head)
                return out, True
    return out, False


def classify(num, listcap, span_lines):
    lines_text = [' '.join(l.split()) for l in span_lines]
    joined = ' '.join(lines_text)
    cap = listcap[:-1] if listcap.endswith('.') else listcap
    title, work = [], lines_text
    if cap and match_norm(joined).startswith(match_norm(cap)):
        words = joined.split()
        target = None
        for k in range(1, len(words) + 1):
            if match_norm(' '.join(words[:k])) in (match_norm(cap),
                                                   match_norm(cap) + '.'):
                target = k
                break
        if target:
            title = words[:target]
            title[-1] = title[-1].rstrip('.')
            left, new_work = target, []
            for lt in lines_text:
                ws = lt.split()
                if left >= len(ws):
                    left -= len(ws)
                    continue
                new_work.append(' '.join(ws[left:]))
                left = 0
            work = [l for l in new_work if l]
    work, displaced = repair_displaced_bracket_head(work)
    if False and num == '9A.98.010':
        # Hand-rule (named limit): the section prints no history
        # bracket; its post-caption citation "See 1975 1st ex.s. c 260
        # s 9A.92.010." is body. The default extraction displaces
        # "See 1975 1st" after the citation tail; reading order is
        # restored here and nowhere else by hand.
        body = 'See 1975 1st ex.s. c 260 s 9A.92.010.'.split()
        assert sorted(body) == sorted(' '.join(work).split()), work
        return title, body, [], [], 0, displaced
    full = ' '.join(work)
    ends, acc = [], 0
    for lt in work:
        acc += len(lt) + 1
        ends.append(acc - 1)
    chunks = [(m.start(), m.end(), m.group(1))
              for m in re.finditer(r'\[([^\]]*)\]', full)]
    hist, note, body, pick = [], [], full, None
    for (s, e, content) in chunks:
        if not HISTPAT.match(content):
            continue
        at_line_end = any(abs(e - en) <= 1 for en in ends) or e == len(full)
        after = full[e:].strip()
        if at_line_end and (not after or NOTELEAD.match(after)):
            pick = (s, e, content)
            break
    if pick:
        s, e, content = pick
        hist = ('[' + content + ']').split()
        note = full[e:].split()
        body = full[:s]
    return title, body.split(), hist, note, (1 if pick else 0), displaced


def section_record(num, cap, span_lines):
    t, b, h, n, hp, displaced = classify(num, cap, span_lines)
    rec = {'caption': cap[:-1] if cap.endswith('.') else cap,
           'title_words': len(t), 'body_words': len(b),
           'hist_words': len(h), 'note_words': len(n),
           'title_tokens': t, 'body_tokens': b,
           'hist_tokens': h, 'note_tokens': n}
    return rec, hp, displaced


out = OrderedDict()
grand = {'title': 0, 'body': 0, 'hist': 0, 'note': 0, 'sections': 0,
         'chapters': 0, 'apparatus': 0, 'superseded_sections': 0,
         'superseded_title': 0, 'superseded_body': 0,
         'superseded_hist': 0, 'superseded_note': 0}
flags, findings = [], []
for ch, cl in chapters.items():
    nums, segments, apparatus, body_lines, occurrences = parse_chapter_head(cl)
    listed, leftover, matched = assign_captions(nums, segments, occurrences)
    spans, order, cross_refs = segment_body(body_lines, listed)
    grand['chapters'] += 1
    grand['apparatus'] += apparatus
    if matched != len(nums):
        flags.append(f'{ch}: captions matched {matched} of {len(nums)}')
    governing_order = [num for num in order
                       if order.index(num) == len(order) - 1 - order[::-1].index(num)]
    if governing_order != nums:
        flags.append(f'{ch}: governing order != listed order')
    for num, a, b in CAPTION_REPAIRS:
        findings.append(f'{num}: displaced caption fragment "{a}" restored after "{b}" (reading order)')
    for num in cross_refs:
        findings.append(f'{ch}: heading-shaped cross-reference to {num} '
                        f'inside a host section body (not a printing)')
    secs = OrderedDict()
    superseded = []
    for num in nums:
        printings = spans.get(num, [])
        if not printings:
            flags.append(f'{num}: listed-not-printed')
            continue
        for earlier in printings[:-1]:
            rec, hp, disp = section_record(num, listed[num], earlier)
            rec['section'] = num
            superseded.append(rec)
            grand['superseded_sections'] += 1
            for kind in ('title', 'body', 'hist', 'note'):
                grand['superseded_' + kind] += rec[kind + '_words']
        rec, hp, disp = section_record(num, listed[num], printings[-1])
        if disp:
            findings.append(f'{num}: displaced history-bracket head '
                            f'repaired to reading order')
        if listed[num] and not rec['title_tokens']:
            flags.append(f'{num}: caption mismatch')
        if not hp:
            flags.append(f'{num}: NO history bracket by rule')
        secs[num] = rec
        for kind in ('title', 'body', 'hist', 'note'):
            grand[kind] += rec[kind + '_words']
        grand['sections'] += 1
    for num in spans:
        if num not in listed:
            flags.append(f'{num}: printed-not-listed')
    dates = sorted(cert_dates.get(ch, []))
    if len(dates) != 1:
        flags.append(f'{ch}: certification dates {dates}')
    out[ch] = {'certified_on': dates[0] if dates else None,
               'apparatus_words': apparatus,
               'listed_sections': nums,
               'cross_reference_apparatus': leftover,
               'sections': secs,
               'superseded_printings': superseded}

print('GRAND:', grand)
print('flags:', len(flags))
for f in flags:
    print(' ', f)
print('findings:', len(findings))
for f in findings:
    print(' ', f)
print('part headings (head, body):', PART_LOG)
census = {
    'title': 'RCW 9.94A — Sentencing Reform Act of 1981',
    'pin': {'file': 'source/rcw-9.94A.pdf', 'bytes': 1315535,
            'pages': 229,
            'sha256': 'abb7cd44bd04a0af02b2d88ec070d9c1ca398038f908660097a87c65d8231bee'},
    'totals': grand,
    'front_matter_words': sum(len(l.split()) for l in front_matter),
    'flags': flags,
    'findings': findings,
    'chapters': out,
}
json.dump(census, open(BASE + '/census.json', 'w'), indent=1)
