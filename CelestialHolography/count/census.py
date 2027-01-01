import re, json, hashlib

raw = open('paper-flow.txt', encoding='utf-8').read()
# Dehyphenation: hyphen + newline + lowercase -> join (Seyfried reading)
text = re.sub(r'-\n(?=[a-z])', '', raw)
lines = text.split('\n')

# Unit boundaries: each numbered section begins at the line carrying its
# number (the title follows within two lines). Found programmatically.
def find_exact(pat, start=0):
    for i in range(start, len(lines)):
        if re.match(pat, lines[i]): return i
    return None

def section_start(num, title):
    ti = find_exact(r'^%s$' % re.escape(title))
    assert ti is not None, title
    for i in range(ti, max(ti - 4, -1), -1):
        if lines[i].replace('\f', '').strip() == str(num):
            return i
    raise AssertionError('number line not found for ' + title)

i1 = section_start(1, 'Introduction')
i2 = section_start(2, 'Kinematics of Scattering')
i3 = section_start(3, 'Symmetry Enhancements')
i4 = section_start(4, 'The Holographic Map')
i5 = section_start(5, 'Literature Guide')
ia = find_exact(r'^Acknowledgements$', i5)
ir = None
for i in range(ia, len(lines)):
    if lines[i].replace('\f', '').strip() == 'References':
        ir = i; break
assert None not in (i1, i2, i3, i4, i5, ia, ir), (i1, i2, i3, i4, i5, ia, ir)
bounds = [('front', 0, i1), ('sec1', i1, i2), ('sec2', i2, i3), ('sec3', i3, i4),
          ('sec4', i4, i5), ('sec5', i5, ia), ('ack', ia, ir), ('refs', ir, len(lines))]

# Tokenizer A: manual scan over Unicode alnum runs
def tokA(s):
    out, cur = [], []
    for ch in s:
        if ch.isalnum(): cur.append(ch)
        elif cur: out.append(''.join(cur)); cur = []
    if cur: out.append(''.join(cur))
    return out
# Tokenizer B: regex, independent code path
def tokB(s):
    return re.findall(r'[^\W_]+', s, flags=re.UNICODE)

units = {}
for name, a, b in bounds:
    seg = '\n'.join(lines[a:b])
    ta, tb = tokA(seg), tokB(seg)
    assert ta == tb, (name, len(ta), len(tb))
    units[name] = ta

# Independent partition check: tokenizing the whole text in one pass must
# give the same token stream as the concatenation of the units.
whole_a = tokA(text)
whole_b = tokB(text)
concat = [t for name, _, _ in bounds for t in units[name]]
assert whole_a == whole_b == concat, ('partition mismatch', len(whole_a), len(concat))

total = sum(len(v) for v in units.values())
assert total == len(whole_a)
distinct = len(set(t for v in units.values() for t in v))
report = {k: {'count': len(v), 'first': v[0], 'last': v[-1]} for k, v in units.items()}
report['TOTAL'] = {'count': total, 'distinct': distinct}
print(json.dumps(report, indent=1, ensure_ascii=False))
json.dump({'units': units, 'report': report, 'bounds': {k: [a, b] for k, a, b in bounds}},
          open('census.json', 'w'), ensure_ascii=False)
print('pdf sha256:', hashlib.sha256(open('pasterski-lectures-celestial-amplitudes.pdf', 'rb').read()).hexdigest())
