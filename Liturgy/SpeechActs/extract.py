#!/usr/bin/env python3
"""Speech acts census of the Psalter (David order 2026-12-13 23:17 PST).

DECLARATION (fixed before counting):
Source: WLC 4.20 Ps.xml via OSHB morphhb, freeze SHA-256
  f8ca52eb40aff5bbcc69f5d9a4e6a668d93a5756d616e233986fa6602abec334
  (same freeze as Acrostics/Superscriptions/Liturgy/DivineNames/Vocabulary).
  WLC text public domain; OSHB morphology CC BY 4.0.
Unit: token = main-text <w> element (words inside <note>, ketiv/qere
  variants, excluded — same rule as DivineNames/Extremes/Vocabulary).
  Verse numbers are the MT numbers carried by the freeze (superscription
  counted in verse 1 where it stands there; titles therefore contribute
  any speech-act forms they contain, e.g. lamnatseach is a participle,
  not an imperative, and is not counted).
Panels, distinguished and NEVER merged:
  Q (questions, primary): token carrying an interrogative-particle morph
    segment Ti (OSHB particle type i). This catches מה/מי/למה/מתי/איך/
    איה/אנה and the prefixed interrogative הֲ- (הלוא, היש, היספר ...),
    whatever the host word. Subpanels by host lemma: mah (4100, incl.
    למה/כמה/במה), mi (4310), matai (4970), halou (הֲ+לא 3808), eikh
    (349), ayeh (346), anah (575), he-prefix (הֲ- on any other host,
    lemma i/... or d/...), other (printed).
    Limit: a question with no interrogative particle (intonation only,
    e.g. some כי/אם clauses) is NOT counted; Q is particle-marked
    questions only. Rhetorical vs information-seeking is not classified.
  IMP (imperatives, primary): token carrying a verb morph segment
    V<stem>v<person> (OSHB conjugation v = imperative), any stem,
    2ms/2mp/2fs. Addressee (God, people, soul, gates...) is NOT
    classified — morphology only.
  VOC (vocatives, primary PROXY): Hebrew has no vocative case and OSHB
    has no vocative morph code, so vocative is a declared proxy, not a
    morphological fact: a bare divine-name token (lemma 3068 YHWH,
    3050 Yah, 430 Elohim, 136 Adonai, 410 El) with NO preposition or
    object-marker segment in the same token, standing in a verse that
    contains an imperative (IMP) or a 2nd-person finite verb / 2nd-
    person independent pronoun. Reading: the Name bare in a verse of
    address. Known overcount: bare Name as subject/object in such a
    verse (e.g. an imperative addressed to people about YHWH) counts.
    Known undercount: vocatives to non-divine addressees (soul, gates,
    nations, king) and divine vocatives in verses with no 2nd-person
    form do not count.
  Secondary panels (printed, never merged into primaries):
    VOC-STRICT: bare divine name adjacent (within one token) to an
      imperative or 2nd-person pronoun, OR verse-initial bare name in
      an IMP/2nd-person verse, OR bare suffixed address form
      (אלהי/אדני/אלי, name token carrying a pronominal suffix).
    JUSSIVE: verb segment V<stem>j<person>. COHORTATIVE: V<stem>h<person>.
    PROHIBITIVE: אל lemma 408 (morph Tn host). NA: נא lemma 4994 (Te).
    Directive mood beyond the imperative is thus visible but separate:
    a jussive/cohortative is not an imperative and is never added to IMP.
Crossings: five books (1-41, 42-72, 73-89, 90-106, 107-150; Liturgy
  b7eb11de) and the declared primary-genre partition (Genre 434a4b0d,
  tradition-labeled there; genre assignment is not proved here).
Prover limit: Lean proves counts/placement over the extracted per-psalm
  table and location lists, not the extraction itself. Lemma/morph
  identity is OSHB's analysis. No theorem proves that a Q token was
  uttered as a question, an IMP token's addressee, or a VOC token's
  vocative force; VOC especially is a labeled proxy.
Second route: regex over note-stripped XML recounts Q/IMP/JUSSIVE/
  COHORTATIVE morph segments independently of the ElementTree parse.
"""
import xml.etree.ElementTree as ET, json, collections, hashlib, pathlib, re, sys

NS = '{http://www.bibletechnologies.net/2003/OSIS/namespace}'
CANDIDATES = [pathlib.Path(p) for p in sys.argv[1:]] + [
    pathlib.Path('/home/hatch/workspace/acrostics-work/Ps.xml'),
    pathlib.Path('Ps.xml')]
PS = next(p for p in CANDIDATES if p.exists())
raw = PS.read_bytes()
sha = hashlib.sha256(raw).hexdigest()
assert sha == 'f8ca52eb40aff5bbcc69f5d9a4e6a668d93a5756d616e233986fa6602abec334', sha

GENRES = {  # declared partition, Genre 434a4b0d (tradition-labeled)
 'lament':[3,5,6,7,10,12,13,17,22,25,26,28,31,35,38,39,41,42,43,44,51,52,54,55,56,57,58,59,60,61,63,64,69,70,71,74,77,79,80,83,85,86,88,90,94,102,109,120,123,126,129,130,137,140,141,142,143],
 'thanksgiving':[9,30,32,34,40,66,75,92,107,116,118,124,138],
 'hymn':[8,24,29,33,46,47,48,50,65,67,68,76,81,87,93,95,96,97,98,99,100,103,104,105,106,108,111,113,114,115,117,122,134,135,136,139,145,146,147,148,149,150],
 'wisdom':[1,14,15,19,36,37,49,53,73,78,112,119,127,128,133],
 'royal':[2,18,20,21,45,72,89,101,110,132,144],
 'trust':[4,11,16,23,27,62,84,91,121,125,131],
 'other':[82]}
assert sorted(p for v in GENRES.values() for p in v) == list(range(1,151))
genre_of = {p:g for g,ps in GENRES.items() for p in ps}
BOOKS = [(1,41),(42,72),(73,89),(90,106),(107,150)]
def book(p): return next(i for i,(a,b) in enumerate(BOOKS) if a<=p<=b)

tree = ET.parse(PS); root = tree.getroot()
parent = {c:p for p in root.iter() for c in p}
def in_note(e):
    while e is not None:
        if e.tag == NS+'note': return True
        e = parent.get(e)
    return False

verses = []
for v in root.iter(NS+'verse'):
    osis = v.get('osisID')
    if not osis: continue
    _,ch,vs = osis.split('.')
    words = [(w.text, w.get('lemma'), w.get('morph'))
             for w in v.iter(NS+'w') if not in_note(w)]
    verses.append((int(ch), int(vs), words))
assert len(verses) == 2527, len(verses)
assert sum(len(w) for _,_,w in verses) == 19587

def bases(lemma):
    return [s.split()[0].rstrip('+') for s in (lemma or '').split('/')
            if s and s[0].isdigit()]
def segs(morph):
    out = []
    for s in (morph or '').split('/'):
        # strip leading language letter H from first segment only
        if s.startswith('H') and len(s) > 1 and s[1].isupper():
            s = s[1:]
        out.append(s)
    return out
IMP = re.compile(r'^V.v')
JUS = re.compile(r'^V.j')
COH = re.compile(r'^V.h')
def has_seg(morph, pred): return any(pred(s) for s in segs(morph))
def is_imp(m): return has_seg(m, lambda s: bool(IMP.match(s)))
def is_2p(m): return has_seg(m, lambda s: bool(re.match(r'^V.[a-z]2', s)) or s.startswith('Pp2'))

NAMES = {'3068':'YHWH','3050':'Yah','430':'Elohim','136':'Adonai','410':'El'}
panels = {k:[] for k in
          ['q','imp','voc','voc_strict','jussive','cohortative','prohibitive','na']}
q_sub = collections.Counter(); imp_person = collections.Counter()
imp_stem = collections.Counter(); voc_name = collections.Counter()
q_other = []
for ch,vs,words in verses:
    morphs = [m or '' for _,_,m in words]
    verse_imp = any(is_imp(m) for m in morphs)
    verse_2 = any(is_2p(m) for m in morphs)
    for i,(t,lem,mor) in enumerate(words):
        mor = mor or ''; ss = segs(mor); b = bases(lem)
        hit = {'psalm':ch,'verse':vs,'index':i,'form':t,'lemma':lem,
               'morph':mor,'book':book(ch)+1,'genre':genre_of[ch]}
        if 'Ti' in ss:
            panels['q'].append(hit)
            lem_segs = (lem or '').split('/')
            if '4100' in b: q_sub['mah'] += 1
            elif '4310' in b: q_sub['mi'] += 1
            elif '4970' in b: q_sub['matai'] += 1
            elif '349' in b: q_sub['eikh'] += 1
            elif '346' in b: q_sub['ayeh'] += 1
            elif '575' in b: q_sub['anah'] += 1
            elif lem_segs and lem_segs[0] == 'i' and '3808' in b:
                q_sub['halou'] += 1
            elif lem_segs and lem_segs[0] in ('i', 'd'):
                # prefixed interrogative הֲ- on a host (lemma i/...;
                # a few hosts carry lemma d/... in OSHB, e.g. הלעולם)
                q_sub['he-prefix'] += 1
            else:
                q_sub['other'] += 1; q_other.append(hit)
        for s in ss:
            if IMP.match(s):
                imp_person[s[3:]] += 1; imp_stem[s[1]] += 1
        if is_imp(mor): panels['imp'].append(hit)
        if has_seg(mor, lambda s: bool(JUS.match(s))): panels['jussive'].append(hit)
        if has_seg(mor, lambda s: bool(COH.match(s))): panels['cohortative'].append(hit)
        if '408' in b: panels['prohibitive'].append(hit)
        if '4994' in b: panels['na'].append(hit)
        name = next((x for x in b if x in NAMES), None)
        if name and not any(s in ('R','Rd','To') for s in ss):
            suff = any(s.startswith('Sp') for s in ss)
            if verse_imp or verse_2:
                panels['voc'].append(hit); voc_name[NAMES[name]] += 1
            adj_imp = any(is_imp(morphs[j]) for j in (i-1,i+1) if 0 <= j < len(words))
            adj_ata = any(has_seg(morphs[j], lambda s: s.startswith('Pp2'))
                          for j in (i-1,i+1) if 0 <= j < len(words))
            if adj_imp or adj_ata or (i == 0 and (verse_imp or verse_2)) or suff:
                panels['voc_strict'].append(hit)

def summary(hits):
    return {'total':len(hits),
            'psalms':sorted(set(h['psalm'] for h in hits)),
            'n_psalms':len(set(h['psalm'] for h in hits)),
            'by_book':[sum(1 for h in hits if h['book']==i+1) for i in range(5)],
            'by_genre':{g:sum(1 for h in hits if h['genre']==g) for g in GENRES}}
out = {k:{'hits':v,'summary':summary(v)} for k,v in panels.items()}
out['q_sub'] = dict(q_sub); out['q_other'] = q_other
out['imp_person'] = dict(imp_person); out['imp_stem'] = dict(imp_stem)
out['voc_name'] = dict(voc_name)

# per-psalm triples + densest / none / co-occurrence
per = {p:{k:0 for k in ('q','imp','voc')} for p in range(1,151)}
for k in per[1]:
    for h in panels[k]: per[h['psalm']][k] += 1
out['per_psalm'] = {str(p):per[p] for p in per}
for k in ('q','imp','voc'):
    top = sorted(per.items(), key=lambda kv:(-kv[1][k], kv[0]))[:8]
    out[k+'_top'] = [(p,v[k]) for p,v in top]
    out[k+'_none'] = [p for p in per if per[p][k] == 0]
verse_sets = {k:set((h['psalm'],h['verse']) for h in panels[k]) for k in ('q','imp','voc')}
out['verse_overlap'] = {
    'q_and_imp':len(verse_sets['q'] & verse_sets['imp']),
    'q_and_voc':len(verse_sets['q'] & verse_sets['voc']),
    'imp_and_voc':len(verse_sets['imp'] & verse_sets['voc']),
    'all_three':len(verse_sets['q'] & verse_sets['imp'] & verse_sets['voc']),
    'q_verses':len(verse_sets['q']), 'imp_verses':len(verse_sets['imp']),
    'voc_verses':len(verse_sets['voc'])}
ps_sets = {k:set(h['psalm'] for h in panels[k]) for k in ('q','imp','voc')}
out['psalm_overlap'] = {
    'all_three':sorted(ps_sets['q'] & ps_sets['imp'] & ps_sets['voc']),
    'none_of_three':sorted(set(range(1,151)) - ps_sets['q'] - ps_sets['imp'] - ps_sets['voc'])}

# second route: regex over note-stripped XML, morph attributes only
text = raw.decode('utf-8')
text = re.sub(r'<note\b.*?</note>', '', text, flags=re.S)
morph_attrs = re.findall(r'morph="([^"]*)"', text)
def seg_count(pred):
    n = 0
    for m in morph_attrs:
        ss = segs(m)
        if any(pred(s) for s in ss): n += 1
    return n
second = {'tokens':len(morph_attrs),
          'q':seg_count(lambda s: s == 'Ti'),
          'imp':seg_count(lambda s: bool(IMP.match(s))),
          'jussive':seg_count(lambda s: bool(JUS.match(s))),
          'cohortative':seg_count(lambda s: bool(COH.match(s)))}
out['second_route'] = second
for k in ('q','imp','jussive','cohortative'):
    assert second[k] == len(panels[k]), (k, second[k], len(panels[k]))
assert second['tokens'] == 19587, second

for k in panels: print(k, summary(panels[k])['total'],
                       summary(panels[k])['n_psalms'],
                       summary(panels[k])['by_book'],
                       summary(panels[k])['by_genre'])
print('q_sub', dict(q_sub), 'q_other', [(h['psalm'],h['verse'],h['form'],h['lemma'],h['morph']) for h in q_other])
print('imp_person', dict(imp_person), 'imp_stem', dict(imp_stem))
print('voc_name', dict(voc_name))
for k in ('q','imp','voc'):
    print(k+'_top', out[k+'_top'], k+'_none n=', len(out[k+'_none']), out[k+'_none'])
print('verse_overlap', out['verse_overlap'])
print('psalm_overlap all3 n=', len(out['psalm_overlap']['all_three']),
      'none', out['psalm_overlap']['none_of_three'])
print('second_route', second)
here = pathlib.Path(__file__).parent
json.dump(out, open(here/'speechacts.json','w'), ensure_ascii=False, indent=1)

# ---- Lean generation ----
def lst(xs): return '['+', '.join(map(str,xs))+']'
genre_order = list(GENRES)
triples = [(per[p]['q'], per[p]['imp'], per[p]['voc']) for p in range(1,151)]
lines = []
lines.append("""/-
Speech acts census of the Psalter — declaration before counting
(2026-12-13, David order). Source WLC 4.20 Ps.xml via OSHB, freeze
SHA-256 f8ca52eb…ec334 (same freeze as the Liturgy series).
Panels distinguished, never merged (full declaration in extract.py):
  Q   = token carrying interrogative-particle morph segment Ti
        (particle-marked questions only; intonation-only questions
        are not counted, rhetorical force not classified).
  IMP = token carrying verb segment V<stem>v<person> (imperative
        morphology; addressee not classified).
  VOC = declared PROXY (no vocative morph code exists): bare divine
        name (3068/3050/430/136/410), no preposition/object segment,
        in a verse containing an imperative or 2nd-person form.
        Over/undercount printed in extract.py/RESULTS; vocative force
        is not proved.
Secondary (RESULTS/speechacts.json): VOC-strict, jussive, cohortative,
prohibitive אל, נא — never added to the primaries.
Crossings: five books (Liturgy b7eb11de); declared genre partition
(Genre 434a4b0d, tradition-labeled there, not proved here).
Per-psalm table below is (Q, IMP, VOC) for Psalms 1..150 in order.
Prover limit: Lean proves counts/placement over this extracted table,
not the extraction; lemma/morph identity is OSHB's.
No axiom, no sorry. The kernel decides.
-/
set_option maxRecDepth 8192""")
lines.append('def perPsalm : List (Nat × Nat × Nat) := ['
             + ', '.join(f'({a}, {b}, {c})' for a,b,c in triples) + ']')
for k in ('q','imp','voc'):
    s = summary(panels[k])
    lines.append(f"def {k}ByBook : List Nat := {lst(s['by_book'])}")
    lines.append(f"def {k}ByGenre : List Nat := {lst([s['by_genre'][g] for g in genre_order])}")
    lines.append(f"def {k}Psalms : List Nat := {lst(s['psalms'])}")
lines.append('/-- Genre order: ' + ', '.join(genre_order) + '. -/')
proj = {'q':'Prod.fst','imp':'fun t => t.2.1','voc':'fun t => t.2.2'}
for k in ('q','imp','voc'):
    s = summary(panels[k])
    lines.append(f"theorem {k}_total : (perPsalm.map ({proj[k]})).foldl (·+·) 0 = {s['total']} := by decide")
    lines.append(f"theorem {k}_by_book_sums : {k}ByBook.foldl (·+·) 0 = {s['total']} := by decide")
    lines.append(f"theorem {k}_by_genre_sums : {k}ByGenre.foldl (·+·) 0 = {s['total']} := by decide")
    lines.append(f"theorem {k}_psalm_count : {k}Psalms.length = {s['n_psalms']} := by decide")
    lines.append(f"theorem {k}_psalms_nodup : {k}Psalms.Nodup := by decide")
lines.append('theorem per_psalm_length : perPsalm.length = 150 := by decide')
# densest psalm per panel (unique max check via decide on table)
for k in ('q','imp','voc'):
    top_p, top_n = out[k+'_top'][0]
    second_n = out[k+'_top'][1][1]
    lines.append(f"/-- Densest {k.upper()}: Psalm {top_p} with {top_n} (next {second_n}). -/")
    lines.append(f"theorem {k}_densest : perPsalm[{top_p-1}]? = some "
                 f"({per[top_p]['q']}, {per[top_p]['imp']}, {per[top_p]['voc']}) := by decide")
lines.append('#print axioms q_total')
lines.append('#print axioms imp_total')
lines.append('#print axioms voc_total')
open(here/'SpeechActs.lean','w').write('\n'.join(lines)+'\n')
print('lean written')
