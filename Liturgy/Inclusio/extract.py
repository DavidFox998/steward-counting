#!/usr/bin/env python3
"""
Inclusio + first/last-word census — DECLARATION BEFORE COUNTING
(2026-12-13, David order 22:49 PST).

Source: WLC 4.20 Ps.xml freeze SHA-256
  f8ca52eb40aff5bbcc69f5d9a4e6a668d93a5756d616e233986fa6602abec334
(same freeze as Acrostics / Superscriptions / Liturgy / Seams),
public-domain text, parsed directly from Ps.xml (path overridable by argv[1]).

Declared method (fixed before any count below is read):
- Token: consonantal word from each <w> element, Hebrew letters only
  (pointing, cantillation, morpheme slashes stripped), split on whitespace
  and maqqef; final letters folded ךםןףץ -> כמנפצ. No stemming, no prefix
  stripping, no lemma merging (same token rule as Seams). Variant-note
  readings (<note type="variant">) are excluded; main text only.
- SUPERSCRIPTION SEPARATED: the boundary is the position of the
  <note>KJV:Ps.n.1</note> marker in the XML — every token before it is
  superscription, every token after it is body. This separates titles that
  fill whole MT verses (Ps 3, 51) and titles sharing MT verse 1 with the
  body (Ps 90, 120) by the same rule. A psalm with no such marker has no
  superscription under this declaration. All census/inclusio counts below
  are on the BODY only; superscription token counts are reported beside.
- Body verse: an MT verse's body tokens; a verse split by the boundary
  contributes its body remainder as the first body verse. First verse =
  first body verse, last verse = last MT verse (always wholly body).
- First/last census: first body token and last body token of each psalm,
  counted whole-book and per book (I 1-41, II 42-72, III 73-89,
  IV 90-106, V 107-150). Distinct-type counts and full frequency tables.
- Inclusio measure: LCS (longest common subsequence, exact DP) of the
  first-verse and last-verse token sequences; ratio kept as exact pair
  (lcs, min(lenFirst, lenLast)). Strata, declared in advance, never merged:
    EXACT : first verse == last verse token-for-token.
    STRONG: not exact, lcs >= 4 and 4*lcs >= 3*minLen   (ratio >= 3/4).
    NEAR  : not above, lcs >= 3 and 2*lcs >= minLen     (ratio >= 1/2).
    NONE  : the rest.
  A one-verse psalm would be excluded as degenerate (none exists; checked).
- Frame panels (separate, not strata): first token == last token;
  first token occurs in last verse; last token occurs in first verse;
  first two tokens == last two tokens.
- Strongest list: top 15 by (ratio, then lcs), exact pairs printed.

Prover limit: Lean proves arithmetic/relations over the extracted per-psalm
table and frequency lists; extraction and LCS are script-computed from the
frozen source. "Inclusio" as literary intention is tradition/reading,
labeled; theorems are about declared data. No axiom, no sorry.
"""
import json, collections, hashlib, sys
import xml.etree.ElementTree as ET

PATH = sys.argv[1] if len(sys.argv) > 1 else '/home/hatch/workspace/acrostics-work/Ps.xml'
raw = open(PATH, 'rb').read()
sha = hashlib.sha256(raw).hexdigest()
assert sha == 'f8ca52eb40aff5bbcc69f5d9a4e6a668d93a5756d616e233986fa6602abec334', sha
root = ET.fromstring(raw)
ns = {'o': root.tag.split('}')[0].strip('{')} if root.tag.startswith('{') else {}
def tag(e): return e.tag.split('}')[-1]

FINALS = str.maketrans('ךםןףץ', 'כמנפצ')
def cons(text):
    return ''.join(c for c in (text or '') if 'א' <= c <= 'ת')

psalms = {}
for ch in root.iter():
    if tag(ch) != 'chapter':
        continue
    n = int(ch.get('osisID').split('.')[1])
    title, verses, in_body = [], [], False
    has_marker = False
    for v in ch:
        if tag(v) != 'verse':
            continue
        vtoks = []
        for e in v:
            t = tag(e)
            if t == 'note':
                if (e.text or '').strip() == f'KJV:Ps.{n}.1':
                    in_body = True; has_marker = True
                continue  # variant/other notes excluded
            if t == 'w':
                w = cons(e.text)
                for tok in w.replace('־', ' ').split():
                    tok = tok.translate(FINALS)
                    if not tok:
                        continue
                    if in_body:
                        vtoks.append(tok)
                    else:
                        # before boundary: tentatively title; if the psalm
                        # turns out to have no marker at all, these are body
                        title.append(tok); vtoks.append(('TITLE', tok))
            # seg (maqqef/paseq/sof-pasuq): token boundary only, no token
        verses.append(vtoks)
    if not has_marker:
        # no superscription: everything is body
        body = [[t[1] if isinstance(t, tuple) else t for t in v] for v in verses]
        title = []
    else:
        body = []
        for v in verses:
            bt = [t for t in v if not isinstance(t, tuple)]
            if bt:
                body.append(bt)
    psalms[n] = dict(title=title, body=body, has_marker=has_marker)

assert sorted(psalms) == list(range(1, 151))

def lcs(a, b):
    dp = [0] * (len(b) + 1)
    for x in a:
        prev = 0
        for j, y in enumerate(b, 1):
            cur = dp[j]
            dp[j] = prev + 1 if x == y else max(dp[j], dp[j - 1])
            prev = cur
    return dp[-1]

def book(n):
    return 1 if n <= 41 else 2 if n <= 72 else 3 if n <= 89 else 4 if n <= 106 else 5

rows = []
for n in range(1, 151):
    p = psalms[n]; body = p['body']
    first, last = body[0], body[-1]
    L = lcs(first, last); m = min(len(first), len(last))
    if first == last:
        stratum = 'EXACT'
    elif L >= 4 and 4 * L >= 3 * m:
        stratum = 'STRONG'
    elif L >= 3 and 2 * L >= m:
        stratum = 'NEAR'
    else:
        stratum = 'NONE'
    rows.append(dict(n=n, book=book(n), title_tokens=len(p['title']),
                     body_verses=len(body), first=first[0], last=last[-1],
                     first_len=len(first), last_len=len(last), lcs=L,
                     stratum=stratum,
                     frame_token=first[0] == last[-1],
                     first_in_last=first[0] in last,
                     last_in_first=last[-1] in first,
                     frame_pair=first[:2] == last[-2:],
                     first_verse=first, last_verse=last))

res = dict(sha=sha,
           titled=sum(1 for r in rows if r['title_tokens'] > 0),
           untitled=[r['n'] for r in rows if r['title_tokens'] == 0],
           strata=dict(collections.Counter(r['stratum'] for r in rows)),
           strata_by_book={str(b): dict(collections.Counter(
               r['stratum'] for r in rows if r['book'] == b)) for b in range(1, 6)},
           exact=[r['n'] for r in rows if r['stratum'] == 'EXACT'],
           strong=[r['n'] for r in rows if r['stratum'] == 'STRONG'],
           near=[r['n'] for r in rows if r['stratum'] == 'NEAR'],
           frame_token=[r['n'] for r in rows if r['frame_token']],
           frame_pair=[r['n'] for r in rows if r['frame_pair']],
           first_in_last=sum(r['first_in_last'] for r in rows),
           last_in_first=sum(r['last_in_first'] for r in rows),
           min_body_verses=min(r['body_verses'] for r in rows))
for key in ('first', 'last'):
    res[key + '_freq'] = collections.Counter(r[key] for r in rows).most_common()
    res[key + '_distinct'] = len(set(r[key] for r in rows))
    res[key + '_by_book'] = {str(b): collections.Counter(
        r[key] for r in rows if r['book'] == b).most_common(5) for b in range(1, 6)}
    res[key + '_distinct_by_book'] = [len(set(r[key] for r in rows if r['book'] == b))
                                      for b in range(1, 6)]
ranked = sorted(rows, key=lambda r: (r['lcs'] / min(r['first_len'], r['last_len']),
                                     r['lcs']), reverse=True)
res['strongest'] = [dict(n=r['n'], stratum=r['stratum'], lcs=r['lcs'],
                         first_len=r['first_len'], last_len=r['last_len'],
                         first_verse=r['first_verse'], last_verse=r['last_verse'])
                    for r in ranked[:15]]
res['just_below'] = [dict(n=r['n'], lcs=r['lcs'], first_len=r['first_len'],
                          last_len=r['last_len'])
                     for r in rows if r['stratum'] == 'NONE' and r['lcs'] >= 4]
res['rows'] = [{k: r[k] for k in ('n', 'book', 'title_tokens', 'body_verses',
                                  'first', 'last', 'first_len', 'last_len',
                                  'lcs', 'stratum')} for r in rows]
json.dump(res, open('/home/hatch/workspace/inclusio-work/inclusio.json', 'w'),
          ensure_ascii=False, indent=1)
print(json.dumps({k: v for k, v in res.items() if k != 'rows'},
                 ensure_ascii=False, indent=1))
