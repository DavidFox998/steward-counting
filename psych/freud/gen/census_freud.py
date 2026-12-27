"""Census of Anna Freud 1937 (IA a-freud-1937-ego OCR) under CENSUS-DECLARATION.md.
Usage: python3 -I census_freud.py <djvu.xml> <outdir>"""
import sys, os, re, json, collections
import xml.etree.ElementTree as ET
src, out = sys.argv[1:3]
SPANS = [('I', 16, 23), ('II', 24, 42), ('III', 43, 57), ('IV', 58, 70), ('V', 71, 83), ('VI', 86, 101), ('VII', 102, 112),
         ('VIII', 113, 126), ('IX', 130, 144), ('X', 145, 159), ('XI', 162, 178), ('XII', 179, 202), ('Conclusion', 203, 206),
         ('Index', 208, 209)]
NAMES = [('regression', [['regression'], ['regressions']]), ('repression', [['repression'], ['repressions']]),
         ('reaction-formation', [['reaction-formation'], ['reaction-formations'], ['reactionformation'], ['reactionformations'], ['reaction', 'formation'], ['reaction', 'formations']]),
         ('isolation', [['isolation'], ['isolations']]), ('undoing', [['undoing']]), ('projection', [['projection'], ['projections']]),
         ('introjection', [['introjection'], ['introjections']]), ('turning against the self', [['turning', 'against', 'the', 'self']]),
         ('reversal', [['reversal'], ['reversals']]), ('sublimation', [['sublimation'], ['sublimations']]),
         ('denial in phantasy', [['denial', 'in', 'phantasy']]), ('denial in word and act', [['denial', 'in', 'word', 'and', 'act']]),
         ('restriction of the ego', [['restriction', 'of', 'the', 'ego']]), ('identification with the aggressor', [['identification', 'with', 'the', 'aggressor']]),
         ('altruism', [['altruism']]), ('altruistic surrender', [['altruistic', 'surrender']])]
pages = ET.parse(src).getroot().findall('.//OBJECT')
def lines(leaf):
    return [[(w.text or '') for w in ln.iter('WORD')] for ln in pages[leaf].iter('LINE')]
def is_pnum(ws):
    s = ' '.join(ws).strip(); return len(ws) <= 2 and len(s) <= 6
def is_caps(ws):
    s = ''.join(ch for ch in ' '.join(ws) if ch.isalpha()); return bool(s) and s == s.upper()
dropped = []; heads = {}
spans = {}
for name, a, b in SPANS:
    body = []  # (leaf, line_no, raw_line_tokens)
    hw = []
    for leaf in range(a, b + 1):
        L = lines(leaf)
        if not L: continue
        start = 0
        if L[0] and L[0][0].upper() == 'CHAPTER':
            hw += L[0]; start = 1
            while start < len(L) and is_caps(L[start]) and len(L[start]) <= 8: hw += L[start]; start += 1
        elif leaf == a and name in ('Conclusion', 'Index'):
            hw += L[0]; start = 1
        else:
            dropped.append((name, leaf, 0, 'running head', ' '.join(L[0]))); start = 1
        end = len(L)
        if end - 1 >= start and is_pnum(L[-1]):
            dropped.append((name, leaf, len(L) - 1, 'page-number line', ' '.join(L[-1]))); end -= 1
        for i in range(start, end): body.append((leaf, i, L[i]))
    heads[name] = hw
    spans[name] = body
def words_of(body):
    """Join lines (line-end hyphen removed), split, normalise. Returns [(norm, raw, leaf, line)]."""
    out = []; carry = None
    for leaf, ln, toks in body:
        toks = [t for t in toks if t]
        if carry is not None and toks:
            cr, cl, cn = carry; toks = [cr[:-1] + toks[0]] + toks[1:]; first_addr = (cl, cn)
        else: first_addr = None
        carry = None
        if toks and toks[-1].endswith('-') and len(toks[-1]) > 1:
            carry = (toks[-1], leaf, ln); toks = toks[:-1]
        for k, t in enumerate(toks):
            addr = first_addr if (k == 0 and first_addr) else (leaf, ln)
            n = re.sub(r"^[^A-Za-z]+|[^A-Za-z]+$", '', t).lower()
            if n: out.append((n, t, addr[0], addr[1]))
    if carry:
        t = carry[0]; n = re.sub(r"^[^A-Za-z]+|[^A-Za-z]+$", '', t).lower()
        if n: out.append((n, t, carry[1], carry[2]))
    return out
def occ(seq, pat):
    k = len(pat); return sum(1 for i in range(len(seq) - k + 1) if seq[i:i + k] == pat)
os.makedirs(out, exist_ok=True)
res = []
allw = {}
for name, a, b in SPANS:
    W = words_of(spans[name]); allw[name] = W
    seq = [w[0] for w in W]
    hn = [re.sub(r"^[^A-Za-z]+|[^A-Za-z]+$", '', t).lower() for t in heads[name]]; hn = [h for h in hn if h]
    counts = [sum(occ(seq, p) for p in pats) for _, pats in NAMES]
    res.append(dict(span=name, leaves=f'{a}-{b}', words=len(seq), raw_tokens=sum(len([t for t in tk if t]) for _, _, tk in spans[name]),
                    heading=' '.join(heads[name]), heading_words=len(hn), names=counts))
json.dump(dict(names=[n for n, _ in NAMES], patterns=[p for _, p in NAMES], spans=res), open(os.path.join(out, 'census.json'), 'w'), indent=1, ensure_ascii=False)
vocab = sorted({w[0] for ws in allw.values() for w in ws})
with open(os.path.join(out, 'vocab.tsv'), 'w', encoding='utf-8') as f:
    f.write('code\tword\n')
    for i, v in enumerate(vocab): f.write(f'{i}\t{v}\n')
code = {v: i for i, v in enumerate(vocab)}
with open(os.path.join(out, 'words.tsv'), 'w', encoding='utf-8') as f:
    f.write('span\tpos\tleaf\tline\tocr_token\tword\tcode\n')
    for name, _, _ in SPANS:
        for p, (n, raw, leaf, ln) in enumerate(allw[name], 1): f.write(f'{name}\t{p}\t{leaf}\t{ln}\t{raw}\t{n}\t{code[n]}\n')
with open(os.path.join(out, 'dropped-lines.tsv'), 'w', encoding='utf-8') as f:
    f.write('span\tleaf\tline\tkind\ttext\n')
    for d in dropped: f.write('\t'.join(map(str, d)) + '\n')
tot = collections.Counter()
for r in res:
    if r['span'] != 'Index':
        tot['words'] += r['words']
print(f"{'span':<11}{'words':>7}{'raw':>7}  heading_words  " + ' '.join(f'{i+1:>3}' for i in range(len(NAMES))))
for r in res: print(f"{r['span']:<11}{r['words']:>7}{r['raw_tokens']:>7}  {r['heading_words']:>5}  " + ' '.join(f'{c:>3}' for c in r['names']), '|', r['heading'][:50])
print('body words I–XII + Conclusion', tot['words'], 'vocab', len(vocab), 'dropped', collections.Counter(d[3] for d in dropped))
